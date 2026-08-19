/*
-----------------------------------------------------------------------------------------------------
Para Inventario de Libros:
-----------------------------------------------------------------------------------------------------

Consultas: 
"SELECT * FROM Libros"

Insertar valores:
 @"INSERT INTO Libros
                            (Titulo, Autor, Carrera, Categoria, CantidadTotal, FechaAdquisicion)
                            VALUES
                            (@Titulo, @Autor, @Carrera, @Categoria, @Cantidadtotal, @FechaAdquisicion)"

Actualizar libros:
@"UPDATE Libros SET
                            Titulo = @Titulo,
                            Autor = @Autor,
                            Categoria = @Categoria,
                            CantidadTotal = @CantidadTotal,
                            Carrera = @Carrera, 
                            FechaAdquisicion = @FechaAdquisicion
                            WHERE IdLibro = @IdLibro"

Eliminar libros:
"DELETE FROM Libros WHERE IdLibro = @IdLibro"

Buscar libros por autor:
@"SELECT * FROM Libros
                            WHERE Titulo LIKE @Texto"
-----------------------------------------------------------------------------------------------------
Para Centro de Tareas
-----------------------------------------------------------------------------------------------------

-AlumnoDAO:

Buscar alumno por matricula:
 "SELECT Matricula, Nombre, Carrera FROM Alumnos WHERE Matricula = @matricula"

Para saber si el alumno con cierta matricula existe
"SELECT COUNT(*) FROM Alumnos WHERE Matricula = @matricula"

Da de alta a alumno nuevo
"INSERT INTO Alumnos (Matricula, Nombre, Carrera) VALUES (@matricula, @nombre, @carrera)"

-ComputadoraDAO:

Muestra si la computadora esta fuera de servicio
"SELECT FueraDeServicio FROM ComputadorasCentroComputo WHERE PcId = @pcId"
Si la PC nunca se ha insertado en esta tabla, se asume que SÍ está en servicio

Marca o desmarca una PC como fuera de servicio (crea la fila si no existía)
@"MERGE ComputadorasCentroComputo AS destino
                  USING (SELECT @pcId AS PcId) AS origen
                  ON destino.PcId = origen.PcId
                  WHEN MATCHED THEN UPDATE SET FueraDeServicio = @valor
                  WHEN NOT MATCHED THEN INSERT (PcId, FueraDeServicio) VALUES (@pcId, @valor);"

-ReservaDAO:

La reserva de esta PC que está activa AHORA MISMO (para pintar el mapa)
@"SELECT TOP 1 Id, PcId, Matricula, Nombre, Carrera, HoraInicio, HoraFin
                  FROM ReservasComputadoras
                  WHERE PcId = @pcId AND @ahora BETWEEN HoraInicio AND HoraFin"

Todas las reservas de esa PC en una fecha específica, ordenadas por hora.
@"SELECT Id, PcId, Matricula, Nombre, Carrera, HoraInicio, HoraFin
                  FROM Reservas
                  WHERE PcId = @pcId AND CAST(HoraInicio AS DATE) = @fecha
                  ORDER BY HoraInicio"

True si el rango [inicio, fin) ya choca con otra reserva existente de esa PC.
idAExcluir se usa al editar, para no comparar la reserva contra sí misma.
 @"SELECT COUNT(*) FROM Reservas
                  WHERE PcId = @pcId AND Id <> @idExcluir
                    AND HoraInicio < @fin AND HoraFin > @inicio"

Crea una reserva nueva (Create). Al regresar, reserva.Id ya trae el Id real generado por SQL.
 @"INSERT INTO Reservas (PcId, Matricula, Nombre, Carrera, HoraInicio, HoraFin)
                  OUTPUT INSERTED.Id
                  VALUES (@pcId, @matricula, @nombre, @carrera, @inicio, @fin)"

Actualiza el horario de una reserva existente por Id (Update). El alumno no se toca.
"UPDATE Reservas SET HoraInicio = @inicio, HoraFin = @fin WHERE Id = @id"

Elimina (cancela) una reserva por Id (Delete)
"DELETE FROM Reservas WHERE Id = @id"
*/