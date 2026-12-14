<?php
// Devuelve el catálogo en JSON para la página principal.
// Usa las tablas de la base de datos de SOMSTYLE: producto, producto_tamano, receta_insumo e insumo.
header('Content-Type: application/json; charset=UTF-8');
require_once __DIR__ . '/db.php';

// Categorías mostradas en el sitio (la base de datos no tiene tabla de categorías;
// se asignan según el nombre o la descripción del producto).
$CATEGORIAS = [
    'Rosas'               => ['🌹', 'assets/hero-rosas.jpg',     'Clásicas, románticas e inolvidables', ['rosa']],
    'Ramos mixtos'        => ['💐', 'assets/caja-romantica.jpg', 'Mezclas llenas de color',             ['mix']],
    'Girasoles'           => ['🌻', 'assets/ramo-girasoles.jpg', 'Luz para cualquier día',              ['girasol']],
    'Tulipanes'           => ['🌷', 'assets/rosa-satinada.jpg',  'Elegancia y delicadeza',              ['tulipan']],
    'Flores en caja'      => ['🎁', 'assets/caja-lavanda.jpg',   'Regalos listos para sorprender',      ['caja']],
    'Arreglos especiales' => ['✨', 'assets/ramo-pastel.jpg',    'Para momentos importantes',           ['arreglo']],
    'Detalles especiales' => ['🎀', 'assets/rosa-satinada.jpg',  'Pequeños gestos con encanto',         ['mini', 'detalle']],
];

function categoria_de(string $nombre, string $desc, array $cats): string {
    $n = mb_strtolower($nombre, 'UTF-8');
    $d = mb_strtolower($desc, 'UTF-8');
    foreach ([$n, $d] as $texto) {
        foreach ($cats as $cat => $info) {
            foreach ($info[3] as $palabra) {
                if (str_contains($texto, $palabra)) return $cat;
            }
        }
    }
    return 'Ramos mixtos';
}

try {
    // Precio "desde" = el de menor valor entre los tamaños.
    // Disponible = existe al menos un tamaño cuyos insumos alcanzan en inventario.
    $sql = "SELECT p.id_producto, p.nombre, p.descripcion, p.imagen_url,
                   MIN(pt.precio_base) AS precio_desde,
                   MAX(CASE WHEN NOT EXISTS (
                         SELECT 1 FROM receta_insumo r
                         JOIN insumo i ON i.id_insumo = r.id_insumo
                         WHERE r.id_producto_tamano = pt.id_producto_tamano
                           AND i.stock_actual < r.cantidad_requerida
                       ) THEN 1 ELSE 0 END) AS disponible
            FROM producto p
            JOIN producto_tamano pt ON pt.id_producto = p.id_producto
            WHERE p.estado = 'Activo'
            GROUP BY p.id_producto, p.nombre, p.descripcion, p.imagen_url
            ORDER BY p.id_producto";
    $filas = db()->query($sql)->fetchAll();

    $productos = [];
    $usadas = [];
    foreach ($filas as $f) {
        $cat = categoria_de($f['nombre'], (string)$f['descripcion'], $CATEGORIAS);
        $usadas[$cat] = true;
        $productos[] = [
            'id'          => (string)$f['id_producto'],
            'name'        => $f['nombre'],
            'category'    => $cat,
            'description' => (string)$f['descripcion'],
            'price'       => (int)round((float)$f['precio_desde']),
            'image'       => $f['imagen_url'] ?: 'assets/hero-rosas.jpg',
            'tag'         => '',
            'available'   => (bool)$f['disponible'],
        ];
    }

    $categorias = [];
    foreach ($CATEGORIAS as $nombre => $info) {
        if (isset($usadas[$nombre])) {
            $categorias[] = ['name' => $nombre, 'emoji' => $info[0], 'image' => $info[1], 'desc' => $info[2]];
        }
    }

    echo json_encode(['currency' => 'COP', 'products' => $productos, 'categories' => $categorias], JSON_UNESCAPED_UNICODE);
} catch (Throwable $e) {
    http_response_code(500);
    // No se muestra el detalle del error al público (podría revelar datos de la base de datos).
    error_log('productos.php: ' . $e->getMessage());
    echo json_encode(['error' => 'No se pudo consultar el catálogo.'], JSON_UNESCAPED_UNICODE);
}
