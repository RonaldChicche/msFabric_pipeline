
IF NOT EXISTS (SELECT 1 FROM sys.schemas WHERE name = 'gold')
    EXEC('CREATE SCHEMA gold');
GO

IF OBJECT_ID('gold.fact_ventas') IS NULL
BEGIN
    CREATE TABLE gold.fact_ventas (
        id INT NOT NULL,
        fecha DATE NOT NULL,
        cantidad INT NOT NULL,
        importe_venta FLOAT NOT NULL,
        costo FLOAT NOT NULL,
        margen FLOAT NOT NULL,
        id_cliente INT NOT NULL,
        id_producto INT NOT NULL,
        id_sucursal INT NOT NULL
    );
END
GO

IF OBJECT_ID('gold.dim_cliente') IS NULL
BEGIN
    CREATE TABLE gold.dim_cliente (
        id_cliente     INT           NOT NULL,   
        nombre_cliente VARCHAR(200) NOT NULL,
        genero         VARCHAR(50)  NULL,
        ingreso_anual  FLOAT         NULL,
        estado_civil   VARCHAR(50)  NULL,
        rango_edad     VARCHAR(50)  NULL
    );
END
GO

IF OBJECT_ID('gold.dim_producto') IS NULL
BEGIN
    CREATE TABLE gold.dim_producto (
        id_producto            INT           NOT NULL,   
        nombre_producto        VARCHAR(200) NOT NULL,
        categoria_producto     VARCHAR(200) NULL,
        sub_categoria_producto VARCHAR(200) NULL,
        color                  VARCHAR(100) NULL,
        precio                 FLOAT         NULL
    );
END
GO

IF OBJECT_ID('gold.dim_sucursal') IS NULL
BEGIN
    CREATE TABLE gold.dim_sucursal (
        id_sucursal   INT           NOT NULL,  
        nombre_tienda VARCHAR(200) NOT NULL,
        tipo_tienda   VARCHAR(100) NULL,
        pais          VARCHAR(100) NULL
    );
END
GO

IF OBJECT_ID('gold.dim_calendario') IS NULL
BEGIN
    CREATE TABLE gold.dim_calendario (
        fecha            DATE          NOT NULL,
        day              INT           NOT NULL,
        month            INT           NOT NULL,
        year             INT           NOT NULL,
        mmmmyyyy         VARCHAR(20)   NOT NULL,
        yyyymm           VARCHAR(20)   NOT NULL
    );
END
GO