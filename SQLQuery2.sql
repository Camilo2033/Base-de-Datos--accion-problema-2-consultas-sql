Use master 
go 
Drop database if exists Cooperativa 
go 
create database Cooperativa 
go 
Use Cooperativa 
go 
if object_id('Empresa') is not null 
drop table Empresa 
go 
create table Empresa ( 
IdEmpresa int primary key identity(1,1), 
NombreEmpresa varchar(30) not null, 
NitEmpresa int not null 
) 
go 
if object_id('Codeudor') is not null 
drop table Codeudor 
go 
create table Codeudor ( 
IdCodeudor int primary key identity(1,1), 
Nombre varchar(30) not null, 
Salario decimal not null, 
) 
go 
if object_id('socio') is not null 
drop table socio 
go 
create table socio ( 
idSocio int primary key identity(1,1), 
Nombre varchar(30) not null, 
Direccion varchar(30)not null, 
IdEmpresa int not null 
foreign key (IdEmpresa) references Empresa(IdEmpresa) 
) 
go 
if object_id('Prestamo') is not null 
drop table Prestamo 
go 
create table Prestamo ( 
NumeroPrestamo int primary key identity(1,1), 
PlazoMeses int not null, 
CuotaMensual decimal not null, 
ValorPrestamo decimal not null, 
FechaInicio date not null, 
IdCodeudor int not null, 
IdSocio int not null, 
foreign key (IdCodeudor) references Codeudor(IdCodeudor), 
foreign key (IdSocio) references Socio(IdSocio) 
) 
go 
if object_id('ModalidadPrestamo') is not null 
drop table ModalidadPrestamo 
go 
create table ModalidadPrestamo ( 
IdModalidad int primary key identity(1,1), 
TipoModalidad varchar(30) not null, 
PlazoMaxino int not null, 
TasaInteres decimal not null, 
NumeroPrestamo int not null, 
foreign key (NumeroPrestamo) references Prestamo(NumeroPrestamo), 
) 
go

select * from Empresa;
/* 10 consultas de inserción en cada tabla*/
INSERT INTO Empresa (NombreEmpresa, NitEmpresa) VALUES ('Ecopetrol', 700321543-2);
INSERT INTO Empresa (NombreEmpresa, NitEmpresa) VALUES ('Grupo Exito', 777777770-3 );
INSERT INTO Empresa (NombreEmpresa, NitEmpresa) VALUES ('Empresa Publicas de Medellin ', 888888888-3);
INSERT INTO Empresa (NombreEmpresa, NitEmpresa) VALUES ('Organizacion Terpel', 106604908-7);
INSERT INTO Empresa (NombreEmpresa, NitEmpresa) VALUES ('Grupo Sura', 111111111-2);
INSERT INTO Empresa (NombreEmpresa, NitEmpresa) VALUES ('Bavaria', 222222222.0);
INSERT INTO Empresa (NombreEmpresa, NitEmpresa) VALUES ('Alpina', 333333333-4);
INSERT INTO Empresa (NombreEmpresa, NitEmpresa) VALUES ('Grupo Argos', 444444444-5);
INSERT INTO Empresa (NombreEmpresa, NitEmpresa) VALUES ('Sara Palma', 555555555-9);
INSERT INTO Empresa (NombreEmpresa, NitEmpresa) VALUES ('CargoBan', 666666666-5);

INSERT INTO Codeudor (Nombre, Salario) VALUES ('Carlos', 2000000);
INSERT INTO Codeudor (Nombre, Salario) VALUES ('Ana', 2500000);
INSERT INTO Codeudor (Nombre, Salario) VALUES ('Luis', 1800000);
INSERT INTO Codeudor (Nombre, Salario) VALUES ('Marta', 3000000);
INSERT INTO Codeudor (Nombre, Salario) VALUES ('Pedro', 2200000);
INSERT INTO Codeudor (Nombre, Salario) VALUES ('Sofia', 2700000);
INSERT INTO Codeudor (Nombre, Salario) VALUES ('Diego', 2100000);
INSERT INTO Codeudor (Nombre, Salario) VALUES ('Laura', 2600000);
INSERT INTO Codeudor (Nombre, Salario) VALUES ('Andres', 1900000);
INSERT INTO Codeudor (Nombre, Salario) VALUES ('Camila', 2800000);

INSERT INTO Socio (Nombre, Direccion, IdEmpresa) VALUES ('Juan Alfredo','Calle 45 # 23-18.',1);
INSERT INTO Socio (Nombre, Direccion, IdEmpresa) VALUES ('Maria Fernanda','Carrera 15 # 72-34.',2);
INSERT INTO Socio (Nombre, Direccion, IdEmpresa) VALUES ('Jose candela','Calle 30 # 10-56.',3);
INSERT INTO Socio (Nombre, Direccion, IdEmpresa) VALUES ('Lina cepeda','Carrera 8 # 12-90.',4);
INSERT INTO Socio (Nombre, Direccion, IdEmpresa) VALUES ('Carlos alveiro','Calle 25 # 14-62.',5);
INSERT INTO Socio (Nombre, Direccion, IdEmpresa) VALUES ('Ana guzman','Carrera 27 # 48-11.',6);
INSERT INTO Socio (Nombre, Direccion, IdEmpresa) VALUES ('David posada','Calle 70 # 5-33.',7);
INSERT INTO Socio (Nombre, Direccion, IdEmpresa) VALUES ('Luisa castro','Carrera 19 # 36-80.',8);
INSERT INTO Socio (Nombre, Direccion, IdEmpresa) VALUES ('Mateo varela','Calle 18 # 7-45.',9);
INSERT INTO Socio (Nombre, Direccion, IdEmpresa) VALUES ('Sara ospina','Carrera 12 # 9-21.',10);

INSERT INTO Prestamo (PlazoMeses, CuotaMensual, ValorPrestamo, FechaInicio, IdCodeudor, IdSocio)
VALUES (12,500000,36000000,'2024-05-12',21,32);
INSERT INTO Prestamo (PlazoMeses, CuotaMensual, ValorPrestamo, FechaInicio, IdCodeudor, IdSocio)
VALUES (15,700000,60000000,'2024-11-11',22,33);
INSERT INTO Prestamo (PlazoMeses, CuotaMensual, ValorPrestamo, FechaInicio, IdCodeudor, IdSocio)
VALUES (18,200000,8000000,'2024-07-06',23,34);
INSERT INTO Prestamo (PlazoMeses, CuotaMensual, ValorPrestamo, FechaInicio, IdCodeudor, IdSocio)
VALUES (23,350000,16000000,'2023-05-01',24,35);
INSERT INTO Prestamo (PlazoMeses, CuotaMensual, ValorPrestamo, FechaInicio, IdCodeudor, IdSocio)
VALUES (8,8000000,90000000,'2025-05-01',25,36);
INSERT INTO Prestamo (PlazoMeses, CuotaMensual, ValorPrestamo, FechaInicio, IdCodeudor, IdSocio)
VALUES (12,700000,60000000,'2025-09-01',26,37);
INSERT INTO Prestamo (PlazoMeses, CuotaMensual, ValorPrestamo, FechaInicio, IdCodeudor, IdSocio)
VALUES (19,200000,8000000,'2023-01-11',27,38);
INSERT INTO Prestamo (PlazoMeses, CuotaMensual, ValorPrestamo, FechaInicio, IdCodeudor, IdSocio)
VALUES (12,200000,8000000,'2025-01-21',28,39);
INSERT INTO Prestamo (PlazoMeses, CuotaMensual, ValorPrestamo, FechaInicio, IdCodeudor, IdSocio)
VALUES (12,700000,60000000,'2025-01-17',29,40);
INSERT INTO Prestamo (PlazoMeses, CuotaMensual, ValorPrestamo, FechaInicio, IdCodeudor, IdSocio)
VALUES (12,200000,8000000,'2025-01-01',30,41);

INSERT INTO ModalidadPrestamo (TipoModalidad, PlazoMaxino, TasaInteres, NumeroPrestamo)
VALUES ('Libre Inversion',72,0.01,21);
INSERT INTO ModalidadPrestamo (TipoModalidad, PlazoMaxino, TasaInteres, NumeroPrestamo)
VALUES ('Libre Inversion',86,0.01,22);
INSERT INTO ModalidadPrestamo (TipoModalidad, PlazoMaxino, TasaInteres, NumeroPrestamo)
VALUES ('Hipotecarios',40,0.02,23);
INSERT INTO ModalidadPrestamo (TipoModalidad, PlazoMaxino, TasaInteres, NumeroPrestamo)
VALUES ('Libre Inversion',46,0.01,24);
INSERT INTO ModalidadPrestamo (TipoModalidad, PlazoMaxino, TasaInteres, NumeroPrestamo)
VALUES ('Hipotecarios',112,0.02,25);
INSERT INTO ModalidadPrestamo (TipoModalidad, PlazoMaxino, TasaInteres, NumeroPrestamo)
VALUES ('Hipotecarios',86,0.02,26);
INSERT INTO ModalidadPrestamo (TipoModalidad, PlazoMaxino, TasaInteres, NumeroPrestamo)
VALUES ('Libre Inversion',40,0.01,27);
INSERT INTO ModalidadPrestamo (TipoModalidad, PlazoMaxino, TasaInteres, NumeroPrestamo)
VALUES ('Libre Inversion',40,0.01,28);
INSERT INTO ModalidadPrestamo (TipoModalidad, PlazoMaxino, TasaInteres, NumeroPrestamo)
VALUES ('Hipotecarios',86,0.02,29);
INSERT INTO ModalidadPrestamo (TipoModalidad, PlazoMaxino, TasaInteres, NumeroPrestamo)
VALUES ('Hipotecarios',40,0.02,30);

select * from ModalidadPrestamo;