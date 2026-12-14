<?php
require_once __DIR__ . '/auth.php';

if (usuario_actual()) { header('Location: admin.php'); exit; }

$error = '';
$maxIntentos = 5;      // intentos fallidos permitidos
$bloqueoSeg  = 300;    // 5 minutos de espera

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    $bloqueadoHasta = $_SESSION['bloqueo_hasta'] ?? 0;

    if (!csrf_valido($_POST['csrf'] ?? null)) {
        $error = 'La sesión expiró. Recarga la página e inténtalo de nuevo.';
    } elseif ($bloqueadoHasta > time()) {
        $error = 'Demasiados intentos. Espera unos minutos para volver a intentarlo.';
    } else {
        $correo = trim($_POST['correo'] ?? '');
        $clave  = (string)($_POST['clave'] ?? '');

        $st = db()->prepare("SELECT id_usuario, nombre, correo, password_hash
                             FROM usuario WHERE correo = ? AND estado = 'Activo' LIMIT 1");
        $st->execute([$correo]);
        $u = $st->fetch();

        // Si el usuario no existe se compara contra un hash falso para no dar pistas por el tiempo de respuesta.
        $hash = $u['password_hash'] ?? '$2y$10$usesomesillystringforsaleOYk0x6Z8v3Zr9yq7q4t2m8bXn1Qe0a';
        $valido = password_verify($clave, $hash) && $u;

        if ($valido) {
            session_regenerate_id(true);
            $_SESSION['usuario'] = ['id' => (int)$u['id_usuario'], 'nombre' => $u['nombre'], 'correo' => $u['correo']];
            unset($_SESSION['intentos'], $_SESSION['bloqueo_hasta']);
            header('Location: admin.php');
            exit;
        }

        usleep(400000); // pequeña pausa para frenar ataques de fuerza bruta
        $_SESSION['intentos'] = ($_SESSION['intentos'] ?? 0) + 1;
        if ($_SESSION['intentos'] >= $maxIntentos) {
            $_SESSION['bloqueo_hasta'] = time() + $bloqueoSeg;
            $_SESSION['intentos'] = 0;
        }
        $error = 'Correo o contraseña incorrectos.';
    }
}
?>
<!doctype html>
<html lang="es"><head><meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>SOMSTYLE | Ingreso administrativo</title>
<link rel="stylesheet" href="estilos.css"></head>
<body>
<div class="caja">
  <h1>SOMSTYLE</h1>
  <p class="sub">Ingreso administrativo</p>
  <?php if ($error): ?><div class="error"><?= h($error) ?></div><?php endif; ?>
  <form method="post" autocomplete="off">
    <input type="hidden" name="csrf" value="<?= h(csrf_token()) ?>">
    <label for="correo">Correo</label>
    <input id="correo" name="correo" type="email" required>
    <label for="clave">Contraseña</label>
    <input id="clave" name="clave" type="password" required>
    <button type="submit">Entrar</button>
  </form>
</div>
</body></html>
