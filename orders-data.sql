-- Connect to your database first (you'll need to do this manually in SQL Plus or SQL Developer)
-- CONNECT username/password@xe

-- Create sequence for auto-incrementing order IDs

CREATE SEQUENCE orders_seq
  START WITH 1
  INCREMENT BY 1
  NOCACHE
  NOCYCLE;


-- Create orders table

CREATE TABLE orders (
  id NUMBER PRIMARY KEY,
  name VARCHAR2(100) NOT NULL,
  contact VARCHAR2(20) NOT NULL,
  address VARCHAR2(200) NOT NULL,
  item VARCHAR2(100) NOT NULL,
  quantity NUMBER NOT NULL,
  price NUMBER(10,2) NOT NULL,
  total_price NUMBER(10,2) NOT NULL,
  cash NUMBER(10,2) NOT NULL,
  balance NUMBER(10,2) NOT NULL,
  order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);




-- Create index for faster searching by name

CREATE INDEX idx_orders_name ON orders(name);


-- Create index for date-based queries


CREATE INDEX idx_orders_date ON orders(order_date);

-- Grant permissions if needed (if you're using a different user to access the database)
-- GRANT ALL ON orders TO your_app_user;
-- GRANT ALL ON orders_seq TO your_app_user;


-

Select * from orders;




