SELECT VERSION();

drop database if exists ecommerce
CREATE database ecommerce

USE ecommerce

drop table products 
CREATE TABLE products (
    id INT PRIMARY KEY,
    title VARCHAR(100),
    description TEXT,
    category VARCHAR(50),
    price DECIMAL(10,2),
    discountPercentage DECIMAL(5,2),
    rating DECIMAL(3,2),
    stock INT,
    brand VARCHAR(100),
    sku VARCHAR(50),
    weight DECIMAL(10,2),
    warrantyInformation VARCHAR(100),
    shippingInformation VARCHAR(100),
    availabilityStatus VARCHAR(50),
    returnPolicy VARCHAR(100),
    minimumOrderQuantity INT,
    thumbnail TEXT,
    discounted_price DECIMAL(10,2),
    createdAt DATETIME,
    updatedAt DATETIME,
    barcode VARCHAR(30),
    qrCode TEXT,
    width DECIMAL(10,2),
    height DECIMAL(10,2),
    depth DECIMAL(10,2)
);


CREATE TABLE tags (
    id INT,
    tag VARCHAR(30),

    FOREIGN KEY (id)
        REFERENCES products(id)
);
alter table tags
add column tag_id INT AUTO_INCREMENT PRIMARY KEY

CREATE TABLE images (
    image_id INT AUTO_INCREMENT PRIMARY KEY,
    id INT,
    image TEXT,

    FOREIGN KEY (id)
        REFERENCES products(id)
);

CREATE TABLE reviews (
    review_id INT AUTO_INCREMENT PRIMARY KEY,
    id INT,
    rating FLOAT,
    reviewComment TEXT,
    reviewDate DATETIME,
    reviewerName VARCHAR(50),
    reviewerEmail VARCHAR(100),

    FOREIGN KEY (id)
        REFERENCES products(id)
);

SET FOREIGN_KEY_CHECKS = 0;

TRUNCATE TABLE reviews;
TRUNCATE TABLE tags;
TRUNCATE TABLE images;
TRUNCATE TABLE products;

SET FOREIGN_KEY_CHECKS = 1;


select * from products
select * from reviews
select * from tags
select * from images