
INSERT INTO departamento (nombre_departamento) VALUES
('Tecnología'),      
('Recursos Humanos'), 
('Ventas'),           
('Gerencia');        

INSERT INTO empleado (nombre_empleado) VALUES
('Juan Pérez'),  
('Pedro Sanchez'),       
('Maria Lopez'),       
('Carlos Zamora'),          
('Ana Montes');            

INSERT INTO movimiento_empleado (fecha_movimiento, tipo_movimiento, salario, id_empleado, id_departamento) VALUES
('2022-01-15', 'ALTA', 3500.00, 1, 1),
('2023-01-20', 'CAMBIO_PUESTO', 4000.00, 1, 1),
('2024-02-10', 'CAMBIO_PUESTO', 4500.00, 1, 1),
('2025-01-05', 'CAMBIO_PUESTO', 5000.00, 1, 1),
('2024-01-10', 'ALTA', 4000.00, 2, 1), 
('2024-03-15', 'CAMBIO_DEPTO', 4000.00, 2, 3),
('2024-07-20', 'CAMBIO_DEPTO', 4200.00, 2, 2),
('2025-01-10', 'CAMBIO_DEPTO', 4500.00, 2, 1),
('2025-08-05', 'CAMBIO_DEPTO', 4800.00, 2, 3),
('2024-01-01', 'ALTA', 3000.00, 3, 2),
('2024-04-01', 'CAMBIO_PUESTO', 3200.00, 3, 2), 
('2024-08-01', 'CAMBIO_PUESTO', 3500.00, 3, 2), 
('2025-02-01', 'CAMBIO_PUESTO', 3800.00, 3, 2),
('2025-06-01', 'CAMBIO_PUESTO', 4000.00, 3, 2), 
('2024-01-01', 'ALTA', 6000.00, 4, 1),
('2024-02-01', 'ALTA', 2000.00, 5, 1),
('2024-06-01', 'CAMBIO_PUESTO', 3000.00, 5, 1),
('2024-11-01', 'CAMBIO_DEPTO', 3500.00, 5, 4);