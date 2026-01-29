<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
	<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Login | Shopmate</title>

<link rel="stylesheet" href="../css/style.css">

</head>
<body class="bg">
	<jsp:include page="header.jsp" />
<div class="login-container">

	<h3> ${msg} </h3>
    <h2>Login Here</h2>
    <p class="subtitle">Login to your account</p>

    <form action="verify-login" method="post">

        <div class="form-group">
            <label>Username</label>
            <input type="text" name="username" placeholder="Enter email" required>
        </div>

        <div class="form-group">
            <label>Password</label>
            <input type="password" name="password" placeholder="Enter password" required>
        </div>

        <button type="submit">Login</button>
    </form>

    <div class="register-link">
        Not registered?
        <a href="/register">Create an account</a>
    </div>

</div>

<jsp:include page="footer.jsp" />

</body>
</html>
