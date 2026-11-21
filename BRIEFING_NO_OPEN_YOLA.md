# 🌐 BRIEFING MAESTRO — RE-BRANDING DEL .com A NO-OPEN-YOLA

> **Pégalo en una sesión NUEVA de YOLA.** Objetivo ÚNICO: rediseñar el sitio
> web (yolabysayri.com) como la web definitiva de la empresa NO-OPEN-YOLA —
> con el nuevo modelo de precios (YOLA POBRE / YOLA FELIZ), la vitrina de
> productos, la certificación y el storage. NO tocar el OS ni SUNAT.

---

## 🏗️ CONTEXTO — LA LEY DEL NEGOCIO (leer y respetar)

El modelo de precios definitivo (decidido por Sayri — no cambiar):

```
🥀 YOLA POBRE ($0, FREE):
  → Binario local sin conexión a nada más
  → Con PUBLICIDAD (las marcas pagan)
  → El .com NO es obligatorio para usarla, pero SIEMPRE hay
    info/publicidad de los productos YOLA ahí
  → Sin certificación de identidad · sin recuperación · sin storage
  → El usuario se administra a sí mismo y a su YOLA desde el .com

😊 YOLA FELIZ ($5/mes):
  → SIN publicidad
  → CERTIFICACIÓN DE IDENTIDAD: "esta YOLA es MÍA y es legítima"
    (la certificación anti-dev-copión — LO QUE SE VENDE de verdad)
  → Recuperación de contraseña + todo lo que requiera certificación
  → ACCESO al storage en la nube de YOLA
  → Mensual (la certificación se renueva con la suscripción)

☁️ STORAGE (solo con YOLA FELIZ, pago por peso):
  → 10GB incluidos en los $5
  → +$1 por cada 50GB extra (precio justo: costo real Cloudflare R2
    es $0.015/GB-mes → margen 3x = $0.05/GB → $1/50GB redondo)

⚠️ OTRAS LEYES:
  → El usuario paga SU PROPIO proveedor de LLM — YOLA NUNCA cobra por
    consumo/iteraciones
  → La data vive LOCAL siempre — la nube es opcional y se cobra por peso
  → NADA se da público/open source — TODO se vende (los cursos de cómo
    se hizo también)
  → SUNAT es un PRODUCTO APARTE (facturación local, precio propio)
  → Supabase es SOLO para el .com (uso interno) — nunca en productos
  → La empresa: hoy "Jorge Sayri Rosas Asalde" (RUC 10727091241) →
    mañana NO-OPEN-YOLA (el nombre se aparta en todos lados)
```

---

## 📋 EL TRABAJO EN ORDEN

### FASE 1 — Re-branding global
En TODOS los archivos de `D:\Workspace Miaw\yola-web\`:
- La marca visible pasa a **NO-OPEN-YOLA** (el dominio yolabysayri.com se mantiene)
- Footer: `© NO-OPEN-YOLA · Jorge Sayri Rosas Asalde`
- Títulos de pestaña, meta tags, logo/favicon (mantener el estilo violeta existente)
- Ajustar textos que mencionen el modelo viejo (open source, comunidad, etc.)

### FASE 2 — index.html: la landing definitiva
Mantener: hero con el OS en vivo (iframe yola-os/), el estilo visual actual.

AGREGAR la sección **PRODUCTOS** (la vitrina, 3 tarjetas):
```
1. 🥀 YOLA OS — "Tu sistema operativo personal"
   Gratis con publicidad · $5/mes sin ads y certificada
2. 🧾 YOLA SUNAT — "Facturación electrónica local para el Perú"
   Producto aparte (precio propio — enlace a sección/landing SUNAT)
3. 🎓 Próximamente: Cursos — "Cómo se construyó todo"
   (el conocimiento también se vende)
```

AGREGAR la sección **PRECIOS** (la mesa, con los nombres LITERALES — el humor
es la marca de Sayri, no suavizar):
```
🥀 YOLA POBRE — $0
  · Con publicidad
  · 100% local — tu data en TU máquina
  · Sin certificación · sin recuperación · sin storage

😊 YOLA FELIZ — $5/mes
  · SIN publicidad
  · ✓ CERTIFICADA (tu YOLA es legítimamente tuya)
  · Recuperación de contraseña
  · 10GB storage incluidos + $1 por 50GB extra

La data SIEMPRE vive en tu máquina. La nube es opcional.
El usuario paga su propio proveedor de IA — YOLA nunca cobra por uso.
```

Actualizar: Historia, Visión, Demo, Instalar (textos coherentes con el nuevo
modelo — quitar promesas de open source si las hay; el código NO se libera).

### FASE 3 — auth.html (el gate)
- "Conecta tu YOLA" → login (el Supabase existente se mantiene — es el gate)
- Tras login: mostrar estado POBRE o FELIZ

### FASE 4 — panel.html (el centro de administración)
Rehacer la sección de planes con el modelo nuevo:
- 🥀 YOLA POBRE: gratis, con ads, sin certificación
- 😊 YOLA FELIZ $5/mes: botón de upgrade
- **Badge de CERTIFICACIÓN profesional** (lo más profesional posible):
  ```
  ┌────────────────────────────────┐
  │ ✓ YOLA CERTIFICADA            │
  │ Verificada por NO-OPEN-YOLA   │
  │ Vence: [fecha +1 mes]         │
  │ [Gestionar]                   │
  └────────────────────────────────┘
  ```
- **Sección STORAGE**: "10GB incluidos · +$1 por 50GB" con indicador de uso
- Mantener: vinculación de cuerpos, historial

### FASE 5 — Verificación
- Commit + push → GitHub Pages → yolabysayri.com refleja TODO
- Verificar con Invoke-WebRequest (Pages cachea — confirmar con cache-bust)
- Probar el flujo: landing → precios → login → panel → upgrade FELIZ visible

---

## 📦 ENTREGABLES
1. Web completa con la marca NO-OPEN-YOLA (nombre literal en footer/logo)
2. Sección Productos (OS + SUNAT + Cursos próximamente)
3. Sección Precios con YOLA POBRE / YOLA FELIZ + storage
4. Panel con badge de certificación profesional + sección storage
5. Verificado en yolabysayri.com en vivo

## ⚠️ REGLAS
- NO tocar: el OS (si-yola), el daemon, stockhunat, SUNAT, el C# — SOLO la web
- Los nombres YOLA POBRE / YOLA FELIZ van LITERALES (humor de Sayri = marca)
- El login sigue siendo Supabase (el .com es uso interno de la empresa)
- No inventar precios — usar EXACTAMENTE: $5/mes FELIZ · 10GB incluidos ·
  $1 por 50GB extra · $0 POBRE
- Si algo no cuadra con el modelo: NO improvisar — documentar y continuar

## 🏆 ÉXITO FINAL
**Un visitante entra a yolabysayri.com, ve el OS corriendo en vivo, ve los
2 planes con sus nombres, entiende que su data es local, crea su cuenta y
puede upgradear a YOLA FELIZ certificada — todo con la marca NO-OPEN-YOLA.**
