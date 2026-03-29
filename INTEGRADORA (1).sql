---  ---  ////////////////////////////             Crear base de datos 

CREATE DATABASE Sis_Riego; 
---  ////////////////////////////             Usar la base de datos 

USE Sis_Riego; 
---  Crear la tabla PROVEEDOR 

CREATE TABLE PROVEEDOR 

( 

    Id_Proveedor INT IDENTITY CONSTRAINT PK_Proveedor PRIMARY KEY, 

    Materia_Prima VARCHAR(50) NOT NULL 

); 
---  Crear la tabla FABRICACION  

CREATE TABLE FABRICACION ( 

    Id_Fabricacion INT IDENTITY CONSTRAINT PK_Fabricacion PRIMARY KEY, 

    Diseño BIT NOT NULL,  

    Control_de_calidad BIT NOT NULL,  

    Cantidad_de_producto_terminado INT NOT NULL , 

    Fecha_del_producto_terminado DATE NOT NULL, 

    Ensamblaje BIT NOT NULL,  

    Id_Proveedor INT NOT NULL CONSTRAINT FK_Fabricacion_Proveedor FOREIGN KEY REFERENCES PROVEEDOR (Id_Proveedor) 

); 

---  Crear la tabla ALMACEN 

CREATE TABLE ALMACEN 

( 

    Id_Almacen INT IDENTITY CONSTRAINT PK_Almacen PRIMARY KEY, 

    Inventario INT NOT NULL ,  
    Id_Fabricacion INT NOT NULL CONSTRAINT FK_Almacen_Fabricacion FOREIGN KEY REFERENCES FABRICACION (Id_Fabricacion)); 

    ---  Crear la tabla DISTRIBUCION 

CREATE TABLE DISTRIBUCION 

( 

    Id_Distribucion INT IDENTITY CONSTRAINT PK_Distribucion PRIMARY KEY, 

    Entregas INT NOT NULL ,  

CantidadDeProductoSolicitado INT NOT NULL ,  

    Id_Almacen INT NOT NULL CONSTRAINT FK_Distribucion_Almacen FOREIGN KEY REFERENCES ALMACEN (Id_Almacen) 

); 

---  Crear la tabla CONTABILIDAD 

CREATE TABLE CONTABILIDAD ( 

    Id_Contabilidad INT IDENTITY CONSTRAINT PK_Contabilidad PRIMARY KEY, 

    Precio_del_producto DECIMAL(10, 2) NOT NULL ,  

Analisis_Ventas VARCHAR(50) NOT NULL,  

Id_Almacen INT NOT NULL CONSTRAINT FK_Contabilidad_Almacen FOREIGN KEY REFERENCES ALMACEN (Id_Almacen), 

    Id_Distribucion INT NOT NULL CONSTRAINT FK_Contabilidad_Distribucion FOREIGN KEY REFERENCES DISTRIBUCION (Id_Distribucion) 

); 

--- Crear la tabla SUCURSALES 

CREATE TABLE SUCURSALES( 

Id_Sucursales INT IDENTITY CONSTRAINT PK_Sucursales PRIMARY KEY, 

Producto_En_Existencia INT NOT NULL, 

Id_Distribucion INT NOT NULL CONSTRAINT FK_Sucursales_Distribucion FOREIGN KEY 

REFERENCES DISTRIBUCION (Id_Distribucion) 

); 

--- Crear la tabla MANTENIMIENTO 
CREATE TABLE MANTENIMIENTO ( 

    Id_Mantenimiento INT IDENTITY CONSTRAINT PK_Mantenimiento PRIMARY KEY, 

    Atencion_al_cliente BIT NOT NULL,  

    Tecnicos_del_producto INT NOT NULL 

); 

-- Ver registros de cada tabla (la manera más simple)

SELECT * FROM PROVEEDOR;
SELECT * FROM FABRICACION;
SELECT * FROM ALMACEN;
SELECT * FROM DISTRIBUCION;
SELECT * FROM CONTABILIDAD;
SELECT * FROM SUCURSALES;
SELECT * FROM MANTENIMIENTO;


-- 1. Insertar en PROVEEDOR
INSERT INTO PROVEEDOR VALUES
( 'Plastico'),
( 'Metal'),
( 'Silicio'),
( 'Caucho'),
( 'Arena');

INSERT INTO FABRICACION VALUES
( 1, 1, 12, '2025-01-12', 1, 1),
( 1, 1, 19, '2025-02-12', 1, 2),
( 1, 1, 10, '2025-03-12', 1, 3),
( 1, 1, 20, '2025-04-13', 1, 4),
( 1, 1, 24, '2025-05-12', 1, 5);


INSERT INTO ALMACEN VALUES
(49, 1),
(24, 2),
(43, 3),
(24, 4),
(34, 5);


INSERT INTO DISTRIBUCION VALUES
(1, 10, 1),
(2, 10, 2),
(1, 10, 3),
(1, 10, 4),
(2, 8, 5);


INSERT INTO CONTABILIDAD VALUES
(150.00, 'Sobresaliente', 1, 1),
(150.00, 'Sobresaliente', 2, 2),
(150.00, 'Sobresaliente', 3, 3),
(150.00, 'Decente', 4, 4),
(160.00, 'Sobresaliente', 5, 5);


INSERT INTO SUCURSALES VALUES
(15, 1),
(14, 2),
(22, 3),
(9, 4),
(10, 5);

INSERT INTO MANTENIMIENTO VALUES
(1, 5),
(1, 5),
(1, 5),
(1, 3),
(1, 5);
--INNER JOIN
--Ver Fabricaciones y su Materia Prima (del Proveedor)

SELECT
    FABRICACION.Id_Fabricacion,
    FABRICACION.Cantidad_de_producto_terminado,
    PROVEEDOR.Materia_Prima AS Materia_Prima_Usada
FROM
    FABRICACION
INNER JOIN
    PROVEEDOR ON FABRICACION.Id_Proveedor = PROVEEDOR.Id_Proveedor;

    --Ver Almacenes y su Fabricación de Origen
    SELECT
    ALMACEN.Id_Almacen,
    ALMACEN.Inventario,
    FABRICACION.Cantidad_de_producto_terminado AS Cantidad_Fabricada
FROM
    ALMACEN
INNER JOIN
    FABRICACION ON ALMACEN.Id_Fabricacion = FABRICACION.Id_Fabricacion;

    --Ver Distribuciones y el Inventario del Almacén
    SELECT
    DISTRIBUCION.Id_Distribucion,
    DISTRIBUCION.Entregas,
    DISTRIBUCION.CantidadDeProductoSolicitado,
    ALMACEN.Inventario AS Inventario_Actual_Almacen
FROM
    DISTRIBUCION
INNER JOIN
    ALMACEN ON DISTRIBUCION.Id_Almacen = ALMACEN.Id_Almacen;

    --Ver Contabilidad y el Inventario del Almacén Asociado
    SELECT
    CONTABILIDAD.Id_Contabilidad,
    CONTABILIDAD.Precio_del_producto,
    CONTABILIDAD.Analisis_Ventas,
    ALMACEN.Inventario AS Inventario_Almacen_Reportado
FROM
    CONTABILIDAD
INNER JOIN
    ALMACEN ON CONTABILIDAD.Id_Almacen = ALMACEN.Id_Almacen;

    --Ver Contabilidad y los Detalles de Distribución Asociados
    SELECT
    CONTABILIDAD.Id_Contabilidad,
    CONTABILIDAD.Precio_del_producto,
    CONTABILIDAD.Analisis_Ventas,
    DISTRIBUCION.Entregas AS Entregas_Asociadas,
    DISTRIBUCION.CantidadDeProductoSolicitado AS Cantidad_Distribuida_Reportada
FROM
    CONTABILIDAD
INNER JOIN
    DISTRIBUCION ON CONTABILIDAD.Id_Distribucion = DISTRIBUCION.Id_Distribucion;


    --Ver Sucursales y los Detalles de la Distribución que las Abastece
    SELECT
    SUCURSALES.Id_Sucursales,
    SUCURSALES.Producto_En_Existencia,
    DISTRIBUCION.Entregas AS Entregas_Recibidas_Sucursal,
    DISTRIBUCION.CantidadDeProductoSolicitado AS Cantidad_Solicitada_Sucursal
FROM
    SUCURSALES
INNER JOIN
    DISTRIBUCION ON SUCURSALES.Id_Distribucion = DISTRIBUCION.Id_Distribucion;

    --Crear vista Materiales de la tabla proveedores
    CREATE VIEW Materiales AS
SELECT
    Id_Proveedor,
    Materia_Prima
FROM
    PROVEEDOR;
    SELECT * FROM Materiales;
    --Crear 2da vista   de la tabla proveedores
    CREATE VIEW  Numero_proveedores AS
    SELECT
    Id_Proveedor
    from
    PROVEEDOR;
    SELECT * FROM Numero_proveedores ;

    --Crear 1ra vista tabla fabricacion
    create view Filtros as
    select
    Diseño,Control_De_Calidad, Ensamblaje
from FABRICACION;
    SELECT * FROM Filtros ;

    --Crear 2da vista tabla fabricacion
    create view Info_Producto as
    select
    Cantidad_de_producto_terminado,Fecha_del_producto_terminado
from FABRICACION;
    SELECT * FROM Info_Producto ;

    --1ra vista tabla Almacen
    create view Inventario as
    select
    Inventario
from ALMACEN;
    SELECT * FROM Inventario ;

    --2da vista tabla Almacen
    create view Inventario_F as
    select
    Inventario, Id_Fabricacion
from ALMACEN;
    SELECT * FROM Inventario_F ;

    --1ra vista tabla distribucion
    CREATE VIEW Distribucion_Basico AS
SELECT
    Id_Distribucion,
    Entregas,
    CantidadDeProductoSolicitado,
    Id_Almacen
FROM
    DISTRIBUCION;
        SELECT * FROM Distribucion_Basico ;
      
      --2da vista distribucion
        CREATE VIEW vw_DistribucionConAlmacen AS
SELECT
    DISTRIBUCION.Id_Distribucion,
    DISTRIBUCION.Entregas,
    DISTRIBUCION.CantidadDeProductoSolicitado,
    ALMACEN.Inventario AS Inventario_Desde_Almacen
FROM
    DISTRIBUCION
INNER JOIN
    ALMACEN ON DISTRIBUCION.Id_Almacen = ALMACEN.Id_Almacen;
            SELECT * FROM vw_DistribucionConAlmacen ;

            --1ra vista contabilidad
            CREATE VIEW ContabilidadBasico AS
SELECT
    Id_Contabilidad,
    Precio_del_producto,
    Analisis_Ventas
FROM
    CONTABILIDAD;
                SELECT * FROM ContabilidadBasico ;

                --2da vista contabilidad
                CREATE VIEW ContabilidadDetalle AS
SELECT
    CONTABILIDAD.Id_Contabilidad,
    CONTABILIDAD.Precio_del_producto,
    CONTABILIDAD.Analisis_Ventas,
    ALMACEN.Inventario AS Inventario_Almacen_Asociado,
    DISTRIBUCION.Entregas AS Entregas_Distribucion_Asociada
FROM
    CONTABILIDAD
INNER JOIN
    ALMACEN ON CONTABILIDAD.Id_Almacen = ALMACEN.Id_Almacen
INNER JOIN
    DISTRIBUCION ON CONTABILIDAD.Id_Distribucion = DISTRIBUCION.Id_Distribucion;
    SELECT * FROM ContabilidadBasico ;

    --1ra vista sucursales
    CREATE VIEW SucursalesBasico AS
SELECT
    Id_Sucursales,
    Producto_En_Existencia,
    Id_Distribucion
FROM
    SUCURSALES;
        SELECT * FROM  SucursalesBasico ;

        --2da vista sucursales
        CREATE VIEW vSucursalesDetalle AS
SELECT
    SUCURSALES.Id_Sucursales,
    SUCURSALES.Producto_En_Existencia,
    DISTRIBUCION.Entregas AS Entregas_Recibidas,
    DISTRIBUCION.CantidadDeProductoSolicitado AS Cantidad_Solicitada_Distribucion
FROM
    SUCURSALES
INNER JOIN
    DISTRIBUCION ON SUCURSALES.Id_Distribucion = DISTRIBUCION.Id_Distribucion;
            SELECT * FROM  vSucursalesDetalle ;

            --1ra vista mantenimiento
            CREATE VIEW MantenimientoBasico AS
SELECT
    Id_Mantenimiento,
    Atencion_al_cliente,
    Tecnicos_del_producto
FROM
    MANTENIMIENTO;
                SELECT * FROM  MantenimientoBasico ;

                --2da vista mantenimiento
                CREATE VIEW MantenimientoTecnicosActivos AS
SELECT
    Id_Mantenimiento,
    Tecnicos_del_producto
FROM
    MANTENIMIENTO
WHERE
    Atencion_al_cliente = 1;
                    SELECT * FROM MantenimientoTecnicosActivos  ;

-- Procedimiento para buscar en proveedor por materia prima

CREATE PROCEDURE sp_BuscarProveedorPorMateriaPrima
    @TextoBusqueda VARCHAR(50)
AS
SELECT * FROM PROVEEDOR
WHERE Materia_Prima LIKE '%' + @TextoBusqueda + '%';
EXEC sp_BuscarProveedorPorMateriaPrima 'Met';  -- Busca 'Metal'


-- Procedimiento para buscar en CONTABILIDAD por Analisis_Ventas
CREATE PROCEDURE sp_BuscarContabilidadPorAnalisisVentas
    @TextoBusqueda VARCHAR(50)
AS
SELECT * FROM CONTABILIDAD
WHERE Analisis_Ventas LIKE '%' + @TextoBusqueda + '%';
EXEC sp_BuscarContabilidadPorAnalisisVentas 'Sobr%';



CREATE PROCEDURE sp_BuscarProveedorPorId
    @IdProveedor INT
AS
SELECT * FROM PROVEEDOR
WHERE Id_Proveedor = @IdProveedor;
GO

-- Procedimiento para buscar en FABRICACION por Cantidad_de_producto_terminado
DROP PROCEDURE IF EXISTS sp_BuscarFabricacionPorCantidadProducto;
GO
CREATE PROCEDURE sp_BuscarFabricacionPorCantidadProducto
    @Cantidad INT
AS
SELECT * FROM FABRICACION
WHERE Cantidad_de_producto_terminado = @Cantidad;
GO

-- Procedimiento para buscar en ALMACEN por Inventario
DROP PROCEDURE IF EXISTS sp_BuscarAlmacenPorInventario;
GO
CREATE PROCEDURE sp_BuscarAlmacenPorInventario
    @Inventario INT
AS
SELECT * FROM ALMACEN
WHERE Inventario = @Inventario;
GO

-- Procedimiento para buscar en DISTRIBUCION por Entregas
DROP PROCEDURE IF EXISTS sp_BuscarDistribucionPorEntregas;
GO
CREATE PROCEDURE sp_BuscarDistribucionPorEntregas
    @Entregas INT
AS
SELECT * FROM DISTRIBUCION
WHERE Entregas = @Entregas;
GO

-- Procedimiento para buscar en DISTRIBUCION por CantidadDeProductoSolicitado
DROP PROCEDURE IF EXISTS sp_BuscarDistribucionPorCantidadSolicitada;
GO
CREATE PROCEDURE sp_BuscarDistribucionPorCantidadSolicitada
    @CantidadSolicitada INT
AS
SELECT * FROM DISTRIBUCION
WHERE CantidadDeProductoSolicitado = @CantidadSolicitada;
GO

-- Procedimiento para buscar en CONTABILIDAD por Precio_del_producto
DROP PROCEDURE IF EXISTS sp_BuscarContabilidadPorPrecioProducto;
GO
CREATE PROCEDURE sp_BuscarContabilidadPorPrecioProducto
    @Precio DECIMAL(10, 2)
AS
SELECT * FROM CONTABILIDAD
WHERE Precio_del_producto = @Precio;
GO

-- Procedimiento para buscar en SUCURSALES por Producto_En_Existencia
DROP PROCEDURE IF EXISTS sp_BuscarSucursalesPorExistencia;
GO
CREATE PROCEDURE sp_BuscarSucursalesPorExistencia
    @Existencia INT
AS
SELECT * FROM SUCURSALES
WHERE Producto_En_Existencia = @Existencia;
GO

-- Procedimiento para buscar en MANTENIMIENTO por Tecnicos_del_producto

CREATE PROCEDURE sp_BuscarMantenimientoPorTecnicos
    @Tecnicos INT
AS
SELECT * FROM MANTENIMIENTO
WHERE Tecnicos_del_producto = @Tecnicos;


-- Procedimiento para buscar en PROVEEDOR por Id_Proveedor
CREATE PROCEDURE sp_BuscarProveedorPorId
    @IdProveedor INT
AS
SELECT * FROM PROVEEDOR
WHERE Id_Proveedor = @IdProveedor;
EXEC sp_BuscarProveedorPorId 3; -- Busca el proveedor con Id_Proveedor = 3


-- Procedimiento para buscar en FABRICACION por Cantidad_de_producto_terminado

CREATE PROCEDURE sp_BuscarFabricacionPorCantidadProducto
    @Cantidad INT
AS
SELECT * FROM FABRICACION
WHERE Cantidad_de_producto_terminado = @Cantidad;
EXEC sp_BuscarFabricacionPorCantidadProducto 10; -- Busca fabricaciones con 10 unidades terminadas


-- Procedimiento para buscar en ALMACEN por Inventario

CREATE PROCEDURE sp_BuscarAlmacenPorInventario
    @Inventario INT
AS
SELECT * FROM ALMACEN
WHERE Inventario = @Inventario;
EXEC sp_BuscarAlmacenPorInventario 49; -- Busca almacenes con 49 unidades en inventario


-- Procedimiento para buscar en DISTRIBUCION por Entregas

CREATE PROCEDURE sp_BuscarDistribucionPorEntregas
    @Entregas INT
AS
SELECT * FROM DISTRIBUCION
WHERE Entregas = @Entregas;
EXEC sp_BuscarDistribucionPorEntregas 1; -- Busca distribuciones con 1 entrega



-- Procedimiento para buscar en CONTABILIDAD por Precio_del_producto
CREATE PROCEDURE sp_BuscarContabilidadPorPrecioProducto
    @Precio DECIMAL(10, 2)
AS
SELECT * FROM CONTABILIDAD
WHERE Precio_del_producto = @Precio;
EXEC sp_BuscarContabilidadPorPrecioProducto 150.00; -- Busca registros contables con precio 150.00



-- Procedimiento para buscar en SUCURSALES por Producto_En_Existencia

CREATE PROCEDURE sp_BuscarSucursalesPorExistencia
    @Existencia INT
AS
SELECT * FROM SUCURSALES
WHERE Producto_En_Existencia = @Existencia;
EXEC sp_BuscarSucursalesPorExistencia 15; -- Busca sucursales con 15 productos en existencia



-- Procedimiento para buscar en MANTENIMIENTO por Tecnicos_del_producto
CREATE PROCEDURE sp_BuscarMantenimientoPorTecnicos
    @Tecnicos INT
AS
SELECT * FROM MANTENIMIENTO
WHERE Tecnicos_del_producto = @Tecnicos;
EXEC sp_BuscarMantenimientoPorTecnicos 5; -- Busca registros de mantenimiento con 5 técnicos


-- Procedimiento para ver todos los registros de PROVEEDOR
CREATE PROCEDURE sp_VerTodosProveedores
AS
SELECT * FROM PROVEEDOR;
EXEC sp_VerTodosProveedores;


-- Procedimiento para ver todos los registros de FABRICACION

CREATE PROCEDURE sp_VerTodasFabricaciones
AS
SELECT * FROM FABRICACION;
EXEC sp_VerTodasFabricaciones;


-- Procedimiento para ver todos los registros de ALMACEN

CREATE PROCEDURE sp_VerTodosAlmacenes
AS
SELECT * FROM ALMACEN;
EXEC sp_VerTodosAlmacenes;


-- Procedimiento para ver todos los registros de DISTRIBUCION

CREATE PROCEDURE sp_VerTodasDistribuciones
AS
SELECT * FROM DISTRIBUCION;
EXEC sp_VerTodasDistribuciones;


-- Procedimiento para ver todos los registros de CONTABILIDAD

CREATE PROCEDURE sp_VerTodasContabilidades
AS
SELECT * FROM CONTABILIDAD;
EXEC sp_VerTodasContabilidades;


-- Procedimiento para ver todos los registros de SUCURSALES

CREATE PROCEDURE sp_VerTodasSucursales
AS
SELECT * FROM SUCURSALES;

EXEC sp_VerTodasSucursales;

-- Procedimiento para ver todos los registros de MANTENIMIENTO



CREATE PROCEDURE sp_VerTodoMantenimiento
AS
SELECT * FROM MANTENIMIENTO;
EXEC sp_VerTodoMantenimiento;





-- Procedimiento para dar de alta un registro en PROVEEDOR
CREATE PROCEDURE sp_AltaProveedor
    @Materia_Prima VARCHAR(50)
AS
INSERT INTO PROVEEDOR (Materia_Prima) VALUES
(@Materia_Prima);
EXEC sp_AltaProveedor 'Madera';


-- Procedimiento para dar de alta un registro en FABRICACION

CREATE PROCEDURE sp_AltaFabricacion
    @Diseño BIT,
    @Control_de_calidad BIT,
    @Cantidad_de_producto_terminado INT,
    @Fecha_del_producto_terminado DATE,
    @Ensamblaje BIT,
    @Id_Proveedor INT
AS
INSERT INTO FABRICACION (Diseño, Control_de_calidad, Cantidad_de_producto_terminado, Fecha_del_producto_terminado, Ensamblaje, Id_Proveedor) VALUES
(@Diseño, @Control_de_calidad, @Cantidad_de_producto_terminado, @Fecha_del_producto_terminado, @Ensamblaje, @Id_Proveedor);
EXEC sp_AltaFabricacion 1, 1, 30, '2025-06-20', 1, 1;


-- Procedimiento para dar de alta un registro en ALMACEN

CREATE PROCEDURE sp_AltaAlmacen
    @Inventario INT,
    @Id_Fabricacion INT
AS
INSERT INTO ALMACEN (Inventario, Id_Fabricacion) VALUES
(@Inventario, @Id_Fabricacion);
EXEC sp_AltaAlmacen 50, 1;

-- Procedimiento para dar de alta un registro en DISTRIBUCION

CREATE PROCEDURE sp_AltaDistribucion
    @Entregas INT,
    @CantidadDeProductoSolicitado INT,
    @Id_Almacen INT
AS
INSERT INTO DISTRIBUCION (Entregas, CantidadDeProductoSolicitado, Id_Almacen) VALUES
(@Entregas, @CantidadDeProductoSolicitado, @Id_Almacen);
EXEC sp_AltaDistribucion 3, 100, 1;



-- Procedimiento para dar de alta un registro en CONTABILIDAD

CREATE PROCEDURE sp_AltaContabilidad
    @Precio_del_producto DECIMAL(10, 2),
    @Analisis_Ventas VARCHAR(50),
    @Id_Almacen INT,
    @Id_Distribucion INT
AS
INSERT INTO CONTABILIDAD (Precio_del_producto, Analisis_Ventas, Id_Almacen, Id_Distribucion) VALUES
(@Precio_del_producto, @Analisis_Ventas, @Id_Almacen, @Id_Distribucion);
EXEC sp_AltaContabilidad 120.00, 'Regular', 2, 2;



-- Procedimiento para dar de alta un registro en SUCURSALES
CREATE PROCEDURE sp_AltaSucursales
    @Producto_En_Existencia INT,
    @Id_Distribucion INT
AS
INSERT INTO SUCURSALES (Producto_En_Existencia, Id_Distribucion) VALUES
(@Producto_En_Existencia, @Id_Distribucion);

EXEC sp_AltaSucursales 5, 2;



-- Procedimiento para dar de alta un registro en MANTENIMIENTO
CREATE PROCEDURE sp_AltaMantenimiento
    @Atencion_al_cliente BIT,
    @Tecnicos_del_producto INT
AS
INSERT INTO MANTENIMIENTO (Atencion_al_cliente, Tecnicos_del_producto) VALUES
(@Atencion_al_cliente, @Tecnicos_del_producto);
EXEC sp_AltaMantenimiento 1, 4;




-- Procedimiento para dar de baja un registro en PROVEEDOR por Id_Proveedor

CREATE PROCEDURE sp_BajaProveedorPorId
    @Id_Proveedor INT
AS
DELETE FROM PROVEEDOR
WHERE Id_Proveedor = @Id_Proveedor;
EXEC sp_BajaProveedorPorId 6;



-- Procedimiento para dar de baja un registro en FABRICACION por Id_Fabricacion

CREATE PROCEDURE sp_BajaFabricacionPorId
    @Id_Fabricacion INT
AS
DELETE FROM FABRICACION
WHERE Id_Fabricacion = @Id_Fabricacion;
EXEC sp_BajaFabricacionPorId 6;


-- Procedimiento para dar de baja un registro en ALMACEN por Id_Almacen

CREATE PROCEDURE sp_BajaAlmacenPorId
    @Id_Almacen INT
AS
DELETE FROM ALMACEN
WHERE Id_Almacen = @Id_Almacen;
EXEC sp_BajaAlmacenPorId 6;


-- Procedimiento para dar de baja un registro en DISTRIBUCION por Id_Distribucion

CREATE PROCEDURE sp_BajaDistribucionPorId
    @Id_Distribucion INT
AS
DELETE FROM DISTRIBUCION
WHERE Id_Distribucion = @Id_Distribucion;
EXEC sp_BajaDistribucionPorId 6;

-- Procedimiento para dar de baja un registro en CONTABILIDAD por Id_Contabilidad

CREATE PROCEDURE sp_BajaContabilidadPorId
    @Id_Contabilidad INT
AS
DELETE FROM CONTABILIDAD
WHERE Id_Contabilidad = @Id_Contabilidad;
EXEC sp_BajaContabilidadPorId 6;


-- Procedimiento para dar de baja un registro en SUCURSALES por Id_Sucursales

CREATE PROCEDURE sp_BajaSucursalesPorId
    @Id_Sucursales INT
AS
DELETE FROM SUCURSALES
WHERE Id_Sucursales = @Id_Sucursales;
EXEC sp_BajaSucursalesPorId 6;

-- Procedimiento para dar de baja un registro en MANTENIMIENTO por Id_Mantenimiento

CREATE PROCEDURE sp_BajaMantenimientoPorId
    @Id_Mantenimiento INT
AS
DELETE FROM MANTENIMIENTO
WHERE Id_Mantenimiento = @Id_Mantenimiento;

EXEC sp_BajaMantenimientoPorId 6;






-- Procedimiento para dar de baja registros en PROVEEDOR por Materia_Prima
CREATE PROCEDURE sp_BajaProveedorPorMateriaPrima
    @Materia_Prima_Condicion VARCHAR(50)
AS
DELETE FROM PROVEEDOR
WHERE Materia_Prima = @Materia_Prima_Condicion;
EXEC sp_BajaSucursalesPorId 1;


-- Procedimiento para dar de baja registros en FABRICACION por Cantidad_de_producto_terminado

CREATE PROCEDURE sp_BajaFabricacionPorCantidadProducto
    @Cantidad_Producto_Condicion INT
AS
DELETE FROM FABRICACION
WHERE Cantidad_de_producto_terminado = @Cantidad_Producto_Condicion;

EXEC sp_BajaContabilidadPorId 1;

-- Procedimiento para dar de baja registros en ALMACEN por Inventario

CREATE PROCEDURE sp_BajaAlmacenPorInventario
    @Inventario_Condicion INT
AS
DELETE FROM ALMACEN
WHERE Inventario = @Inventario_Condicion;
EXEC sp_BajaDistribucionPorId 1;


-- Procedimiento para dar de baja registros en DISTRIBUCION por CantidadDeProductoSolicitado

CREATE PROCEDURE sp_BajaDistribucionPorCantidadSolicitada
    @CantidadSolicitada_Condicion INT
AS
DELETE FROM DISTRIBUCION
WHERE CantidadDeProductoSolicitado = @CantidadSolicitada_Condicion;
EXEC sp_BajaAlmacenPorId 1;


-- Procedimiento para dar de baja registros en CONTABILIDAD por Analisis_Ventas

CREATE PROCEDURE sp_BajaContabilidadPorAnalisisVentas
    @Analisis_Ventas_Condicion VARCHAR(50)
AS
DELETE FROM CONTABILIDAD
WHERE Analisis_Ventas = @Analisis_Ventas_Condicion;

EXEC sp_BajaFabricacionPorId 1;

-- Procedimiento para dar de baja registros en SUCURSALES por Producto_En_Existencia

CREATE PROCEDURE sp_BajaSucursalesPorExistencia
    @Producto_En_Existencia_Condicion INT
AS
DELETE FROM SUCURSALES
WHERE Producto_En_Existencia = @Producto_En_Existencia_Condicion;
EXEC sp_BajaProveedorPorMateriaPrima 'Plastico';


-- Procedimiento para dar de baja registros en MANTENIMIENTO por Tecnicos_del_producto

CREATE PROCEDURE sp_BajaMantenimientoPorTecnicos
    @Tecnicos_Condicion INT
AS
DELETE FROM MANTENIMIENTO
WHERE Tecnicos_del_producto = @Tecnicos_Condicion;
EXEC sp_BajaMantenimientoPorId 6;



-- ////////////////////// PROCEDIMIENTOS CAMBIOS

-- Procedimiento para cambiar la Materia_Prima de un PROVEEDOR

CREATE PROCEDURE sp_CambiarMateriaPrimaProveedor
    @Id_Proveedor INT,
    @NuevaMateria_Prima VARCHAR(50)
AS
UPDATE PROVEEDOR SET Materia_Prima = @NuevaMateria_Prima
WHERE Id_Proveedor = @Id_Proveedor;
EXEC sp_CambiarMateriaPrimaProveedor 1, 'Goma';

GO

-- Procedimiento para cambiar la Cantidad_de_producto_terminado de una FABRICACION

CREATE PROCEDURE sp_CambiarCantidadFabricacion
    @Id_Fabricacion INT,
    @NuevaCantidad INT
AS
UPDATE FABRICACION SET Cantidad_de_producto_terminado = @NuevaCantidad
WHERE Id_Fabricacion = @Id_Fabricacion;

EXEC sp_CambiarCantidadFabricacion 2, 25;

GO

-- Procedimiento para cambiar el Inventario de un ALMACEN

CREATE PROCEDURE sp_CambiarInventarioAlmacen
    @Id_Almacen INT,
    @NuevoInventario INT
AS
UPDATE ALMACEN SET Inventario = @NuevoInventario
WHERE Id_Almacen = @Id_Almacen;
EXEC sp_CambiarInventarioAlmacen 3, 60;

GO

-- Procedimiento para cambiar el número de Entregas de una DISTRIBUCION

CREATE PROCEDURE sp_CambiarEntregasDistribucion
    @Id_Distribucion INT,
    @NuevasEntregas INT
AS
UPDATE DISTRIBUCION SET Entregas = @NuevasEntregas
WHERE Id_Distribucion = @Id_Distribucion;
EXEC sp_CambiarEntregasDistribucion 4, 3;

GO

-- Procedimiento para cambiar el Analisis_Ventas de un registro de CONTABILIDAD

CREATE PROCEDURE sp_CambiarAnalisisVentasContabilidad
    @Id_Contabilidad INT,
    @NuevoAnalisis VARCHAR(50)
AS
UPDATE CONTABILIDAD SET Analisis_Ventas = @NuevoAnalisis
WHERE Id_Contabilidad = @Id_Contabilidad;
EXEC sp_CambiarAnalisisVentasContabilidad 5, 'Excelente';

GO

-- Procedimiento para cambiar la Producto_En_Existencia de una SUCURSAL

CREATE PROCEDURE sp_CambiarExistenciaSucursal
    @Id_Sucursales INT,
    @NuevaExistencia INT
AS
UPDATE SUCURSALES SET Producto_En_Existencia = @NuevaExistencia
WHERE Id_Sucursales = @Id_Sucursales;
EXEC sp_CambiarExistenciaSucursal 1, 20;



-- Procedimiento para cambiar los Tecnicos_del_producto de un registro de MANTENIMIENTO

CREATE PROCEDURE sp_CambiarTecnicosMantenimiento
    @Id_Mantenimiento INT,
    @NuevosTecnicos INT
AS
UPDATE MANTENIMIENTO SET Tecnicos_del_producto = @NuevosTecnicos
WHERE Id_Mantenimiento = @Id_Mantenimiento;
EXEC sp_CambiarTecnicosMantenimiento 2, 6;



















