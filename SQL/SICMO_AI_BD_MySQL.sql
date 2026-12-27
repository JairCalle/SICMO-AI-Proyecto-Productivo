-- SICMO AI | Diseño físico de base de datos
-- Motor objetivo: MySQL 8.0 / InnoDB. Script preparado; no ejecutado en un servidor real.
CREATE DATABASE IF NOT EXISTS sicmo_ai CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci;
USE sicmo_ai;

CREATE TABLE IF NOT EXISTS obra (
  id_obra BIGINT NOT NULL AUTO_INCREMENT,
  nombre VARCHAR(120) NOT NULL,
  ubicacion VARCHAR(180) NOT NULL,
  presupuesto DECIMAL(14,2),
  fecha_inicio DATE,
  fecha_fin DATE,
  PRIMARY KEY (id_obra)
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS almacen (
  id_almacen BIGINT NOT NULL AUTO_INCREMENT,
  id_obra BIGINT NOT NULL,
  nombre VARCHAR(100) NOT NULL,
  ubicacion VARCHAR(180) NOT NULL,
  capacidad_maxima DECIMAL(14,3),
  PRIMARY KEY (id_almacen),
  CONSTRAINT fk_almacen_id_obra FOREIGN KEY (id_obra) REFERENCES obra(id_obra) ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS material (
  id_material BIGINT NOT NULL AUTO_INCREMENT,
  codigo_qr VARCHAR(100) NOT NULL,
  nombre VARCHAR(120) NOT NULL,
  unidad_medida VARCHAR(30) NOT NULL,
  categoria VARCHAR(80),
  descripcion VARCHAR(255),
  CONSTRAINT uq_material_codigo_qr UNIQUE (codigo_qr),
  PRIMARY KEY (id_material)
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS usuario (
  id_usuario BIGINT NOT NULL AUTO_INCREMENT,
  nombre VARCHAR(120) NOT NULL,
  rol VARCHAR(60) NOT NULL,
  telefono VARCHAR(25),
  correo VARCHAR(150) NULL,
  CONSTRAINT uq_usuario_correo UNIQUE (correo),
  PRIMARY KEY (id_usuario)
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS existencia_material (
  id_existencia BIGINT NOT NULL AUTO_INCREMENT,
  id_almacen BIGINT NOT NULL,
  id_material BIGINT NOT NULL,
  cantidad_actual DECIMAL(14,3) NOT NULL,
  stock_minimo DECIMAL(14,3) NOT NULL,
  stock_maximo DECIMAL(14,3),
  fecha_actualizacion DATETIME NOT NULL,
  PRIMARY KEY (id_existencia),
  CONSTRAINT fk_existencia_material_id_almacen FOREIGN KEY (id_almacen) REFERENCES almacen(id_almacen) ON UPDATE CASCADE ON DELETE RESTRICT,
  CONSTRAINT fk_existencia_material_id_material FOREIGN KEY (id_material) REFERENCES material(id_material) ON UPDATE CASCADE ON DELETE RESTRICT,
  CONSTRAINT uq_existencia_almacen_material UNIQUE (id_almacen, id_material)
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS proveedor (
  id_proveedor BIGINT NOT NULL AUTO_INCREMENT,
  razon_social VARCHAR(160) NOT NULL,
  ruc CHAR(11) NOT NULL,
  contacto VARCHAR(100),
  direccion VARCHAR(180),
  CONSTRAINT uq_proveedor_ruc UNIQUE (ruc),
  PRIMARY KEY (id_proveedor)
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS orden_compra (
  id_orden BIGINT NOT NULL AUTO_INCREMENT,
  id_proveedor BIGINT NOT NULL,
  id_usuario BIGINT NOT NULL,
  fecha_orden DATE NOT NULL,
  estado VARCHAR(30) NOT NULL,
  PRIMARY KEY (id_orden),
  CONSTRAINT fk_orden_compra_id_proveedor FOREIGN KEY (id_proveedor) REFERENCES proveedor(id_proveedor) ON UPDATE CASCADE ON DELETE RESTRICT,
  CONSTRAINT fk_orden_compra_id_usuario FOREIGN KEY (id_usuario) REFERENCES usuario(id_usuario) ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS detalle_orden_compra (
  id_detalle_oc BIGINT NOT NULL AUTO_INCREMENT,
  id_orden BIGINT NOT NULL,
  id_material BIGINT NOT NULL,
  cantidad DECIMAL(14,3) NOT NULL,
  precio_unitario DECIMAL(14,2) NOT NULL,
  PRIMARY KEY (id_detalle_oc),
  CONSTRAINT fk_detalle_orden_compra_id_orden FOREIGN KEY (id_orden) REFERENCES orden_compra(id_orden) ON UPDATE CASCADE ON DELETE RESTRICT,
  CONSTRAINT fk_detalle_orden_compra_id_material FOREIGN KEY (id_material) REFERENCES material(id_material) ON UPDATE CASCADE ON DELETE RESTRICT,
  INDEX idx_doc_orden (id_orden), INDEX idx_doc_material (id_material)
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS trabajador (
  id_trabajador BIGINT NOT NULL AUTO_INCREMENT,
  dni CHAR(8) NOT NULL,
  nombre VARCHAR(120) NOT NULL,
  cargo VARCHAR(80),
  CONSTRAINT uq_trabajador_dni UNIQUE (dni),
  PRIMARY KEY (id_trabajador)
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS entrega_obrero (
  id_entrega BIGINT NOT NULL AUTO_INCREMENT,
  id_trabajador BIGINT NOT NULL,
  id_usuario_autoriza BIGINT NOT NULL,
  fecha_entrega DATETIME NOT NULL,
  observaciones VARCHAR(255),
  PRIMARY KEY (id_entrega),
  CONSTRAINT fk_entrega_obrero_id_trabajador FOREIGN KEY (id_trabajador) REFERENCES trabajador(id_trabajador) ON UPDATE CASCADE ON DELETE RESTRICT,
  CONSTRAINT fk_entrega_obrero_id_usuario_autoriza FOREIGN KEY (id_usuario_autoriza) REFERENCES usuario(id_usuario) ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS movimiento (
  id_movimiento BIGINT NOT NULL AUTO_INCREMENT,
  id_existencia BIGINT NOT NULL,
  id_usuario BIGINT NOT NULL,
  id_orden BIGINT NULL,
  id_entrega BIGINT NULL,
  fecha_movimiento DATETIME NOT NULL,
  tipo_movimiento ENUM('ENTRADA','SALIDA','AJUSTE') NOT NULL,
  cantidad DECIMAL(14,3) NOT NULL,
  costo_unitario DECIMAL(14,2),
  zona_destino VARCHAR(120),
  observaciones VARCHAR(255),
  documento_ref VARCHAR(100),
  PRIMARY KEY (id_movimiento),
  CONSTRAINT fk_movimiento_id_existencia FOREIGN KEY (id_existencia) REFERENCES existencia_material(id_existencia) ON UPDATE CASCADE ON DELETE RESTRICT,
  CONSTRAINT fk_movimiento_id_usuario FOREIGN KEY (id_usuario) REFERENCES usuario(id_usuario) ON UPDATE CASCADE ON DELETE RESTRICT,
  CONSTRAINT fk_movimiento_id_orden FOREIGN KEY (id_orden) REFERENCES orden_compra(id_orden) ON UPDATE CASCADE ON DELETE RESTRICT,
  CONSTRAINT fk_movimiento_id_entrega FOREIGN KEY (id_entrega) REFERENCES entrega_obrero(id_entrega) ON UPDATE CASCADE ON DELETE RESTRICT,
  INDEX idx_mov_existencia_fecha (id_existencia, fecha_movimiento), INDEX idx_mov_tipo (tipo_movimiento)
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS alerta_stock (
  id_alerta BIGINT NOT NULL AUTO_INCREMENT,
  id_existencia BIGINT NOT NULL,
  fecha_alerta DATETIME NOT NULL,
  tipo_alerta VARCHAR(40) NOT NULL,
  cantidad_registrada DECIMAL(14,3) NOT NULL,
  stock_minimo_registrado DECIMAL(14,3) NOT NULL,
  estado VARCHAR(30) NOT NULL,
  fecha_atencion DATETIME,
  PRIMARY KEY (id_alerta),
  CONSTRAINT fk_alerta_stock_id_existencia FOREIGN KEY (id_existencia) REFERENCES existencia_material(id_existencia) ON UPDATE CASCADE ON DELETE RESTRICT,
  INDEX idx_alerta_existencia_fecha (id_existencia, fecha_alerta)
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS inventario_fisico (
  id_inventario BIGINT NOT NULL AUTO_INCREMENT,
  id_almacen BIGINT NOT NULL,
  id_usuario BIGINT NOT NULL,
  fecha_conteo DATETIME NOT NULL,
  observaciones VARCHAR(255),
  PRIMARY KEY (id_inventario),
  CONSTRAINT fk_inventario_fisico_id_almacen FOREIGN KEY (id_almacen) REFERENCES almacen(id_almacen) ON UPDATE CASCADE ON DELETE RESTRICT,
  CONSTRAINT fk_inventario_fisico_id_usuario FOREIGN KEY (id_usuario) REFERENCES usuario(id_usuario) ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS detalle_inventario (
  id_detalle_inv BIGINT NOT NULL AUTO_INCREMENT,
  id_inventario BIGINT NOT NULL,
  id_existencia BIGINT NOT NULL,
  cantidad_fisica DECIMAL(14,3) NOT NULL,
  cantidad_sistema DECIMAL(14,3) NOT NULL,
  PRIMARY KEY (id_detalle_inv),
  CONSTRAINT fk_detalle_inventario_id_inventario FOREIGN KEY (id_inventario) REFERENCES inventario_fisico(id_inventario) ON UPDATE CASCADE ON DELETE RESTRICT,
  CONSTRAINT fk_detalle_inventario_id_existencia FOREIGN KEY (id_existencia) REFERENCES existencia_material(id_existencia) ON UPDATE CASCADE ON DELETE RESTRICT,
  CONSTRAINT uq_detalle_inventario_existencia UNIQUE (id_inventario, id_existencia)
) ENGINE=InnoDB;

-- Restricciones de negocio adicionales
ALTER TABLE detalle_orden_compra
  ADD CONSTRAINT chk_doc_cantidad CHECK (cantidad > 0),
  ADD CONSTRAINT chk_doc_precio CHECK (precio_unitario >= 0);
ALTER TABLE movimiento
  ADD CONSTRAINT chk_mov_cantidad CHECK (cantidad > 0),
  ADD CONSTRAINT chk_mov_costo CHECK (costo_unitario IS NULL OR costo_unitario >= 0);
ALTER TABLE existencia_material
  ADD CONSTRAINT chk_existencia_stock CHECK (cantidad_actual >= 0 AND stock_minimo >= 0 AND (stock_maximo IS NULL OR stock_maximo >= stock_minimo));
ALTER TABLE detalle_inventario
  ADD CONSTRAINT chk_inv_cantidades CHECK (cantidad_fisica >= 0 AND cantidad_sistema >= 0);

-- Vista de stock por obra, almacén y material
CREATE OR REPLACE VIEW vw_stock_por_obra AS
SELECT o.id_obra, o.nombre AS obra, a.id_almacen, a.nombre AS almacen,
       m.id_material, m.codigo_qr, m.nombre AS material, m.unidad_medida,
       e.cantidad_actual, e.stock_minimo, e.stock_maximo, e.fecha_actualizacion,
       CASE WHEN e.cantidad_actual <= e.stock_minimo THEN 'REABASTECER' ELSE 'NORMAL' END AS estado_stock
FROM existencia_material e
JOIN almacen a ON a.id_almacen=e.id_almacen
JOIN obra o ON o.id_obra=a.id_obra
JOIN material m ON m.id_material=e.id_material;

-- Vista de kardex (cada movimiento queda asociado a una existencia y usuario)
CREATE OR REPLACE VIEW vw_kardex AS
SELECT mv.id_movimiento, mv.fecha_movimiento, mv.tipo_movimiento,
       m.nombre AS material, a.nombre AS almacen, mv.cantidad, mv.costo_unitario,
       u.nombre AS registrado_por, mv.documento_ref, mv.observaciones
FROM movimiento mv
JOIN existencia_material e ON e.id_existencia=mv.id_existencia
JOIN material m ON m.id_material=e.id_material
JOIN almacen a ON a.id_almacen=e.id_almacen
JOIN usuario u ON u.id_usuario=mv.id_usuario;

-- NOTA DE IMPLEMENTACIÓN: las altas de movimiento deben ejecutarse dentro de una
-- transacción que actualice existencia_material.cantidad_actual según el tipo.
-- ENTRADA suma; SALIDA resta; AJUSTE requiere definir una regla de signo/cantidad
-- y autorización. No se incluye trigger automático para evitar doble contabilización.
