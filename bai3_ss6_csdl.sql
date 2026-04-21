-- Bài 3
-- Phân tích:
-- Dùng GROUP BY để nhóm đơn của khách
-- Dùng HAVING để lọc các đơn bị hủy
-- Dùng CASE WHEN ở trong SUM để cộng các đơn bị hủy
-- Triển khai:
SELECT 
	COUNT(*) AS total_orders,
    SUM(CASE
			   WHEN (status = 'CANCELLED') THEN 1
			   ELSE 0
		END) AS cancelled_order
FROM Bookings
GROUP BY user_id
HAVING COUNT(*) >= 10 AND
	   SUM(CASE
			   WHEN (status = 'CANCELLED') THEN 1
			   ELSE 0
		   END) > 5;