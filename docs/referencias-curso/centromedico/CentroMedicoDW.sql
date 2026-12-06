-- Script del Data Warehouse CentroMedicoDW (esquema en estrella)

DROP TABLE IF EXISTS factatencionesmedicas;
DROP TABLE IF EXISTS dimtiempo;
DROP TABLE IF EXISTS dimpaciente;
DROP TABLE IF EXISTS dimmedico;
DROP TABLE IF EXISTS dimconsultorios;
DROP TABLE IF EXISTS dimdiagnostico;

-- Dimension tiempo (la clave es la fecha en formato AAAAMMDD)
CREATE TABLE dimtiempo (
    id_tiempo_sk  INT PRIMARY KEY,
    fecha         DATE        NOT NULL,
    anio          INT         NOT NULL,
    nombre_mes    VARCHAR(15) NOT NULL
);

-- Dimension paciente
CREATE TABLE dimpaciente (
    id_paciente_sk   INT PRIMARY KEY,
    id_paciente_bk   INT          NOT NULL,
    nombre_completo  VARCHAR(100) NOT NULL,
    rango_edad       VARCHAR(25)  NOT NULL
);

-- Dimension medico (incluye la especialidad)
CREATE TABLE dimmedico (
    id_medico_sk         INT PRIMARY KEY,
    id_medico_bk         INT          NOT NULL,
    nombre_completo      VARCHAR(100) NOT NULL,
    nombre_especialidad  VARCHAR(100) NOT NULL
);

-- Dimension consultorio
CREATE TABLE dimconsultorios (
    id_consultorio_sk  INT PRIMARY KEY,
    id_consultorio_bk  INT         NOT NULL,
    numero_sala        VARCHAR(10) NOT NULL,
    piso               INT         NOT NULL
);

-- Dimension diagnostico
CREATE TABLE dimdiagnostico (
    id_diagnostico_sk      INT PRIMARY KEY,
    diagnostico_principal  TEXT NOT NULL
);

-- Tabla de hechos: una fila por cada cita atendida
CREATE TABLE factatencionesmedicas (
    id_hecho                         SERIAL PRIMARY KEY,
    id_tiempo_sk                     INT NOT NULL,
    id_paciente_sk                   INT NOT NULL,
    id_medico_sk                     INT NOT NULL,
    id_consultorio_sk                INT NOT NULL,
    id_diagnostico_sk                INT NOT NULL,
    ingresos_generados               NUMERIC(10,2) NOT NULL,
    cantidad_medicamentos_recetados  INT NOT NULL
);
