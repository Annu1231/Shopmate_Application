<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Register | Shopmate</title>

<!-- External CSS -->

<link rel="stylesheet" href="../css/style.css">

</head>

<body class="bg">
<jsp:include page="header.jsp" />
<div class="page-wrapper">

    <div class="register-container">

        <h2>Register Here</h2>

        <form action="${pageContext.request.contextPath}/add-user" method="post">

            <div class="form-group">
                <label>Name</label>
                <input type="text" name="name" placeholder="Enter full name" required />
            </div>

            <div class="form-group">
                <label>Email</label>
                <input type="email" name="email" placeholder="Enter email" required />
            </div>

            <div class="form-group">
                <label>Mobile</label>
                <input type="text" name="mobile" placeholder="Enter mobile number" required />
            </div>

            <div class="form-group">
                <label>Address</label>
                <input type="text" name="address" placeholder="Enter address" required />
            </div>

            <div class="form-group">
                <label>Username</label>
                <input type="text" name="username" placeholder="Enter username" required />
            </div>

            <div class="form-group">
                <label>Password</label>
                <input type="password" name="password" placeholder="Create password" required />
            </div>

            <button type="submit">Register</button>
        </form>

        <div class="login-link1">
            Already registered?
            <a href="login">Login here</a>
        </div>

    </div>
</div>

<jsp:include page="footer.jsp" />
</body>
</html>
