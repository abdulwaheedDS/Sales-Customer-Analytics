-- 1) Sabse zyada orders kis customer ne diye?
select C.Name, O.CustomerID, count(*) as TotalOrders
from orders O
join Customers C on C.CustomerID = O.CustomerID 
group by C.Name, O.CustomerID 
order by TotalOrders desc

-- 2) Har product ki total sales amount
select P.ProductName, O.ProductID, sum(TotalAmount) as TotalSales 
from Orders O
JOIN Products P on P.ProductID = O.ProductID
group by P.ProductName, O.ProductID
order by TotalSales desc

-- 3) Mahine ke hisaab se sales trend
Select OrderMonth, sum(TotalAmount) as TotalSales
from Orders
group by OrderMonth
order by OrderMonth

-- 4) Top 5 customers by spending (Window Function)
select top 5 CustomerID, sum(TotalAmount) TotalSpent
from Orders
group by CustomerID
order by TotalSpent desc

-- Another way by using CTE

With CustomerSales as(
select CustomerID, sum(TotalAmount) as TotalSpent
from Orders
group by CustomerID
),

RankedCutsomers as(
select CustomerID, TotalSpent,
Rank() Over (order by TotalSpent desc) as RankBySpending
from CustomerSales
)

select CustomerID, TotalSpent, RankBySpending
from RankedCutsomers 
WHERE RankBySpending <= 5;

-- 5) Har product ki running total sales (Window Function)
select ProductID, OrderDate, TotalAmount,
sum(TotalAmount) over (PARTITION by ProductID order by OrderDate) As RunningTotal
from orders