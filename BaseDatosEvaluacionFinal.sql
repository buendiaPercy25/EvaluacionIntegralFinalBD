-- 1. CREACIÓN DE LA BASE DE DATOS
CREATE DATABASE ComercialAndinaDB;
GO

USE ComercialAndinaDB;
GO


-- Tabla: Clientes
CREATE TABLE Clientes (
    ClienteID INT IDENTITY(1,1) PRIMARY KEY,
    TipoDocumento VARCHAR(10) NOT NULL CHECK (TipoDocumento IN ('DNI', 'RUC', 'CE')),
    NumeroDocumento VARCHAR(15) NOT NULL UNIQUE,
    NombreRazonSocial NVARCHAR(120) NOT NULL,
    Correo NVARCHAR(100) NULL UNIQUE,
    Telefono VARCHAR(20) NULL,
    Direccion NVARCHAR(200) NULL,
    Estado BIT NOT NULL DEFAULT 1, -- 1: Activo, 0: Inactivo
    FechaRegistro DATETIME NOT NULL DEFAULT GETDATE()
);
GO

-- Tabla: Categorias
CREATE TABLE Categorias (
    CategoriaID INT IDENTITY(1,1) PRIMARY KEY,
    NombreCategoria NVARCHAR(60) NOT NULL UNIQUE,
    Descripcion NVARCHAR(200) NULL
);
GO

-- Tabla: Productos
CREATE TABLE Productos (
    ProductoID INT IDENTITY(1,1) PRIMARY KEY,
    CategoriaID INT NOT NULL,
    CodigoSKU VARCHAR(20) NOT NULL UNIQUE,
    NombreProducto NVARCHAR(100) NOT NULL,
    PrecioUnitario DECIMAL(10, 2) NOT NULL CHECK (PrecioUnitario > 0),
    StockActual INT NOT NULL CHECK (StockActual >= 0),
    StockMinimo INT NOT NULL DEFAULT 5 CHECK (StockMinimo >= 0),
    Estado BIT NOT NULL DEFAULT 1,
    CONSTRAINT FK_Productos_Categorias FOREIGN KEY (CategoriaID) 
        REFERENCES Categorias(CategoriaID)
);
GO

-- Tabla: Operaciones 
CREATE TABLE Operaciones (
    OperacionID INT IDENTITY(1,1) PRIMARY KEY,
    ClienteID INT NOT NULL,
    NumeroComprobante VARCHAR(20) NOT NULL UNIQUE,
    TipoComprobante VARCHAR(15) NOT NULL CHECK (TipoComprobante IN ('BOLETA', 'FACTURA')),
    FechaOperacion DATETIME NOT NULL DEFAULT GETDATE(),
    Subtotal DECIMAL(12, 2) NOT NULL DEFAULT 0 CHECK (Subtotal >= 0),
    IGV DECIMAL(12, 2) NOT NULL DEFAULT 0 CHECK (IGV >= 0),
    Total DECIMAL(12, 2) NOT NULL DEFAULT 0 CHECK (Total >= 0),
    EstadoOperacion VARCHAR(15) NOT NULL DEFAULT 'COMPLETADA' 
        CHECK (EstadoOperacion IN ('PENDIENTE', 'COMPLETADA', 'ANULADA')),
    CONSTRAINT FK_Operaciones_Clientes FOREIGN KEY (ClienteID) 
        REFERENCES Clientes(ClienteID)
);
GO

-- Tabla: DetalleOperaciones 
CREATE TABLE DetalleOperaciones (
    DetalleID INT IDENTITY(1,1) PRIMARY KEY,
    OperacionID INT NOT NULL,
    ProductoID INT NOT NULL,
    Cantidad INT NOT NULL CHECK (Cantidad > 0),
    PrecioVenta DECIMAL(10, 2) NOT NULL CHECK (PrecioVenta > 0),
    ImporteLinea AS (Cantidad * PrecioVenta) PERSISTED,
    CONSTRAINT FK_Detalle_Operaciones FOREIGN KEY (OperacionID) 
        REFERENCES Operaciones(OperacionID),
    CONSTRAINT FK_Detalle_Productos FOREIGN KEY (ProductoID) 
        REFERENCES Productos(ProductoID)
);
GO

-- Tabla: AuditoriaOperaciones 
CREATE TABLE AuditoriaOperaciones (
    AuditoriaID INT IDENTITY(1,1) PRIMARY KEY,
    TablaAfectada NVARCHAR(50) NOT NULL,
    TipoAccion VARCHAR(20) NOT NULL,
    RegistroID INT NOT NULL,
    DetalleCambio NVARCHAR(300) NOT NULL,
    UsuarioSQL NVARCHAR(100) NOT NULL DEFAULT SUSER_SNAME(),
    FechaEvento DATETIME NOT NULL DEFAULT GETDATE()
);
GO


-- 4. INSERCIÓN DE REGISTROS INICIALES

-- Categorías
INSERT INTO Categorias (NombreCategoria, Descripcion) VALUES
(N'Cómputo y Laptops', N'Equipos portátiles, estaciones de trabajo y accesorios de oficina'),
(N'Redes y Conectividad', N'Routers, switches, cableado estructurado y puntos de acceso'),
(N'Periféricos', N'Monitores, teclados mecánicos, mouse ergonómicos e impresoras'),
(N'Almacenamiento', N'Discos SSD NVMe, discos externos y memorias USB');
GO

-- Clientes
INSERT INTO Clientes (TipoDocumento, NumeroDocumento, NombreRazonSocial, Correo, Telefono, Direccion, FechaRegistro) VALUES
('RUC', '20512345678', N'TechSolutions Perú S.A.C.', 'compras@techsolutions.pe', '01-4458920', N'Av. Javier Prado Este 4200, Surco, Lima', '2026-09-10 09:15:00'),
('RUC', '20609876543', N'Inversiones Digitales del Sur E.I.R.L.', 'logistica@invdigital.pe', '01-3216549', N'Calle Los Pinos 185, Miraflores, Lima', '2026-09-18 11:30:00'),
('DNI', '45879632', N'Carlos Alberto Mendoza Ríos', 'cmendoza@gmail.com', '987654321', N'Jr. Las Begonias 340, San Isidro, Lima', '2026-10-02 16:45:00'),
('DNI', '71234589', N'Valeria Sofía Paredes Quispe', 'vparedes@outlook.com', '945123789', N'Av. Universitaria 1820, San Miguel, Lima', '2026-10-15 10:20:00'),
('RUC', '20548796321', N'Constructora Horizonte S.A.', 'ti@horizonte.com.pe', '01-6549870', N'Av. República de Panamá 3560, San Isidro, Lima', '2026-11-01 14:10:00'),
('DNI', '40125896', N'Jorge Luis Huamán Salazar', 'jhuaman@yahoo.es', '912345678', N'Av. La Marina 2450, Pueblo Libre, Lima', '2026-11-12 18:05:00');
GO

-- Productos
INSERT INTO Productos (CategoriaID, CodigoSKU, NombreProducto, PrecioUnitario, StockActual, StockMinimo) VALUES
(1, 'LAP-LEN-001', N'Laptop Lenovo ThinkPad E14 Gen 5 Core i7 16GB', 3850.00, 18, 5),
(1, 'LAP-HP-002', N'Laptop HP ProBook 450 G10 Core i5 16GB', 3100.00, 25, 5),
(2, 'RED-TP-003', N'Router Empresarial TP-Link Omada ER605 Gigabit', 320.00, 40, 10),
(2, 'RED-UB-004', N'Access Point Ubiquiti UniFi U6 Pro Wi-Fi 6', 680.00, 22, 6),
(3, 'PER-DEL-005', N'Monitor Dell UltraSharp 24" Full HD IPS', 890.00, 30, 8),
(3, 'PER-LOG-006', N'Combo Teclado y Mouse Inalámbrico Logitech MK540', 210.00, 50, 12),
(4, 'ALM-SAM-007', N'Disco Sólido SSD Samsung 980 PRO 1TB NVMe', 450.00, 35, 10),
(4, 'ALM-KIN-008', N'Disco Duro Externo Kingston XS1000 2TB USB-C', 520.00, 20, 5);
GO

-- Operaciones (Cabeceras)
INSERT INTO Operaciones (ClienteID, NumeroComprobante, TipoComprobante, FechaOperacion, Subtotal, IGV, Total, EstadoOperacion) VALUES
(1, 'F001-0000101', 'FACTURA', '2026-11-20 10:15:00', 8590.00, 1546.20, 10136.20, 'COMPLETADA'),
(2, 'F001-0000102', 'FACTURA', '2026-11-22 15:40:00', 2000.00, 360.00, 2360.00, 'COMPLETADA'),
(3, 'B001-0000201', 'BOLETA',  '2026-11-25 12:05:00', 3850.00, 693.00, 4543.00, 'COMPLETADA'),
(4, 'B001-0000202', 'BOLETA',  '2026-12-01 17:30:00', 1100.00, 198.00, 1298.00, 'COMPLETADA'),
(5, 'F001-0000103', 'FACTURA', '2026-12-05 09:50:00', 9300.00, 1674.00, 10974.00, 'COMPLETADA'),
(6, 'B001-0000203', 'BOLETA',  '2026-12-10 14:20:00', 970.00,  174.60, 1144.60, 'PENDIENTE');
GO

-- Detalle de Operaciones 
INSERT INTO DetalleOperaciones (OperacionID, ProductoID, Cantidad, PrecioVenta) VALUES
(1, 1, 2, 3850.00),
(1, 5, 1, 890.00),
(2, 4, 2, 680.00),
(2, 3, 2, 320.00),
(3, 1, 1, 3850.00),
(4, 5, 1, 890.00),
(4, 6, 1, 210.00),
(5, 2, 3, 3100.00),
(6, 7, 1, 450.00),
(6, 8, 1, 520.00);
GO


select * from Clientes;
select * from Categorias;
select * from AuditoriaOperaciones;
select * from DetalleOperaciones;
select * from Operaciones;
select * from Productos;






