-- Crear la base de datos
CREATE DATABASE escuela_deportiva;
USE escuela_deportiva;

-- ================================
-- TABLAS PRINCIPALES
-- ================================

-- Tabla Persona
CREATE TABLE Persona (
    id_persona INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(50) NOT NULL,
    apellido VARCHAR(50) NOT NULL,
    correo VARCHAR(100) UNIQUE,
    telefono VARCHAR(20),
    direccion VARCHAR(100)
);

-- Tabla Profesor
CREATE TABLE Profesor (
    id_profesor INT AUTO_INCREMENT PRIMARY KEY,
    id_persona INT NOT NULL,
    FOREIGN KEY (id_persona) REFERENCES Persona(id_persona)
);

-- Tabla Sede
CREATE TABLE Sede (
    id_sede INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL
);

-- Tabla Alumno
CREATE TABLE Alumno (
    id_alumno INT AUTO_INCREMENT PRIMARY KEY,
    id_persona INT NOT NULL,
    id_sede_principal INT,
    FOREIGN KEY (id_persona) REFERENCES Persona(id_persona),
    FOREIGN KEY (id_sede_principal) REFERENCES Sede(id_sede)
);

-- Tabla Clase
CREATE TABLE Clase (
    id_clase INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    id_profesor INT NOT NULL,
    FOREIGN KEY (id_profesor) REFERENCES Profesor(id_profesor)
);

-- Tabla Pago
CREATE TABLE Pago (
    id_pago INT AUTO_INCREMENT PRIMARY KEY,
    id_alumno INT NOT NULL,
    monto DECIMAL(10,2) NOT NULL,
    fecha_pago DATE NOT NULL,
    estado VARCHAR(20) NOT NULL,
    FOREIGN KEY (id_alumno) REFERENCES Alumno(id_alumno)
);

-- Tabla Asistencia
CREATE TABLE Asistencia (
    id_asistencia INT AUTO_INCREMENT PRIMARY KEY,
    id_alumno INT NOT NULL,
    id_clase INT NOT NULL,
    fecha DATE NOT NULL,
    FOREIGN KEY (id_alumno) REFERENCES Alumno(id_alumno),
    FOREIGN KEY (id_clase) REFERENCES Clase(id_clase)
);

-- ================================
-- TABLAS DE RELACIÓN (N:N)
-- ================================

-- Relación muchos a muchos entre Alumno y Clase
CREATE TABLE Alumno_Clase (
    id_alumno INT NOT NULL,
    id_clase INT NOT NULL,
    PRIMARY KEY (id_alumno, id_clase),
    FOREIGN KEY (id_alumno) REFERENCES Alumno(id_alumno),
    FOREIGN KEY (id_clase) REFERENCES Clase(id_clase)
);

-- Relación muchos a muchos entre Asistencia y Profesor
CREATE TABLE Asistencia_Profesor (
    id_asistencia INT NOT NULL,
    id_profesor INT NOT NULL,
    PRIMARY KEY (id_asistencia, id_profesor),
    FOREIGN KEY (id_asistencia) REFERENCES Asistencia(id_asistencia),
    FOREIGN KEY (id_profesor) REFERENCES Profesor(id_profesor)
);
