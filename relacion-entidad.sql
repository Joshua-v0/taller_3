CREATE DATABASE IF NOT EXISTS xyz;

USE xyz;

# tabla perfiles
CREATE TABLE IF NOT EXISTS Perfil (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre_perfil VARCHAR(100) NOT NULL,
    fecha_vigencia_perfil DATE,
    descripcion_perfil TEXT,
    encargado_perfil VARCHAR(100)
);

# INSERTANDO VALORES EN PERFILES
INSERT INTO Perfil (nombre_perfil, fecha_vigencia_perfil, descripcion_perfil, encargado_perfil)
VALUES
('Desarrollador Junior', '2025-12-31', 'Perfil para desarrolladores junior', 'Andrés Moreno'),
('Diseñador Senior', '2025-12-31', 'Perfil para diseñadores senior', 'Valeria Santos'),
('Analista', '2025-12-31', 'Perfil para analistas de datos', 'Carlos Ramírez'),
('Secretaria', '2025-12-31', 'Perfil de secretaria', 'Ana Martínez'),
('Supervisor', '2025-12-31', 'Perfil para supervisores', 'Luis Fernández'),
('Programador', '2025-12-31', 'Perfil para programadores', 'Camila Torres'),
('Administrador', '2025-12-31', 'Perfil para administradores', 'Andrés Moreno'),
('Marketing', '2025-12-31', 'Perfil de marketing', 'Sofía Ríos'),
('Contador', '2025-12-31', 'Perfil de contabilidad', 'Lucía Pérez'),
('RRHH', '2025-12-31', 'Perfil de recursos humanos', 'Daniela Ruiz');

# CREANDO LA TABLA USUARIOS
CREATE TABLE IF NOT EXISTS Usuarios (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    apellido VARCHAR(100) NOT NULL,
    estado ENUM('activo', 'inactivo') DEFAULT 'activo',
    contraseña VARCHAR(255) NOT NULL,
    cargo VARCHAR(100),
    salario FLOAT,
    fecha_ingreso DATETIME,
    perfil_id INT,
    FOREIGN KEY (perfil_id) REFERENCES Perfil(id)
);

# INSERTANDO DATOS EN USUARIOS
INSERT INTO Usuarios (nombre, apellido, estado, contraseña, cargo, salario, fecha_ingreso, perfil_id)
VALUES
('Joshua', 'Voitier', 'activo', 'josh123', 'Desarrollador', 1200.50, '2023-03-10 09:00:00', 1),
('María', 'González', 'activo', 'maria123', 'Diseñadora', 950.00, '2022-11-20 08:30:00', 2),
('Carlos', 'Ramírez', 'activo', 'carlos123', 'Analista', 1100.75, '2021-09-15 10:00:00', 3),
('Ana', 'Martínez', 'inactivo', 'ana123', 'Secretaria', 850.25, '2020-05-12 07:45:00', 1),
('Luis', 'Fernández', 'activo', 'luis123', 'Supervisor', 1300.00, '2019-08-01 09:15:00', 2),
('Camila', 'Torres', 'activo', 'camila123', 'Programadora', 1250.00, '2023-01-05 09:45:00', 3),
('Andrés', 'Moreno', 'activo', 'andres123', 'Administrador', 1400.00, '2018-10-22 08:00:00', 1),
('Valeria', 'Santos', 'inactivo', 'valeria123', 'Diseñadora', 980.50, '2021-12-30 09:10:00', 2),
('Fernando', 'López', 'activo', 'fernando123', 'Técnico', 1050.00, '2022-02-14 08:20:00', 3),
('Sofía', 'Ríos', 'activo', 'sofia123', 'Marketing', 1120.00, '2020-07-10 09:30:00', 1),
('David', 'Castillo', 'inactivo', 'david123', 'Asistente', 800.00, '2019-09-05 10:15:00', 2),
('Lucía', 'Pérez', 'activo', 'lucia123', 'Contadora', 1350.00, '2021-06-11 09:50:00', 3),
('Jorge', 'Núñez', 'activo', 'jorge123', 'Desarrollador', 1250.00, '2023-04-02 08:40:00', 1),
('Daniela', 'Ruiz', 'activo', 'daniela123', 'RRHH', 1150.00, '2022-08-19 07:55:00', 2),
('Miguel', 'Ortega', 'inactivo', 'miguel123', 'Técnico', 950.00, '2020-11-25 10:05:00', 3),
('Paula', 'Jiménez', 'activo', 'paula123', 'Analista', 1080.00, '2021-02-10 08:10:00', 1),
('Esteban', 'Vega', 'activo', 'esteban123', 'Administrador', 1420.00, '2018-05-18 09:35:00', 2),
('Carolina', 'Navarro', 'activo', 'carolina123', 'Diseñadora', 990.00, '2023-06-09 09:25:00', 3),
('Tomás', 'Suárez', 'activo', 'tomas123', 'Programador', 1275.00, '2021-09-22 08:15:00', 1),
('Elena', 'Campos', 'activo', 'elena123', 'Supervisora', 1310.00, '2020-03-17 09:00:00', 2);

# TABLA LOGIN
CREATE TABLE IF NOT EXISTS Login (
    id INT AUTO_INCREMENT PRIMARY KEY,
    usuario_id INT NOT NULL,
    fecha_hora_login DATETIME DEFAULT CURRENT_TIMESTAMP,
    estado_login ENUM('exitoso', 'fallido') DEFAULT 'exitoso',
    FOREIGN KEY (usuario_id) REFERENCES Usuarios(id)
);

-- Simulación de 100 logins
INSERT INTO Login (usuario_id, fecha_hora_login, estado_login)
SELECT
    FLOOR(1 + (RAND() * 20)) AS usuario_id, -- usuario aleatorio entre 1 y 20
    DATE_ADD('2024-01-01 08:00:00', INTERVAL FLOOR(RAND()*365) DAY) AS fecha_hora_login,
    IF(RAND() > 0.8, 'fallido', 'exitoso') AS estado_login  -- 20% fallidos, 80% exitosos
FROM
    (SELECT 1 UNION ALL SELECT 2 UNION ALL SELECT 3 UNION ALL SELECT 4 UNION ALL SELECT 5
     UNION ALL SELECT 6 UNION ALL SELECT 7 UNION ALL SELECT 8 UNION ALL SELECT 9 UNION ALL SELECT 10) t1,
    (SELECT 1 UNION ALL SELECT 2 UNION ALL SELECT 3 UNION ALL SELECT 4 UNION ALL SELECT 5
     UNION ALL SELECT 6 UNION ALL SELECT 7 UNION ALL SELECT 8 UNION ALL SELECT 9 UNION ALL SELECT 10) t2
LIMIT 100;

# TABLA FIDELIZACION
CREATE TABLE IF NOT EXISTS Fidelizacion (
    id INT AUTO_INCREMENT PRIMARY KEY,
    usuario_id INT,  -- columna que referencia Usuarios(id)
    perfil_id INT,
    fecha_actividad DATE,
    tipo_actividad VARCHAR(100),
    descripcion_actividad VARCHAR (100),
    puntos_otorgados_por_actividad INT,
    FOREIGN KEY (usuario_id) REFERENCES Usuarios(id),
    FOREIGN KEY (perfil_id) REFERENCES Perfil(id)
);

SET @inicio = '2024-01-01';

INSERT INTO Fidelizacion (usuario_id, perfil_id, fecha_actividad, tipo_actividad, descripcion_actividad, puntos_otorgados_por_actividad)
SELECT 
    u.id AS usuario_id,
    FLOOR(1 + RAND() * 10) AS perfil_id,
    DATE_ADD(@inicio, INTERVAL FLOOR(RAND()*365) DAY) AS fecha_actividad,
    'Actividad Mensual' AS tipo_actividad,
    'Simulada' AS descripcion_actividad,
    FLOOR(10 + RAND()*90) AS puntos_otorgados_por_actividad
FROM Usuarios u
CROSS JOIN (
    SELECT 1 UNION ALL SELECT 2 UNION ALL SELECT 3 UNION ALL SELECT 4 
    UNION ALL SELECT 5 UNION ALL SELECT 6 UNION ALL SELECT 7 UNION ALL SELECT 8
    UNION ALL SELECT 9 UNION ALL SELECT 10 UNION ALL SELECT 11 UNION ALL SELECT 12
    UNION ALL SELECT 13 UNION ALL SELECT 14 UNION ALL SELECT 15 UNION ALL SELECT 16
    UNION ALL SELECT 17 UNION ALL SELECT 18 UNION ALL SELECT 19 UNION ALL SELECT 20
    UNION ALL SELECT 21 UNION ALL SELECT 22 UNION ALL SELECT 23 UNION ALL SELECT 24
) t;

-- ============================================
-- 5️⃣ Calcular puntos acumulados por usuario
-- ============================================
SELECT 
    u.id AS usuario_id,
    u.nombre,
    u.apellido,
    COALESCE(SUM(f.puntos_otorgados_por_actividad),0) AS puntos_acumulados
FROM Usuarios u
LEFT JOIN Fidelizacion f ON u.id = f.usuario_id
GROUP BY u.id, u.nombre, u.apellido
ORDER BY puntos_acumulados DESC;

# VISTAS DEMEPENOS POR CADA COLABORADOR
CREATE OR REPLACE VIEW v_DesempenoColaboradores AS
SELECT
    CONCAT(u.nombre, ' ', u.apellido) AS nombre_completo,
    u.cargo,
    u.salario,
    u.fecha_ingreso,
    COALESCE(SUM(f.puntos_otorgados_por_actividad),0) AS total_puntos_delizacion_acumulados,
    COALESCE(AVG(f.puntos_otorgados_por_actividad),0) AS promedio_puntos_por_actividad,
    CASE 
        WHEN COALESCE(SUM(f.puntos_otorgados_por_actividad),0) > 500 THEN 'Excelente'
        WHEN COALESCE(SUM(f.puntos_otorgados_por_actividad),0) BETWEEN 200 AND 500 THEN 'Bueno'
        ELSE 'Regular'
    END AS estado_delizacion,
    DATEDIFF(CURRENT_DATE, MAX(l.fecha_hora_login)) AS dias_desde_ultimo_login
FROM Usuarios u
LEFT JOIN Fidelizacion f ON u.id = f.usuario_id
LEFT JOIN Login l ON u.id = l.usuario_id AND l.estado_login = 'exitoso'
GROUP BY u.id, u.nombre, u.apellido, u.cargo, u.salario, u.fecha_ingreso;

# VISTAS ACTIVIDAD POR PERFIL
CREATE OR REPLACE VIEW v_actividadesPorPerl AS
SELECT
    p.nombre_perfil AS nombre_perl,
    p.descripcion_perfil AS descripcion_perl,
    COUNT(DISTINCT u.id) AS cantidad_usuarios_con_este_perl,
    COUNT(f.id) AS total_actividades_participadas_por_perl,
    IFNULL(SUM(f.puntos_otorgados_por_actividad)/COUNT(DISTINCT u.id),0) AS promedio_puntos_por_usuario_en_este_perl,
    (COUNT(f.id)/(SELECT COUNT(*) FROM Fidelizacion))*100 AS porcentaje_participacion_total
FROM Perfil p
LEFT JOIN Usuarios u ON p.id = u.perfil_id
LEFT JOIN Fidelizacion f ON u.id = f.usuario_id
GROUP BY p.id, p.nombre_perfil, p.descripcion_perfil;

CREATE OR REPLACE VIEW v_historialLoginDetallado AS
SELECT
    u.nombre AS nombre_usuario,
    u.apellido AS apellido_usuario,
    u.cargo AS cargo_usuario,
    l.fecha_hora_login,
    l.estado_login,
    TIMESTAMPDIFF(MINUTE, 
        LAG(l.fecha_hora_login) OVER(PARTITION BY u.id ORDER BY l.fecha_hora_login),
        l.fecha_hora_login
    ) AS tiempo_desde_anterior_login
FROM Login l
JOIN Usuarios u ON l.usuario_id = u.id
ORDER BY u.id, l.fecha_hora_login;
