INSERT INTO Computadoras (PcId, FueraDeServicio)
VALUES
('PC-01', 0),
('PC-02', 0),
('PC-03', 0),
('PC-04', 1),
('PC-05', 0),
('PC-06', 0),
('PC-07', 1),
('PC-08', 0),
('PC-09', 0),
('PC-10', 0);
GO 

INSERT INTO Alumnos (Matricula, Nombre, Carrera) 
VALUES 
(5325100395, 'GASTELUM HERNANDEZ ESTRELLA', 'TSU, Desarollo de Software'),
(5325100020, 'CRUZ IZAGUIRRE RAUL', 'TSU, Desarollo de Software'),
(5325100018, 'CRUZ IZAGUIRRE SAUL', 'TSU, Desarollo de Software'),
(5325100006, 'MENERA LOPEZ PABLO NOE', 'TSU, Desarollo de Software'),
(5325100114, 'RODRIGUEZ ZAZUETA ANGELICA GUADALUPE', 'TSU, Desarollo de Software');
GO

INSERT INTO Bibliotecario (Correo, Contraseña)
VALUES
('bibliotecario1@uts.edu.mx','pass123'),
('bibliotecario2@uts.edu.mx','pass234'),
('bibliotecario3@uts.edu.mx','pass345'),
('bibliotecario4@uts.edu.mx','pass456'),
('bibliotecario5@uts.edu.mx','pass567');
GO

INSERT INTO Libros
(Titulo, Autor, Categoria, CantidadTotal, Carrera, FechaAdquisicion)
VALUES
('Fundamentos de Programacion','Luis Joyanes','Programacion',15,'Software','2024-01-10'),
('Base de Datos','Elmasri','Bases de Datos',12,'Software','2024-02-15'),
('Redes de Computadoras','Tanenbaum','Redes',10,'Software','2024-03-20'),
('Calculo Diferencial','Stewart','Matematicas',20,'Industrial','2023-08-12'),
('Fisica General','Serway','Fisica',18,'Mecatronica','2023-09-05'),
('Electronica Basica','Boylestad','Electronica',8,'Mecatronica','2024-01-25'),
('Mantenimiento Industrial','Garcia','Mantenimiento',9,'Mantenimiento','2024-02-08'),
('Ingenieria de Software','Pressman','Programacion',14,'Software','2024-04-11'),
('Administracion Industrial','Chiavenato','Administracion',11,'Industrial','2023-11-14'),
('Seguridad Informatica','Stallings','Seguridad',7,'Software','2024-05-22');
GO

INSERT INTO Registro_Acceso
(Matricula_Alumnos, FechaHora)
VALUES
('5325100395','2026-08-01 08:00:00'),
('5325100020','2026-08-01 08:15:00'),
('5325100018','2026-08-01 09:00:00'),
('5325100006','2026-08-02 10:30:00'),
('5325100114','2026-08-02 11:00:00');
GO

INSERT INTO Reservas
(Matricula, Nombre, Carrera, HoraInicio, HoraFin, PcId, Fecha, Estado)
VALUES
('5325100395','GASTELUM HERNANDEZ ESTRELLA', 'TSU, Desarollo de Software','08:00','10:00',1,'2026-08-20','Activa'),
('5325100020','CRUZ IZAGUIRRE RAUL', 'TSU, Desarollo de Software','09:00','11:00',2,'2026-08-20','Activa'),
('5325100018','CRUZ IZAGUIRRE SAUL', 'TSU, Desarollo de Software','10:00','12:00',3,'2026-08-20','Finalizada'),
('5325100006','MENERA LOPEZ PABLO NOE', 'TSU, Desarollo de Software','11:00','13:00',5,'2026-08-21','Activa'),
('5325100114','RODRIGUEZ ZAZUETA ANGELICA GUADALUPE','12:00','14:00',6,'2026-08-21','Cancelada');
GO
