DELIMITER $$
-- EMPLEADO
CREATE TRIGGER trg_empleado_insert
AFTER INSERT ON empleado
FOR EACH ROW
BEGIN
    INSERT INTO actuaciones_usuario (
        tabla_afectada,
        tipo_actuacion,
        id_registro_afectado,
        fecha_movimiento,
        id_empleado
    )
    VALUES (
        'empleado',
        'INSERT',
        NEW.id_empleado,
        NOW(),
        @id_empleado_sesion
    );
END$$

CREATE TRIGGER trg_empleado_update
AFTER UPDATE ON empleado
FOR EACH ROW
BEGIN
    INSERT INTO actuaciones_usuario (
        tabla_afectada,
        tipo_actuacion,
        id_registro_afectado,
        fecha_movimiento,
        id_empleado
    )
    VALUES (
        'empleado',
        'UPDATE',
        NEW.id_empleado,
        NOW(),
        @id_empleado_sesion
    );
END$$

-- CONTRATO EMPLEADO
CREATE TRIGGER trg_salario_cerrar_anterior
AFTER INSERT ON salario_empleado
FOR EACH ROW
BEGIN
  DECLARE last_id INT;

  SELECT id_salario
  INTO last_id
  FROM salario_empleado
  WHERE id_empleado = NEW.id_empleado
    AND fecha_final IS NULL
    AND id_salario <> NEW.id_salario
  ORDER BY fecha_inicio DESC
  LIMIT 1;

  IF last_id IS NOT NULL THEN
    UPDATE salario_empleado
    SET fecha_final = NEW.fecha_inicio
    WHERE id_salario = last_id;
  END IF;
END$$

CREATE TRIGGER trg_contrato_update
AFTER UPDATE ON contrato_empleado
FOR EACH ROW
BEGIN
    INSERT INTO actuaciones_usuario (
        tabla_afectada,
        tipo_actuacion,
        id_registro_afectado,
        fecha_movimiento,
        id_empleado
    )
    VALUES (
        'contrato_empleado',
        'UPDATE',
        NEW.id_contrato,
        NOW(),
        @id_empleado_sesion
    );
END$$


CREATE TRIGGER trg_contrato_historial_movimiento
AFTER UPDATE ON contrato_empleado
FOR EACH ROW
BEGIN
    IF OLD.id_puesto <> NEW.id_puesto
       OR OLD.id_departamento <> NEW.id_departamento THEN

        INSERT INTO historial_movimientos (
            fecha_cambio,
            id_empleado,
            id_puesto_anterior,
            id_puesto_nuevo,
            id_departamento_anterior,
            id_departamento_nuevo
        )
        VALUES (
            CURDATE(),
            NEW.id_empleado,
            OLD.id_puesto,
            NEW.id_puesto,
            OLD.id_departamento,
            NEW.id_departamento
        );
    END IF;
END$$

CREATE TRIGGER trg_contrato_historial_movimiento_insert
AFTER INSERT ON contrato_empleado
FOR EACH ROW
BEGIN
    DECLARE v_puesto_anterior INT;
    DECLARE v_departamento_anterior INT;


    SELECT id_puesto, id_departamento
    INTO v_puesto_anterior, v_departamento_anterior
    FROM contrato_empleado
    WHERE id_empleado = NEW.id_empleado
      AND id_contrato <> NEW.id_contrato
    ORDER BY fecha_inicio DESC
    LIMIT 1;

    IF v_puesto_anterior IS NOT NULL THEN
        IF v_puesto_anterior <> NEW.id_puesto
           OR v_departamento_anterior <> NEW.id_departamento THEN

            INSERT INTO historial_movimientos (
                fecha_cambio,
                id_empleado,
                id_puesto_anterior,
                id_puesto_nuevo,
                id_departamento_anterior,
                id_departamento_nuevo
            )
            VALUES (
                CURDATE(),
                NEW.id_empleado,
                v_puesto_anterior,
                NEW.id_puesto,
                v_departamento_anterior,
                NEW.id_departamento
            );
        END IF;
    END IF;

END$$


DELIMITER ;

