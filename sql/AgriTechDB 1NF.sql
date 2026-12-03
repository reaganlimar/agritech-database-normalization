CREATE TABLE Orders_1NF (
    OrderID VARCHAR(5),
    OrderDate DATE,
    BuyerID VARCHAR(5),
    BuyerName VARCHAR(50),
    BuyerPhone VARCHAR(15),
    BuyerAddress VARCHAR(50),
    FarmerID VARCHAR(5),
    FarmerName VARCHAR(50),
    FarmLocation VARCHAR(50),
    ProductID VARCHAR(5),
    ProductName VARCHAR(50),
    Category VARCHAR(30),
    PricePerKg INT,
    QuantityKg INT,
    DeliveryMethod VARCHAR(20),
    PRIMARY KEY (OrderID, ProductID)
);

INSERT INTO Orders_1NF VALUES
('0001', '2025-12-01', 'B001', 'Andi',  '812345678', 'Jakarta',    'F001', 'Joko',  'Bandung',  'P001', 'Tomatoes',      'Vegetables', 12000, 5,  'Courier'),
('0002', '2025-12-02', 'B002', 'Sari',  '813456789', 'Bekasi',     'F002', 'Rina',  'Bogor',    'P002', 'Spinach',       'Vegetables', 8000,  3,  'Pickup'),
('0003', '2025-12-03', 'B003', 'Miko',  '814567890', 'Depok',      'F003', 'Dedi',  'Cianjur',  'P003', 'Strawberries',  'Fruits',     25000, 2,  'Courier'),
('0004', '2025-12-04', 'B004', 'Tia',   '815678901', 'Tangerang',  'F004', 'Arman', 'Sukabumi', 'P004', 'Rice',          'Grains',     9000,  10, 'Courier'),
('0005', '2025-12-05', 'B005', 'Fajar', '816789012', 'Bogor',      'F005', 'Siska', 'Lembang',  'P005', 'Corn',          'Grains',     7000,  8,  'Delivery');
