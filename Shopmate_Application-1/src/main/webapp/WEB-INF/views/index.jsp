<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>ShopMate | Online Shopping</title>

<!-- External CSS -->
<link rel="stylesheet" href="css/style.css">
</head>

<body class="bg">

    <!-- Header -->
    <jsp:include page="header.jsp" />

    <!-- Hero Section -->
    <section class="hero">
        <div class="hero-text">
            <h1>Welcome to ShopMate</h1>
            <p>Simple • Secure • Smart Online Shopping</p>

            <div class="hero-buttons">
                <a href="login" class="btn login-btn">Login</a>
                <a href="register" class="btn register-btn">Sign Up</a>
            </div>
        </div>

        <div class="hero-image">
            <img src="images/online-shopping.png" alt="Shopping Image">
        </div>
    </section>

    <!-- Features Section -->
    <section class="features">
        <div class="feature-card">
            <img src="images/login.jpg" alt="Secure">
            <h3>Secure Login</h3>
            <p>Safe authentication using Spring Boot and Hibernate.</p>
        </div>

        <div class="feature-card">
            <img src="images/fast.jpg" alt="Fast">
            <h3>Fast Access</h3>
            <p>Lightweight JSP pages for smooth navigation.</p>
        </div>

        <div class="feature-card">
            <img src="images/database.jpg" alt="Database">
            <h3>Database Driven</h3>
            <p>MySQL integration using ORM concepts.</p>
        </div>
    </section>

    <!-- Footer -->
    <jsp:include page="footer.jsp" />

</body>
</html>
