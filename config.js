// Configuración de la nube (Supabase).
// 1. Creá un proyecto gratis en https://supabase.com
// 2. En Project Settings → API copiá "Project URL" y la clave "anon public".
// 3. Pegalas acá abajo. La clave anon es pública por diseño: la seguridad
//    la dan las reglas (RLS) de supabase/schema.sql. NUNCA pegues acá la
//    clave "service_role".
// Si dejás esto vacío, la app funciona igual pero guarda solo en el dispositivo.
window.AIRE_CONFIG = {
  SUPABASE_URL: "https://prnrrnythbhbqdwdbaim.supabase.co/rest/v1/",
  SUPABASE_ANON_KEY: "sb_publishable_Q9InQTf_8X8h-cVC_Z3Ykw_Z6mTWy4m"
};
