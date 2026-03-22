create schema if not exists uni;

create table if not exists uni.estudiantes (
  matricula          int primary key,
  nombre             varchar(50),
  apellido           varchar(50),
  telefono           varchar(15),
  correo_electronico varchar(100),
  direccion          varchar(100),
  edad               int
);

create table if not exists uni.profesores (
  id_profesor        int primary key,
  nombre             varchar(50),
  apellido           varchar(50),
  correo_electronico varchar(100),
  departamento       varchar(50),
  salario            numeric(10,2)
);

create table if not exists uni.asignaturas (
  id_asignatura  int primary key,
  nombre         varchar(100),
  creditos       int,
  curso          int,
  semestre       int,
  id_profesor    int references uni.profesores(id_profesor)
);

create table if not exists uni.matriculas (
  matricula           int references uni.estudiantes(matricula),
  id_asignatura       int references uni.asignaturas(id_asignatura),
  fecha_matriculacion date,
  nota_numerica       numeric(4,2),
  nota_texto          varchar(50),
  primary key (matricula, id_asignatura)
);

create index if not exists idx_matriculas_matricula on uni.matriculas(matricula);
create index if not exists idx_matriculas_asignatura on uni.matriculas(id_asignatura);
create index if not exists idx_asignaturas_profesor on uni.asignaturas(id_profesor);
