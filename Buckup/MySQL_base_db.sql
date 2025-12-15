/*SQL総合課題1 それぞれのTABLE作成→初期データ注入 のフェーズ*/

/*1:usersテーブルの作成→初期データ注入*/
CREATE TABLE users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    updated_at DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

INSERT INTO users (name, email) VALUES
('田中太郎', 'tanaka@example.com'),
('佐藤花子', 'sato@example.com'),
('山本次郎', 'yamamoto@example.com');

/*productsテーブルの作成→初期データ注入*/
CREATE TABLE products (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    price INT,
    stock INT,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    updated_at DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

INSERT INTO products (name, price, stock) VALUES
('ノートパソコン', 120000, 20),
('スマートフォン', 80000, 15),
('タブレット', 60000, 30);

/*ordersテーブルの作成→初期データ注入*/
CREATE TABLE orders (
    id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT, 
    FOREIGN KEY (user_id) REFERENCES users(id),
    product_id INT, 
    FOREIGN KEY (product_id) REFERENCES products(id),
    quantity INT,
    order_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    updated_at DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

INSERT INTO orders (user_id, product_id, quantity) VALUES
(1, 1, 2),
(2, 2, 1),
(3, 3, 3);

/*2:クエリの作成
1.全ユーザーの情報を取得する。*/
SELECT name, email FROM users;

/*2. すべての商品とその在庫を取得する。*/
SELECT name, stock FROM products;

/*3.注文履歴をユーザー名, 商品名, 購入数量の形式で取得する。*/
SELECT users.name, products.name AS order_item, orders.quantity
FROM orders
INNER JOIN users ON orders.user_id = users.id 
INNER JOIN products ON products.id = orders.product_id;

/*4.在庫が不足している商品を取得する（在庫が10以下）。*/
/*スマートフォンの在庫を5に更新(全ての商品の在庫が10より多いため)*/
UPDATE products SET stock = 5 WHERE id = 2;
/*在庫が不足している商品を取得する（在庫が10以下）。*/
SELECT name, stock
FROM products
WHERE stock <= 10;

/*5.各商品の累計売上を計算して取得する。*/
SELECT products.name, products.price * orders.quantity AS total_sales_price
FROM products
INNER JOIN orders ON products.id = orders.product_id;
