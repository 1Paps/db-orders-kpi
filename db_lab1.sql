CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(150) NOT NULL,
    phone VARCHAR(20) NOT NULL,
    registered_at DATE NOT NULL DEFAULT CURRENT_DATE,
    CONSTRAINT uq_customers_email UNIQUE (email),
    CONSTRAINT uq_customers_phone UNIQUE (phone),
    CONSTRAINT ck_customers_email CHECK (email LIKE '%@%.%')
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    name VARCHAR(150) NOT NULL,
    category VARCHAR(50) NOT NULL,
    price NUMERIC(10, 2) NOT NULL,
    CONSTRAINT ck_products_price CHECK (price > 0)
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INTEGER NOT NULL,
    order_date DATE NOT NULL DEFAULT CURRENT_DATE,
    status VARCHAR(20) NOT NULL DEFAULT 'new',
    is_paid BOOLEAN NOT NULL DEFAULT FALSE,
    CONSTRAINT fk_orders_customer FOREIGN KEY (customer_id)
        REFERENCES customers (customer_id) ON DELETE CASCADE,
    CONSTRAINT ck_orders_status CHECK (status IN ('new', 'processing', 'delivered', 'cancelled'))
);

CREATE TABLE order_items (
    order_id INTEGER NOT NULL,
    product_id INTEGER NOT NULL,
    quantity INTEGER NOT NULL,
    CONSTRAINT pk_order_items PRIMARY KEY (order_id, product_id),
    CONSTRAINT fk_order_items_order FOREIGN KEY (order_id)
        REFERENCES orders (order_id) ON DELETE CASCADE,
    CONSTRAINT fk_order_items_product FOREIGN KEY (product_id)
        REFERENCES products (product_id) ON DELETE CASCADE,
    CONSTRAINT ck_order_items_qty CHECK (quantity > 0)
);

INSERT INTO customers (full_name, email, phone, registered_at) VALUES
('Петренко Олександр', 'petrenko@gmail.com', '+380501112233', '2026-01-15'),
('Іваненко Марія', 'ivanenko@gmail.com', '+380672223344', '2026-02-20'),
('Сидоренко Дмитро', 'sydorenko@ukr.net', '+380933334455', '2026-03-10');

INSERT INTO products (name, category, price) VALUES
('Ноутбук Lenovo IdeaPad', 'Електроніка', 24500.00),
('Миша Logitech G102', 'Периферія', 1200.00),
('Клавіатура Keychron K2', 'Периферія', 3800.00),
('Монітор LG 24"', 'Електроніка', 6500.00);

INSERT INTO orders (customer_id, order_date, status, is_paid) VALUES
(1, '2026-04-01', 'delivered', TRUE),
(1, '2026-04-12', 'processing', TRUE),
(2, '2026-04-15', 'new', FALSE),
(3, '2026-04-18', 'delivered', TRUE);

INSERT INTO order_items (order_id, product_id, quantity) VALUES
(1, 1, 1),
(1, 2, 2),
(2, 3, 1),
(3, 4, 1),
(4, 2, 1),
(4, 3, 1);