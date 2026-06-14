-- ============================================
-- SuperBike Showroom - Full Database Script
-- Run this in SQL Server Management Studio
-- ============================================

USE master;
GO

IF EXISTS (SELECT name FROM sys.databases WHERE name = N'SuperBikeShowroom')
    DROP DATABASE SuperBikeShowroom;
GO

CREATE DATABASE SuperBikeShowroom;
GO

USE SuperBikeShowroom;
GO

-- TABLE: Bikes
CREATE TABLE Bikes (
    BikeID      INT IDENTITY(1,1) PRIMARY KEY,
    BikeName    NVARCHAR(100) NOT NULL,
    Brand       NVARCHAR(50)  NOT NULL,
    Model       NVARCHAR(50)  NOT NULL,
    Year        INT           NOT NULL,
    Price       DECIMAL(12,2) NOT NULL,
    EngineCC    INT           NOT NULL,
    TopSpeed    INT           NOT NULL,
    Color       NVARCHAR(50)  NOT NULL,
    Description NVARCHAR(MAX) NULL,
    ImageUrl    NVARCHAR(200) NULL,
    StockQty    INT           NOT NULL DEFAULT 1,
    IsAvailable BIT           NOT NULL DEFAULT 1,
    Category    NVARCHAR(30)  NOT NULL DEFAULT 'Sport',
    CreatedDate DATETIME      NOT NULL DEFAULT GETDATE()
);
GO

-- TABLE: Customers
CREATE TABLE Customers (
    CustomerID  INT IDENTITY(1,1) PRIMARY KEY,
    FullName    NVARCHAR(100) NOT NULL,
    Email       NVARCHAR(100) NOT NULL UNIQUE,
    Phone       NVARCHAR(20)  NOT NULL,
    CreatedDate DATETIME      NOT NULL DEFAULT GETDATE()
);
GO

-- TABLE: TestDriveBookings
CREATE TABLE TestDriveBookings (
    BookingID   INT IDENTITY(1,1) PRIMARY KEY,
    CustomerID  INT           NOT NULL FOREIGN KEY REFERENCES Customers(CustomerID),
    BikeID      INT           NOT NULL FOREIGN KEY REFERENCES Bikes(BikeID),
    BookingDate DATETIME      NOT NULL,
    TimeSlot    NVARCHAR(20)  NOT NULL,
    Status      NVARCHAR(20)  NOT NULL DEFAULT 'Pending',
    Notes       NVARCHAR(500) NULL,
    CreatedDate DATETIME      NOT NULL DEFAULT GETDATE()
);
GO

-- TABLE: ContactMessages
CREATE TABLE ContactMessages (
    MessageID   INT IDENTITY(1,1) PRIMARY KEY,
    FullName    NVARCHAR(100) NOT NULL,
    Email       NVARCHAR(100) NOT NULL,
    Phone       NVARCHAR(20)  NULL,
    Subject     NVARCHAR(200) NOT NULL,
    Message     NVARCHAR(MAX) NOT NULL,
    IsRead      BIT           NOT NULL DEFAULT 0,
    CreatedDate DATETIME      NOT NULL DEFAULT GETDATE()
);
GO

-- TABLE: AdminUsers
CREATE TABLE AdminUsers (
    AdminID      INT IDENTITY(1,1) PRIMARY KEY,
    Username     NVARCHAR(50)  NOT NULL UNIQUE,
    PasswordHash NVARCHAR(200) NOT NULL,
    FullName     NVARCHAR(100) NOT NULL,
    Email        NVARCHAR(100) NOT NULL,
    IsActive     BIT           NOT NULL DEFAULT 1,
    LastLogin    DATETIME      NULL,
    CreatedDate  DATETIME      NOT NULL DEFAULT GETDATE()
);
GO

-- SEED: Sample Bikes
INSERT INTO Bikes (BikeName, Brand, Model, Year, Price, EngineCC, TopSpeed, Color, Description, ImageUrl, StockQty, Category) VALUES
('Ducati Panigale V4',      'Ducati',          'Panigale V4',   2024, 2850000, 1103, 299, 'Ducati Red',               'The most powerful road-legal Ducati ever made with MotoGP-derived technology.',         'https://via.placeholder.com/600x400/cc0000/ffffff?text=Ducati+Panigale+V4',   3, 'Sport'),
('Kawasaki Ninja H2',       'Kawasaki',        'Ninja H2',      2024, 3500000,  998, 299, 'Mirror Coated Carbon',     'Supercharged engine producing 228 bhp. One of the fastest production motorcycles.',   'https://via.placeholder.com/600x400/1a1a2e/00ff00?text=Kawasaki+Ninja+H2',    2, 'Sport'),
('BMW S1000RR',             'BMW',             'S1000RR',       2024, 2200000,  999, 299, 'Light White M Motorsport', 'Race-oriented sport bike with ShiftCam technology for outstanding performance.',      'https://via.placeholder.com/600x400/0066cc/ffffff?text=BMW+S1000RR',          4, 'Sport'),
('Yamaha YZF-R1M',          'Yamaha',          'YZF-R1M',       2024, 2600000,  998, 299, 'Carbon Fiber',             'Crossplane crankshaft engine with Ohlins Electronic Racing Suspension.',             'https://via.placeholder.com/600x400/333333/ffcc00?text=Yamaha+R1M',           2, 'Sport'),
('Honda CBR1000RR-R',       'Honda',           'CBR1000RR-R',   2024, 2400000, 1000, 299, 'Grand Prix Red',           'Inspired by Honda RC213V MotoGP machine with smart electronic suspension.',          'https://via.placeholder.com/600x400/cc0000/ffffff?text=Honda+Fireblade',      3, 'Sport'),
('Suzuki Hayabusa',         'Suzuki',          'Hayabusa',      2024, 1950000, 1340, 299, 'Glass Sparkle Black',      'The legendary Hayabusa with sophisticated electronics and 1340cc engine.',           'https://via.placeholder.com/600x400/1c1c1c/cccccc?text=Suzuki+Hayabusa',     5, 'Sport'),
('Harley-Davidson Fat Boy', 'Harley-Davidson', 'Fat Boy 114',   2024, 2100000, 1868, 180, 'Vivid Black',              'An icon of American culture - raw, powerful and unmistakably bold.',                'https://via.placeholder.com/600x400/1a1a1a/ff6600?text=Harley+Fat+Boy',      3, 'Cruiser'),
('KTM 1290 Super Duke R',   'KTM',             '1290 Super Duke',2024,1900000, 1301, 265, 'Orange',                   'The Beast! 180 bhp with advanced electronics for the ultimate naked experience.',   'https://via.placeholder.com/600x400/ff6600/1a1a1a?text=KTM+Super+Duke+R',    4, 'Naked');
GO

-- SEED: Admin User (username: admin, password: Admin@123)
-- Password hash is SHA256 of "Admin@123"
INSERT INTO AdminUsers (Username, PasswordHash, FullName, Email) VALUES
('admin', '240be518fabd2724ddb6f04eeb1da5967448d7e831c08c8fa822809f74c720a9', 'Showroom Admin', 'admin@thunderroad.com');
GO

PRINT 'Database created successfully!';
GO
