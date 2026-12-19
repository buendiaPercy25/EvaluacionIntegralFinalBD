

-- Verificación del modelo de recuperación actual
SELECT
    name AS BaseDeDatos,
    recovery_model_desc AS ModoDeRecuperacion
FROM sys.databases
WHERE name = 'ComercialAndinaDB';
GO


-- Configuración del modelo de recuperación FULL
USE master;
GO

ALTER DATABASE ComercialAndinaDB SET RECOVERY FULL;
GO

SELECT recovery_model_desc FROM sys.databases
WHERE name = 'ComercialAndinaDB';
GO


-- Nuevo respaldo completo

BACKUP DATABASE ComercialAndinaDB
TO DISK = 'C:\Backups\ComercialAndinaDB\ComercialAndinaDB_FULL_FULLMODE.bak'
WITH CHECKSUM, STATS = 10;
GO

--Respaldo diferencial
BACKUP DATABASE ComercialAndinaDB
TO DISK = 'C:\Backups\ComercialAndinaDB\ComercialAndinaDB_DIFF_FULLMODE.bak'
WITH DIFFERENTIAL, CHECKSUM, STATS = 10;
GO

--Respaldo del registro de transacciones
BACKUP LOG ComercialAndinaDB
TO DISK = 'C:\Backups\ComercialAndinaDB\ComercialAndinaDB_LOG_001.trn'
WITH CHECKSUM, STATS = 10;
GO

--Verificamos los respaldos
RESTORE VERIFYONLY
FROM DISK = 'C:\Backups\ComercialAndinaDB\ComercialAndinaDB_FULL_FULLMODE.bak'
WITH CHECKSUM;

RESTORE VERIFYONLY
FROM DISK = 'C:\Backups\ComercialAndinaDB\ComercialAndinaDB_DIFF_FULLMODE.bak'
WITH CHECKSUM;

RESTORE VERIFYONLY
FROM DISK = 'C:\Backups\ComercialAndinaDB\ComercialAndinaDB_LOG_001.trn'
WITH CHECKSUM;
GO

-- historial de respaldos
SELECT TOP (3)
    database_name AS BaseDatos,
    type AS TipoRespaldo,
    backup_start_date AS Fecha,
    backup_size / 1024.0 / 1024.0 AS Tamano_MB
FROM msdb.dbo.backupset
WHERE database_name = 'ComercialAndinaDB'
ORDER BY backup_start_date DESC;
GO
