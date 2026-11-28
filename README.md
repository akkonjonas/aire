# Aire · Dejar de fumar

App web instalable (PWA) que te acompaña a dejar de fumar:

- Contador en vivo de tiempo sin fumar y próximo logro de salud (según la OMS)
- Cigarrillos evitados, plata ahorrada y meta de ahorro
- Botón **"Tengo ganas de fumar"** con respiración guiada, temporizador de 5 minutos, ideas para distraerte y tus motivos
- Registro de ganas con disparadores, y registro de deslices
- Progreso guardado en la nube (Supabase), con copia en el dispositivo para usarla sin conexión
- Intro animada de 7 segundos cada vez que se abre
- Instalable en Android, iPhone y PC, con acceso directo a "Tengo ganas"

© Desarrollado por Jonás Silva

---

## 1. Base de datos en la nube (Supabase, gratis)

1. Creá una cuenta en <https://supabase.com> y un proyecto nuevo (región: São Paulo es la más cercana a Argentina).
2. Entrá a **SQL Editor → New query**, pegá el contenido de `supabase/schema.sql` y tocá **Run**. Eso crea la tabla `aire_progreso` con reglas para que cada persona solo vea sus propios datos.
3. Entrá a **Project Settings → API** y copiá:
   - **Project URL**
   - La clave **anon public**
4. Pegá esos dos valores en `config.js`.
   La clave *anon* puede ser pública: la seguridad la dan las reglas del paso 2. **Nunca** uses la clave `service_role`.
5. En **Authentication → URL Configuration**, poné en **Site URL** la dirección donde publiques la app (ver paso 2 más abajo), por ejemplo `https://TU-USUARIO.github.io/aire/`.
6. Opcional: en **Authentication → Providers → Email** podés desactivar "Confirm email" si no querés confirmar la cuenta por email.

Si dejás `config.js` vacío, la app funciona igual pero guarda solo en el dispositivo.

## 2. Subirla a GitHub y publicarla

**Desde la web (sin instalar nada):**

1. En GitHub creá un repositorio nuevo llamado `aire` (público).
2. Tocá **Add file → Upload files**, arrastrá **todo el contenido** de esta carpeta (incluida la carpeta `icons` y `supabase`) y confirmá con **Commit changes**.
3. Entrá a **Settings → Pages**, elegí **Deploy from a branch**, rama `main`, carpeta `/ (root)`, y guardá.
4. En uno o dos minutos la app queda en `https://TU-USUARIO.github.io/aire/`.

**Desde la terminal:**

```bash
cd aire-app
git remote add origin https://github.com/TU-USUARIO/aire.git
git push -u origin main
```

(El proyecto ya viene con el repositorio inicializado y un primer commit.)

## 3. Instalarla

- **Android (Chrome):** abrí el link y tocá **Instalar app** arriba, o menú ⋮ → *Instalar aplicación*.
- **iPhone (Safari):** botón Compartir → *Agregar a pantalla de inicio*.
- **PC (Chrome o Edge):** ícono de instalar en la barra de direcciones.

Manteniendo apretado el ícono instalado (Android) aparece el atajo **"Tengo ganas"**, que abre directo la pantalla de ayuda después de la intro.

## Actualizar la app

Cuando cambies cualquier archivo, subí el número de `CACHE` en `sw.js` (por ejemplo `aire-v2`) para que los teléfonos que ya la tienen instalada descarguen la versión nueva.

## Ayuda profesional

Línea gratuita del Ministerio de Salud de la Nación para dejar de fumar: **0800-999-3040**, opción 1.

## Archivos

| Archivo | Qué es |
|---|---|
| `index.html` | La app completa (pantallas, intro, lógica) |
| `config.js` | Datos de conexión a Supabase |
| `manifest.webmanifest` | Nombre, colores e íconos para instalarla |
| `sw.js` | Service worker: instalación y uso sin conexión |
| `icons/` | Íconos de la app |
| `supabase/schema.sql` | Tabla y reglas de seguridad de la base de datos |
