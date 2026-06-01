create database tiendita;
use tiendita;
create table productos(
    id_producto INT primary Key auto_increment,
    nombre_producto varchar (50),
    descripcion_producto varchar (200),
    precio_venta_producto decimal(18),
    activo_producto boolean
);
use tiendita;
select * from productos; -- READ (leer)

insert into productos (nombre_producto, descripcion_producto, precio_venta_producto, activo_producto)
values("Colgate","Crema dental blanqueadora",4500,1); -- CREATE (Crear)

insert into productos (nombre_producto, descripcion_producto, precio_venta_producto, activo_producto)
values
("Panini WC26","Album de estampillas",9000,1),
("Oreo","Snacks",3400,1),
("Fanta","Bebida Refrescante",3700,1),
("Suavitel","Suavizante de Ropa",5000,1),
("Fabuloso","Ambientador de piso",2500,1),
("Pepsi","Bebida Gaseosa",5800,1),
("Chunky","Comida para perro",4500,1),
("SpeedMax","Bebida energizante",2100,1),
("Canela","Condimento para comidas",1200,1),
("Pantene","Shampoo para el pelo",6000,1); -- CREATE (Crear masivo)

UPDATE productos
SET nombre_producto = 'Colgate Total'
WHERE id_producto = 3; -- UPDATE (Actualizar o editar por ID)

DELETE FROM productos
WHERE id_producto = 10; 

CREATE TABLE Proveedores (
     id_proveedor INT primary Key auto_increment,
     nombre_proveedor varchar (50),
     numero_proveedor varchar (100),
     correo_proveedor varchar (50),
     direccion_proveedor varchar (50),
     ciudad_proveedor varchar (50),
     precio_venta_proveedor decimal (18),
     activo_proveedor boolean
);
select * from proveedores;

insert into proveedores (nombre_proveedor, numero_proveedor, correo_proveedor, direccion_proveedor, ciudad_proveedor, precio_venta_proveedor, activo_proveedor)
values 
("DistriTODO","3214567890","hola.t@gmail.com","calle 322 #123-456","Palmira",60000,1),
("suministros Lopez","3111111000","hsdsvdvt@gmail.com","calle 344 #321-444","Cali",120000,1),
("Garcia Comercial","3334445555","dbnnft@gmail.com","calle 111 #353-665","Medellín",50000,1),
("Distribuciones norte","3221110000","ehtehre@gmail.com","calle 22 #43-98","Bogotá",77000,1),
("proveedor pepe","3987654321","tejfvvfa@gmail.com","calle 32 #12-56","Cartagena",80000,1);

ALTER TABLE proveedores
DROP COLUMN precio_venta_proveedor;

alter table proveedores
drop column activo_proveedor;

UPDATE productos
SET nit = '112233'
WHERE id_proveedor = 1;