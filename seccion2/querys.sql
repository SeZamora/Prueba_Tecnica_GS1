-- 1. Sueldo Actual de cada empleado
SELECT e.nombre_empleado, m.salario, m.fecha_movimiento AS ultimo_movimiento
FROM movimiento_empleado m
INNER JOIN empleado e ON e.id_empleado = m.id_empleado
WHERE m.fecha_movimiento = (
    SELECT MAX(fecha_movimiento)
    FROM movimiento_empleado
    WHERE id_empleado = m.id_empleado
);

-- 2. Historia de sueldo
SELECT e.nombre_empleado, m.tipo_movimiento, m.fecha_movimiento, m.salario 
FROM movimiento_empleado m 
INNER JOIN empleado e ON e.id_empleado = m.id_empleado
WHERE m.id_empleado = 2
ORDER BY m.fecha_movimiento DESC;

-- 3. Promedio salio departamento y mes
SET @anio = 2025;
SELECT sub.nombre_departamento, sub.mes, AVG(sub.salario_activo) as salario_promedio_mensual
FROM ( 
	SELECT meses.mes, emp.id_empleado,
        (SELECT m.salario 
         FROM movimiento_empleado m 
         WHERE m.id_empleado = emp.id_empleado AND m.fecha_movimiento <= LAST_DAY(CONCAT(@anio, '-', meses.mes, '-01'))
         ORDER BY m.fecha_movimiento DESC 
         LIMIT 1) as salario_activo,
         
        (SELECT d.nombre_departamento
         FROM movimiento_empleado m 
         JOIN departamento d ON m.id_departamento = d.id_departamento
         WHERE m.id_empleado = emp.id_empleado 
           AND m.fecha_movimiento <= LAST_DAY(CONCAT(@anio, '-', meses.mes, '-01'))
         ORDER BY m.fecha_movimiento DESC 
         LIMIT 1) as nombre_departamento,
         
		(SELECT m.tipo_movimiento
         FROM movimiento_empleado m 
         WHERE m.id_empleado = emp.id_empleado 
           AND m.fecha_movimiento <= LAST_DAY(CONCAT(@anio, '-', meses.mes, '-01'))
         ORDER BY m.fecha_movimiento DESC 
         LIMIT 1) as ultimo_estado
         
    FROM 
        (SELECT 1 as mes UNION SELECT 2 UNION SELECT 3 UNION SELECT 4 
         UNION SELECT 5 UNION SELECT 6 UNION SELECT 7 UNION SELECT 8 
         UNION SELECT 9 UNION SELECT 10 UNION SELECT 11 UNION SELECT 12) as meses
    CROSS JOIN empleado emp
) as sub
WHERE sub.ultimo_estado != 'BAJA' 
GROUP BY sub.nombre_departamento, sub.mes
ORDER BY sub.nombre_departamento;



-- 4. cambio de departamento ultimos 24 meses
SELECT e.nombre_empleado, COUNT(*) as cantidad_cambios
FROM movimiento_empleado m
JOIN empleado e ON m.id_empleado = e.id_empleado
WHERE m.tipo_movimiento = 'CAMBIO_DEPTO' AND m.fecha_movimiento >= DATE_SUB(NOW(), INTERVAL 24 MONTH)
GROUP BY e.id_empleado
HAVING COUNT(*) > 3;
