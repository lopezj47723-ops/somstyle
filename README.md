# SOMSTYLE

Sitio web de una empresa que vende flores eternas de tela hechas a mano.

- Página pública: `index.html`, `styles.css`, `app.js` (el catálogo se carga desde `productos.php`).
- Base de datos MySQL: `somstyle_infinityfree.sql` (15 tablas).
- Panel privado con inicio de sesión seguro: `login.php`, `admin.php`, `logout.php`.

## Instalación
1. Importa `somstyle_infinityfree.sql` en phpMyAdmin, dentro de tu base de datos.
2. Copia `config.example.php` como `config.php` y completa los datos de tu base de datos. `config.php` NO se sube a GitHub.
3. Sube los archivos a `htdocs` y abre `crear_admin.php` una sola vez para crear la cuenta de administración. Luego bórralo.

## Autoría
Proyecto formativo SENA (ficha 3186686) de Sara Valeria Avendaño Pinzón. El diseño de la página pública fue elaborado con ayuda de un colaborador.
