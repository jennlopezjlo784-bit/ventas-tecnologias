/*===========================================================
 SECCIÓN 1: DEFINICIÓN DEL ESQUEMA (DDL)
 Modelo: Ventas de Tecnología
===========================================================*/

-- Eliminar tablas si existen (permite ejecutar el script varias veces)
DROP TABLE IF EXISTS Ventas;
DROP TABLE IF EXISTS Productos;
DROP TABLE IF EXISTS Clientes;
DROP TABLE IF EXISTS Categorias;

-- ==========================
-- Tabla Categorías
-- ==========================
CREATE TABLE Categorias (
    CategoriaID INT PRIMARY KEY,
    NombreCategoria VARCHAR(100) NOT NULL
);

-- ==========================
-- Tabla Productos
-- ==========================
CREATE TABLE Productos (
    ProductoID INT PRIMARY KEY,
    Nombre VARCHAR(100) NOT NULL,
    Precio DECIMAL(10,2) NOT NULL,
    CategoriaID INT NOT NULL,
    CONSTRAINT FK_Productos_Categorias
        FOREIGN KEY (CategoriaID)
        REFERENCES Categorias(CategoriaID)
);

-- ==========================
-- Tabla Clientes
-- ==========================
CREATE TABLE Clientes (
    ClienteID INT PRIMARY KEY,
    Nombre VARCHAR(100) NOT NULL,
    Email VARCHAR(150) NOT NULL UNIQUE,
    Ciudad VARCHAR(100) NOT NULL
);

-- ==========================
-- Tabla Ventas
-- ==========================
CREATE TABLE Ventas (
    VentaID INT PRIMARY KEY,
    Fecha DATE NOT NULL,
    ClienteID INT NOT NULL,
    ProductoID INT NOT NULL,
    Cantidad INT NOT NULL,

    CONSTRAINT FK_Ventas_Clientes
        FOREIGN KEY (ClienteID)
        REFERENCES Clientes(ClienteID),

    CONSTRAINT FK_Ventas_Productos
        FOREIGN KEY (ProductoID)
        REFERENCES Productos(ProductoID)
);

/*===========================================================
 SECCIÓN 2: RESTRICCIONES DE INTEGRIDAD
===========================================================*/

-- Integridad garantizada mediante:
-- ✔ PRIMARY KEY en todas las tablas.
-- ✔ FOREIGN KEY en Productos y Ventas.
-- ✔ NOT NULL en los campos críticos.
-- ✔ UNIQUE en Email del cliente.

/*===========================================================
 SECCIÓN 3: CARGA INICIAL DE DATOS (DML)
===========================================================*/

-- Categorías
INSERT INTO Categorias VALUES
(1,'Notebooks'),
(2,'Periféricos'),
(3,'Monitores');

-- Productos
INSERT INTO Productos VALUES
(1,'Notebook Lenovo ThinkPad',980000.00,1),
(2,'Notebook HP Pavilion',870000.00,1),
(3,'Mouse Logitech M170',22000.00,2),
(4,'Teclado Redragon Kumara',56000.00,2),
(5,'Monitor Samsung 24"',245000.00,3);

-- Clientes
INSERT INTO Clientes VALUES
(1,'Juan Pérez','juan@gmail.com','Buenos Aires'),
(2,'María Gómez','maria@gmail.com','Córdoba'),
(3,'Carlos López','carlos@gmail.com','Rosario');

-- Ventas (10 registros)

INSERT INTO Ventas VALUES
(1,'2026-07-01',1,1,1);

INSERT INTO Ventas VALUES
(2,'2026-07-01',2,3,2);

INSERT INTO Ventas VALUES
(3,'2026-07-02',3,5,1);

INSERT INTO Ventas VALUES
(4,'2026-07-03',1,4,1);

INSERT INTO Ventas VALUES
(5,'2026-07-04',2,2,1);

INSERT INTO Ventas VALUES
(6,'2026-07-05',3,3,3);

INSERT INTO Ventas VALUES
(7,'2026-07-06',1,5,2);

INSERT INTO Ventas VALUES
(8,'2026-07-07',2,1,1);

INSERT INTO Ventas VALUES
(9,'2026-07-08',3,4,2);

INSERT INTO Ventas VALUES
(10,'2026-07-09',1,2,1);





                 CATEGORIAS
              ----------------
              CategoriaID (PK)
              NombreCategoria
                     │
                     │
                     │
                 PRODUCTOS
              ----------------
              ProductoID (PK)
              Nombre
              Precio
              CategoriaID (FK)
                     │
                     │
        ┌────────────┘
        │
        │
CLIENTES│                VENTAS
---------            ------------------
ClienteID (PK)       VentaID (PK)
Nombre               Fecha
Email                ClienteID (FK)
Ciudad               ProductoID (FK)
                     Cantidad
