USE master;
GO

-- 1. Borramos la base de datos vieja para no dejar rastro
IF EXISTS (SELECT name FROM sys.databases WHERE name = 'BibliotecaDB')
BEGIN
    ALTER DATABASE BibliotecaDB SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
    DROP DATABASE BibliotecaDB;
END
GO

-- 2. Creamos la base de datos desde cero
CREATE DATABASE BibliotecaDB;
GO

USE BibliotecaDB;
GO

-- 3. Tablas con MATRÍCULA como BIGINT (10 dígitos o más)
CREATE TABLE Alumnos (
    Matricula BIGINT PRIMARY KEY,
    Nombre VARCHAR(100),
    Carrera VARCHAR(100)
);

CREATE TABLE Bibliotecarios (
    IdBibliotecario INT PRIMARY KEY IDENTITY(1,1),
    Usuario VARCHAR(50),
    Contrasena VARCHAR(50)
);

CREATE TABLE Computadoras (
    PcId VARCHAR(10) NOT NULL PRIMARY KEY,
    FueraDeServicio BIT NOT NULL DEFAULT 0
);

CREATE TABLE Libros (
    IdLibro INT PRIMARY KEY IDENTITY(1,1),
    Titulo VARCHAR(150),
    Autor VARCHAR(100),
    Categoria VARCHAR(50),
    CantidadTotal INT,
    Carrera VARCHAR(100),
    FechaAdquisicion DATE
);

CREATE TABLE REGISTRO_ACCESO (
    IdRegistro INT PRIMARY KEY IDENTITY(1,1),
    Matricula_Alumnos BIGINT FOREIGN KEY REFERENCES Alumnos(Matricula),
    FechaHora DATETIME
);

CREATE TABLE Prestamos (
    IdPrestamo INT PRIMARY KEY IDENTITY(1,1),
    Matricula BIGINT FOREIGN KEY REFERENCES Alumnos(Matricula),
    IdLibro INT FOREIGN KEY REFERENCES Libros(IdLibro),
    FechaPrestamo DATETIME,
    FechaDevolucion DATETIME,
    Estado VARCHAR(20),
    IdBibliotecario INT FOREIGN KEY REFERENCES Bibliotecarios(IdBibliotecario)
);

CREATE TABLE ReservaComputadoras (
    Id INT PRIMARY KEY IDENTITY(1,1),
    Fecha DATE,
    HoraInicio TIME,
    HoraFin TIME,
    Estado VARCHAR(20),
    FechaRegistro DATETIME,
    Matricula BIGINT FOREIGN KEY REFERENCES Alumnos(Matricula),
    IdBibliotecario INT FOREIGN KEY REFERENCES Bibliotecarios(IdBibliotecario),
    PcId VARCHAR(10) FOREIGN KEY REFERENCES Computadoras(PcId)
);
GO

-- 4. Vista 'Reservas' que solicita tu ReservaDAO.cs
CREATE VIEW Reservas AS
SELECT 
    r.Id,
    r.PcId,
    r.Matricula,
    a.Nombre,
    a.Carrera,
    r.HoraInicio,
    r.HoraFin,
    r.Fecha,
    r.Estado
FROM ReservaComputadoras r
LEFT JOIN Alumnos a ON r.Matricula = a.Matricula;
GO

-- 5. Insertar datos de prueba iniciales
INSERT INTO Computadoras (PcId, FueraDeServicio) VALUES ('PC-01', 0), ('PC-08', 0);
INSERT INTO Alumnos (Matricula, Nombre, Carrera) VALUES (1234567890, 'Alumno Ejemplo', 'Ingeniería');
GO

USE BibliotecaDB;
GO

-- 1. Si existe como tabla anterior la borramos, y creamos el sinónimo
DROP TABLE IF EXISTS ComputadorasCentroComputo;
GO

-- 2. Le decimos a SQL que 'ComputadorasCentroComputo' apunta a 'Computadoras'
CREATE SYNONYM dbo.ComputadorasCentroComputo FOR dbo.Computadoras;
GO

USE BibliotecaDB;
GO

-- 1. Apodo para 'ReservasComputadoras' (Plural -> Singular)
IF OBJECT_ID('dbo.ReservasComputadoras', 'SN') IS NOT NULL
    DROP SYNONYM dbo.ReservasComputadoras;
GO
CREATE SYNONYM dbo.ReservasComputadoras FOR dbo.ReservaComputadoras;
GO

-- 2. Apodo para 'Reservas' (por si acaso también busca esta vista/tabla)
IF OBJECT_ID('dbo.Reservas', 'SN') IS NOT NULL
    DROP SYNONYM dbo.Reservas;
GO
CREATE SYNONYM dbo.Reservas FOR dbo.ReservaComputadoras;
GO

-- 3. Apodo para 'ComputadorasCentroComputo' (por el error de la pantalla anterior)
IF OBJECT_ID('dbo.ComputadorasCentroComputo', 'SN') IS NOT NULL
    DROP SYNONYM dbo.ComputadorasCentroComputo;
GO
CREATE SYNONYM dbo.ComputadorasCentroComputo FOR dbo.Computadoras;
GO

USE BibliotecaDB;
GO

-- 1. Si existe una tabla o sinónimo previo con este nombre, lo borramos
IF OBJECT_ID('dbo.ReservasComputadoras', 'SN') IS NOT NULL DROP SYNONYM dbo.ReservasComputadoras;
IF OBJECT_ID('dbo.ReservasComputadoras', 'V') IS NOT NULL DROP VIEW dbo.ReservasComputadoras;
IF OBJECT_ID('dbo.Reservas', 'SN') IS NOT NULL DROP SYNONYM dbo.Reservas;
IF OBJECT_ID('dbo.Reservas', 'V') IS NOT NULL DROP VIEW dbo.Reservas;
GO

-- 2. Creamos la VISTA "ReservasComputadoras" que resuelve:
--    a) Junta Alumnos para dar 'Nombre' y 'Carrera'.
--    b) Convierte HoraInicio/HoraFin a TIME para que no choque con 'BETWEEN'.
CREATE VIEW dbo.ReservasComputadoras AS
SELECT 
    r.Id,
    r.PcId,
    r.Matricula,
    a.Nombre,
    a.Carrera,
    CAST(r.HoraInicio AS TIME) AS HoraInicio,
    CAST(r.HoraFin AS TIME) AS HoraFin,
    r.Fecha,
    r.Estado
FROM ReservaComputadoras r
LEFT JOIN Alumnos a ON r.Matricula = a.Matricula;
GO

-- 3. Hacemos que "Reservas" apunte a esta misma vista
CREATE SYNONYM dbo.Reservas FOR dbo.ReservasComputadoras;
GO

USE BibliotecaDB;
GO

-- 1. Eliminamos vistas/sinónimos anteriores para no tener conflictos
IF OBJECT_ID('dbo.ReservasComputadoras', 'SN') IS NOT NULL DROP SYNONYM dbo.ReservasComputadoras;
IF OBJECT_ID('dbo.ReservasComputadoras', 'V') IS NOT NULL DROP VIEW dbo.ReservasComputadoras;
IF OBJECT_ID('dbo.Reservas', 'SN') IS NOT NULL DROP SYNONYM dbo.Reservas;
IF OBJECT_ID('dbo.Reservas', 'V') IS NOT NULL DROP VIEW dbo.Reservas;
DROP TABLE IF EXISTS ReservaComputadoras;
GO

-- 2. Creamos la tabla ReservaComputadoras con DATETIME en las horas
CREATE TABLE ReservaComputadoras (
    Id INT PRIMARY KEY IDENTITY(1,1),
    PcId VARCHAR(10) FOREIGN KEY REFERENCES Computadoras(PcId),
    Matricula BIGINT FOREIGN KEY REFERENCES Alumnos(Matricula),
    HoraInicio DATETIME NOT NULL,  -- <-- Cambiado a DATETIME
    HoraFin DATETIME NOT NULL,     -- <-- Cambiado a DATETIME
    Fecha DATE,
    Estado VARCHAR(20),
    FechaRegistro DATETIME DEFAULT GETDATE(),
    IdBibliotecario INT FOREIGN KEY REFERENCES Bibliotecarios(IdBibliotecario)
);
GO

-- 3. VISTA "ReservasComputadoras" (Junta Alumnos + Reservas)
CREATE VIEW ReservasComputadoras AS
SELECT 
    r.Id,
    r.PcId,
    r.Matricula,
    a.Nombre,
    a.Carrera,
    r.HoraInicio,
    r.HoraFin,
    r.Fecha,
    r.Estado
FROM ReservaComputadoras r
LEFT JOIN Alumnos a ON r.Matricula = a.Matricula;
GO

-- 4. Sinónimo para 'Reservas' por si acaso
CREATE SYNONYM dbo.Reservas FOR dbo.ReservasComputadoras;
GO

USE BibliotecaDB;
GO

-- 1. Eliminamos el trigger si existía previamente
IF OBJECT_ID('dbo.trg_InsertReservas', 'TR') IS NOT NULL 
    DROP TRIGGER dbo.trg_InsertReservas;
GO

-- 2. Creamos el Trigger sobre la Vista "ReservasComputadoras"
CREATE TRIGGER trg_InsertReservas
ON dbo.ReservasComputadoras
INSTEAD OF INSERT
AS
BEGIN
    SET NOCOUNT ON;

  
    INSERT INTO dbo.ReservaComputadoras (PcId, Matricula, HoraInicio, HoraFin, Fecha, Estado)
    SELECT 
        i.PcId, 
        i.Matricula, 
        i.HoraInicio, 
        i.HoraFin, 
        CAST(i.HoraInicio AS DATE), -- Usa la fecha de Inicio
        'Reservado'
    FROM inserted i;

   
    SELECT SCOPE_IDENTITY() AS Id;
END;
GO

USE BibliotecaDB;
GO


IF OBJECT_ID('dbo.trg_InsertReservas', 'TR') IS NOT NULL DROP TRIGGER dbo.trg_InsertReservas;
IF OBJECT_ID('dbo.ReservasComputadoras', 'SN') IS NOT NULL DROP SYNONYM dbo.ReservasComputadoras;
IF OBJECT_ID('dbo.ReservasComputadoras', 'V') IS NOT NULL DROP VIEW dbo.ReservasComputadoras;
IF OBJECT_ID('dbo.Reservas', 'SN') IS NOT NULL DROP SYNONYM dbo.Reservas;
IF OBJECT_ID('dbo.Reservas', 'V') IS NOT NULL DROP VIEW dbo.Reservas;
IF OBJECT_ID('dbo.Reservas', 'U') IS NOT NULL DROP TABLE dbo.Reservas;
IF OBJECT_ID('dbo.ReservaComputadoras', 'U') IS NOT NULL DROP TABLE dbo.ReservaComputadoras;
GO


CREATE TABLE dbo.Reservas (
    Id INT PRIMARY KEY IDENTITY(1,1),
    PcId VARCHAR(10) NOT NULL,
    Matricula BIGINT NOT NULL,
    Nombre VARCHAR(150),
    Carrera VARCHAR(150),
    HoraInicio DATETIME NOT NULL,
    HoraFin DATETIME NOT NULL,
    Fecha DATE NULL,
    Estado VARCHAR(20) DEFAULT 'Reservado'
);
GO


CREATE SYNONYM dbo.ReservasComputadoras FOR dbo.Reservas;
CREATE SYNONYM dbo.ReservaComputadoras FOR dbo.Reservas;
GO

USE BibliotecaDB;
GO

-- Insertamos alumnos fijando su Matrícula (10 dígitos), Nombre y Carrera
INSERT INTO Alumnos (Matricula, Nombre, Carrera) 
VALUES 
(5325100395, 'GASTELUM HERNANDEZ ESTRELLA', 'TSU, Desarollo de Software'),
(5325100020, 'CRUZ IZAGUIRRE RAUL', 'TSU, Desarollo de Software'),
(5325100018, 'CRUZ IZAGUIRRE SAUL', 'TSU, Desarollo de Software'),
(5325100006, 'MENERA LOPEZ PABLO NOE', 'TSU, Desarollo de Software'),
(5325100114, 'RODRIGUEZ ZAZUETA ANGELICA GUADALUPE', 'TSU, Desarollo de Software');
GO