# SOMSTYLE — Tienda virtual premium (paquete inicial)

## Qué contiene
- `index.html`: tienda pública responsive.
- `styles.css`: diseño adaptable a celular, tableta y escritorio.
- `app.js`: buscador, filtros, carrito persistente en el navegador y pedido por WhatsApp.
- `catalogo.json`: categorías, productos, descripciones y precios en pesos colombianos.
- `assets/`: imagen generada de referencia incluida localmente.
- `admin-demo.html`: maqueta de panel administrativo.
- `database.sql`: esquema inicial de 14 tablas MySQL y datos semilla.

## Ver la página
La forma recomendada es publicar el repositorio con GitHub Pages. También puedes abrir `index.html`, aunque algunos navegadores no cargan `catalogo.json` al abrir el archivo directamente (`file://`).

## Publicar en GitHub Pages desde el celular
1. Abre tu repositorio `https://github.com/lopezj47723-ops/somstyle`.
2. En la pestaña **Code**, sube todos los archivos y la carpeta `assets` a la rama `main` (puedes subir el ZIP y extraerlo en tu dispositivo antes).
3. Entra a **Settings** del repositorio.
4. Busca **Pages**.
5. En **Build and deployment**, elige **Deploy from a branch**.
6. Selecciona la rama **main** y la carpeta **/(root)**; pulsa **Save**.
7. Espera a que GitHub Pages publique el sitio. La dirección suele ser `https://lopezj47723-ops.github.io/somstyle/`.

## Antes de abrir al público
- Los precios y nombres son ejemplos; reemplázalos por los datos reales.
- En `app.js`, reemplaza `const phone=''` por el número de WhatsApp internacional de SOMSTYLE, solo dígitos y código de país (por ejemplo, 57 seguido del número colombiano).
- Las imágenes externas de catálogo son referencias remotas y necesitan internet. La imagen del ramo rosa incluida en `assets` es local.
- Revisa derechos de uso de las imágenes remotas antes de explotación comercial.
- El formulario de novedades es demostrativo; no almacena correos.
- El carrito guarda temporalmente en el navegador y convierte el pedido en un mensaje de WhatsApp. No procesa pagos.

## Alcance y seguridad
Este ZIP es una base visual funcional para catálogo y solicitud de pedidos, no un sistema comercial de producción. El panel admin es una demostración sin autenticación. `database.sql` es un punto de partida: aún hace falta desarrollar un backend seguro, validaciones, roles, sesiones, integración de pagos, inventario real, notificaciones, protección de datos y despliegue con HTTPS. No guardes claves ni contraseñas en archivos públicos.


## Fotografías y archivos
Esta versión incluye seis fotografías florales nuevas, guardadas localmente en `assets/` para que el catálogo no dependa de enlaces de imágenes externos. El ZIP contiene exactamente 31 archivos al extraerse. Consulta `INSTRUCCIONES.txt` para publicarlo en GitHub Pages.


## Fotografías y archivos
Esta versión incluye seis fotografías florales nuevas, guardadas localmente en `assets/` para que el catálogo no dependa de enlaces de imágenes externos. El ZIP contiene exactamente 31 archivos al extraerse. Consulta `INSTRUCCIONES.txt` para publicarlo en GitHub Pages.
