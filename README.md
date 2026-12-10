# Bela · belleza cerca tuyo (MVP)

App web para emprendimientos de belleza de CABA y Avellaneda: las clientas encuentran quién les hace uñas, pelo, pestañas o cejas cerca, reservan con seña y juntan Lumis. Las emprendedoras manejan agenda, señas, clientas y contenido en un solo lugar.

## Qué funciona de verdad

- **Los datos quedan guardados.** Todo se guarda en el navegador (localStorage). Si cerrás y volvés a entrar, sigue todo: negocio, servicios, turnos, fotos, Lumis y chat con Bela. También podés descargar una copia de seguridad y restaurarla (Cuenta › Privacidad y datos).
- **Mapa real con locales reales.** Los **pines blancos son locales de belleza que existen de verdad**: estéticas, centros de estética, spas, masajes, peluquerías, barberías, uñas, pestañas, cosmetología, depilación y bronceado. Los pines de color son emprendimientos que se sumaron a Bela.
  - **Sin configurar nada** salen de OpenStreetMap (gratis, en vivo).
  - **Con una API key de Google Maps** el mapa pasa a ser de Google y muestra **los locales que figuran en Google Maps**, con su puntaje y link a la ficha. Ver más abajo cómo activarlo.
- **Reclamar tu local.** Si tu negocio ya aparece en OpenStreetMap, al darte de alta lo reclamás y arrancás con nombre y ubicación cargados.
- **Direcciones reales.** El buscador de direcciones usa Nominatim (OpenStreetMap).
- **Reservas reales.** Los horarios libres se calculan con los días y horas del negocio, la duración del servicio, los turnos ya tomados y los horarios bloqueados. Un horario tomado ya no se puede volver a reservar.
- **Seña.** La clienta ve el monto, copia el alias o abre el link de pago de Mercado Pago del negocio y avisa que pagó. La emprendedora confirma desde su agenda.
- **WhatsApp, calendario y compartir.** Botones que abren WhatsApp con el mensaje armado, descargan el turno para el calendario (.ics) y comparten el perfil.
- **Bela, la asistente.** Responde con los datos reales de la app: quién tiene lugar hoy, lo más barato, cuándo te toca el retoque, señas pendientes, huecos libres, clientas para volver, números de la semana y textos para publicaciones.
- **Para emprendedoras:** agenda semanal, turnos manuales, bloquear horarios, ofertas de último momento, clientas (con alergias y visitas), números (ingresos, señas, servicio más pedido, mejor horario), fotos de trabajos y textos para Instagram.
- **Para clientas:** explorar por servicio y precio, Inspiración del día (deslizar looks reales de los negocios), perfil de belleza (tono, alergias), Lumis con canje de cupones, reseñas.
- **Mensajes dentro de la app.** Chat entre clienta y emprendimiento. Al reservar llega la *solicitud de seña* en el chat; la emprendedora puede pedir la seña, ofrecer sus horarios libres con un toque y responder rápido.
- **Reserva de 10 minutos.** El horario queda guardado 10 minutos mientras la clienta paga la seña (con cuenta regresiva). Si no avisa el pago, se libera solo.
- **Comunidad (clientas):** preguntas y respuestas con recomendación de emprendimientos, reseñas con foto, "mis recomendadas" para compartir y clientas destacadas de la semana.
- **Comunidad (emprendedoras):** top de la semana (reservas y reseñas reales), tips entre colegas y recomendaciones que aparecen en el perfil de la colega.
- **Cámara con Bela.** Usa la cámara del celular y analiza en vivo la luz y el fondo ("Poca luz: acercate a la ventana", "Fondo desordenado"). Modo *antes y después* que arma la imagen con el nombre y los colores del negocio.
- **Contenido y marca.** Borradores que arma Bela con tus fotos, calendario semanal con meta de publicaciones, editor con *más luz, recorte 4:5, filtro cálido y fondo limpio* (con comparador antes/después) y publicar compartiendo a Instagram.
- **Mi marca.** Paleta, tipografía (Suave, Elegante, Moderna) y portadas de destacados para Instagram que se descargan.
- **Mejorar perfil con Bela.** Puntaje del perfil calculado de verdad: analiza la luz y resolución de tus fotos, si los colores combinan, qué info falta, y sugiere una paleta. "Aplicar mejoras" retoca todas las fotos.
- **Buscar por diseño y precio.** Categoría, técnica, diseño y $ / $$ / $$$, con el rango de precios real de la zona y quién es especialista.
- **Última hora.** Ofertas que pone cada emprendimiento; se muestran a clientas cercanas (3 km) y a las que lo siguen.
- **Inspiración con tableros y tendencias.** Los looks guardados van a tableros (Uñas, Pelo, Fiesta y los que crees). Tendencias calculadas con lo más reservado y guardado de la semana.
- **Mi perfil de belleza:** tono, alergias, servicios habituales, cumple y *mi rutina de hoy* (checklist diaria según lo que te hacés y tus próximos turnos).
- **Lumis con premios de cada emprendimiento.** Cada negocio define sus premios (descuento o servicio gratis); el cupón se aplica solo al reservar ahí.
- **Clientas:** filtros Para volver y Cumples, con mensaje de saludo listo para WhatsApp.
- **Reclamar perfil con verificación:** al reclamar un local del mapa se confirma el teléfono que figura en el local; el perfil muestra el sello "Verificado".
- **Sobre Bela:** zona piloto CABA y Avellaneda y las 3 fases del proyecto.
- **Se instala en el celular** (PWA) y abre aunque no haya conexión.

## Cómo probarla en 2 minutos

1. Entrá, poné tu nombre y elegí **Tengo un emprendimiento**. Completá los 4 pasos (nombre, ubicación, servicios, horarios y seña).
2. En **Más › Mi negocio** subí fotos de tus trabajos y agregá etiquetas de diseño a tus servicios (ej: nude, francesa).
3. Andá a **Más › Cuenta › Pasar a modo clienta**. Buscá tu negocio en el mapa, Explorar o Buscar por diseño. Escribile por Mensajes y reservá un turno.
4. Pagá la seña (o tocá "Ya pagué la seña") antes de que termine la cuenta regresiva.
5. Volvé a **modo emprendedora**: el turno aparece en Hoy, en la Agenda y el mensaje en Mensajes.
5. Cerrá la pestaña y volvé a abrir: todo sigue ahí.

## Publicar en GitHub Pages

1. En GitHub, creá un repositorio (o usá el que ya tenés) y subí estos archivos a la raíz:
   `index.html`, `sw.js`, `manifest.webmanifest`, `icon.svg`, `README.md`, `supabase.sql`
   (Add file › Upload files › arrastrar › Commit changes).
2. Entrá a **Settings › Pages**.
3. En **Source** elegí **Deploy from a branch**, branch **main** y carpeta **/ (root)**. Guardá.
4. Esperá 1 o 2 minutos. El link queda así:
   `https://TU-USUARIO.github.io/NOMBRE-DEL-REPO/`

La ubicación y la instalación en el celular necesitan https, y GitHub Pages ya lo da.

## Sumar los locales de Google Maps (opcional)

Google solo deja usar sus locales con una clave propia y mostrándolos sobre un mapa de Google, y no permite guardarlos (la app los pide cada vez que abrís el mapa).

1. Entrá a https://console.cloud.google.com/google/maps-apis/start con tu cuenta de Google y creá un proyecto. Te pide cargar una tarjeta para la facturación; Google da un cupo de uso gratis por mes, y para un MVP alcanza de sobra.
2. En **APIs y servicios › Biblioteca**, activá **Maps JavaScript API** y **Places API (New)**.
3. En **Credenciales › Crear credenciales › Clave de API**. Después editala:
   - Restricción de aplicaciones: **Sitios web**, y agregá `https://TU-USUARIO.github.io/*`
   - Restricción de API: Maps JavaScript API y Places API (New).
4. Cargala de una de estas dos formas:
   - **Para todos los que entren a tu link:** abrí `index.html`, buscá `const GOOGLE_MAPS_KEY='';` (está cerca del principio del script) y pegala entre las comillas. Subí el archivo a GitHub de nuevo.
   - **Solo en tu navegador, para probar:** en la app, Cuenta › Locales de Google Maps › pegala › Guardar.

Como la clave queda restringida a tu dominio, aunque se vea en el código nadie la puede usar desde otro sitio. Si la clave falla, la app vuelve sola a OpenStreetMap.



## Base de datos compartida (Supabase)

Con Supabase, lo que carga una persona lo ven las demás: los negocios aparecen en el mapa de todas, las reservas llegan a la agenda de la emprendedora y los mensajes y la Comunidad funcionan entre personas. Sin Supabase, la app funciona igual pero cada dispositivo guarda solo lo suyo.

**Qué se guarda dónde**
- En la nube: perfil (nombre, WhatsApp, aceptación de privacidad), negocios, fotos, reservas, ofertas, mensajes y Comunidad.
- Solo en el celular: tono de piel, rutina, looks, tableros y Lumis. Las alergias también, salvo que la clienta active "Avisar mis alergias" en una reserva (ahí las ve solo ese negocio).

**Pasos (10 minutos, gratis)**
1. Entrá a https://supabase.com, creá una cuenta y tocá **New project**. Elegí un nombre (ej: bela), una contraseña para la base y la región **South America (São Paulo)**. Esperá a que termine de crearse.
2. Andá a **SQL Editor › New query**, pegá todo el archivo `supabase.sql` y tocá **Run**. Tiene que decir "Success".
3. Andá a **Authentication › Sign In / Providers** y activá **Allow anonymous sign-ins** (cada persona entra sin contraseña, con una cuenta anónima por dispositivo). Guardá.
4. Andá a **Project Settings › API Keys** (o **Data API**) y copiá:
   - la **Project URL** (`https://xxxx.supabase.co`)
   - la clave pública: **anon public** o **Publishable key**. Nunca uses la `service_role` / `secret`.
5. Abrí `index.html`, buscá cerca del principio:
   ```
   const SUPABASE_URL='';
   const SUPABASE_ANON_KEY='';
   const PRIVACY_CONTACT='';
   ```
   Pegá la URL y la clave entre las comillas, y en `PRIVACY_CONTACT` tu mail de contacto. Guardá y subí `index.html` a GitHub.
6. Abrí tu link. En **Cuenta › Base de datos compartida** tiene que decir **Conectada**.

La clave pública puede estar en el código: lo que protege los datos son las reglas de seguridad que crea `supabase.sql` (cada persona solo puede editar lo suyo, las reservas y mensajes solo los ven la clienta y el negocio, y no se puede reservar dos veces el mismo horario).

**Cómo ver los datos**
En Supabase › **Table Editor** tenés estas vistas armadas para vos:
- `v_registros`: quién se registró, su WhatsApp, modo y cuándo aceptó el aviso de privacidad.
- `v_emprendimientos`: negocios, rubro, dirección, WhatsApp, cantidad de servicios y fotos.
- `v_reservas`: cada reserva con negocio, clienta, servicio, horario, estado, precio y seña.
Las tablas completas (`businesses`, `bookings`, `messages`, `community`…) también están ahí. Las fotos, en **Storage › fotos**.

**Privacidad (Ley 25.326)**
- Al registrarse, la persona tiene que tildar que acepta el aviso de privacidad (se guarda la fecha).
- Desde **Cuenta › Privacidad y datos** cada persona ve qué se guarda y puede **borrar todos sus datos**, también de la nube.
- Si la app pasa a uso real, consultá con alguien que conozca la ley e inscribí la base ante la AAIP.

## Si la ubicación no funciona

- Abrí la app **desde el link de GitHub Pages** (`https://…github.io/…`). Desde la vista previa o desde el archivo descargado el navegador no deja usar la ubicación.
- Si alguna vez tocaste "Bloquear", habilitala: en Android, el candado o ⋮ junto a la dirección › Permisos › Ubicación › Permitir. En iPhone, Ajustes › Privacidad › Localización › Safari/Chrome › "Al usar la app".
- Sin ubicación también funciona: elegí tu barrio (🏘️ en el mapa) o marcá tu local tocando el mapa y arrastrando el pin.

## Límites de este MVP (siguientes pasos)

- Sin Supabase configurado, los datos viven en cada dispositivo (ver la sección de Supabase para compartirlos).
- La verificación de perfil compara el teléfono publicado del local; la verificación por código (SMS o llamada) necesita un servidor.
- La seña se paga con el link o alias de Mercado Pago de cada negocio y se confirma a mano. El cobro automático necesita la integración oficial de Mercado Pago con un servidor.
- Bela funciona con reglas sobre los datos de la app, no con un modelo de IA.

## Tecnología

HTML, CSS y JavaScript sin frameworks, en un solo archivo. Leaflet para el mapa, mapas de CARTO, datos de © colaboradores de OpenStreetMap.
