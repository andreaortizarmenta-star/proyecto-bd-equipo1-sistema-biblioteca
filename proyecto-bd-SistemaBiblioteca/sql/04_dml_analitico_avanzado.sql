--JOIN

-- ¿Qué alumnos tienen reservas y qué carrera cursan?
SELECT 
    R.Id,
    R.Matricula,
    A.Nombre,
    A.Carrera,
    R.PcId,
    R.Fecha,
    R.HoraInicio,
    R.HoraFin,
    R.Estado
FROM Reservas AS R
INNER JOIN Alumnos AS A
    ON R.Matricula = A.Matricula;

-- ¿Qué computadoras han sido reservadas y cuáles están fuera de servicio?

SELECT
    R.Id,
    R.Matricula,
    R.PcId,
    C.FueraDeServicio,
    R.Fecha,
    R.HoraInicio,
    R.HoraFin,
    R.Estado
FROM Reservas AS R
INNER JOIN Computadoras AS C
    ON R.PcId = C.PcId;

-- ¿Qué alumno reservó cada computadora y cuál es el estado de esa computadora?
SELECT
    R.Id,
    A.Matricula,
    A.Nombre,
    A.Carrera,
    R.PcId,
    C.FueraDeServicio,
    R.Fecha,
    R.HoraInicio,
    R.HoraFin,
    R.Estado
FROM Reservas AS R
INNER JOIN Alumnos AS A
    ON R.Matricula = A.Matricula
INNER JOIN Computadoras AS C
    ON R.PcId = C.PcId;

--Agregacion y Agrupacion

-- ¿Qué carreras realizan más reservas de computadoras?
SELECT
    Carrera,
    COUNT(*) AS TotalReservas
FROM Reservas
GROUP BY Carrera;

-- ¿Cuántos títulos de libros existen para cada carrera?
SELECT
    Carrera,
    COUNT(*) AS TotalTitulos,
    SUM(CantidadTotal) AS TotalEjemplares
FROM Libros
GROUP BY Carrera;

-- ¿Cuántas veces ha sido reservada cada computadora?
SELECT
    PcId,
    COUNT(*) AS TotalReservas
FROM Reservas
GROUP BY PcId;

--Filtro de grupos

---- ¿Qué carreras tienen más de una reserva de computadora?
SELECT
    Carrera,
    COUNT(*) AS TotalReservas
FROM Reservas
GROUP BY Carrera
HAVING COUNT(*) > 1;

-- ¿Qué computadoras han sido reservadas más de una vez?
SELECT
    PcId,
    COUNT(*) AS TotalReservas
FROM Reservas
GROUP BY PcId
HAVING COUNT(*) > 1;