USE ComercialAndinaDB;
GO

-- 1. Verificar tablas base y cantidad de registros en ComercialAndinaDB
SELECT 
    t.name AS Tabla,
    p.rows AS CantidadRegistros
FROM sys.tables t
INNER JOIN sys.partitions p 
    ON t.object_id = p.object_id
WHERE p.index_id IN (0, 1)
ORDER BY t.name;
GO

-- 2. Verificar restricciones de integridad (PK, FK, UNIQUE, CHECK)
SELECT 
    OBJECT_NAME(parent_object_id) AS Tabla,
    name AS NombreRestriccion,
    type_desc AS TipoRestriccion
FROM sys.objects
WHERE type IN ('PK', 'F', 'UQ', 'C')
ORDER BY Tabla, TipoRestriccion;
GO

-- 3. Validar consistencia entre cabecera (Operaciones) y detalle (DetalleOperaciones)
SELECT 
    o.NumeroComprobante,
    o.Subtotal,
    COUNT(d.DetalleID) AS LineasDetalle,
    COALESCE(SUM(d.ImporteLinea), 0) AS SumaDetalle
FROM Operaciones o
LEFT JOIN DetalleOperaciones d 
    ON o.OperacionID = d.OperacionID
GROUP BY o.NumeroComprobante, o.Subtotal
ORDER BY o.NumeroComprobante;
GO