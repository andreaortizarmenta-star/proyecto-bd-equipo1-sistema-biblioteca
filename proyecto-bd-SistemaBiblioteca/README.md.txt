# Sistema de Gestión de Biblioteca

- Descripción

El Sistema de Gestión de Biblioteca tiene como propósito facilitar la administración de los recursos de la biblioteca y del Centro de Tareas. El sistema permite gestionar el inventario de libros y administrar las reservas de las computadoras disponibles.

La aplicación cuenta con una interfaz gráfica desarrollada en C# mediante Windows Forms en Visual Studio y utiliza una base de datos relacional implementada en SQL Server.

- Objetivo

Desarrollar un sistema que permita administrar de manera organizada la información relacionada con los libros de la biblioteca y las reservas de las computadoras del Centro de Tareas, facilitando las tareas del personal encargado mediante una interfaz sencilla e intuitiva.

- Objetivos específicos

* Registrar y administrar los libros pertenecientes al inventario de la biblioteca.
* Consultar la información y disponibilidad de los libros.
* Buscar libros mediante diferentes datos, como título o categoría.
* Actualizar la información de los libros registrados.
* Eliminar libros que ya no formen parte del inventario.
* Administrar las reservas de las computadoras del Centro de Tareas.
* Mostrar visualmente el estado de las 31 computadoras.
* Evitar reservas duplicadas para una misma computadora y horario.
* Permitir modificar y cancelar reservas.
* Mantener un historial de las reservas realizadas.
* Facilitar el trabajo del personal encargado mediante una interfaz sencilla e intuitiva.

- Tecnologías utilizadas

* **Lenguaje:** C#
* **Interfaz gráfica:** Windows Forms
* **Entorno de desarrollo:** Visual Studio
* **Sistema gestor de base de datos:** SQL Server
* **Herramienta de administración:** SQL Server Management Studio (SSMS)

- Estructura de la base de datos

La base de datos está conformada por las siguientes tablas:

### Alumnos

Almacena la información de los alumnos que utilizan los servicios del sistema.

* Matricula
* Nombre
* Carrera

### Libros

Almacena la información correspondiente al inventario de libros de la biblioteca.

* IdLibro
* Titulo
* Autor
* Categoria
* CantidadTotal
* Carrera
* FechaAdquisicion

### Computadoras

Almacena la información de las computadoras disponibles en el Centro de Tareas.

* PcId
* FueraDeServicio

El sistema contempla 31 computadoras, cuyo estado puede ser identificado mediante el campo `FueraDeServicio`.

### Reservas

Almacena la información de las reservas realizadas para las computadoras.

* Id
* Matricula
* Nombre
* Carrera
* HoraInicio
* HoraFin
* PcId
* Fecha
* Estado

## Funcionalidades principales

### Inventario de libros

El sistema permite:

* Registrar libros.
* Consultar libros.
* Buscar libros por diferentes datos.
* Actualizar información de libros.
* Eliminar libros del inventario.

### Reservas de computadoras

El sistema permite:

* Registrar reservas.
* Consultar reservas.
* Modificar reservas.
* Cancelar reservas.
* Mantener un historial de reservas.
* Visualizar el estado de las 31 computadoras.
* Evitar reservas duplicadas para una misma computadora y horario.

## Documentación

La documentación del proyecto se encuentra organizada en la carpeta `docs`.

### Etapa 1 — Requerimientos

Contiene:

* Historias de usuario.
* Especificaciones técnicas.
* Modelo de dominio.

### Etapa 2 — Modelado

Contiene:

* Diagrama entidad-relación.
* Diagrama relacional.
* Diccionario de datos.

## Scripts SQL

Los scripts de la base de datos se encuentran en la carpeta `sql`:

* `01_ddl_schema.sql` — Creación de la estructura de la base de datos.
* `02_seed_data.sql` — Inserción de datos iniciales.
* `03_dml_transaccional.sql` — Operaciones de manipulación de datos.
* `04_dml_analitico_avanzado.sql` — Consultas analíticas y avanzadas.

## Integrantes

* Estrella Gastelum Hernandez
* Andrea Ortiz Armenta
