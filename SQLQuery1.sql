use master
go

use Cooperativa
go
select * from Empresa;
select * from ModalidadPrestamo;


/*una consulta de actualización en cada tabla*/
UPDATE Empresa SET NombreEmpresa='Sara Palma Actualizaciooon' WHERE IdEmpresa=9;
UPDATE Codeudor SET Salario=3500000 WHERE IdCodeudor=21;
UPDATE Socio SET Direccion='Cr 65A # 72-24' WHERE IdSocio=36;
UPDATE Prestamo SET CuotaMensual=550000 WHERE NumeroPrestamo=27;
UPDATE ModalidadPrestamo SET TasaInteres=10.34 WHERE IdModalidad=1;

/*Una consulta de borrado por cada tabla*/
DELETE FROM ModalidadPrestamo WHERE IdModalidad=1;
DELETE FROM Prestamo WHERE NumeroPrestamo=30;
DELETE FROM Socio WHERE IdSocio=41;
DELETE FROM Codeudor WHERE IdCodeudor=30;
DELETE FROM Empresa WHERE IdEmpresa=10;

/*4 consultas utilizando el inner join*/
-- 1
SELECT S.Nombre, E.NombreEmpresa
FROM Socio S
INNER JOIN Empresa E ON S.IdEmpresa=E.IdEmpresa;

-- 2
SELECT P.NumeroPrestamo, S.Nombre
FROM Prestamo P
INNER JOIN Socio S ON P.IdSocio=S.IdSocio;

-- 3
SELECT P.NumeroPrestamo, C.Nombre
FROM Prestamo P
INNER JOIN Codeudor C ON P.IdCodeudor=C.IdCodeudor;

-- 4
SELECT P.NumeroPrestamo, M.TipoModalidad
FROM Prestamo P
INNER JOIN ModalidadPrestamo M ON P.NumeroPrestamo=M.NumeroPrestamo;

/*4 consultas utilizando like, between y where?*/
SELECT * FROM Socio WHERE Nombre LIKE 'J%';
SELECT * FROM Codeudor WHERE Salario BETWEEN 2000000 AND 3000000;
SELECT * FROM Prestamo WHERE PlazoMeses > 12;
SELECT * FROM Empresa WHERE NombreEmpresa LIKE '%A%';

/*2 consultas utilizando la instrucción format*/
SELECT NumeroPrestamo, FORMAT(ValorPrestamo,'C','es-CO') AS ValorFormato
FROM Prestamo;

SELECT Nombre, FORMAT(Salario,'C','es-CO') AS SalarioFormato
FROM Codeudor;

/*2 consultas utilizando la instrucción iif   */
SELECT Nombre, Salario,
IIF(Salario>2500000,'Alto','Bajo') AS NivelSalario
FROM Codeudor;

SELECT NumeroPrestamo, PlazoMeses,
IIF(PlazoMeses>12,'Largo','Corto') AS TipoPlazo
FROM Prestamo;

/*2 consultas utilizando la instrucción switch*/
SELECT NombreEmpresa,
CASE IdEmpresa
WHEN 1 THEN 'buena'
WHEN 2 THEN 'mala'
ELSE 'regular'
END AS TipoEmpresa
FROM Empresa;

SELECT PlazoMeses,
CASE 
WHEN PlazoMeses <=12 THEN 'Corto'
WHEN PlazoMeses BETWEEN 13 AND 24 THEN 'Mediano'
ELSE 'Largo'
END AS Clasificacion
FROM Prestamo;

/*1 consulta por cada una de estas funciones*/
-- LEN
SELECT Nombre, LEN(Nombre) AS Longitud FROM Socio;

-- LTRIM y RTRIM
SELECT LTRIM(RTRIM(Nombre)) AS SinEspacios FROM Socio;

-- TRIM
SELECT TRIM(Nombre) AS Limpio FROM Socio;

-- LEFT y RIGHT
SELECT LEFT(Nombre,3) AS Inicio, RIGHT(Nombre,2) AS Final FROM Socio;

-- SUBSTRING
SELECT SUBSTRING(Nombre,2,3) AS ParteNombre FROM Socio;
