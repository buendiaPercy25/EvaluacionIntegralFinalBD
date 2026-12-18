USE master;
GO

SELECT SERVERPROPERTY('InstanceDefaultBackupPath') AS CarpetaBackupsPorDefecto;
GO

-- copia de seguridad 1
BACKUP DATABASE ComercialAndinaDB
TO DISK = N'ComercialAndinaDB_FULL.bak'
WITH 
    INIT,
    FORMAT,
    CHECKSUM,
    NAME = N'ComercialAndinaDB - Respaldo Completo Semanal',
    DESCRIPTION = N'Copia completa base para recuperación ante fallos o desastres.',
    STATS = 10;
GO

-- simulacion
USE ComercialAndinaDB;
GO

INSERT INTO AuditoriaOperaciones (TablaAfectada, TipoAccion, RegistroID, DetalleCambio)
VALUES (N'Operaciones', 'BACKUP_TEST', 1, N'Registro de prueba previo a copia diferencial');
GO

-- copia de seguridad 2
USE master;
GO

BACKUP DATABASE ComercialAndinaDB
TO DISK = N'ComercialAndinaDB_DIFF.bak'
WITH 
    DIFFERENTIAL,
    INIT,
    CHECKSUM,
    NAME = N'ComercialAndinaDB - Respaldo Diferencial Diario',
    DESCRIPTION = N'Cambios acumulados desde la última copia completa.',
    STATS = 10;
GO

-- copia de seguridad 3
BACKUP DATABASE ComercialAndinaDB
TO DISK = N'ComercialAndinaDB_COPYONLY.bak'
WITH 
    COPY_ONLY,
    INIT,
    CHECKSUM,
    NAME = N'ComercialAndinaDB - Respaldo Preventivo Copy-Only',
    DESCRIPTION = N'Respaldo independiente sin alterar la cadena diferencial.',
    STATS = 10;
GO

-- verificacion de archivvos
RESTORE VERIFYONLY 
FROM DISK = N'ComercialAndinaDB_FULL.bak' WITH CHECKSUM;

RESTORE VERIFYONLY 
FROM DISK = N'ComercialAndinaDB_DIFF.bak' WITH CHECKSUM;

RESTORE VERIFYONLY 
FROM DISK = N'ComercialAndinaDB_COPYONLY.bak' WITH CHECKSUM;
GO

-- consulta
SELECT 
    bs.database_name AS BaseDatos,
    CASE bs.type
        WHEN 'D' THEN CASE WHEN bs.is_copy_only = 1 THEN 'FULL (COPY_ONLY)' ELSE 'FULL' END
        WHEN 'I' THEN 'DIFFERENTIAL'
        WHEN 'L' THEN 'LOG'
    END AS TipoRespaldo,
    bs.backup_start_date AS Inicio,
    bs.backup_finish_date AS Fin,
    CAST(bs.backup_size / 1024.0 / 1024.0 AS DECIMAL(10,2)) AS Tamano_MB,
    bmf.physical_device_name AS RutaArchivo
FROM msdb.dbo.backupset bs
INNER JOIN msdb.dbo.backupmediafamily bmf
    ON bs.media_set_id = bmf.media_set_id
WHERE bs.database_name = 'ComercialAndinaDB'
ORDER BY bs.backup_start_date DESC;
GO