DROP DATABASE IF EXISTS musica_dam_db;
CREATE DATABASE musica_dam_db CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE musica_dam_db;

-- 1. Tabla de Usuarios
CREATE TABLE usuarios (
    id_usuario INT AUTO_INCREMENT PRIMARY KEY,
    nombre_usuario VARCHAR(50) NOT NULL UNIQUE,
    email VARCHAR(100) NOT NULL UNIQUE,
    password_hash VARCHAR(255) NOT NULL,
    rol ENUM('ALUMNO', 'ADMIN') DEFAULT 'ALUMNO',
    xp_total INT DEFAULT 0,
    nivel_actual INT DEFAULT 1,
    fecha_registro TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT chk_xp_positiva CHECK (xp_total >= 0)
);

-- 2. Tabla de Categorías Musicales (Ej: Teoría, Ritmo, Oído)
CREATE TABLE categorias (
    id_categoria INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(60) NOT NULL UNIQUE,
    descripcion VARCHAR(255)
);

-- 3. Tabla de Lecciones
CREATE TABLE lecciones (
    id_leccion INT AUTO_INCREMENT PRIMARY KEY,
    id_categoria INT NOT NULL,
    titulo VARCHAR(100) NOT NULL,
    contenido_teorico TEXT NOT NULL,
    orden INT NOT NULL,
    xp_recompensa INT DEFAULT 50,
    CONSTRAINT fk_leccion_categoria FOREIGN KEY (id_categoria) 
        REFERENCES categorias(id_categoria) ON DELETE RESTRICT ON UPDATE CASCADE,
    CONSTRAINT uq_categoria_orden UNIQUE (id_categoria, orden)
);

-- 4. Tabla de Ejercicios asociados a cada lección
CREATE TABLE ejercicios (
    id_ejercicio INT AUTO_INCREMENT PRIMARY KEY,
    id_leccion INT NOT NULL,
    enunciado VARCHAR(255) NOT NULL,
    tipo ENUM('TEST', 'AUDITIVO', 'RITMO') DEFAULT 'TEST',
    recurso_audio_url VARCHAR(255) NULL,
    opcion_a VARCHAR(120) NOT NULL,
    opcion_b VARCHAR(120) NOT NULL,
    opcion_c VARCHAR(120) NOT NULL,
    respuesta_correcta ENUM('A', 'B', 'C') NOT NULL,
    CONSTRAINT fk_ejercicio_leccion FOREIGN KEY (id_leccion) 
        REFERENCES lecciones(id_leccion) ON DELETE CASCADE ON UPDATE CASCADE
);

-- 5. Tabla intermedia N:M para registrar el progreso del alumno
CREATE TABLE progreso_usuarios (
    id_progreso INT AUTO_INCREMENT PRIMARY KEY,
    id_usuario INT NOT NULL,
    id_leccion INT NOT NULL,
    completada BOOLEAN DEFAULT FALSE,
    puntuacion_obtenida INT DEFAULT 0,
    fecha_completado TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    CONSTRAINT fk_progreso_usuario FOREIGN KEY (id_usuario) 
        REFERENCES usuarios(id_usuario) ON DELETE CASCADE,
    CONSTRAINT fk_progreso_leccion FOREIGN KEY (id_leccion) 
        REFERENCES lecciones(id_leccion) ON DELETE CASCADE,
    CONSTRAINT uq_usuario_leccion UNIQUE (id_usuario, id_leccion)
);