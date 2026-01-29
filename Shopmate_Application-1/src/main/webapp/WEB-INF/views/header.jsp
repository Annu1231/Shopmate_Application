<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<header class="main-header">
    <div class="header-container">

        <div class="logo">
            <a href="home">ShopMate</a>
        </div>

        <!-- Hamburger -->
        <div class="menu-toggle" onclick="toggleMenu()">
            ☰
        </div>

        <!-- Navigation -->
        <nav class="nav-menu" id="navMenu">
            <a href="/home-page">Home</a>
            <a href="about">About</a>
            <a href="/products">View-Products</a>
            <c:choose>
                <c:when test="${not empty sessionScope.userId}">
                    <a href="/shop-products">Shop</a>
                    
                    <a href="/cart-products">Cart</a>
                    <a href="/single-user">Profile</a>
                    <c:if test="${sessionScope.role == 'ADMIN'}">
                           <a href="/adminDashboard">Admin Dashboard</a>
                        <a href="/products" style="opacity:0.8;font-size:0.9em;">Admin: Products</a>
                        <a href="/users" style="opacity:0.8;font-size:0.9em;">Admin: Users</a>
                    </c:if>

                    <a href="/logout" class="btn-logout">Logout</a>
                </c:when>

                <c:otherwise>
                    <a href="login" class="btn-login">Login</a>
                    <a href="register" class="btn-register">SignUp</a>
                </c:otherwise>
            </c:choose>
        </nav>

    </div>
</header>

<script>
function toggleMenu() {
    document.getElementById("navMenu").classList.toggle("active");
}
</script>
