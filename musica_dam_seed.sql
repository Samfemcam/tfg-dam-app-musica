USE musica_dam_db;

-- Usuarios de prueba (las contraseñas simulan hashes)
INSERT INTO usuarios (nombre_usuario, email, password_hash, rol) VALUES
('admin_music', 'admin@appmusica.es', '$2a$10$hashDeEjemploAdmin123456', 'ADMIN'),
('carlos_dam', 'carlos@alumno.es', '$2a$10$hashDeEjemploAlumno12345', 'ALUMNO'),
('laura_piano', 'laura@alumno.es', '$2a$10$hashDeEjemploAlumno67890', 'ALUMNO');

-- Categorías
INSERT INTO categorias (nombre, descripcion) VALUES
('Lenguaje Musical', 'Lectura de pentagrama, claves, notas y figuras rítmicas.'),
('Entrenamiento Auditivo', 'Reconocimiento de intervalos, acordes y escalas de oído.'),
('Armonía Básica', 'Construcción de tríadas, tonalidades y progresiones.');

-- Lecciones
INSERT INTO lecciones (id_categoria, titulo, contenido_teorico, orden, xp_recompensa) VALUES
(1, 'El Pentagrama y la Clave de Sol', 'El pentagrama consta de 5 líneas y 4 espacios. La clave de Sol sitúa la nota Sol en la segunda línea...', 1, 100),
(1, 'Figuras Rítmicas: Redonda, Blanca y Negra', 'La duración del sonido se mide mediante figuras. Una redonda equivale a 4 pulsos en compás de 4/4...', 2, 120),
(2, 'Intervalos de Segunda y Tercera', 'Un intervalo mide la distancia en altura entre dos notas. La tercera mayor suena brillante y alegre...', 1, 150);

-- Ejercicios
INSERT INTO ejercicios (id_leccion, enunciado, tipo, recurso_audio_url, opcion_a, opcion_b, opcion_c, respuesta_correcta) VALUES
(1, '¿En qué línea del pentagrama se dibuja el inicio de la Clave de Sol?', 'TEST', NULL, 'Primera línea', 'Segunda línea', 'Tercera línea', 'B'),
(1, '¿Cuántos espacios tiene un pentagrama estándar?', 'TEST', NULL, '4 espacios', '5 espacios', '6 espacios', 'A'),
(2, '¿A cuántas negras equivale una figura blanca?', 'TEST', NULL, '1 negra', '2 negras', '4 negras', 'B'),
(3, 'Escucha el fragmento e identifica el intervalo:', 'AUDITIVO', 'https://cdn.appmusica.es/audio/tercera_mayor.mp3', 'Segunda menor', 'Tercera mayor', 'Quinta justa', 'B');

-- Progreso inicial (disparará automáticamente el trigger de XP y Nivel)
INSERT INTO progreso_usuarios (id_usuario, id_leccion, completada, puntuacion_obtenida) VALUES
(2, 1, TRUE, 100),
(2, 2, TRUE, 90),
(3, 1, TRUE, 100);

-- Actualización manual de XP y nivel de los usuarios de prueba
UPDATE usuarios SET xp_total = 220, nivel_actual = 2 WHERE id_usuario = 2;
UPDATE usuarios SET xp_total = 100, nivel_actual = 1 WHERE id_usuario = 3;