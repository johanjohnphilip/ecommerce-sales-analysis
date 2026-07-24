select * from ecommerce;

select round(sum(Final_price),2) as total_revenue from ecommerce;

select Category,count(*) as Total_Order,
round(sum(Final_price),2) as total_revenue from ecommerce 
group by Category order by total_revenue desc;

select payment_method,count(*) as Total_Order
from ecommerce group by Payment_method;

select Category,round(avg(`Discount (%)`))as avg_discount
from ecommerce group by Category
order by avg_discount;

select monthname(Purchase_Date) as Month,
count(*) as Total_Order,
round(sum(Final_Price)) as Revenue from ecommerce
group by monthname(Purchase_Date) order by Revenue desc;

select User_ID,count(*) as number_of_order,
sum(Final_price) as Total_spend from ecommerce
group by User_ID ;

select Category,
round(avg(`Discount (%)`)) as avg_discount,
round(avg(Final_Price)) as avg_price
from ecommerce group by Category;

select Payment_Method,
round(sum(Final_Price)) as Total_Revenue,
round(avg(Final_Price)) as Average_Revenue from ecommerce
group by Payment_Method;

SELECT QUARTER(Purchase_Date) AS Quarter,
       COUNT(*) AS Total_Orders,
       ROUND(SUM(Final_Price), 2) AS Revenue
FROM ecommerce
GROUP BY QUARTER(Purchase_Date)
ORDER BY Quarter;
