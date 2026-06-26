drop database if exists sistemaventa;
create database sistemaventa;
use sistemaventa;

create table usuarios (
	id_usuarios int primary key auto_increment not null,
	nombre varchar(100),
    correo varchar(100),
	pass varchar(100)
);

create table clientes (
	id_clientes int primary key auto_increment not null,
	dni int(20),
    nombre varchar(150),
	telefono int(15),
    direccion varchar(200),
    razon varchar(200),
	fecha datetime
);
create table proveedor (
	id_proveedor int primary key auto_increment not null,
	ruc int(20),
    nombre varchar(200),
	telefono int(15),
    direccion varchar(200),
    razon varchar(200),
	fecha datetime
);
create table categoria (
	id_categoria int primary key auto_increment not null,
    nombre varchar(200),
	color varchar(20),
    talla varchar(10)
);
create table productos (
	id_productos int primary key auto_increment not null,
    codigo varchar(30),
	nombre varchar(255),
    id_proveedor int,
    stock int,
    precio decimal(10,2),
    fecha datetime,
    id_categoria int,
    foreign key (id_proveedor) references proveedor(id_proveedor),
    foreign key (id_categoria) references categoria(id_categoria)
);
create table ventas (
	id_ventas int primary key auto_increment not null,
    id_clientes int,
	id_usuarios int,
    total decimal(10,2),
    fecha datetime,
	foreign key (id_clientes) references clientes(id_clientes),
    foreign key (id_usuarios) references usuarios(id_usuarios)
);

create table detalle (
	id_detalle int primary key auto_increment not null,
    id_productos int,
	cantidad int,
    precio decimal(10,2),
    id_ventas int,
    foreign key (id_productos) references productos(id_productos),
    foreign key (id_ventas) references ventas(id_ventas)
);

create table config (
	id_config int primary key auto_increment not null,
    nombre varchar(200),
	ruc varchar(20),
    telefono int(10),
    direccion varchar(200),
    razon varchar (200)
);
