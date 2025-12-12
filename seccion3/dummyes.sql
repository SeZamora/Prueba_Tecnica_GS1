INSERT INTO empleado (nombre, apellido, usuario, clave, activo) VALUES
('Carlos',   'López',     'clopez',   '1234', TRUE),
('María',    'Pérez',     'mperez',   'abcd', TRUE),
('Juan',     'Martínez',  'jmartinez','pass', TRUE),
('Ana',      'Gómez',     'agomez',   'test', TRUE),
('Luis',     'Herrera',   'lherrera', '1234', TRUE),
('Elena',    'Castillo',  'ecastillo','abcd', TRUE),
('Miguel',   'Rivera',    'mrivera',  'pass', TRUE),
('Sara',     'Mendoza',   'smendoza', 'test', TRUE),
('Roberto',  'Torres',    'rtorres',  'xyz123', TRUE),
('Patricia', 'López',     'plopez',   'clave01', TRUE);


INSERT INTO departamento (nombre, id_jefe) VALUES
('Recursos Humanos', 1),
('Tecnología', 2),
('Finanzas', 3);

INSERT INTO unidad_organizacional (nombre) VALUES
('Unidad Funcional'),
('Unidad Operativa');

INSERT INTO puesto (nombre, id_unidad) VALUES
('Asistente Administrativo', 1),
('Operador de Planta', 2),
('Desarrollador Junior', 1),
('Desarrollador Senior', 1),
('Analista Financiero', 1),
('Soporte Técnico', 2),
('Coordinador Administrativo', 1);

-- =======================================================
-- 5) TIPOS DE CONTRATO
-- =======================================================
INSERT INTO tipo_contrato (nombre) VALUES
('Temporal'),
('Indefinido'),
('Por Proyecto');


INSERT INTO subdireccion (nombre, id_departamento) VALUES
('Administración Central', 1),
('Infraestructura TI', 2),
('Contabilidad General', 3);


INSERT INTO salario_empleado (salario, fecha_inicio, fecha_final, id_empleado) VALUES
(4800.00, '2024-12-15', '2025-05-31', 1),
(5000.00, '2025-06-01', '2025-10-31', 1),
(5200.00, '2025-11-01', NULL,        1);


INSERT INTO salario_empleado (salario, fecha_inicio, fecha_final, id_empleado) VALUES
(4600.00, '2024-12-15', '2025-05-31', 2),
(4800.00, '2025-06-01', '2025-10-31', 2),
(5100.00, '2025-11-01', NULL,        2);


INSERT INTO salario_empleado (salario, fecha_inicio, fecha_final, id_empleado) VALUES
(5000.00, '2024-12-15', '2025-04-30', 3),
(5200.00, '2025-05-01', '2025-10-31', 3),
(5400.00, '2025-11-01', NULL,        3);

-- Empleado 4 (Ana Gómez)
INSERT INTO salario_empleado (salario, fecha_inicio, fecha_final, id_empleado) VALUES
(4200.00, '2024-12-15', '2025-07-31', 4),
(4500.00, '2025-08-01', NULL,        4);


INSERT INTO salario_empleado (salario, fecha_inicio, fecha_final, id_empleado) VALUES
(3900.00, '2024-12-15', '2025-03-31', 5),
(4100.00, '2025-04-01', '2025-10-31', 5),
(4300.00, '2025-11-01', NULL,        5);


INSERT INTO salario_empleado (salario, fecha_inicio, fecha_final, id_empleado) VALUES
(5800.00, '2024-12-15', '2025-06-30', 6),
(6000.00, '2025-07-01', NULL,        6);


INSERT INTO salario_empleado (salario, fecha_inicio, fecha_final, id_empleado) VALUES
(3600.00, '2024-12-15', '2025-05-31', 7),
(3900.00, '2025-06-01', '2025-10-31', 7),
(4200.00, '2025-11-01', NULL,        7);


INSERT INTO salario_empleado (salario, fecha_inicio, fecha_final, id_empleado) VALUES
(7000.00, '2024-12-15', '2025-10-31', 8),
(7200.00, '2025-11-01', NULL,        8);


INSERT INTO salario_empleado (salario, fecha_inicio, fecha_final, id_empleado) VALUES
(4500.00, '2024-12-15', '2025-05-31', 9),
(4650.00, '2025-06-01', '2025-10-31', 9),
(4750.00, '2025-11-01', NULL,        9);


INSERT INTO salario_empleado (salario, fecha_inicio, fecha_final, id_empleado) VALUES
(5100.00, '2024-12-15', '2025-06-30', 10),
(5300.00, '2025-07-01', NULL,        10);



INSERT INTO contrato_empleado (
    fecha_inicio, fecha_fin, activo, id_subdireccion, id_tpcontrato, id_empleado, id_departamento, id_puesto, id_salario
)
VALUES

('2024-12-15', NULL, TRUE, 1, 2, 1, 1, 1,
    (SELECT id_salario FROM salario_empleado WHERE id_empleado = 1 AND fecha_final IS NULL ORDER BY fecha_inicio DESC LIMIT 1)
),

-- María (TI, Soporte Técnico)
('2024-12-15', NULL, TRUE, 2, 2, 2, 2, 6,
    (SELECT id_salario FROM salario_empleado WHERE id_empleado = 2 AND fecha_final IS NULL ORDER BY fecha_inicio DESC LIMIT 1)
),

-- Juan (Finanzas, Analista Financiero)
('2024-12-15', NULL, TRUE, 3, 2, 3, 3, 5,
    (SELECT id_salario FROM salario_empleado WHERE id_empleado = 3 AND fecha_final IS NULL ORDER BY fecha_inicio DESC LIMIT 1)
),

-- Ana (RRHH, Coordinador Administrativo)
('2025-08-01', NULL, TRUE, 1, 1, 4, 1, 7,
    (SELECT id_salario FROM salario_empleado WHERE id_empleado = 4 AND fecha_final IS NULL ORDER BY fecha_inicio DESC LIMIT 1)
),


('2025-04-01', NULL, TRUE, 1, 1, 5, 1, 2,
    (SELECT id_salario FROM salario_empleado WHERE id_empleado = 5 AND fecha_final IS NULL ORDER BY fecha_inicio DESC LIMIT 1)
),


('2025-07-01', NULL, TRUE, 2, 2, 6, 2, 4,
    (SELECT id_salario FROM salario_empleado WHERE id_empleado = 6 AND fecha_final IS NULL ORDER BY fecha_inicio DESC LIMIT 1)
),


('2025-06-01', NULL, TRUE, 2, 3, 7, 2, 3,
    (SELECT id_salario FROM salario_empleado WHERE id_empleado = 7 AND fecha_final IS NULL ORDER BY fecha_inicio DESC LIMIT 1)
),


('2025-11-01', NULL, TRUE, 3, 2, 8, 3, 4,
    (SELECT id_salario FROM salario_empleado WHERE id_empleado = 8 AND fecha_final IS NULL ORDER BY fecha_inicio DESC LIMIT 1)
),


('2024-12-15', NULL, TRUE, 3, 1, 9, 3, 1,
    (SELECT id_salario FROM salario_empleado WHERE id_empleado = 9 AND fecha_final IS NULL ORDER BY fecha_inicio DESC LIMIT 1)
),


('2025-07-01', NULL, TRUE, 1, 2, 10, 1, 3,
    (SELECT id_salario FROM salario_empleado WHERE id_empleado = 10 AND fecha_final IS NULL ORDER BY fecha_inicio DESC LIMIT 1)
)
;

