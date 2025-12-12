SELECT e.id_empleado, e.nombre, e.apellido, s.salario
FROM empleado e
JOIN salario_empleado s
  ON s.id_empleado = e.id_empleado
  AND s.fecha_final IS NULL
WHERE e.activo = TRUE
ORDER BY s.salario DESC;

SELECT id_empleado, nombre, apellido
FROM empleado
ORDER BY apellido DESC, nombre ASC;

SELECT d.id_departamento, d.nombre AS departamento, e.id_empleado, e.nombre, e.apellido
FROM contrato_empleado ce
JOIN departamento d ON d.id_departamento = ce.id_departamento
JOIN empleado e ON e.id_empleado = ce.id_empleado
WHERE ce.activo = TRUE
ORDER BY d.id_departamento;

SELECT e.id_empleado, e.nombre, e.apellido, AVG(s.salario) AS promedio_12_meses
FROM salario_empleado s
JOIN empleado e ON e.id_empleado = s.id_empleado
JOIN (
    SELECT se.id_empleado
    FROM salario_empleado se
    WHERE se.fecha_final IS NULL
      AND se.salario = (
          SELECT MIN(salario) FROM salario_empleado WHERE fecha_final IS NULL
      )
) AS empleados_min ON empleados_min.id_empleado = s.id_empleado
WHERE s.fecha_inicio >= DATE_SUB(CURDATE(), INTERVAL 12 MONTH)
GROUP BY e.id_empleado, e.nombre, e.apellido;

SELECT e.id_empleado, e.nombre, e.apellido, AVG(s.salario) AS promedio_12_meses
FROM salario_empleado s
JOIN empleado e ON e.id_empleado = s.id_empleado
WHERE s.fecha_inicio >= DATE_SUB(CURDATE(), INTERVAL 12 MONTH)
GROUP BY e.id_empleado, e.nombre
HAVING AVG(s.salario) = (
    SELECT 
        MIN(promedio_individual)
    FROM (
        SELECT 
            AVG(s2.salario) AS promedio_individual
        FROM salario_empleado s2
        WHERE s2.fecha_inicio >= DATE_SUB(CURDATE(), INTERVAL 12 MONTH)
        GROUP BY s2.id_empleado
    ) AS promedios
);

SELECT d.id_departamento, d.nombre AS departamento, CONCAT(j.nombre, ' ', j.apellido) AS jefe, CONCAT(e.nombre, ' ', e.apellido) AS empleados
FROM departamento d
LEFT JOIN empleado j ON j.id_empleado = d.id_jefe
LEFT JOIN contrato_empleado ce ON ce.id_departamento = d.id_departamento AND ce.activo = TRUE
LEFT JOIN empleado e ON e.id_empleado = ce.id_empleado
ORDER BY d.id_departamento;
