CREATE DATABASE AgriTechDB;
USE AgriTechDB;

CREATE TABLE MsBuyer (
    BuyerID CHAR(4) PRIMARY KEY,
    BuyerName VARCHAR(50) NOT NULL,
    BuyerPhone VARCHAR(15) NOT NULL,
    BuyerAddress VARCHAR(100) NOT NULL,
    CONSTRAINT CHK_BuyerID CHECK (BuyerID LIKE 'B%'),
    CONSTRAINT UQ_BuyerPhone UNIQUE (BuyerPhone)
);

CREATE TABLE MsFarmer (
    FarmerID CHAR(4) PRIMARY KEY,
    FarmerName VARCHAR(50) NOT NULL,
    FarmLocation VARCHAR(50) NOT NULL,
    CONSTRAINT CHK_FarmerID CHECK (FarmerID LIKE 'F%')
);

CREATE TABLE MsProduct (
    ProductID CHAR(4) PRIMARY KEY,
    ProductName VARCHAR(50) NOT NULL,
    Category VARCHAR(20) NOT NULL,
    PricePerKg DECIMAL(10,2) NOT NULL,
    CONSTRAINT CHK_ProductID CHECK (ProductID LIKE 'P%'),
    CONSTRAINT CHK_Price CHECK (PricePerKg > 0)
);

CREATE TABLE Orders (
    OrderID CHAR(4) PRIMARY KEY,
    OrderDate DATE NOT NULL,
    BuyerID CHAR(4) NOT NULL,
    FarmerID CHAR(4) NOT NULL,
    ProductID CHAR(4) NOT NULL,
    QuantityKg DECIMAL(5,2) NOT NULL,
    DeliveryMethod VARCHAR(20) NOT NULL,
    CONSTRAINT FK_Orders_Buyer FOREIGN KEY (BuyerID) REFERENCES MsBuyer(BuyerID),
    CONSTRAINT FK_Orders_Farmer FOREIGN KEY (FarmerID) REFERENCES MsFarmer(FarmerID),
    CONSTRAINT FK_Orders_Product FOREIGN KEY (ProductID) REFERENCES MsProduct(ProductID),
    CONSTRAINT CHK_OrderID CHECK (OrderID LIKE 'O%'),
    CONSTRAINT CHK_Quantity CHECK (QuantityKg > 0),
    CONSTRAINT CHK_DeliveryMethod CHECK (DeliveryMethod IN ('Courier', 'Pickup', 'Delivery'))
);

INSERT INTO MsBuyer (BuyerID, BuyerName, BuyerPhone, BuyerAddress) VALUES
('B001', 'Andi', '0812345678', 'Jakarta'),
('B002', 'Sari', '0813456789', 'Bekasi'),
('B003', 'Miko', '0814567890', 'Depok'),
('B004', 'Tia', '0815678901', 'Tangerang'),
('B005', 'Fajar', '0816789012', 'Bogor');

INSERT INTO MsFarmer (FarmerID, FarmerName, FarmLocation) VALUES
('F001', 'Joko', 'Bandung'),
('F002', 'Rina', 'Bogor'),
('F003', 'Dedi', 'Cianjur'),
('F004', 'Arman', 'Sukabumi'),
('F005', 'Siska', 'Lembang');

INSERT INTO MsProduct (ProductID, ProductName, Category, PricePerKg) VALUES
('P001', 'Tomatoes', 'Vegetables', 12000.00),
('P002', 'Spinach', 'Vegetables', 8000.00),
('P003', 'Strawberries', 'Fruits', 25000.00),
('P004', 'Rice', 'Grains', 9000.00),
('P005', 'Corn', 'Grains', 7000.00);

INSERT INTO Orders (OrderID, OrderDate, BuyerID, FarmerID, ProductID, QuantityKg, DeliveryMethod) VALUES
('O001', '2025-12-01', 'B001', 'F001', 'P001', 5.00, 'Courier'),
('O002', '2025-12-02', 'B002', 'F002', 'P002', 3.00, 'Pickup'),
('O003', '2025-12-03', 'B003', 'F003', 'P003', 2.00, 'Courier'),
('O004', '2025-12-04', 'B004', 'F004', 'P004', 10.00, 'Courier'),
('O005', '2025-12-05', 'B005', 'F005', 'P005', 8.00, 'Delivery');