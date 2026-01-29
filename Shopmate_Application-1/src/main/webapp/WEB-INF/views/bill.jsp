<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html>
<head>
    <title>Shopping Bill</title>
    <link rel="stylesheet" href="/css/style.css">
</head>
<body class="bg">

<div class="invoice-container">

    <!-- Header -->
    <div class="invoice-header">
        <h2>BILL DETAILS</h2>
    </div>

    <!-- Table -->
    <table class="invoice-table">
        <thead>
            <tr>
                <th>Product</th>
                <th>Description</th>
                <th>Qty.</th>
                <th>Unit Price (₹)</th>
                <th>Total (₹)</th>
            </tr>
        </thead>

        <tbody>
            <c:forEach var="p" items="${cartProducts}" varStatus="s">
                <tr>
                    <td>
                        <img src="${p.imageUrl}" class="product-img" alt="product">
                    </td>
                    <td>${p.productName}</td>
                    <td>${p.qty}</td>
                    <td>${p.price}</td>
                    <td>${p.price * p.qty}</td>
                </tr>
            </c:forEach>
        </tbody>
    </table>

    <!-- Summary -->
    <div class="invoice-summary">
        <table>
            <tr>
                <td>Total</td>
                <td>₹ ${totalBill}</td>
            </tr>
        </table>
    </div>

    <!-- Footer -->
    <div class="invoice-footer">
        <p><strong>CONTACT</strong></p>
        <p>Karvenagar Pune 055</p>
        <p>support@shopmate.com</p>
    </div>

</div>

</body>
</html>
