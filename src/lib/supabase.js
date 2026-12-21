// Cliente Supabase único de la web oficial (.org).
// La publishable key es pública por diseño; nunca usar service_role acá.
import { createClient } from '@supabase/supabase-js'

export const SUPABASE_URL = 'https://bnrhkinzjxedjkmljddr.supabase.co'
const PUBLIC_KEY = 'sb_publishable_VAyqucD0ruUjVShwzsMveg_VX4dOPKn'
export const SUPABASE_KEY = import.meta.env.PUBLIC_SUPABASE_KEY || PUBLIC_KEY

let client = null

export function supabase() {
  if (!client) {
    client = createClient(SUPABASE_URL, SUPABASE_KEY, {
      auth: {
        persistSession: true,
        autoRefreshToken: true,
        detectSessionInUrl: true,
      },
    })
  }
  return client
}
