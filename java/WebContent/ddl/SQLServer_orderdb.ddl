CREATE DATABASE orders;
go

USE orders;
go

DROP TABLE review;
DROP TABLE shipment;
DROP TABLE productinventory;
DROP TABLE warehouse;
DROP TABLE orderproduct;
DROP TABLE incart;
DROP TABLE product;
DROP TABLE category;
DROP TABLE ordersummary;
DROP TABLE paymentmethod;
DROP TABLE customer;


CREATE TABLE customer (
    customerId          INT IDENTITY,
    firstName           VARCHAR(40),
    lastName            VARCHAR(40),
    email               VARCHAR(50),
    phonenum            VARCHAR(20),
    address             VARCHAR(50),
    city                VARCHAR(40),
    state               VARCHAR(20),
    postalCode          VARCHAR(20),
    country             VARCHAR(40),
    userid              VARCHAR(20),
    password            VARCHAR(30),
    PRIMARY KEY (customerId)
);

CREATE TABLE paymentmethod (
    paymentMethodId     INT IDENTITY,
    paymentType         VARCHAR(20),
    paymentNumber       VARCHAR(30),
    paymentExpiryDate   DATE,
    customerId          INT,
    PRIMARY KEY (paymentMethodId),
    FOREIGN KEY (customerId) REFERENCES customer(customerid)
        ON UPDATE CASCADE ON DELETE CASCADE 
);

CREATE TABLE ordersummary (
    orderId             INT IDENTITY,
    orderDate           DATETIME,
    totalAmount         DECIMAL(10,2),
    shiptoAddress       VARCHAR(50),
    shiptoCity          VARCHAR(40),
    shiptoState         VARCHAR(20),
    shiptoPostalCode    VARCHAR(20),
    shiptoCountry       VARCHAR(40),
    customerId          INT,
    PRIMARY KEY (orderId),
    FOREIGN KEY (customerId) REFERENCES customer(customerid)
        ON UPDATE CASCADE ON DELETE CASCADE 
);

CREATE TABLE category (
    categoryId          INT IDENTITY,
    categoryName        VARCHAR(50),    
    PRIMARY KEY (categoryId)
);

CREATE TABLE product (
    productId           INT IDENTITY,
    productName         VARCHAR(40),
    productPrice        DECIMAL(10,2),
    productImageURL     VARCHAR(100),
    productImage        VARBINARY(MAX),
    productDesc         VARCHAR(1000),
    categoryId          INT,
    PRIMARY KEY (productId),
    FOREIGN KEY (categoryId) REFERENCES category(categoryId)
);

CREATE TABLE orderproduct (
    orderId             INT,
    productId           INT,
    quantity            INT,
    price               DECIMAL(10,2),  
    PRIMARY KEY (orderId, productId),
    FOREIGN KEY (orderId) REFERENCES ordersummary(orderId)
        ON UPDATE CASCADE ON DELETE NO ACTION,
    FOREIGN KEY (productId) REFERENCES product(productId)
        ON UPDATE CASCADE ON DELETE NO ACTION
);

CREATE TABLE incart (
    orderId             INT,
    productId           INT,
    quantity            INT,
    price               DECIMAL(10,2),  
    PRIMARY KEY (orderId, productId),
    FOREIGN KEY (orderId) REFERENCES ordersummary(orderId)
        ON UPDATE CASCADE ON DELETE NO ACTION,
    FOREIGN KEY (productId) REFERENCES product(productId)
        ON UPDATE CASCADE ON DELETE NO ACTION
);

CREATE TABLE warehouse (
    warehouseId         INT IDENTITY,
    warehouseName       VARCHAR(30),    
    PRIMARY KEY (warehouseId)
);

CREATE TABLE shipment (
    shipmentId          INT IDENTITY,
    shipmentDate        DATETIME,   
    shipmentDesc        VARCHAR(100),   
    warehouseId         INT, 
    PRIMARY KEY (shipmentId),
    FOREIGN KEY (warehouseId) REFERENCES warehouse(warehouseId)
        ON UPDATE CASCADE ON DELETE NO ACTION
);

CREATE TABLE productinventory ( 
    productId           INT,
    warehouseId         INT,
    quantity            INT,
    price               DECIMAL(10,2),  
    PRIMARY KEY (productId, warehouseId),   
    FOREIGN KEY (productId) REFERENCES product(productId)
        ON UPDATE CASCADE ON DELETE NO ACTION,
    FOREIGN KEY (warehouseId) REFERENCES warehouse(warehouseId)
        ON UPDATE CASCADE ON DELETE NO ACTION
);

CREATE TABLE review (
    reviewId            INT IDENTITY,
    reviewRating        INT,
    reviewDate          DATETIME,   
    customerId          INT,
    productId           INT,
    reviewComment       VARCHAR(1000),          
    PRIMARY KEY (reviewId),
    FOREIGN KEY (customerId) REFERENCES customer(customerId)
        ON UPDATE CASCADE ON DELETE CASCADE,
    FOREIGN KEY (productId) REFERENCES product(productId)
        ON UPDATE CASCADE ON DELETE CASCADE
);

INSERT INTO category(categoryName) VALUES ('3D Printers');
INSERT INTO category(categoryName) VALUES ('Filaments');
INSERT INTO category(categoryName) VALUES ('Resins');
INSERT INTO category(categoryName) VALUES ('Nozzles & Hotends');
INSERT INTO category(categoryName) VALUES ('Build Plates & Beds');
INSERT INTO category(categoryName) VALUES ('Maintenance & Tools');
INSERT INTO category(categoryName) VALUES ('Upgrades & Mods');
INSERT INTO category(categoryName) VALUES ('Safety & Consumables');

INSERT product(productName, categoryId, productDesc, productPrice) VALUES ('Ender-3 V3 SE FDM Printer', 1, 'Build volume 220x220x240, silent board, auto level', 259.00);
INSERT product(productName, categoryId, productDesc, productPrice) VALUES ('Anycubic Kobra 2 Neo FDM Printer', 1, 'Build 250x220x220, auto leveling, 0.4mm nozzle', 229.00);
INSERT product(productName, categoryId, productDesc, productPrice) VALUES ('Elegoo Mars 4 Resin Printer', 1, '7K mono LCD, 129x80x150 build, fast printing', 299.00);
INSERT product(productName, categoryId, productDesc, productPrice) VALUES ('PLA+ Filament 1.75mm Black 1kg', 2, 'Matte finish, strong adhesion, 0.03mm tolerance', 24.99);
INSERT product(productName, categoryId, productDesc, productPrice) VALUES ('PLA+ Filament 1.75mm White 1kg', 2, 'Low warp, smooth finish, 0.03mm tolerance', 24.99);
INSERT product(productName, categoryId, productDesc, productPrice) VALUES ('PETG Filament 1.75mm Clear 1kg', 2, 'Heat resistant, durable, strong layer bonding', 27.99);
INSERT product(productName, categoryId, productDesc, productPrice) VALUES ('ABS Filament 1.75mm Grey 1kg', 2, 'Higher temp parts, enclosure recommended', 25.99);
INSERT product(productName, categoryId, productDesc, productPrice) VALUES ('TPU Flexible 95A 1.75mm Black 0.8kg', 2, 'Flexible filament, print slower for best results', 29.99);
INSERT product(productName, categoryId, productDesc, productPrice) VALUES ('Standard Resin Grey 1L', 3, 'Crisp details, low odor, broad compatibility', 32.50);
INSERT product(productName, categoryId, productDesc, productPrice) VALUES ('ABS-Like Resin Beige 1L', 3, 'Tougher resin, less brittle, functional parts', 38.00);
INSERT product(productName, categoryId, productDesc, productPrice) VALUES ('Water Washable Resin Black 1L', 3, 'Easy cleanup, strong, minimal shrinkage', 35.00);
INSERT product(productName, categoryId, productDesc, productPrice) VALUES ('High Temp Resin Clear 1L', 3, 'Heat resistant applications, functional testing', 62.50);
INSERT product(productName, categoryId, productDesc, productPrice) VALUES ('Brass Nozzle 0.4mm MK8', 4, 'Standard brass nozzle, general purpose, 1.75mm', 9.20);
INSERT product(productName, categoryId, productDesc, productPrice) VALUES ('Hardened Steel Nozzle 0.4mm', 4, 'For abrasive filaments, extended life', 12.50);
INSERT product(productName, categoryId, productDesc, productPrice) VALUES ('Volcano Nozzle 0.6mm', 4, 'High flow for faster prints', 10.00);
INSERT product(productName, categoryId, productDesc, productPrice) VALUES ('Bi Metal Heatbreak All Metal', 4, 'Reduces heat creep, smooth extrusion', 21.05);
INSERT product(productName, categoryId, productDesc, productPrice) VALUES ('PEI Spring Steel Sheet 235x235', 5, 'Textured PEI, strong adhesion, flexible removal', 31.00);
INSERT product(productName, categoryId, productDesc, productPrice) VALUES ('Tempered Glass Bed 220x220', 5, 'Flat surface, easy maintenance, clips included', 18.40);
INSERT product(productName, categoryId, productDesc, productPrice) VALUES ('Wham Bam PEX Build Surface 310x310', 5, 'High grip surface for large printers', 39.00);
INSERT product(productName, categoryId, productDesc, productPrice) VALUES ('Magnetic Build Plate 300x300', 5, 'Flexible removal, adhesive backing', 38.00);
INSERT product(productName, categoryId, productDesc, productPrice) VALUES ('PTFE Tube Capricorn XS 1m', 6, 'Low friction tube, tighter tolerance, blue', 14.00);
INSERT product(productName, categoryId, productDesc, productPrice) VALUES ('Silicone Sock Hotend 5 pack', 6, 'Keeps nozzle clean, stable temperatures', 10.00);
INSERT product(productName, categoryId, productDesc, productPrice) VALUES ('Nozzle Cleaning Kit', 6, 'Cleaning needles, brass brush, tweezers', 9.65);
INSERT product(productName, categoryId, productDesc, productPrice) VALUES ('Maintenance Toolkit Pro', 6, 'Allen keys, scraper, snips, pliers', 21.35);
INSERT product(productName, categoryId, productDesc, productPrice) VALUES ('Dual Gear Extruder Upgrade', 7, 'Improved grip, consistent flow, easy install', 40.00);
INSERT product(productName, categoryId, productDesc, productPrice) VALUES ('Direct Drive Conversion Kit', 7, 'Flexible filament friendly, lightweight', 62.50);
INSERT product(productName, categoryId, productDesc, productPrice) VALUES ('Linear Rail Kit XY', 7, 'Smoother motion, reduced ringing', 81.00);
INSERT product(productName, categoryId, productDesc, productPrice) VALUES ('Silent Stepper Drivers TMC2209 4 pack', 7, 'Quiet operation, sensorless homing ready', 30.00);
INSERT product(productName, categoryId, productDesc, productPrice) VALUES ('Isopropyl Alcohol 99 percent 1L', 8, 'Resin post processing, cleaning prints', 14.00);
INSERT product(productName, categoryId, productDesc, productPrice) VALUES ('Nitrile Gloves 100 pack', 8, 'Resin safe, powder free, medium size', 18.00);
INSERT product(productName, categoryId, productDesc, productPrice) VALUES ('Respirator Mask P95', 8, 'Dust and particles protection', 19.00);
INSERT product(productName, categoryId, productDesc, productPrice) VALUES ('UV Curing Lamp', 8, '365 to 405nm resin curing accessory', 40.00);

INSERT INTO warehouse(warehouseName) VALUES ('Main warehouse');
INSERT INTO productInventory(productId, warehouseId, quantity, price) VALUES (1, 1, 5, 259.00);
INSERT INTO productInventory(productId, warehouseId, quantity, price) VALUES (2, 1, 10, 229.00);
INSERT INTO productInventory(productId, warehouseId, quantity, price) VALUES (3, 1, 3, 299.00);
INSERT INTO productInventory(productId, warehouseId, quantity, price) VALUES (4, 1, 12, 24.99);
INSERT INTO productInventory(productId, warehouseId, quantity, price) VALUES (5, 1, 15, 24.99);
INSERT INTO productInventory(productId, warehouseId, quantity, price) VALUES (6, 1, 8, 27.99);
INSERT INTO productInventory(productId, warehouseId, quantity, price) VALUES (7, 1, 7, 25.99);
INSERT INTO productInventory(productId, warehouseId, quantity, price) VALUES (8, 1, 6, 29.99);
INSERT INTO productInventory(productId, warehouseId, quantity, price) VALUES (9, 1, 9, 32.50);
INSERT INTO productInventory(productId, warehouseId, quantity, price) VALUES (10, 1, 4, 38.00);

INSERT INTO customer (firstName, lastName, email, phonenum, address, city, state, postalCode, country, userid, password) VALUES ('Arnold', 'Anderson', 'a.anderson@gmail.com', '204-111-2222', '103 AnyWhere Street', 'Winnipeg', 'MB', 'R3X 45T', 'Canada', 'arnold' , '304Arnold!');
INSERT INTO customer (firstName, lastName, email, phonenum, address, city, state, postalCode, country, userid, password) VALUES ('Bobby', 'Brown', 'bobby.brown@hotmail.ca', '572-342-8911', '222 Bush Avenue', 'Boston', 'MA', '22222', 'United States', 'bobby' , '304Bobby!');
INSERT INTO customer (firstName, lastName, email, phonenum, address, city, state, postalCode, country, userid, password) VALUES ('Candace', 'Cole', 'cole@charity.org', '333-444-5555', '333 Central Crescent', 'Chicago', 'IL', '33333', 'United States', 'candace' , '304Candace!');
INSERT INTO customer (firstName, lastName, email, phonenum, address, city, state, postalCode, country, userid, password) VALUES ('Darren', 'Doe', 'oe@doe.com', '250-807-2222', '444 Dover Lane', 'Kelowna', 'BC', 'V1V 2X9', 'Canada', 'darren' , '304Darren!');
INSERT INTO customer (firstName, lastName, email, phonenum, address, city, state, postalCode, country, userid, password) VALUES ('Elizabeth', 'Elliott', 'engel@uiowa.edu', '555-666-7777', '555 Everwood Street', 'Iowa City', 'IA', '52241', 'United States', 'beth' , '304Beth!');

-- Order 1 can be shipped as have enough inventory
DECLARE @orderId int
INSERT INTO ordersummary (customerId, orderDate, totalAmount) VALUES (1, '2019-10-15 10:25:55', 91.70)
SELECT @orderId = @@IDENTITY
INSERT INTO orderproduct (orderId, productId, quantity, price) VALUES (@orderId, 1, 1, 18)
INSERT INTO orderproduct (orderId, productId, quantity, price) VALUES (@orderId, 5, 2, 21.35)
INSERT INTO orderproduct (orderId, productId, quantity, price) VALUES (@orderId, 10, 1, 31);

INSERT INTO ordersummary (customerId, orderDate, totalAmount) VALUES (2, '2019-10-16 18:00:00', 106.75)
SELECT @orderId = @@IDENTITY
INSERT INTO orderproduct (orderId, productId, quantity, price) VALUES (@orderId, 5, 5, 21.35);

-- Order 3 cannot be shipped as do not have enough inventory for item 7
INSERT INTO ordersummary (customerId, orderDate, totalAmount) VALUES (3, '2019-10-15 3:30:22', 140)
SELECT @orderId = @@IDENTITY
INSERT INTO orderproduct (orderId, productId, quantity, price) VALUES (@orderId, 6, 2, 25)
INSERT INTO orderproduct (orderId, productId, quantity, price) VALUES (@orderId, 7, 3, 30);

INSERT INTO ordersummary (customerId, orderDate, totalAmount) VALUES (2, '2019-10-17 05:45:11', 327.85)
SELECT @orderId = @@IDENTITY
INSERT INTO orderproduct (orderId, productId, quantity, price) VALUES (@orderId, 3, 4, 10)
INSERT INTO orderproduct (orderId, productId, quantity, price) VALUES (@orderId, 8, 3, 40)
INSERT INTO orderproduct (orderId, productId, quantity, price) VALUES (@orderId, 13, 3, 23.25)
INSERT INTO orderproduct (orderId, productId, quantity, price) VALUES (@orderId, 28, 2, 21.05)
INSERT INTO orderproduct (orderId, productId, quantity, price) VALUES (@orderId, 29, 4, 14);

INSERT INTO ordersummary (customerId, orderDate, totalAmount) VALUES (5, '2019-10-15 10:25:55', 277.40)
SELECT @orderId = @@IDENTITY
INSERT INTO orderproduct (orderId, productId, quantity, price) VALUES (@orderId, 5, 4, 21.35)
INSERT INTO orderproduct (orderId, productId, quantity, price) VALUES (@orderId, 19, 2, 81)
INSERT INTO orderproduct (orderId, productId, quantity, price) VALUES (@orderId, 20, 3, 10);

-- New SQL DDL for lab 10

