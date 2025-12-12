CREATE TABLE empleado (
    id_empleado INT NOT NULL AUTO_INCREMENT,
    nombre VARCHAR(250) NOT NULL,
    apellido VARCHAR(250) NOT NULL,
    usuario VARCHAR(50) NOT NULL,
    clave VARCHAR(500) NOT NULL,
    activo BOOLEAN NOT NULL DEFAULT TRUE,
    PRIMARY KEY (id_empleado)
) ENGINE=InnoDB;

CREATE TABLE departamento (
    id_departamento INT NOT NULL AUTO_INCREMENT,
    nombre VARCHAR(50) NOT NULL,
    id_jefe INT,
    PRIMARY KEY (id_departamento),
    CONSTRAINT empleado_departamento_FK FOREIGN KEY (id_jefe) REFERENCES empleado(id_empleado)
) ENGINE=InnoDB;

CREATE TABLE tipo_contrato (
    id_tpcontrato INT NOT NULL AUTO_INCREMENT,
    nombre VARCHAR(50) NOT NULL,
    PRIMARY KEY (id_tpcontrato)
) ENGINE=InnoDB;

CREATE TABLE unidad_organizacional (
    id_unidad INT NOT NULL AUTO_INCREMENT,
    nombre VARCHAR(50) NOT NULL,
    PRIMARY KEY (id_unidad)
) ENGINE=InnoDB;

CREATE TABLE puesto (
    id_puesto INT NOT NULL AUTO_INCREMENT,
    nombre VARCHAR(50) NOT NULL,
    id_unidad INT NOT NULL,
    PRIMARY KEY (id_puesto),
    CONSTRAINT puesto_unidad_organizacional_FK FOREIGN KEY (id_unidad) REFERENCES unidad_organizacional (id_unidad)
) ENGINE=InnoDB;

CREATE TABLE salario_empleado (
    id_salario INT NOT NULL AUTO_INCREMENT,
    salario DECIMAL(10,2) NOT NULL,
    fecha_inicio DATE NOT NULL,
    fecha_final DATE,
    id_empleado INT NOT NULL,
    PRIMARY KEY (id_salario),
    CONSTRAINT salario_empleado_empleado_FK FOREIGN KEY (id_empleado) REFERENCES empleado (id_empleado)
) ENGINE=InnoDB;

CREATE TABLE subdireccion (
    id_subdireccion INT NOT NULL AUTO_INCREMENT,
    nombre VARCHAR(50) NOT NULL,
    id_departamento INT NOT NULL,
    PRIMARY KEY (id_subdireccion),
    CONSTRAINT subdireccion_departamento_FK FOREIGN KEY (id_departamento) REFERENCES departamento (id_departamento)
) ENGINE=InnoDB;

CREATE TABLE contrato_empleado (
    id_contrato INT NOT NULL AUTO_INCREMENT,
    fecha_inicio DATE NOT NULL,
    fecha_fin DATE,
    activo Boolean NOT NULL DEFAULT TRUE,
    id_subdireccion INT NOT NULL,
    id_tpcontrato INT NOT NULL,
    id_empleado INT NOT NULL,
    id_departamento INT NOT NULL,
    id_puesto INT NOT NULL,
    id_salario INT NOT NULL,
    
    PRIMARY KEY (id_contrato),
    CONSTRAINT contrado_empleado_subdireccion_FK FOREIGN KEY (id_subdireccion) REFERENCES subdireccion (id_subdireccion),
    CONSTRAINT contrado_empleado_tipo_contrato_FK FOREIGN KEY (id_tpcontrato) REFERENCES tipo_contrato (id_tpcontrato),
    CONSTRAINT contrado_empleado_empleado_FK FOREIGN KEY (id_empleado) REFERENCES empleado (id_empleado),
    CONSTRAINT contrado_empleado_departamento_FK FOREIGN KEY (id_departamento) REFERENCES departamento (id_departamento),
    CONSTRAINT contrado_empleado_puesto_FK FOREIGN KEY (id_puesto) REFERENCES puesto (id_puesto),
    CONSTRAINT contrado_empleado_salario_empleado_FK FOREIGN KEY (id_salario) REFERENCES salario_empleado (id_salario)
) ENGINE=InnoDB;

CREATE TABLE historial_movimientos (
    id_historial INT NOT NULL AUTO_INCREMENT,
    fecha_cambio DATE NOT NULL,
    id_empleado INT NOT NULL,
    id_puesto_anterior INT NOT NULL,
    id_puesto_nuevo INT NOT NULL,
    id_departamento_anterior INT NOT NULL,
    id_departamento_nuevo INT NOT NULL,
    PRIMARY KEY (id_historial),
    CONSTRAINT historial_movimientos_empleado_FK FOREIGN KEY (id_empleado) REFERENCES empleado (id_empleado),
    CONSTRAINT historial_movimientos_puesto_FK FOREIGN KEY (id_puesto_anterior) REFERENCES puesto (id_puesto),
    CONSTRAINT historial_movimientos_puesto_FKv1 FOREIGN KEY (id_puesto_nuevo) REFERENCES puesto (id_puesto),
    CONSTRAINT historial_movimientos_departamento_FK FOREIGN KEY (id_departamento_anterior) REFERENCES departamento (id_departamento),
    CONSTRAINT historial_movimientos_departamento_FKv1 FOREIGN KEY (id_departamento_nuevo) REFERENCES departamento (id_departamento)
) ENGINE=InnoDB;

CREATE TABLE actuaciones_usuario (
    id_movimiento INT NOT NULL AUTO_INCREMENT,
    tabla_afectada VARCHAR(50) NOT NULL,
    tipo_actuacion VARCHAR(50) NOT NULL,
    id_registro_afectado INT NOT NULL,
    fecha_movimiento DATETIME NOT NULL,
    id_empleado INT NOT NULL,
    PRIMARY KEY (id_movimiento),
    CONSTRAINT actuaciones_usuario_empleado_FK FOREIGN KEY (id_empleado) REFERENCES empleado (id_empleado)
) ENGINE=InnoDB;
