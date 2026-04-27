-- BTTH3: Báo cáo doanh thu và thống kê

-- 1. Tổng doanh thu (chỉ tính đơn completed)
SELECT SUM(total_price) AS tong_doanh_thu
FROM Orders
WHERE status = 'completed';

-- 2. Thống kê theo danh mục
SELECT c.category_name,
       COUNT(p.product_id) AS so_luong_san_pham,
       AVG(p.price) AS gia_trung_binh
FROM Categories c
JOIN Products p ON c.category_id = p.category_id
GROUP BY c.category_name;

-- 3. Khách hàng chi trên 500000
SELECT cu.customer_name,
       SUM(o.total_price) AS tong_tien
FROM Customers cu
JOIN Orders o ON cu.customer_id = o.customer_id
WHERE o.status = 'completed'
GROUP BY cu.customer_name
HAVING SUM(o.total_price) > 500000;

-- 4. Sản phẩm có giá cao hơn trung bình
SELECT product_name, price
FROM Products
WHERE price > (
    SELECT AVG(price) FROM Products
);
