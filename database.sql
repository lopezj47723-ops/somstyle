-- SOMSTYLE: esquema inicial MySQL (14 tablas). Validar y adaptar antes de producción.
CREATE DATABASE IF NOT EXISTS somstyle CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE somstyle;
CREATE TABLE roles(id BIGINT AUTO_INCREMENT PRIMARY KEY,nombre VARCHAR(40) UNIQUE NOT NULL);
CREATE TABLE usuarios(id BIGINT AUTO_INCREMENT PRIMARY KEY,nombre VARCHAR(120) NOT NULL,email VARCHAR(190) UNIQUE NOT NULL,password_hash VARCHAR(255) NOT NULL,rol_id BIGINT,activo BOOLEAN DEFAULT TRUE,FOREIGN KEY(rol_id) REFERENCES roles(id));
CREATE TABLE clientes(id BIGINT AUTO_INCREMENT PRIMARY KEY,nombre VARCHAR(120) NOT NULL,telefono VARCHAR(30),email VARCHAR(190),direccion TEXT,ciudad VARCHAR(100),departamento VARCHAR(100));
CREATE TABLE categorias(id BIGINT AUTO_INCREMENT PRIMARY KEY,nombre VARCHAR(80) UNIQUE NOT NULL,descripcion TEXT,imagen_url TEXT);
CREATE TABLE tamanos(id BIGINT AUTO_INCREMENT PRIMARY KEY,nombre VARCHAR(60) NOT NULL,multiplicador DECIMAL(8,2) NOT NULL DEFAULT 1);
CREATE TABLE productos(id BIGINT AUTO_INCREMENT PRIMARY KEY,categoria_id BIGINT,nombre VARCHAR(140) NOT NULL,descripcion TEXT,precio_base_cop BIGINT NOT NULL,tipo ENUM('catalogo','preelaborado','personalizado') DEFAULT 'catalogo',imagen_url TEXT,activo BOOLEAN DEFAULT TRUE,FOREIGN KEY(categoria_id) REFERENCES categorias(id));
CREATE TABLE colores(id BIGINT AUTO_INCREMENT PRIMARY KEY,nombre VARCHAR(60) NOT NULL,codigo_hex CHAR(7));
CREATE TABLE accesorios(id BIGINT AUTO_INCREMENT PRIMARY KEY,nombre VARCHAR(100) NOT NULL,precio_cop BIGINT NOT NULL,activo BOOLEAN DEFAULT TRUE);
CREATE TABLE inventario(id BIGINT AUTO_INCREMENT PRIMARY KEY,producto_id BIGINT,accesorio_id BIGINT,cantidad INT NOT NULL DEFAULT 0,unidad VARCHAR(30),FOREIGN KEY(producto_id) REFERENCES productos(id),FOREIGN KEY(accesorio_id) REFERENCES accesorios(id));
CREATE TABLE pedidos(id BIGINT AUTO_INCREMENT PRIMARY KEY,cliente_id BIGINT NOT NULL,estado ENUM('pendiente_pago','pagado','en_produccion','terminado','entregado','cancelado') DEFAULT 'pendiente_pago',tipo ENUM('normal','urgente','personalizado') DEFAULT 'normal',fecha_solicitud TIMESTAMP DEFAULT CURRENT_TIMESTAMP,fecha_entrega DATE,notas TEXT,total_cop BIGINT NOT NULL DEFAULT 0,inventario_descontado BOOLEAN DEFAULT FALSE,venta_registrada BOOLEAN DEFAULT FALSE,FOREIGN KEY(cliente_id) REFERENCES clientes(id));
CREATE TABLE pedido_detalles(id BIGINT AUTO_INCREMENT PRIMARY KEY,pedido_id BIGINT NOT NULL,producto_id BIGINT NOT NULL,tamano_id BIGINT,color_id BIGINT,cantidad INT NOT NULL DEFAULT 1,precio_unitario_cop BIGINT NOT NULL,personalizacion TEXT,FOREIGN KEY(pedido_id) REFERENCES pedidos(id),FOREIGN KEY(producto_id) REFERENCES productos(id),FOREIGN KEY(tamano_id) REFERENCES tamanos(id),FOREIGN KEY(color_id) REFERENCES colores(id));
CREATE TABLE pedido_accesorios(id BIGINT AUTO_INCREMENT PRIMARY KEY,pedido_detalle_id BIGINT NOT NULL,accesorio_id BIGINT NOT NULL,cantidad INT NOT NULL,precio_unitario_cop BIGINT NOT NULL,FOREIGN KEY(pedido_detalle_id) REFERENCES pedido_detalles(id),FOREIGN KEY(accesorio_id) REFERENCES accesorios(id));
CREATE TABLE pagos(id BIGINT AUTO_INCREMENT PRIMARY KEY,pedido_id BIGINT NOT NULL,metodo VARCHAR(50),referencia VARCHAR(190),monto_cop BIGINT NOT NULL,estado ENUM('pendiente','confirmado','rechazado','reembolsado') DEFAULT 'pendiente',confirmado_en DATETIME,FOREIGN KEY(pedido_id) REFERENCES pedidos(id));
CREATE TABLE ventas(id BIGINT AUTO_INCREMENT PRIMARY KEY,pedido_id BIGINT UNIQUE NOT NULL,monto_cop BIGINT NOT NULL,fecha_venta TIMESTAMP DEFAULT CURRENT_TIMESTAMP,FOREIGN KEY(pedido_id) REFERENCES pedidos(id));
INSERT INTO roles(nombre) VALUES('administrador'),('operador');
INSERT INTO categorias(nombre,descripcion) VALUES('Rosas','Ramos de rosas'),('Ramos mixtos','Combinaciones florales'),('Girasoles','Ramos de girasoles'),('Tulipanes','Ramos de tulipanes'),('Flores en caja','Arreglos en caja'),('Arreglos especiales','Diseños para ocasiones');
INSERT INTO tamanos(nombre,multiplicador) VALUES('Chico',0.85),('Mediano',1.00),('Grande',1.35);
INSERT INTO colores(nombre,codigo_hex) VALUES('Rosa','#D99AA5'),('Crema','#F2E6D5'),('Lila','#B9A5CC'),('Rojo','#B85C68');
INSERT INTO accesorios(nombre,precio_cop) VALUES('Moño premium',8000),('Tarjeta personalizada',5000),('Papel especial',7000);
INSERT INTO productos(categoria_id,nombre,descripcion,precio_base_cop,tipo) VALUES(1,'Ramo Clásico de Rosas','Producto de ejemplo',120000,'catalogo'),(2,'Mix Romance','Producto de ejemplo',110000,'catalogo'),(3,'Ramo Alegría','Producto de ejemplo',95000,'catalogo');

-- Control de materias primas y recetas por producto (módulo de inventario).
CREATE TABLE materias_primas (
 id BIGINT AUTO_INCREMENT PRIMARY KEY,
 nombre VARCHAR(120) NOT NULL,
 color VARCHAR(60) NOT NULL DEFAULT '',
 unidad VARCHAR(30) NOT NULL,
 cantidad_disponible DECIMAL(10,2) NOT NULL DEFAULT 0,
 stock_minimo DECIMAL(10,2) NOT NULL DEFAULT 0,
 activo BOOLEAN NOT NULL DEFAULT TRUE,
 INDEX idx_materia_nombre_color(nombre,color)
);
CREATE TABLE recetas_productos (
 id BIGINT AUTO_INCREMENT PRIMARY KEY,
 producto_id BIGINT NOT NULL,
 materia_prima_id BIGINT NOT NULL,
 cantidad_por_unidad DECIMAL(10,2) NOT NULL,
 UNIQUE KEY uq_receta_producto_materia(producto_id,materia_prima_id),
 FOREIGN KEY(producto_id) REFERENCES productos(id),
 FOREIGN KEY(materia_prima_id) REFERENCES materias_primas(id)
);
CREATE TABLE movimientos_inventario (
 id BIGINT AUTO_INCREMENT PRIMARY KEY,
 materia_prima_id BIGINT NOT NULL,
 pedido_id BIGINT NULL,
 tipo ENUM('entrada','salida','ajuste') NOT NULL,
 cantidad DECIMAL(10,2) NOT NULL,
 motivo VARCHAR(190),
 creado_en TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
 FOREIGN KEY(materia_prima_id) REFERENCES materias_primas(id),
 FOREIGN KEY(pedido_id) REFERENCES pedidos(id)
);
