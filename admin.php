<?php
require_once __DIR__ . '/auth.php';
requerir_login();   // <- esta línea protege la página: sin sesión, redirige al login

$productos  = (int) db()->query("SELECT COUNT(*) FROM producto WHERE estado = 'Activo'")->fetchColumn();
$stockBajo  = (int) db()->query("SELECT COUNT(*) FROM insumo WHERE stock_actual <= stock_minimo")->fetchColumn();
$pendientes = (int) db()->query("SELECT COUNT(*) FROM pedido WHERE estado_pedido IN ('Registrado','Pendiente de pago')")->fetchColumn();
$u = usuario_actual();
?>
<!doctype html>
<html lang="es"><head><meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>SOMSTYLE | Panel administrativo</title>
<link rel="stylesheet" href="estilos.css"></head>
<body>
<div class="panel">
  <div class="barra">
    <h1 style="color:#b04a68;margin:0">Panel SOMSTYLE</h1>
    <form method="post" action="logout.php">
      <input type="hidden" name="csrf" value="<?= h(csrf_token()) ?>">
      <span style="margin-right:12px">Hola, <?= h($u['nombre']) ?></span>
      <button type="submit">Cerrar sesión</button>
    </form>
  </div>
  <div class="tarjetas">
    <div class="tarjeta"><b><?= $productos ?></b>Productos activos en el catálogo</div>
    <div class="tarjeta"><b><?= $stockBajo ?></b>Insumos con stock bajo o en el mínimo</div>
    <div class="tarjeta"><b><?= $pendientes ?></b>Pedidos pendientes</div>
  </div>
  <p>Conexión con la base de datos: <strong>correcta</strong>. Desde aquí se irán agregando las secciones de productos, clientes, pedidos, inventario, pagos, ventas y reportes.</p>
</div>
</body></html>
