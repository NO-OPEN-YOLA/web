-- ══════════════════════════════════════════════════════════════
-- YOLA Pro — tabla de suscripciones (pegado en Supabase SQL Editor)
-- Modelo: YOLA FELIZ vía MercadoPago (primer mes S/ 7 para usuarios nuevos; mensual regular S/ 170) · suscripción manual verificada
-- Suscripción POR ALMA (una cuenta .com cubre todos sus cuerpos)
-- ══════════════════════════════════════════════════════════════

create table if not exists public.subscriptions (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  -- stripe | manual (contrato SUNAT / gift / dev) | promo
  provider text not null default 'stripe',
  stripe_customer_id text,
  stripe_subscription_id text unique,
  -- free | pro | pro_sunat
  tier text not null default 'free',
  -- active | past_due | canceled | trialing
  status text not null default 'active',
  -- precio acordado en centavos (700 = S/ 7 primer mes promocional; 17000 = S/ 170/mes regular)
  amount_cents int not null default 700,
  -- promo vigente hasta que expire este campo (opcional)
  promo_ends_at timestamptz,
  current_period_start timestamptz not null default now(),
  current_period_end timestamptz,
  cancel_at_period_end boolean not null default false,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

-- RLS: cada usuario SOLO puede LEER su suscripción. Las escrituras
-- (tier/status/amount_cents/promo) las hace únicamente el backend/webhook con
-- service_role. Antes authenticated podía INSERT/UPDATE su fila y
-- auto-ascenderse a Pro sin pagar.
alter table public.subscriptions enable row level security;

revoke all on public.subscriptions from anon;
revoke insert, update, delete, truncate on public.subscriptions from authenticated;
grant select on public.subscriptions to authenticated;

drop policy if exists "subscriptions_select_own" on public.subscriptions;
create policy "subscriptions_select_own"
  on public.subscriptions for select
  using (auth.uid() = user_id);

-- Eliminar políticas de escritura del cliente (si existían de corridas previas)
drop policy if exists "subscriptions_insert_own" on public.subscriptions;
drop policy if exists "subscriptions_update_own" on public.subscriptions;

-- Índice para el webhook (buscar por stripe_subscription_id)
create index if not exists idx_subscriptions_stripe
  on public.subscriptions (stripe_subscription_id);
create index if not exists idx_subscriptions_user
  on public.subscriptions (user_id);

-- ── Vista útil: el tier activo de cada usuario ──
create or replace view public.my_subscription as
  select id, user_id, tier, status, amount_cents, promo_ends_at,
         current_period_end, cancel_at_period_end
  from public.subscriptions
  where user_id = auth.uid()
  order by created_at desc
  limit 1;

-- ══════════════════════════════════════════════════════════════
-- NOTAS DE USO
-- 1. El webhook Stripe (checkout.session.completed + customer.subscription.updated/deleted)
--    escribe aquí usando el service_role key (evita RLS).
-- 2. El panel lee `my_subscription` (RLS aplica, cada uno la suya).
-- 3. El daemon consulta el tier del dueño vía /api/v1/account/status
--    (ya existe el endpoint) y habilita features Pro según tier != 'free'.
-- 4. Pro = sync prioritario + sin ads + privacidad extra + protección.
--    Pro_SUNAT = contrato empresarial (precio aparte, se factura manual).
-- ══════════════════════════════════════════════════════════════

-- ══════════════════════════════════════════════════════════════════════
-- 0.1.57 · Activación manual YOLA FELIZ (MercadoPago) por el dueño
-- Flujo: el usuario paga por MercadoPago y envía su solicitud (se guarda
-- en auth.users.user_metadata.yola_payment_request). El dueño verifica el pago
-- y ejecuta esta función con service_role (Dashboard → Edge/SQL con service
-- role o RPC usando la service_role key):
--   primer mes (usuarios nuevos, S/ 7):
--   select public.activate_subscription('<user_uuid>', 'pro', 'active', 700, now() + interval '1 month');
--   mes regular (S/ 170):
--   select public.activate_subscription('<user_uuid>', 'pro', 'active', 17000, now() + interval '1 month');
-- ══════════════════════════════════════════════════════════════════════
create unique index if not exists subscriptions_user_id_key on public.subscriptions (user_id);

create or replace function public.activate_subscription(
  uid uuid,
  p_tier text default 'pro',
  p_status text default 'active',
  p_amount_cents int default 700,
  p_period_end timestamptz default null,
  p_provider text default 'mercadopago'
) returns void language plpgsql security definer set search_path = public as $$
begin
  if auth.role() <> 'service_role' then
    raise exception 'forbidden: only service_role can activate subscriptions';
  end if;
  insert into public.subscriptions
    (user_id, provider, tier, status, amount_cents, current_period_start, current_period_end, updated_at)
  values
    (uid, p_provider, p_tier, p_status, p_amount_cents, now(), p_period_end, now())
  on conflict (user_id) do update set
    provider = excluded.provider,
    tier = excluded.tier,
    status = excluded.status,
    amount_cents = excluded.amount_cents,
    current_period_start = excluded.current_period_start,
    current_period_end = excluded.current_period_end,
    updated_at = now();
end $$;

revoke all on function public.activate_subscription(uuid, text, text, int, timestamptz, text) from public;
revoke all on function public.activate_subscription(uuid, text, text, int, timestamptz, text) from anon, authenticated;
grant execute on function public.activate_subscription(uuid, text, text, int, timestamptz, text) to service_role;