-- Advanced worksheet: write your query under each problem, then compare with the solutions.
USE sql_journey;

-- Problem 106: Use a CTE to list departments whose average salary beats the company average.
-- Tables: employees

-- Problem 107: Show each customer's share of total revenue.
-- Tables: customers, orders, order_items

-- Problem 108: Find customers above the average customer revenue.
-- Tables: customers, orders, order_items

-- Problem 109: Print the management level of every employee.
-- Tables: employees

-- Problem 110: Count direct and indirect reports of employee 1.
-- Tables: employees

-- Problem 111: Generate all months of H1 2025 with delivered revenue.
-- Tables: orders, order_items

-- Problem 112: Rank employees by salary.
-- Tables: employees

-- Problem 113: Rank employees inside their department.
-- Tables: employees

-- Problem 114: Find the second-highest salary in each department.
-- Tables: employees

-- Problem 115: Rank customers by delivered revenue.
-- Tables: customers, orders, order_items

-- Problem 116: Rank products by revenue within category.
-- Tables: products, orders, order_items

-- Problem 117: Find the top scorer of each course.
-- Tables: students, courses, enrollments

-- Problem 118: Show the two newest orders of each customer.
-- Tables: orders

-- Problem 119: Rank students by total marks.
-- Tables: students, enrollments

-- Problem 120: Show running delivered revenue by month.
-- Tables: orders, order_items

-- Problem 121: Show running payroll by hire date.
-- Tables: employees

-- Problem 122: Show running order count per customer.
-- Tables: orders

-- Problem 123: Show cumulative units sold per product over time.
-- Tables: orders, order_items

-- Problem 124: Calculate month-over-month revenue growth.
-- Tables: orders, order_items

-- Problem 125: Calculate a 3-month moving average of revenue.
-- Tables: orders, order_items

-- Problem 126: Show days since each customer's previous order.
-- Tables: orders

-- Problem 127: Find employees earning above their department average.
-- Tables: employees

-- Problem 128: Find the highest earner of each department.
-- Tables: employees

-- Problem 129: Find customers whose latest order is delivered.
-- Tables: customers, orders

-- Problem 130: Find products priced above their category average.
-- Tables: products

-- Problem 131: Find students who beat the course average.
-- Tables: enrollments

-- Problem 132: Find students enrolled in both course 1 and course 2.
-- Tables: students, enrollments

-- Problem 133: Find customers who bought every category that customer 1 bought.
-- Tables: products, orders, order_items

-- Problem 134: Show full order details across four tables.
-- Tables: customers, products, orders, order_items

-- Problem 135: Find pairs of products bought together.
-- Tables: order_items

-- Problem 136: Show every department with its top earner, even if empty.
-- Tables: departments, employees

-- Problem 137: Make a student by course matrix of marks.
-- Tables: students, enrollments

-- Problem 138: Reconcile departments and employees from both sides.
-- Tables: departments, employees

-- Problem 139: Business: find repeat customers.
-- Tables: customers, orders

-- Problem 140: Business: find customers inactive since April 2025.
-- Tables: customers, orders

-- Problem 141: Business: revenue lost to cancelled orders.
-- Tables: orders, order_items

-- Problem 142: Business: average order value per month.
-- Tables: orders, order_items

-- Problem 143: Business: categories contributing at least 10 percent of revenue.
-- Tables: products, orders, order_items

-- Problem 144: Business: products that need restocking.
-- Tables: products, order_items

-- Problem 145: Business: split customers into revenue tiers.
-- Tables: customers, orders, order_items

-- Problem 146: Optimise: filter a month without applying a function to the column.
-- Tables: orders

-- Problem 147: Optimise: replace COUNT with EXISTS to test for orders.
-- Tables: customers, orders

-- Problem 148: Optimise: keyset pagination for the next 3 orders after id 1005.
-- Tables: orders

-- Problem 149: Optimise: aggregate before joining.
-- Tables: orders, order_items

-- Problem 150: Optimise: use one pass for several counts.
-- Tables: employees

-- Problem 151: Optimise: inspect the plan of a join.
-- Tables: customers, orders

-- Problem 152: Show each employee's salary difference from the next higher paid colleague.
-- Tables: employees

-- Problem 153: Show the first purchase date of each customer beside every order.
-- Tables: orders

-- Problem 154: Find months whose revenue fell compared with the previous month.
-- Tables: orders, order_items

-- Problem 155: Find the top 3 customers and their share of revenue.
-- Tables: orders, order_items

-- Problem 156: Split employees into salary quartiles and count each.
-- Tables: employees

-- Problem 157: Show each department's payroll as a percentage of the total.
-- Tables: employees

-- Problem 158: Find the longest-serving employee of each city.
-- Tables: employees

-- Problem 159: Find products ordered by more than one customer.
-- Tables: products, orders, order_items

-- Problem 160: Show the delivered revenue and order count for each customer including zeros.
-- Tables: customers, orders, order_items
