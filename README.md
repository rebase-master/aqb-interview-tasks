Task 1 — React TODO Application (30 Min)
Create a simple TODO application  using React.js.
(No backend or API calls are required and rough design is sufficient without css — manage everything with local state.)
Requirements:
User can create a task with a title and description
User can view the list of all tasks.
User can update (edit) a task.
User can delete a task.
Prerequisites:
- Any Node version
- Preinstall React APP in system


Task 2— Create Rails CRUD Endpoints (User & Posts) (30 min)
Create CRUD API endpoints for managing Users along with their Post using Ruby on Rails API only app. (Apply proper validations wherever applied)

Endpoints:
Create: create user along with respective posts - ASK
Lists: Posts along with user details
Update: Specific to post only  - ASK

Models (for reference only):
User: email, full_name
Post: title, status, user_id

Assume the following relationships:
A User has many Posts
A Post belongs to a User.

Prerequisite:
- Any latest Ruby version install
- Any latest rails app (API only, no frontend needed) install and running

Task 3 — SQL query (10 min)
Given Tables:
products: id, name, category, price, created_at
orders: id, order_date, customer_id, status, total_amount
order_items: id, order_id, product_id, quantity, price


Question: Write an SQL query to find the top 5 best-selling products based on the total quantity sold across all orders.