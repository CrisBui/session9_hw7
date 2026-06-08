CREATE TABLE Customers (
    customer_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL
);

CREATE TABLE Orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INT NOT NULL,
    amount NUMERIC(10, 2) NOT NULL,
    order_date DATE NOT NULL DEFAULT CURRENT_DATE
);

INSERT INTO Customers (name, email) VALUES
('Nguyễn Văn A', 'anv@gmail.com'),
('Trần Thị B', 'btt@gmail.com');

-- 1
CREATE OR REPLACE PROCEDURE add_order(
    p_customer_id INT, 
    p_amount NUMERIC
)
LANGUAGE plpgsql
AS $$
BEGIN
    -- 2
    IF NOT EXISTS (SELECT 1 FROM Customers WHERE customer_id = p_customer_id) THEN
        RAISE EXCEPTION 'Lỗi: Khách hàng có ID = % không tồn tại trong hệ thống!', p_customer_id;
    END IF;

    -- 3
    INSERT INTO Orders (customer_id, amount) 
    VALUES (p_customer_id, p_amount);
END;
$$;

-- Kiểm tra trường hợp gọi lỗi (ID không tồn tại)
CALL add_order(99, 1500.00);

-- Kiểm tra trường hợp gọi thành công
CALL add_order(1, 500.00);

SELECT * FROM Orders;
