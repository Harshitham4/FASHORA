# 🛍️ FASHORA – Fashion E-Commerce Web Application

FASHORA is a full-stack fashion e-commerce web application where users can browse fashion products, view product details, manage their shopping cart, place orders, and view their order history.

## 🚀 Features

* User Registration & Login
* Browse Fashion Products
* Category Filtering
* Product Details & Size Selection
* Add, Update & Remove Cart Items
* Checkout & Order Placement
* Order Confirmation
* View Previous Orders
* Responsive User Interface
* MySQL Database Integration

## 🛠️ Technologies Used

**Frontend:** HTML5, CSS3, JavaScript, JSP
**Backend:** Java, Jakarta Servlets, JDBC
**Database:** MySQL
**Architecture:** MVC
**Tools:** Eclipse, Maven, Apache Tomcat, Git, GitHub

## 🏗️ Project Structure

```text
FASHORA/
│
├── src/main/java/
│   └── com.fashionstore/
│       ├── controller/
│       ├── dao/
│       ├── dao/impl/
│       ├── model/
│       └── util/
│
├── src/main/webapp/
│   ├── WEB-INF/
│   │   ├── views/
│   │   └── web.xml
│   └── assets/
│       ├── css/
│       ├── js/
│       └── images/
│
├── pom.xml
└── README.md
```

## 🗄️ Database

The application uses MySQL with the following main tables:

* `users`
* `categories`
* `products`
* `product_variants`
* `cart`
* `cart_items`
* `orders`
* `order_items`

Database name:

```text
fashion_store
```

## ▶️ How to Run

### 1. Clone the Repository

```bash
git clone https://github.com/Harshitham4/FASHORA.git
```

### 2. Open in Eclipse

Import the project as a **Maven Project**.

### 3. Configure MySQL

Create the `fashion_store` database and required tables.

### 4. Configure Database Connection

Update your MySQL username and password in `DBConnection.java`.

### 5. Run the Application

Run the project using **Apache Tomcat 10.1**.

## 🌱 Future Enhancements

* Online Payment Integration
* Product Search & Sorting
* Wishlist
* Product Reviews & Ratings
* Order Tracking
* Admin Dashboard

## 👩‍💻 Author

**Harshitha M**
