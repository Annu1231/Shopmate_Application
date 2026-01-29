<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>ShopMate | Welcome</title>

    <!-- External CSS -->
    <link rel="stylesheet" href="../css/style.css">
</head>

<body class="bg">
	<jsp:include page="header.jsp" />
    <div class="main-container">
		<h3>  ${msg}  </h3>
		<h3> ${successMsg}</h3>
     
		<p>Simple online shopping app</p>
        <a href="/shop-products" class="login-btn" >Let's Shop →</a>

    </div>
	<jsp:include page="footer.jsp" />

</body>
</html>
