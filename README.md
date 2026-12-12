# SOMSTYLE — Tienda virtual premium (paquete inicial)

## Qué contiene
- `index.html`: tienda pública responsive.
- `styles.css`: diseño adaptable a celular, tableta y escritorio.
- `app.js`: buscador, filtros, carrito persistente en el navegador y pedido por WhatsApp.
- `catalogo.json`: categorías, productos, descripciones y precios en pesos colombianos.
- `assets/`: imagen generada de referencia incluida localmente.
- `admin-demo.html`: acceso directo al panel administrativo integrado en `index.html`.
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


## Panel privado de la dueña (demostración funcional)
- En la tienda, pulsa **Dueña / Inventario** en el menú.
- Acceso inicial de demostración: usuario `Sara Valeria Avendaño Pinzón`, contraseña `Somstyle2026!`. Cambia estas credenciales en `app.js` antes de compartir una demo.
- **Inventario:** agrega telas por color, papeles, cintas, accesorios y otros materiales; ajusta existencias y elimina materiales que no estén en recetas.
- **Recetas:** configura cuántos metros, pliegos o accesorios consume cada modelo de ramo.
- **Ventas y pedidos:** registra cliente, teléfono, producto, costo, anticipo, fecha de entrega y notas. Al guardar, valida existencias y descuenta una sola vez los materiales definidos en la receta.
- Si falta un material, la venta no se registra; el producto aparece como **AGOTADO** en el catálogo local.
- Los datos se guardan en el almacenamiento local del navegador de ese dispositivo.

### MUY IMPORTANTE: antes de usar con clientes reales
Este panel es una demostración local para probar el flujo, NO un sistema seguro de producción. La contraseña de demostración está en el JavaScript y el inventario de `localStorage` solo existe en ese navegador: no se sincroniza entre teléfonos ni con los visitantes del sitio. Para que la dueña tenga inicio de sesión privado real, que los clientes vean el stock actualizado desde cualquier dispositivo y que los datos estén protegidos, se necesita conectar un backend con base de datos y autenticación (por ejemplo, Supabase) y configurar permisos/roles. No introduzcas datos sensibles reales ni uses este acceso de demostración como protección de una tienda pública.
