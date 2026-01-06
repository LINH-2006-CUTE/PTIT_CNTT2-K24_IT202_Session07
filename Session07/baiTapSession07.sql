CREATE DATABASE session07;
USE session07;
CREATE TABLE customers_session07 (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(50),
    customer_email VARCHAR(100) UNIQUE
);

CREATE TABLE order_session07 (
    order_id INT PRIMARY KEY,
    customer_id INT,
    order_date DATE,
    total_amount INT,
    CONSTRAINT fk_order_customer FOREIGN KEY (customer_id)
        REFERENCES customers_session07 (customer_id)
);

INSERT INTO customers_session07 (customer_id, customer_name, customer_email) 
VALUES 
    (1, 'Nguyen Van An', 'an.nguyen@gmail.com'),
    (2, 'Tran Thi Binh', 'binh.tran@gmail.com'),
    (3, 'Le Van Cuong', 'cuong.le@gmail.com'),
    (4, 'Pham Hoang Dao', 'dao.pham@gmail.com'),
    (5, 'Hoang Thi Em', 'em.hoang@gmail.com'),
    (6, 'Dang Van Phuc', 'phuc.dang@gmail.com'),
    (7, 'Vo Van Toan', 'toan@gmail.com');

INSERT INTO order_session07 (order_id, customer_id, order_date, total_amount) 
VALUES 
    (101, 1, '2024-01-10', 500000),
    (102, 2, '2024-01-12', 1200000),
    (103, 1, '2024-01-15', 300000),
    (104, 3, '2024-01-20', 2500000),
    (105, 4, '2024-02-01', 150000),
    (106, 5, '2024-02-05', 800000),
    (107, 6, '2024-02-10', 450000),
    (108, 2, '2024-02-15', 2000000),
    (109, 5, '2024-03-15', 3000000);

CREATE TABLE products (
    id INT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    price DECIMAL(15 , 2 ) NOT NULL
);

CREATE TABLE order_items (
    order_id INT,
    product_id INT,
    quantity INT NOT NULL,
    PRIMARY KEY (order_id , product_id),
    CONSTRAINT fk_items_order FOREIGN KEY (order_id)
        REFERENCES order_session07 (order_id),
    CONSTRAINT fk_items_product FOREIGN KEY (product_id)
        REFERENCES products (id)
);

insert into products (id, name, price) values
(1, 'laptop dell xps', 25000000),
(2, 'iphone 15 pro', 28000000),
(3, 'chuot logitech', 500000),
(4, 'ban phim co', 1500000),
(5, 'man hinh 2k', 6000000),
(6, 'tai nghe sony', 4500000),
(7, 'sac du phong', 800000);

insert into order_items (order_id, product_id, quantity) values
(101, 1, 1), 
(101, 3, 2),
(102, 2, 1),
(103, 4, 1),
(104, 5, 2), 
(105, 7, 3), 
(106, 6, 1);
-- Bài 1
SELECT 
    customer_id, customer_name
FROM
    customers_session07
WHERE
    customer_id IN (SELECT 
            customer_id
        FROM
            order_session07)

-- Bài 2
SELECT 
    name, id, price
FROM
    products
WHERE
    id IN (SELECT 
            product_id
        FROM
            order_items)
-- Bài 3 
SELECT 
    *
FROM
    order_session07
WHERE
    total_amount > (SELECT 
            AVG(total_amount)
        FROM
            order_session07);
-- Bài 4

SELECT 
    customer_name,
    (SELECT 
            COUNT(*)
        FROM
            order_session07
        WHERE
            order_session07.customer_id = customers_session07.customer_id) AS 'so_luong_don_hang'
FROM
    customers_session07;
    
-- Bài 5
SELECT 
    customer_name
FROM
    customers_session07
WHERE
    customer_id = (SELECT 
            customer_id
        FROM
            order_session07
        GROUP BY customer_id
        ORDER BY SUM(total_amount) DESC
        LIMIT 1);
-- Bài 6
SELECT 
    customer_id, SUM(total_amount) AS total_spent
FROM
    orders
GROUP BY customer_id
HAVING SUM(total_amount) > (SELECT 
        AVG(customer_total)
    FROM
        (SELECT 
            SUM(total_amount) AS customer_total
        FROM
            orders
        GROUP BY customer_id) AS sub_table);
