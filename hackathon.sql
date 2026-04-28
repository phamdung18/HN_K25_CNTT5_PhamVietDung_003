CREATE DATABASE AuctionDB;
USE AuctionDB;

-- 1
CREATE TABLE Users(
	user_id VARCHAR(5) PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    phone VARCHAR(15) NOT NULL,
    account_type VARCHAR(50) NOT NULL,
    join_date DATE NOT NULL
);

CREATE TABLE Auction_Items(
	item_id VARCHAR(5) PRIMARY KEY,
    item_name VARCHAR(100) NOT NULL UNIQUE,
    category VARCHAR(50) NOT NULL,
    start_price DECIMAL(15,2) NOT NULL,
    end_time DATETIME NOT NULL,
    status_item VARCHAR(20) DEFAULT 'Active'
);

CREATE TABLE Bids(
	bid_id INT AUTO_INCREMENT PRIMARY KEY,
    item_id VARCHAR(5),
    user_id VARCHAR(5),
    bid_amount DECIMAL(15,2),
    bid_date DATETIME,
    
    FOREIGN KEY (item_id) REFERENCES Auction_Items(item_id),
    FOREIGN KEY (user_id) REFERENCES Users(user_id),
    
    UNIQUE (user_id, item_id)
);

CREATE TABLE Winners (
	winner_id INT AUTO_INCREMENT PRIMARY KEY,
    item_id VARCHAR(5) UNIQUE,
    user_id VARCHAR(5),
    final_price DECIMAL (15,2),
    win_date DATE,
    
    FOREIGN KEY (item_id) REFERENCES Auction_Items(item_id),
    FOREIGN KEY (user_id) REFERENCES Users(user_id)
);

-- 2
INSERT INTO Users 
VALUES ('U01','Nguyễn Anh Quân','quan.na@gmail.com','0912345678','Premium','2025-01-10'),
	('U02','Trần Minh Tú','tu.tm@gmail.com', '0987654321', 'Standard', '2025-02-15'),
    ('U03', 'Lê Thu Thủy', 'thuy.lt@gmail.com', '0978123456', 'Premium', '2025-03-20'),
    ('U04', 'Phạm Gia Bảo', 'bao.pg@gmail.com', '0909876543', 'Standard', '2025-04-12');

INSERT INTO Auction_Items
VALUES ('I01', 'Rolex Datejust 1970', 'Jewelry', 50000000, '2025-11-20 20:00:00', 'Active'),
	('I02', 'Tranh sơn dầu Phố Cổ', 'Art', 15000000, '2025-11-21 18:00:00', 'Active'),
    ('I03', 'Macbook Pro M3 Max', 'Tech', 35000000, '2025-11-15 10:00:00', 'Closed'),
    ('I04', 'Rượu vang đỏ 1990', 'Collectible', 10000000, '2025-12-05 21:00:00', 'Active');
    
INSERT INTO Bids
VALUES (1, 'I01', 'U01', 55000000, '2025-11-10 09:00:00'),
	(2, 'I02', 'U02', 16000000, '2025-11-10 10:30:00'),
    (3, 'I01', 'U03', 60000000, '2025-11-11 14:00:00'),
    (4, 'I03', 'U04', 36000000, '2025-11-12 08:00:00'),
    (5, 'I02', 'U01', 17500000, '2025-11-12 15:20:00');
    
-- 4
UPDATE Auction_Items 
SET start_price = start_price * 1.15
WHERE item_id = 'I01';

-- 5
UPDATE Users 
SET account_type = 'VIP'
WHERE user_id = 'U02';

-- 6
DELETE FROM Bids 
WHERE bid_amount < 15000000;

-- 7
ALTER TABLE Bids 
ADD CHECK (Bid_amount>0);

-- 8
ALTER TABLE Auction_Items 
ALTER status_item SET DEFAULT 'Active';

-- 9
ALTER TABLE Users
ADD location VARCHAR(100);

-- 10
SELECT * FROM Auction_Items 
WHERE category = 'Tech' OR category = 'Jewelry';

-- 11
SELECT full_name, email
FROM Users
WHERE full_name LIKE '%a%';

-- 12
SELECT item_id, item_name, end_time 
FROM Auction_Items 
ORDER BY end_time;

-- 13
SELECT * FROM Auction_Items 
ORDER BY start_price DESC
LIMIT 3;

-- 14
SELECT item_name, category
FROM Auction_Items 
LIMIT 1,2;

-- 15
UPDATE Auction_Items 
SET start_price = start_price * 0.9
WHERE HOUR (end_time) < 12;

-- 16
UPDATE Users 
SET full_name = LOWER(full_name);

-- 17
DELETE FROM Auction_Items 
WHERE status_item = 'Cancelled';

-- 18
SELECT b.bid_id, u.full_name, a.item_name, b.bid_amount
FROM Bids b
JOIN Users u ON b.user_id = u.user_id
JOIN Auction_Items a ON b.item_id = a.item_id
WHERE a.status_item = 'Active';

-- 19
SELECT a.item_name, u.full_name
FROM Auction_Items a
LEFT JOIN Bids b ON a.item_id = b.item_id
LEFT JOIN Users u ON b.user_id = u.user_id;

-- 20
SELECT item_id, SUM(bid_amount)
FROM Bids
GROUP BY item_id;

-- 21 
    


