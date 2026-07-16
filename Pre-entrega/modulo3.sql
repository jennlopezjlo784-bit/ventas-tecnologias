-- ==========================================================
-- MÓDULO 2 - UNIDAD 1
-- Diseño de tablas para un sistema de ventas
-- ==========================================================

-- ----------------------------------------------------------
-- TABLA: CLIENTES
-- ----------------------------------------------------------

CREATE TABLE clientes(

    -- Número entero para identificar de forma única a cada cliente
    id_cliente INT,

    -- Texto de hasta 100 caracteres para almacenar el nombre
    nombre VARCHAR(100),

    -- Texto largo para guardar observaciones o biografía del cliente
    perfil_bio TEXT,

    -- Almacena únicamente la fecha de registro
    fecha_registro DATE

);

-- ----------------------------------------------------------
-- TABLA: PRODUCTOS
-- ----------------------------------------------------------

CREATE TABLE productos (

    -- Número entero para identificar cada producto
    id_producto INT,

    -- Texto de hasta 255 caracteres para describir el producto
    descripcion VARCHAR(255),

    -- Se utiliza DECIMAL para evitar errores de precisión con valores monetarios
    precio DECIMAL(10,2),

    -- Indica si el producto está activo.
    -- 1 = Activo
    -- 0 = Inactivo
    esta_activo SMALLINT

);
