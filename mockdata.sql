CREATE DATABASE market;

SELECT *
FROM users AS u
JOIN orders AS o
ON u.id = o.user_id
LIMIT 30;  -- FOR UNDERSTANDABLE. IF YOU WANT, YOU MIGHT DELETE LIMIT.

SELECT u.name, COUNT(o.id) as total_orders
FROM users AS u
JOIN orders AS o
ON u.id = o.user_id
GROUP BY u.name;

SELECT u.name, MAX(o.total_amount) as expensive_order
FROM users AS u
JOIN orders AS o
ON u.id = o.user_id
GROUP BY u.name;

INSERT INTO users (name, email, created_at) VALUES
('John', 'john777666@gmail.com', '10/15/2020'),
('David', 'david4411@gmail.com', '07/28/2021');

SELECT u.name
FROM users AS u
LEFT JOIN orders AS o
ON u.id = o.user_id
WHERE user_id IS NULL;