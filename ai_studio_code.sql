CREATE DATABASE futbolstyle_db;
USE futbolstyle_db;

-- Tabla de Productos
CREATE TABLE productos (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre_equipo VARCHAR(100),
    liga VARCHAR(50),
    precio DECIMAL(10,2),
    imagen VARCHAR(255),
    descripcion TEXT,
    es_destacado BOOLEAN DEFAULT FALSE
);

-- Tabla de Usuarios
CREATE TABLE usuarios (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100),
    email VARCHAR(100) UNIQUE,
    password VARCHAR(255),
    rol ENUM('cliente', 'admin') DEFAULT 'cliente'
);

-- Tabla de Pedidos (Simulados)
CREATE TABLE pedidos (
    id INT AUTO_INCREMENT PRIMARY KEY,
    usuario_id INT,
    total DECIMAL(10,2),
    fecha TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (usuario_id) REFERENCES usuarios(id)
);

-- Tabla de Personalización
CREATE TABLE personalizaciones (
    id INT AUTO_INCREMENT PRIMARY KEY,
    pedido_id INT,
    producto_id INT,
    nombre_jugador VARCHAR(50),
    numero_jugador INT,
    talla VARCHAR(10),
    FOREIGN KEY (pedido_id) REFERENCES pedidos(id)
);