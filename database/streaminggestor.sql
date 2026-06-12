DROP DATABASE IF EXISTS streaminggestor;
CREATE DATABASE streaminggestor CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE streaminggestor;

CREATE TABLE usuarios (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    correo VARCHAR(120) NOT NULL UNIQUE,
    clave VARCHAR(120) NOT NULL,
    rol VARCHAR(30) NOT NULL DEFAULT 'Distribuidor',
    fecha_creacion TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE clientes (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombres VARCHAR(80) NOT NULL,
    apellidos VARCHAR(80) NOT NULL,
    cedula VARCHAR(30) NOT NULL UNIQUE,
    correo VARCHAR(120) NOT NULL UNIQUE,
    telefono VARCHAR(30) NOT NULL,
    fecha_nacimiento DATE NOT NULL,
    fecha_registro TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE servicios (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(80) NOT NULL,
    plan VARCHAR(80) NOT NULL,
    precio DECIMAL(10,2) NOT NULL,
    moneda VARCHAR(10) NOT NULL DEFAULT 'COP',
    estado VARCHAR(20) NOT NULL DEFAULT 'Activo',
    UNIQUE KEY uk_servicio_plan (nombre, plan)
);

CREATE TABLE suscripciones (
    id INT AUTO_INCREMENT PRIMARY KEY,
    cliente_id INT NOT NULL,
    servicio_id INT NOT NULL,
    fecha_inicio DATE NOT NULL,
    fecha_vencimiento DATE NOT NULL,
    estado_pago VARCHAR(20) NOT NULL,
    observacion VARCHAR(255),
    fecha_registro TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_sus_cliente FOREIGN KEY (cliente_id) REFERENCES clientes(id),
    CONSTRAINT fk_sus_servicio FOREIGN KEY (servicio_id) REFERENCES servicios(id)
);

INSERT INTO usuarios(nombre, correo, clave, rol) VALUES
('Administrador StreamingGestor', 'admin@streaminggestor.com', 'admin123', 'Administrador'),
('Carlos Eliecer Ramirez Romero', 'carlos@streaminggestor.com', 'carlos123', 'Administrador');

INSERT INTO servicios(nombre, plan, precio, moneda, estado) VALUES
('Netflix', 'Premium', 45000, 'COP', 'Activo'),
('Disney+', 'Estándar', 28000, 'COP', 'Activo'),
('Prime Video', 'Mensual', 22000, 'COP', 'Activo'),
('Max', 'Estándar', 30000, 'COP', 'Activo'),
('Spotify', 'Individual', 18000, 'COP', 'Activo');

INSERT INTO clientes(nombres, apellidos, cedula, correo, telefono, fecha_nacimiento) VALUES
('Juan Camilo', 'Rojas', '1001001001', 'juanrojas@gmail.com', '3105551111', '2000-05-18'),
('María Fernanda', 'López', '1001001002', 'mflopez@gmail.com', '3115552222', '1998-08-22');

INSERT INTO suscripciones(cliente_id, servicio_id, fecha_inicio, fecha_vencimiento, estado_pago, observacion) VALUES
(1, 1, '2026-05-01', '2026-06-01', 'Pagado', 'Suscripción activa de prueba'),
(2, 2, '2026-05-10', '2026-06-10', 'Pendiente', 'Avisar antes de vencimiento');
