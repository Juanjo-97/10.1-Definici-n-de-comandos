CREATE DATABASE Tienda;
USE Tienda;

CREATE TABLE Clientes (
    id_cliente INT PRIMARY KEY AUTO_INCREMENT,
    nombre VARCHAR(50) NOT NULL,
    correo VARCHAR(100)
);

CREATE TABLE Productos (
    id_producto INT PRIMARY KEY AUTO_INCREMENT,
    nombre VARCHAR(50) NOT NULL,
    precio DECIMAL(10,2) NOT NULL
);

CREATE TABLE Ventas (
    id_venta INT PRIMARY KEY AUTO_INCREMENT,
    id_cliente INT NOT NULL,
    id_producto INT NOT NULL,
    cantidad INT NOT NULL,
    FOREIGN KEY (id_cliente) REFERENCES Clientes(id_cliente),
    FOREIGN KEY (id_producto) REFERENCES Productos(id_producto)
);

ALTER TABLE Clientes
ADD COLUMN telefono VARCHAR(15);

ALTER TABLE Clientes
ADD COLUMN ciudad VARCHAR(50);

ALTER TABLE Productos
ADD COLUMN stock INT;

ALTER TABLE Productos
ADD COLUMN categoria VARCHAR(50);

ALTER TABLE Ventas
ADD COLUMN fecha DATE;

ALTER TABLE Ventas
ADD COLUMN total DECIMAL(10,2);

INSERT INTO Clientes (nombre, correo, telefono, ciudad)
VALUES ('Juan Garcia', 'juan@example.com', '6641234567', 'Tijuana');

INSERT INTO Clientes (nombre, correo, telefono, ciudad)
VALUES ('Daniel Perez', 'daniel@example.com', '6642345678', 'Mexicali');

INSERT INTO Clientes (nombre, correo, telefono, ciudad)
VALUES ('Luis Gomez', 'luis@example.com', '6643456789', 'Ensenada');

INSERT INTO Productos (nombre, precio, stock, categoria)
VALUES ('Laptop', 15000.00, 10, 'Computacion');

INSERT INTO Productos (nombre, precio, stock, categoria)
VALUES ('Mouse', 350.00, 25, 'Accesorios');

INSERT INTO Productos (nombre, precio, stock, categoria)
VALUES ('Teclado', 800.00, 15, 'Accesorios');

INSERT INTO Ventas (id_cliente, id_producto, cantidad, fecha, total)
VALUES (1, 1, 1, '2026-12-01', 15000.00);

INSERT INTO Ventas (id_cliente, id_producto, cantidad, fecha, total)
VALUES (2, 2, 2, '2026-12-02', 700.00);

INSERT INTO Ventas (id_cliente, id_producto, cantidad, fecha, total)
VALUES (3, 3, 1, '2026-12-03', 800.00);

SELECT * FROM Clientes;

SELECT nombre, correo
FROM Clientes
WHERE ciudad = 'Tijuana';

SELECT * FROM Productos;

SELECT nombre, precio
FROM Productos
WHERE precio > 500;

SELECT * FROM Ventas;

SELECT id_venta, cantidad, total
FROM Ventas
WHERE total > 750;

UPDATE Clientes
SET telefono = '6649998888'
WHERE id_cliente = 1;

UPDATE Productos
SET stock = 20
WHERE id_producto = 1;

UPDATE Ventas
SET cantidad = 2, total = 30000.00
WHERE id_venta = 1;

DELETE FROM Ventas
WHERE id_venta = 2;

DELETE FROM Ventas
WHERE id_venta = 3;

DELETE FROM Clientes
WHERE id_cliente = 2;

DELETE FROM Clientes
WHERE id_cliente = 3;

DELETE FROM Productos
WHERE id_producto = 2;

DELETE FROM Productos
WHERE id_producto = 3;

DROP TABLE Ventas;