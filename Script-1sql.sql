CREATE TABLE facultades (
id_facultad SERIAL primary key,
nombre VARCHAR(150) not null,
codigo VARCHAR(10) unique not null,
decano VARCHAR(100),
telefono VARCHAR(20)
);

insert into facultades(nombre,codigo,decano,telefono) VALUES
('Facultad de ingeniería','ING','Carlos Mendoza','6122182726'),
('Facultad de Ciencias','Cie','Laura Ramírez','6121234567'),
('Facultad de Administración','ADM','Roberto López','6120282726');

create table carreras(
id_carrera SERIAL primary key,
id_facultad INT not null,
nombre VARCHAR(150) not null,
codigo VARCHAR(10) unique not null,
duracion_semestres INT not null,
estado VARCHAR(20) default 'ACTIVA',

constraint fk_carrera_facultad
foreign key (id_facultad)
references facultades(id_facultad)
);

create table estudiantes(
id_estudiante SERIAL primary key,
matricula VARCHAR(20)unique not null,
nombre VARCHAR(100)not null,
apellido VARCHAR(100)not null,
email VARCHAR(100)unique,
telefono VARCHAR(20),
fecha_nacimiento DATE,
id_carrera INT not null,
fecha_ingreso DATE default CURRENT_DATE,
estado VARCHAR(20)default 'ACTIVO',
constraint fk_estudiante_carrera
foreign key (id_carrera)
references carreras(id_carrera)
);


INSERT INTO estudiantes
(matricula, nombre, apellido, email, telefono, fecha_nacimiento, id_carrera)
VALUES
('20260001', 'Juan', 'Pérez', 'juan.perez@gmail.com', '6121234567', '2005-03-15', 1),
('20260002', 'María', 'González', 'maria.gonzalez@gmail.com', '6122345678', '2004-07-22', 2),
('20260003', 'Carlos', 'López', 'carlos.lopez@gmail.com', '6123456789', '2005-01-10', 3),
('20260004', 'Ana', 'Martínez', 'ana.martinez@gmail.com', '6124567890', '2004-11-05', 3);

insert into carreras(id_facultad,nombre,codigo,duracion_semestres)values 
(1,'Ingeniería en Desarrollo de Software','IDS',8),
(1,'Ingeniería en Tecnologías Computacionales','ITC',8),
(2,'Licenciatura en Biología','BIO',8),
(3,'Licenciatura en Administración','LAE',8);

SELECT * FROM carreras;
select * from estudiantes;

SELECT 
c.nombre as carreras,
f.nombre as facultades
from carreras c
inner join facultades f
on f.id_facultad = c.id_facultad;				












