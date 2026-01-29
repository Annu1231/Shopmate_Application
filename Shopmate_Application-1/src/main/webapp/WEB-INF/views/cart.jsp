<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html>
<head>
    <title>ShopMate | Cart</title>
    <link rel="stylesheet" href="/css/style.css">
</head>
<body class="bg">

<jsp:include page="header.jsp" />

<div class="cart-container">

    <h2>Your Shopping Cart</h2>

    <c:if test="${empty cartProducts}">
        <p class="empty-cart">Your cart is empty. Please add products.</p>
    </c:if>

    <c:if test="${not empty cartProducts}">
        <table class="cart-table">
            <thead>
                <tr>
                    <th>Product</th>
                    <th>Price</th>
                    <th>Qty</th>
                    <th>Total</th>
                    <th>Action</th>
                </tr>
            </thead>

            <tbody>
                <c:forEach var="p" items="${cartProducts}">
                    <tr>
                        <td class="product-name">${p.productName}</td>
                        <td class="price">₹ ${p.price}</td>
                        <td>${p.qty}</td>
                        <td class="total">₹ ${p.price * p.qty}</td>
                        <td>
                            <form action="${pageContext.request.contextPath}/remove-from-cart/${p.productId}" method="post">
                                <button type="submit" class="btn-remove">Remove</button>
                            </form>
                            
                        </td>
                        
                    </tr>
                </c:forEach>
            </tbody>
        </table>
    </c:if>
	<div class="action-links">
    <a href="/shop-products" class="login-link back-link">← Back</a>
    <a href="/buy-now" class="login-link buy-link">Buy Now →</a>
</div>


</div>

<jsp:include page="footer.jsp" />

</body>
</html>
