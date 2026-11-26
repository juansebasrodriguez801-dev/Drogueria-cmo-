DROP DATABASE IF EXISTS sistema_ventas;
CREATE DATABASE sistema_ventas CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE sistema_ventas;

-- 1. TABLA PERMISOS
CREATE TABLE Permisos (
    id_permiso INT AUTO_INCREMENT PRIMARY KEY,
    nombre_permiso VARCHAR(50) NOT NULL UNIQUE,
    Modulo VARCHAR(50) NOT NULL
);

-- 2. TABLA ADMINISTRADOR
CREATE TABLE Administrador (
    id_administrador INT AUTO_INCREMENT PRIMARY KEY,
    Nombre VARCHAR(50) NOT NULL,
    Apellido VARCHAR(50) NOT NULL,
    Direccion VARCHAR(100) NOT NULL,
    Telefono VARCHAR(20) NOT NULL
);

-- 3. TABLA CLIENTE
CREATE TABLE Cliente (
    cod_cliente INT PRIMARY KEY CHECK (cod_cliente > 0),
    nombre VARCHAR(50) NOT NULL,
    apellido VARCHAR(50) NOT NULL,
    telefono VARCHAR(20) NULL,
    correo VARCHAR(100) NULL UNIQUE,
    direccion VARCHAR(100) NULL
);

-- 4. TABLA LOCALIDAD
CREATE TABLE localidad (
    cod_localidad INT PRIMARY KEY CHECK (cod_localidad > 0),
    ciudad VARCHAR(50) NOT NULL,
    departamento VARCHAR(50) NOT NULL,
    direccion VARCHAR(50) NOT NULL,
    barrio VARCHAR(50) NOT NULL
);

-- 5. TABLA ROLES
CREATE TABLE Roles (
    id_rol INT AUTO_INCREMENT PRIMARY KEY,
    nombre_rol VARCHAR(30) NOT NULL UNIQUE
);

-- 6. TABLA USUARIOS
CREATE TABLE Usuarios (
    id_usuario INT PRIMARY KEY,
    nombre_completo VARCHAR(100) NOT NULL,
    correo VARCHAR(100) NOT NULL UNIQUE,
    contrasena VARCHAR(256) NOT NULL,
    id_rol INT NOT NULL,
    estado VARCHAR(20) NOT NULL,
    cod_localidad INT NULL,

    CONSTRAINT fk_usuario_rol FOREIGN KEY (id_rol)
    REFERENCES Roles(id_rol)
    ON DELETE RESTRICT ON UPDATE CASCADE,

    CONSTRAINT fk_usuario_localidad FOREIGN KEY (cod_localidad)
    REFERENCES localidad(cod_localidad)
    ON DELETE RESTRICT ON UPDATE CASCADE
);

-- 7. TABLA VENTA
CREATE TABLE Venta (
    cod_venta INT PRIMARY KEY CHECK (cod_venta > 0),
    fecha_venta DATETIME NOT NULL,
    cod_cliente INT NULL,
    cod_usuario INT NOT NULL,
    total_venta DECIMAL(10,2) NOT NULL CHECK (total_venta >= 0),
    metodo_pago VARCHAR(30) NOT NULL,

    CONSTRAINT fk_venta_cliente FOREIGN KEY (cod_cliente)
    REFERENCES Cliente(cod_cliente)
    ON DELETE SET NULL ON UPDATE CASCADE,

    CONSTRAINT fk_venta_usuario FOREIGN KEY (cod_usuario)
    REFERENCES Usuarios(id_usuario)
    ON DELETE RESTRICT ON UPDATE CASCADE
);

-- =============================================
-- INSERCIÓN DE DATOS
-- =============================================

INSERT INTO Permisos (id_permiso, nombre_permiso, Modulo) VALUES
(1, 'registrar_venta', 'Ventas'),
(2, 'consultar_inventario', 'Inventario'),
(3, 'crear_usuario', 'Usuarios'),
(4, 'modificar_producto', 'Inventario'),
(5, 'eliminar_cliente', 'Clientes'),
(6, 'generar_reportes', 'Reportes'),
(7, 'aplicar_descuento', 'Ventas'),
(8, 'anular_factura', 'Ventas'),
(9, 'gestionar_proveedores', 'Compras'),
(10, 'configurar_sistema', 'Configuracion'),
(11, 'auditar_logs', 'Seguridad'),
(12, 'exportar_datos', 'Reportes'),
(13, 'aprobar_devolucion', 'Ventas'),
(14, 'ver_costos', 'Finanzas'),
(15, 'cerrar_caja', 'Caja');

INSERT INTO Administrador (id_administrador, Nombre, Apellido, Direccion, Telefono) VALUES
(1, 'Marius', 'Lauber', 'Calle 10 # 5-20', '3008796859'),
(2, 'Laura', 'Gómez', 'Carrera 15 # 45-12', '3114567890'),
(3, 'Carlos', 'Mendoza', 'Avenida 80 # 32-10', '3209876543'),
(4, 'Ana', 'Martínez', 'Calle 50 # 12-08', '3153334455'),
(5, 'Roberto', 'Silva', 'Carrera 7 # 100-15', '3012223344'),
(6, 'Sofia', 'Hernández', 'Calle 100 # 19-40', '3187778899'),
(7, 'Diego', 'Ramírez', 'Carrera 68 # 80-22', '3001112233'),
(8, 'Patricia', 'Torres', 'Calle 134 # 45-67', '3125556677'),
(9, 'Javier', 'Rojas', 'Carrera 50 # 30-12', '3169990011'),
(10, 'Elena', 'Castro', 'Calle 72 # 11-25', '3054445566'),
(11, 'Andrés', 'Morales', 'Avenida 68 # 45-00', '3108889900'),
(12, 'Camila', 'Vargas', 'Carrera 10 # 20-30', '3142221100'),
(13, 'Gabriel', 'Ortiz', 'Calle 85 # 15-40', '3176665544'),
(14, 'Valeria', 'Guerrero', 'Carrera 19 # 90-10', '3023332211'),
(15, 'Fernando', 'Navarro', 'Calle 45 # 22-80', '3131114455');

INSERT INTO Cliente (cod_cliente, nombre, apellido, telefono, correo, direccion) VALUES
(101, 'Carlos', 'Pérez', '3101234567', 'carlos.perez@email.com', 'Calle 45 # 12-30'),
(102, 'María', 'Rodríguez', '3112345678', 'maria.rodriguez@email.com', 'Carrera 10 # 5-15'),
(103, 'Juan', 'López', '3123456789', 'juan.lopez@email.com', 'Avenida 30 # 20-10'),
(104, 'Andrea', 'García', '3134567890', 'andrea.garcia@email.com', 'Calle 80 # 14-02'),
(105, 'Luis', 'Sánchez', NULL, 'luis.sanchez@email.com', 'Carrera 50 # 10-00'),
(106, 'Diana', 'Díaz', '3156789012', 'diana.diaz@email.com', NULL),
(107, 'Jorge', 'Martínez', '3167890123', 'jorge.martinez@email.com', 'Calle 127 # 50-20'),
(108, 'Natalia', 'Gómez', '3178901234', NULL, 'Carrera 70 # 45-12'),
(109, 'Esteban', 'Romero', '3189012345', 'esteban.romero@email.com', 'Calle 90 # 18-35'),
(110, 'Paula', 'Suárez', NULL, NULL, 'Carrera 15 # 85-40'),
(111, 'Ricardo', 'Alvarez', '3201234567', 'ricardo.alvarez@email.com', 'Calle 33 # 12-05'),
(112, 'Daniela', 'Moreno', '3212345678', 'daniela.moreno@email.com', 'Carrera 9 # 40-18'),
(113, 'Alejandro', 'Muñoz', '3223456789', 'alejandro.munoz@email.com', NULL),
(114, 'Claudia', 'Jiménez', '3234567890', 'claudia.jimenez@email.com', 'Calle 53 # 24-11'),
(115, 'Hugo', 'Benítez', '3245678901', 'hugo.benitez@email.com', 'Carrera 80 # 60-05');

INSERT INTO Roles (id_rol, nombre_rol) VALUES
(1, 'Administrador'),
(2, 'Vendedor'),
(3, 'Supervisor');

INSERT INTO Usuarios (id_usuario, nombre_completo, correo, contrasena, id_rol, estado) VALUES
(1, 'Admin Sistema', 'admin@empresa.com', 'e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855', 1, 'Activo'),
(101, 'Melissa Wood', 'melissa.wood@empresa.com', '4284db6592a724eb7cd8be07dfed35b30c0662c69233eae0eaeddc7d63cd9026', 2, 'Activo'),
(102, 'Pedro Salazar', 'pedro.salazar@empresa.com', '8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92', 2, 'Activo'),
(103, 'Lucía Fernández', 'lucia.f@empresa.com', '4813494d137e1631bba301d5acab6e7bb7aa74ce1185d456565ef51d737677b2', 2, 'Inactivo'),
(104, 'Marcos Peña', 'marcos.p@empresa.com', 'a665a45920422f9d417e4867efdc4fb8a04a1f3fff1fa07e998e86f7f7a27ae3', 2, 'Activo'),
(105, 'Sonia Cruz', 'sonia.cruz@empresa.com', 'b3a8ed03f56e828109d7a2202613ba24227914041a77ea2f65a1cd6631be0493', 3, 'Activo'),
(106, 'Felipe Ríos', 'felipe.rios@empresa.com', 'c7ad44cbe762a5abe0aedb94573d562538571831f480f531980720a239920194', 2, 'Inactivo'),
(107, 'Gabriela Meza', 'gabriela.m@empresa.com', '5e884898da28047151d0e56f8dc6292773603d0d6aabbdd62a11ef721d1542d8', 3, 'Activo'),
(108, 'Oscar Ospina', 'oscar.o@empresa.com', '603edd703a293471563b7372c2c109297a56a590d9e40e29652d5f2235f08722', 2, 'Activo'),
(109, 'Lorena Marín', 'lorena.m@empresa.com', 'a73d3393976356784d5f47051a868f00db721ef634ef8c847c2132d0cb539f37', 2, 'Activo'),
(110, 'Gonzalo Vélez', 'gonzalo.v@empresa.com', '21232f297a57a5a743894a0e4a801fc3', 2, 'Inactivo'),
(111, 'Beatriz Parra', 'beatriz.p@empresa.com', 'ee11cbb19052e40b07aac0ca060c23ee', 3, 'Activo'),
(112, 'Camilo Soto', 'camilo.s@empresa.com', '7b774ee354a0184487141f177b27000e', 2, 'Activo'),
(113, 'Isabel Agudelo', 'isabel.a@empresa.com', '5f4dcc3b5aa765d61d8327deb882cf99', 2, 'Activo'),
(114, 'Julián Delgado', 'julian.d@empresa.com', '098f6bcd4621d373cade4e832627b4f6', 2, 'Inactivo'),
(115, 'Oscar Ramirez', 'Oscar.d@empresa.com', '098f6bcd4621d373cade4e832627b4f4', 3, 'Activo');

INSERT INTO Venta (cod_venta, fecha_venta, cod_cliente, cod_usuario, total_venta, metodo_pago) VALUES
(1001, '2026-10-13 08:30:00', 101, 101, 15000.00, 'Efectivo'),
(1002, '2026-10-13 09:15:22', 102, 101, 45000.50, 'Tarjeta Debito'),
(1003, '2026-10-13 10:05:00', 103, 102, 120000.00, 'Tarjeta Credito'),
(1004, '2026-10-13 11:20:10', 104, 104, 8500.00, 'Efectivo'),
(1005, '2026-10-13 12:45:00', NULL, 101, 32000.00, 'Efectivo'),
(1006, '2026-10-14 08:00:15', 105, 108, 210000.00, 'Transferencia');

INSERT INTO localidad (cod_localidad, ciudad, departamento, direccion, barrio) VALUES
(1, 'Bogotá', 'Cundinamarca', 'Calle 10 # 5-20', 'La Candelaria'),
(2, 'Bogotá', 'Cundinamarca', 'Carrera 15 # 45-12', 'Chapinero'),
(3, 'Bogotá', 'Cundinamarca', 'Calle 100 # 19-40', 'Usaquén'),
(4, 'Bogotá', 'Cundinamarca', 'Avenida 68 # 45-00', 'Engativá'),
(5, 'Soacha', 'Cundinamarca', 'Carrera 7 # 30-15', 'San Mateo'),
(6, 'Medellín', 'Antioquia', 'Calle 50 # 43-20', 'El Poblado'),
(7, 'Cali', 'Valle del Cauca', 'Avenida 6 # 25-10', 'San Fernando'),
(8, 'Barranquilla', 'Atlántico', 'Calle 72 # 54-30', 'El Prado'),
(9, 'Bucaramanga', 'Santander', 'Carrera 27 # 36-18', 'Cabecera'),
(10, 'Cartagena', 'Bolívar', 'Calle 31 # 8-44', 'Bocagrande');

-- ASIGNAR LOCALIDAD A LOS USUARIOS

UPDATE Usuarios SET cod_localidad = 2 WHERE id_usuario = 101;
UPDATE Usuarios SET cod_localidad = 3 WHERE id_usuario = 102;
UPDATE Usuarios SET cod_localidad = 4 WHERE id_usuario = 103;
UPDATE Usuarios SET cod_localidad = 2 WHERE id_usuario = 104;
UPDATE Usuarios SET cod_localidad = 5 WHERE id_usuario = 105;
UPDATE Usuarios SET cod_localidad = 6 WHERE id_usuario = 106;
UPDATE Usuarios SET cod_localidad = 3 WHERE id_usuario = 107;
UPDATE Usuarios SET cod_localidad = 7 WHERE id_usuario = 108;
UPDATE Usuarios SET cod_localidad = 8 WHERE id_usuario = 109;
UPDATE Usuarios SET cod_localidad = 4 WHERE id_usuario = 111;
UPDATE Usuarios SET cod_localidad = 6 WHERE id_usuario = 112;
UPDATE Usuarios SET cod_localidad = 2 WHERE id_usuario = 113;

-- Mostrando Todos los diagramas del proyecto.docx. Página 1 de 6 Anterior

SELECT Modulo, nombre_permiso
FROM Permisos
WHERE nombre_permiso = 'registrar_venta';

SELECT Nombre
FROM Administrador
WHERE Nombre = 'Marius';

SELECT Apellido
FROM Administrador
WHERE Apellido = 'Mendoza';

SELECT cod_cliente
FROM Cliente
WHERE cod_cliente = 101;

-- Localidad

SELECT * FROM localidad;

SELECT ciudad, departamento, barrio
FROM localidad;

SELECT cod_localidad, barrio
FROM localidad
WHERE ciudad = 'Bogotá';

SELECT cod_localidad, ciudad, departamento, direccion, barrio
FROM localidad
WHERE departamento = 'Cundinamarca' AND cod_localidad > 0;

DELETE FROM localidad WHERE cod_localidad = 1;

-- roles

SELECT * FROM Roles;

SELECT nombre_rol
FROM Roles;

SELECT id_rol
FROM Roles
WHERE nombre_rol = 'Vendedor';

SELECT id_rol, nombre_rol
FROM Roles
WHERE nombre_rol = 'Supervisor' AND id_rol = 3;

-- usuarios

SELECT * FROM Usuarios;

SELECT id_usuario, nombre_completo
FROM Usuarios
WHERE id_usuario > 100;

SELECT id_rol, nombre_completo
FROM Usuarios
WHERE id_rol = 1;

SELECT id_rol, nombre_completo
FROM Usuarios
WHERE id_rol = 2;

SELECT id_rol, nombre_completo
FROM Usuarios
WHERE id_rol = 3;

SELECT estado, nombre_completo
FROM Usuarios
WHERE estado = 'Activo';

-- venta

SELECT cod_venta
FROM Venta
WHERE cod_venta = 1003;

SELECT cod_cliente
FROM Venta
WHERE cod_cliente = 105;

SELECT metodo_pago
FROM Venta
WHERE metodo_pago = 'Efectivo';

-- insert (insertar datos en las tablas)

-- tabla Cliente
INSERT INTO Cliente (cod_cliente, nombre, apellido, telefono, correo, direccion)
VALUES
(116, 'Marcela', 'Pérez', '3101234567', 'Marcela.perez@email.com', 'Calle 45 # 12-30'),
(117, 'Cristofer', 'Rodríguez', '3112345678', 'cristofer.rodriguez@email.com', 'Carrera 10 # 5-15'),
(118, 'Jimmy', 'López', '3123456789', 'jimmy.lopez@email.com', 'Avenida 30 # 20-10'),
(119, 'Andrea', 'Gimenez', '3134567890', 'andrea.gimenez@email.com', 'Calle 80 # 14-02'),
(120, 'Carlos', 'Sánchez', NULL, 'Carlos.sanchez@email.com', 'Carrera 50 # 10-00');

-- tabla Roles
INSERT INTO Roles (nombre_rol)
VALUES
('Cajero'),
('Farmaceutico'),
('Auxiliar de inventario'),
('Contador'),
('Domiciliario');

-- tabla Usuarios
INSERT INTO Usuarios
(id_usuario, nombre_completo, correo, contrasena, id_rol, estado)
VALUES
(116, 'Carlos Mendoza', 'carlos.mendoza@drogueria.com', '123456', 4, 'Activo'),
(117, 'Laura Martínez', 'laura.martinez@drogueria.com', '123456', 5, 'Activo'),
(118, 'Andrés Castillo', 'andres.castillo@drogueria.com', '123456', 6, 'Activo'),
(119, 'Daniela Torres', 'daniela.torres@drogueria.com', '123456', 7, 'Inactivo'),
(120, 'Felipe Ramírez', 'felipe.ramirez@drogueria.com', '123456', 8, 'Activo');

-- tabla Venta
INSERT INTO Venta (cod_venta, fecha_venta, cod_cliente, cod_usuario, total_venta, metodo_pago) VALUES
(1007, '2026-10-14 08:20:00', 101, 115, 28500.00, 'Efectivo'),
(1008, '2026-10-14 09:45:30', 102, 116, 67500.00, 'Tarjeta Debito'),
(1009, '2026-10-14 11:10:00', 103, 117, 92000.00, 'Tarjeta Credito'),
(1010, '2026-10-14 13:25:15', 104, 118, 18500.00, 'Efectivo'),
(1011, '2026-10-14 15:40:00', NULL, 119, 43000.00, 'Transferencia');

-- inner join (para consultas)

-- 1
CREATE OR REPLACE VIEW vw_inner_1_ventas_cliente AS
SELECT
    Cliente.nombre,
    Cliente.apellido,
    Venta.cod_venta,
    Venta.fecha_venta,
    Venta.total_venta
FROM Venta
INNER JOIN Cliente
ON Venta.cod_cliente = Cliente.cod_cliente;

-- 2
CREATE OR REPLACE VIEW vw_inner_2_ventas_usuario AS
SELECT
    Usuarios.nombre_completo,
    Venta.cod_venta,
    Venta.fecha_venta,
    Venta.total_venta,
    Venta.metodo_pago
FROM Venta
INNER JOIN Usuarios
ON Venta.cod_usuario = Usuarios.id_usuario;

-- 3
CREATE OR REPLACE VIEW vw_inner_3_usuarios_rol AS
SELECT
    Usuarios.nombre_completo,
    Usuarios.id_usuario,
    Usuarios.correo,
    Usuarios.estado,
    Roles.nombre_rol
FROM Usuarios
INNER JOIN Roles
ON Usuarios.id_rol = Roles.id_rol;

-- 4
CREATE OR REPLACE VIEW vw_inner_4_ventas_cliente_empleado AS
SELECT
    Venta.cod_venta,
    Cliente.nombre,
    Cliente.apellido,
    Usuarios.nombre_completo AS empleado,
    Venta.total_venta,
    Venta.metodo_pago
FROM Venta
LEFT JOIN Cliente
    ON Venta.cod_cliente = Cliente.cod_cliente
INNER JOIN Usuarios
    ON Venta.cod_usuario = Usuarios.id_usuario;

-- 5
CREATE OR REPLACE VIEW vw_inner_5_resumen_ventas_usuario AS
SELECT
    Usuarios.nombre_completo,
    COUNT(Venta.cod_venta) AS cantidad_ventas,
    SUM(Venta.total_venta) AS total_vendido
FROM Usuarios
INNER JOIN Venta
ON Usuarios.id_usuario = Venta.cod_usuario
GROUP BY Usuarios.id_usuario, Usuarios.nombre_completo;

-- FULL OUTER JOIN

-- 1
CREATE OR REPLACE VIEW vw_full_1_clientes_ventas AS
SELECT c.cod_cliente, c.nombre, c.apellido, v.cod_venta, v.total_venta
FROM Cliente c
LEFT JOIN Venta v ON c.cod_cliente = v.cod_cliente
UNION
SELECT c.cod_cliente, c.nombre, c.apellido, v.cod_venta, v.total_venta
FROM Cliente c
RIGHT JOIN Venta v ON c.cod_cliente = v.cod_cliente;

-- 2
CREATE OR REPLACE VIEW vw_full_2_usuarios_ventas AS
SELECT u.id_usuario, u.nombre_completo, v.cod_venta, v.fecha_venta, v.metodo_pago
FROM Usuarios u
LEFT JOIN Venta v ON u.id_usuario = v.cod_usuario;

-- 3
CREATE OR REPLACE VIEW vw_full_3_roles_usuarios AS
SELECT r.id_rol, r.nombre_rol, u.id_usuario, u.nombre_completo, u.estado
FROM Roles r
LEFT JOIN Usuarios u ON r.id_rol = u.id_rol;


-- 4
CREATE OR REPLACE VIEW vw_full_4_localidad_usuarios AS
SELECT l.cod_localidad, l.ciudad, l.barrio, u.id_usuario, u.nombre_completo
FROM localidad l
LEFT JOIN Usuarios u ON l.cod_localidad = u.cod_localidad
UNION
SELECT l.cod_localidad, l.ciudad, l.barrio, u.id_usuario, u.nombre_completo
FROM localidad l
RIGHT JOIN Usuarios u ON l.cod_localidad = u.cod_localidad;

-- 5
CREATE OR REPLACE VIEW vw_full_5_clientes_total_comprado AS
SELECT c.cod_cliente, c.nombre, t.num_ventas, t.total_comprado
FROM Cliente c
LEFT JOIN (
    SELECT cod_cliente, COUNT(*) AS num_ventas, SUM(total_venta) AS total_comprado
    FROM Venta
    GROUP BY cod_cliente
) t ON c.cod_cliente = t.cod_cliente
UNION
SELECT c.cod_cliente, c.nombre, t.num_ventas, t.total_comprado
FROM Cliente c
RIGHT JOIN (
    SELECT cod_cliente, COUNT(*) AS num_ventas, SUM(total_venta) AS total_comprado
    FROM Venta
    GROUP BY cod_cliente
) t ON c.cod_cliente = t.cod_cliente;

-- CROSS JOIN

-- 1
CREATE OR REPLACE VIEW vw_cross_1_roles_permisos AS
SELECT r.nombre_rol, p.nombre_permiso, p.Modulo
FROM Roles r
CROSS JOIN Permisos p;

-- 2
CREATE OR REPLACE VIEW vw_cross_2_roles_permisos_ventas AS
SELECT r.nombre_rol, p.nombre_permiso
FROM Roles r
CROSS JOIN Permisos p
WHERE p.Modulo = 'Ventas';

-- 3
CREATE OR REPLACE VIEW vw_cross_3_clientes_vendedores_activos AS
SELECT c.cod_cliente, c.nombre AS cliente, u.id_usuario, u.nombre_completo AS usuario
FROM Cliente c
CROSS JOIN Usuarios u
WHERE u.estado = 'Activo' AND u.id_rol = 2;

-- 4
CREATE OR REPLACE VIEW vw_cross_4_administradores_roles AS
SELECT a.id_administrador, a.Nombre, a.Apellido, r.nombre_rol
FROM Administrador a
CROSS JOIN Roles r;

-- 5
CREATE OR REPLACE VIEW vw_cross_5_clientes_metodos_pago AS
SELECT c.cod_cliente, c.nombre, c.apellido, m.metodo_pago
FROM Cliente c
CROSS JOIN (SELECT DISTINCT metodo_pago FROM Venta) m
ORDER BY c.cod_cliente, m.metodo_pago;

-- left join

-- 1
CREATE OR REPLACE VIEW vw_left_1_clientes_ventas AS
select c.nombre, v.cod_venta
from Cliente c
left join venta v on c.cod_cliente = v.cod_cliente;

-- 2
CREATE OR REPLACE VIEW vw_left_2_clientes_sin_ventas AS
select c.nombre, c.apellido
from Cliente c
left join venta v on c.cod_cliente = v.cod_cliente
where v.cod_venta is null;

-- 3
CREATE OR REPLACE VIEW vw_left_3_ventas_cliente_empleado AS
select v.cod_venta, c.nombre, u.nombre_completo
from Venta v
left join cliente c on v.cod_cliente = c.cod_cliente
left join usuarios u on v.cod_usuario = u.id_usuario;

-- 4
CREATE OR REPLACE VIEW vw_left_4_usuarios_por_rol AS
select r.nombre_rol, count(u.id_usuario) as total_usuarios
from Roles r
left join usuarios u on r.id_rol = u.id_rol
group by r.id_rol, r.nombre_rol;

-- 5
CREATE OR REPLACE VIEW vw_left_5_localidades_sin_usuarios AS
select l.ciudad, l.barrio
from Localidad l
left join usuarios u on l.cod_localidad = u.cod_localidad
where u.id_usuario is null;

-- right join

-- 1
CREATE OR REPLACE VIEW vw_right_1_clientes_ventas AS
SELECT
    c.cod_cliente,
    c.nombre,
    c.apellido,
    v.cod_venta,
    v.fecha_venta,
    v.total_venta,
    v.metodo_pago
FROM Venta v
RIGHT JOIN Cliente c
ON v.cod_cliente = c.cod_cliente;

-- 2
CREATE OR REPLACE VIEW vw_right_2_usuarios_ventas AS
SELECT
    u.id_usuario,
    u.nombre_completo,
    u.correo,
    u.estado,
    v.cod_venta,
    v.fecha_venta,
    v.total_venta,
    v.metodo_pago
FROM Venta v
RIGHT JOIN Usuarios u
ON v.cod_usuario = u.id_usuario;

-- 3
CREATE OR REPLACE VIEW vw_right_3_localidades_usuarios AS
SELECT
    l.cod_localidad,
    l.ciudad,
    l.departamento,
    l.direccion,
    l.barrio,
    u.id_usuario,
    u.nombre_completo,
    u.correo
FROM Usuarios u
RIGHT JOIN localidad l
ON u.cod_localidad = l.cod_localidad;

-- 4
CREATE OR REPLACE VIEW vw_right_4_clientes_resumen AS
SELECT
    l.cod_localidad,
    l.ciudad,
    l.departamento,
    l.direccion,
    l.barrio,
    u.id_usuario,
    u.nombre_completo,
    u.correo
FROM Usuarios u
RIGHT JOIN localidad l
ON u.cod_localidad = l.cod_localidad;

-- 5
CREATE OR REPLACE VIEW vw_right_5_ventas_clientes AS
SELECT
    c.cod_cliente,
    c.nombre,
    c.apellido,
    COALESCE(t.num_ventas, 0) AS cantidad_ventas,
    COALESCE(t.total_comprado, 0) AS total_comprado
FROM (
    SELECT
        cod_cliente,
        COUNT(*) AS num_ventas,
        SUM(total_venta) AS total_comprado
    FROM Venta
    WHERE cod_cliente IS NOT NULL
    GROUP BY cod_cliente
) t
RIGHT JOIN Cliente c
ON t.cod_cliente = c.cod_cliente;

-- Self join

-- 1
CREATE OR REPLACE VIEW vw_self_1_ventas_mismo_vendedor AS
SELECT v1.cod_usuario AS id_vendedor, v1.cod_venta AS venta_1, v1.total_venta AS monto_1, v2.cod_venta AS venta_2, v2.total_venta AS monto_2
FROM Venta v1
INNER JOIN Venta v2 ON v1.cod_usuario = v2.cod_usuario AND v1.cod_venta < v2.cod_venta;

-- 2
CREATE OR REPLACE VIEW vw_self_2_usuarios_mismo_rol_estado AS
SELECT u1.nombre_completo AS usuario_1, u2.nombre_completo AS usuario_2, u1.id_rol, u1.estado
FROM Usuarios u1
INNER JOIN Usuarios u2 ON u1.id_rol = u2.id_rol AND u1.estado = u2.estado AND u1.id_usuario < u2.id_usuario
ORDER BY u1.id_rol, u1.estado;

-- 3
CREATE OR REPLACE VIEW vw_self_3_permisos_mismo_modulo AS
select p1.nombre_permiso as permiso_1, p2.nombre_permiso as permiso_2, p1.modulo
from Permisos p1
inner join Permisos p2 on p1.modulo = p2.modulo and p1.id_permiso < p2.id_permiso;

-- 4
CREATE OR REPLACE VIEW vw_self_4_clientes_mismo_apellido AS
SELECT c1.apellido, c1.nombre AS cliente_1, c2.nombre AS cliente_2
FROM Cliente c1
INNER JOIN Cliente c2 ON c1.apellido = c2.apellido 
AND c1.cod_cliente < c2.cod_cliente;

-- 5
CREATE OR REPLACE VIEW vw_self_5_usuarios_misma_localidad AS
SELECT u1.nombre_completo AS usuario_1, u2.nombre_completo AS usuario_2, u1.cod_localidad
FROM Usuarios u1
INNER JOIN Usuarios u2
    ON u1.cod_localidad = u2.cod_localidad AND u1.id_usuario < u2.id_usuario;