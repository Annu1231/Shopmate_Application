<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html>
<head>
    <title>Admin Dashboard | ShopMate</title>

    <!-- External CSS -->
    <link rel="stylesheet" href="../css/style.css">
</head>

<body>

    <!-- Header -->
    <jsp:include page="header.jsp" />

    <!-- Dashboard Container -->
    <div class="admin-container">

        <h1>Admin Dashboard</h1>
        <p class="sub-title">Manage your ShopMate application</p>

        <!-- Stats Section -->
        <div class="stats-container">

            <div class="stat-card">
                <h2>Total Products</h2>
                <p>${totalProducts}</p>
            </div>

            <div class="stat-card">
                <h2>Total Users</h2>
                <p>${totalUsers}</p>
            </div>

            <div class="stat-card">
                <h2>Total Orders</h2>
                <p>${totalOrders}</p>
            </div>

            <div class="stat-card">
                <h2>Revenue</h2>
                <p>₹ ${totalRevenue}</p>
            </div>

        </div>

        <!-- Action Buttons -->
        <div class="action-buttons">

            <a href="/products" class="btn">Manage Products</a>
            <a href="/users" class="btn">Manage Users</a>
            <a href="/orders" class="btn">View Orders</a>
            <a href="/home-page" class="btn btn-secondary">Back to Home</a>

        </div>

    </div>

    <!-- Footer -->
    <jsp:include page="footer.jsp" />

</body>
</html>
