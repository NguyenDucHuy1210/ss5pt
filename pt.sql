CREATE DATABASE order_demo;
USE order_demo;

CREATE TABLE orders (
    id INT AUTO_INCREMENT PRIMARY KEY,
    order_code VARCHAR(20),
    status VARCHAR(20),
    cancel_reason VARCHAR(50),
    created_at DATETIME
);
INSERT INTO orders (order_code, status, cancel_reason, created_at) VALUES
('OD001', 'FAILED', 'KHACH_HUY', NOW()),
('OD002', 'FAILED', 'QUAN_DONG_CUA', NOW()),
('OD003', 'FAILED', 'KHONG_CO_TAI_XE', NOW()),
('OD004', 'FAILED', 'BOM_HANG', NOW()),
('OD005', 'SUCCESS', NULL, NOW());
SELECT *
FROM orders
WHERE status = 'FAILED'
  AND cancel_reason IN (
        'KHACH_HUY',
        'QUAN_DONG_CUA',
        'KHONG_CO_TAI_XE',
        'BOM_HANG'
  );
    SELECT *
FROM orders
WHERE status = 'FAILED'
  AND cancel_reason IN (
        'KHACH_HUY',
        'QUAN_DONG_CUA',
        'KHONG_CO_TAI_XE',
        'BOM_HANG'
  );