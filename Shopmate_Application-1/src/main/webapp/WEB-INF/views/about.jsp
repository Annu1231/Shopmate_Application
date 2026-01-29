<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>About Us | ShopMate</title>

    <!-- External CSS -->
    <link rel="stylesheet" href="../css/style.css">
</head>
<body class="bg">

    <!-- Header -->
    <jsp:include page="header.jsp" />

    <!-- About Section -->
    <div class="about-wrapper">

        <div class="about-container">

            <h1>About ShopMate</h1>
            <p class="tagline">
                Your smart shopping companion for a better online experience
            </p>

            <div class="about-content">

                <div class="about-card">
                    <h3>Who We Are</h3>
                    <p>
                        ShopMate is a modern e-commerce platform designed to provide
                        a smooth, secure, and user-friendly shopping experience.
                        Our goal is to connect customers with quality products
                        using reliable technology.
                    </p>
                </div>

                <div class="about-card">
                    <h3>What We Offer</h3>
                    <ul>
                        <li>Easy product browsing</li>
                        <li>Secure user authentication</li>
                        <li>Cart & order management</li>
                        <li>Fast and responsive UI</li>
                    </ul>
                </div>

                <div class="about-card">
                    <h3>Our Vision</h3>
                    <p>
                        To become a trusted digital marketplace that focuses on
                        simplicity, performance, and customer satisfaction.
                    </p>
                </div>

            </div>

        </div>

    </div>
<jsp:include page="footer.jsp" />
</body>
</html>
