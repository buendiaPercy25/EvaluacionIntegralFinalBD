USE master;
GO

SET QUOTED_IDENTIFIER ON;
SET ANSI_WARNINGS ON;
SET ARITHABORT ON;
GO

-- Verificación de los respaldos

RESTORE VERIFYONLY
FROM DISK = N'AndinaVideo_FULL.bak'
WITH CHECKSUM;

RESTORE VERIFYONLY
FROM DISK = N'AndinaVideo_DIFF.bak'
WITH CHECKSUM;
GO

-- Estado inicial de la factura

SELECT
    o.NumeroComprobante,
    d.ProductoID,
    d.Cantidad,
    d.PrecioVenta,
    d.ImporteLinea
FROM AndinaVideo.dbo.Operaciones AS o
INNER JOIN AndinaVideo.dbo.DetalleOperaciones AS d
    ON o.OperacionID = d.OperacionID
WHERE o.NumeroComprobante = 'F001-0000101'
ORDER BY d.ProductoID;
GO

-- Eliminación accidental de los detalles

DELETE d
FROM AndinaVideo.dbo.DetalleOperaciones AS d
INNER JOIN AndinaVideo.dbo.Operaciones AS o
    ON d.OperacionID = o.OperacionID
WHERE o.NumeroComprobante = 'F001-0000101';
GO

-- Impacto del incidente

SELECT
    o.NumeroComprobante,
    o.Subtotal,
    COUNT(d.DetalleID) AS Lineas,
    COALESCE(SUM(d.ImporteLinea), 0) AS SumaDetalle
FROM AndinaVideo.dbo.Operaciones AS o
LEFT JOIN AndinaVideo.dbo.DetalleOperaciones AS d
    ON o.OperacionID = d.OperacionID
WHERE o.NumeroComprobante = 'F001-0000101'
GROUP BY o.NumeroComprobante, o.Subtotal;
GO

-- Restauración del respaldo completo

RESTORE DATABASE AndinaVideo
FROM DISK = N'AndinaVideo_FULL.bak'
WITH REPLACE, NORECOVERY, CHECKSUM;
GO

-- Restauración del respaldo diferencial

RESTORE DATABASE AndinaVideo
FROM DISK = N'AndinaVideo_DIFF.bak'
WITH RECOVERY, CHECKSUM;
GO

-- Detalles recuperados

SELECT
    o.NumeroComprobante,
    d.ProductoID,
    d.Cantidad,
    d.PrecioVenta,
    d.ImporteLinea
FROM AndinaVideo.dbo.Operaciones AS o
INNER JOIN AndinaVideo.dbo.DetalleOperaciones AS d
    ON o.OperacionID = d.OperacionID
WHERE o.NumeroComprobante = 'F001-0000101'
ORDER BY d.ProductoID;
GO

-- Comprobación del subtotal

SELECT
    o.NumeroComprobante,
    o.Subtotal,
    COUNT(d.DetalleID) AS Lineas,
    COALESCE(SUM(d.ImporteLinea), 0) AS SumaDetalle
FROM AndinaVideo.dbo.Operaciones AS o
LEFT JOIN AndinaVideo.dbo.DetalleOperaciones AS d
    ON o.OperacionID = d.OperacionID
WHERE o.NumeroComprobante = 'F001-0000101'
GROUP BY o.NumeroComprobante, o.Subtotal;
GO

-- Cambio incluido en el diferencial

SELECT TipoAccion, DetalleCambio
FROM AndinaVideo.dbo.AuditoriaOperaciones
WHERE TipoAccion = 'BACKUP_TEST'
  AND DetalleCambio = N'Prueba diferencial del video';
GO

-- Disponibilidad e integridad

SELECT name AS BaseDatos, state_desc AS Estado
FROM sys.databases
WHERE name = 'AndinaVideo';

DBCC CHECKDB ('AndinaVideo') WITH NO_INFOMSGS, ALL_ERRORMSGS;
GO
