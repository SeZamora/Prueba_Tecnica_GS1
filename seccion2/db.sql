USE prueba_gs1;

CREATE TABLE IF NOT EXISTS empleado (
id_empleado INT PRIMARY KEY NOT NULL AUTO_INCREMENT,
nombre_empleado VARCHAR(150) NOT NULL
);

CREATE TABLE IF NOT EXISTS departamento(
id_departamento INT PRIMARY KEY NOT NULL AUTO_INCREMENT,
nombre_departamento VARCHAR(150) NOT NULL
);

CREATE TABLE IF NOT EXISTS movimiento_empleado (
id_movimiento INT PRIMARY KEY NOT NULL AUTO_INCREMENT,
fecha_movimiento DATE NOT NULL,
tipo_movimiento ENUM('ALTA', 'BAJA', 'CAMBIO_PUESTO', 'CAMBIO_DEPTO') NOT NULL,
salario DECIMAL(10,2) NOT NULL,
id_empleado INT NOT NULL,
id_departamento INT NOT NULL,

FOREIGN KEY (id_empleado) REFERENCES empleado(id_empleado),
FOREIGN KEY (id_departamento) REFERENCES departamento(id_departamento)
);