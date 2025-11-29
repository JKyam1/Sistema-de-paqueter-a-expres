CREATE DATABASE IF NOT EXISTS paqueteexpress CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE paqueteexpress;

-- Tabla de usuarios 
CREATE TABLE usuarios (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    password_hash VARCHAR(255) NOT NULL,
    activo BOOLEAN DEFAULT TRUE,
    fecha_creacion TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Tabla de paquetes
CREATE TABLE paquetes (
    id INT AUTO_INCREMENT PRIMARY KEY,
    id_unico VARCHAR(50) UNIQUE NOT NULL,
    destinatario VARCHAR(100) NOT NULL,
    direccion TEXT NOT NULL,
    telefono VARCHAR(15),
    estado ENUM('pendiente', 'en_ruta', 'entregado') DEFAULT 'pendiente',
    usuario_asignado INT,
    fecha_asignacion TIMESTAMP NULL,
    fecha_creacion TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (usuario_asignado) REFERENCES usuarios(id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Tabla de entregas
CREATE TABLE entregas (
    id INT AUTO_INCREMENT PRIMARY KEY,
    paquete_id INT NOT NULL,
    usuario_id INT NOT NULL,
    foto_evidencia LONGTEXT,
    latitud DECIMAL(10, 8),
    longitud DECIMAL(11, 8),
    fecha_entrega TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    notas TEXT,
    FOREIGN KEY (paquete_id) REFERENCES paquetes(id),
    FOREIGN KEY (usuario_id) REFERENCES usuarios(id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Usuario de prueba simula ser ADMIN
INSERT INTO usuarios (nombre, email, password_hash) VALUES 
('Maria', 'maria@paquexpress.com', '$2b$12$ROoTZckMSv.ThEncH5Vt.OJlQS1PohaSWq7ZmTDbXipegrOfnnuZy');

-- Paquetes de prueba
INSERT INTO paquetes (id_unico, destinatario, direccion, telefono, usuario_asignado) VALUES
('PKG001', 'Maria Gonzalez', 'Av. Universidad 123, Col. Centro, Queretaro', '4421234567', 1),
('PKG002', 'Carlos Ramirez', 'Calle Juarez 456, Col. Carretas, Queretaro', '4429876543', 1),
('PKG003', 'Ana Lopez', 'Blvd. Bernardo Quintana 789, Col. Santa Fe, Queretaro', '4425551234', 1),
('PKG004', 'Luis Hernandez', 'Av. Constituyentes 321, Col. El Marques, Queretaro', '4427778899', 1),
('PKG005', 'Sofia Martinez', 'Calle Corregidora 654, Col. La Cruz, Queretaro', '4423334455', 1);
('PKG006', 'Roberto Flores', 'Calle Zaragoza 234, Col. Centro Historico, Queretaro', '4421112233', 'pendiente', 1),
('PKG007', 'Patricia Sanchez', 'Av. 5 de Febrero 567, Col. Ninos Heroes, Queretaro', '4424445566', 'pendiente', 1),
('PKG008', 'Jorge Mendoza', 'Prolongacion Corregidora 890, Col. Desarrollo San Pablo, Queretaro', '4427778899', 'en_ruta', 1),
('PKG009', 'Claudia Morales', 'Calle Independencia 123, Col. El Pueblito, Queretaro', '4429991122', 'pendiente', 1),
('PKG010', 'Fernando Castro', 'Av. Tecnologico 456, Col. San Pablo, Queretaro', '4423334455', 'pendiente', 1),
('PKG011', 'Gabriela Ruiz', 'Blvd. Las Torres 789, Col. Jurica, Queretaro', '4426667788', 'pendiente', 1),
('PKG012', 'Miguel Angel Vargas', 'Calle Epigmenio Gonzalez 321, Col. Centro, Queretaro', '4425559988', 'pendiente', 1),
('PKG013', 'Daniela Torres', 'Av. Paseo de la Republica 654, Col. Jardines de Queretaro, Queretaro', '4428881122', 'pendiente', 1),
('PKG014', 'Ricardo Perez', 'Calle Reforma 987, Col. Carretas, Queretaro', '4422223344', 'pendiente', 1),
('PKG015', 'Mariana Guzman', 'Av. Luis Vega y Monroy 135, Col. Felix Ireta, Queretaro', '4427774455', 'pendiente', 1),
('PKG016', 'Eduardo Jimenez', 'Calle Hidalgo 147, Col. La Loma, Queretaro', '4421115577', 'pendiente', 1),
('PKG017', 'Veronica Luna', 'Av. Zaragoza Norte 258, Col. Cerrito Colorado, Queretaro', '4426668899', 'pendiente', 1),
('PKG018', 'Alberto Reyes', 'Blvd. Josefa Ortiz de Dominguez 369, Col. Alameda, Queretaro', '4423337766', 'pendiente', 1),
('PKG019', 'Monica Salazar', 'Calle Allende 741, Col. San Francisquito, Queretaro', '4429992255', 'pendiente', 1),
('PKG020', 'Sergio Ortiz', 'Av. Pie de la Cuesta 852, Col. Milenio III, Queretaro', '4428884433', 'pendiente', 1);

-- Ver datos 
SELECT * FROM usuarios;
SELECT * FROM paquetes;
SELECT id_unico, destinatario, direccion, estado FROM paquetes ORDER BY id;