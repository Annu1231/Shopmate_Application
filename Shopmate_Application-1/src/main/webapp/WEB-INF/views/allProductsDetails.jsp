<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>

    <%@ taglib uri="jakarta.tags.core" prefix="c" %>
        <%@ taglib uri="jakarta.tags.functions" prefix="fn" %>

            <!DOCTYPE html>
            <html>

            <head>
                <title>Shopmate-Products</title>
                <link rel="stylesheet" href="/css/style.css">
            </head>

            <body>
                <jsp:include page="header.jsp" />

                <div class="container">

                    <h2>All Products </h2>

                    <c:if test="${empty products}">
                        <p class="no-data">No products available</p>
                    </c:if>

                    <div class="product-grid">
                        <c:forEach var="p" items="${products}">
                            <div class="product-card">

                                <c:set var="imagePath" value="${p.imageUrl}" />
                                <c:if
                                    test="${not fn:startsWith(imagePath, 'http') and not fn:startsWith(imagePath, '/') and not fn:startsWith(imagePath, 'images/')}">
                                    <c:set var="imagePath" value="images/${imagePath}" />
                                </c:if>
                                <c:if
                                    test="${not fn:startsWith(imagePath, 'http') and not fn:startsWith(imagePath, '/')}">
                                    <c:set var="imagePath" value="/${imagePath}" />
                                </c:if>
                                <img src="<c:url value='${imagePath}'/>" alt="${p.productName}"
                                    onerror="this.onerror=null; this.src='https://placehold.co/400?text=No+Image';">

                                <div class="product-info">
                                    <h4>${p.productName}</h4>
                                    <p class="category">${p.category}</p>
                                    <p class="price">₹ ${p.price}</p>
                                    <p class="qty">In Stock: ${p.qty}</p>
                                </div>

                            </div>
                        </c:forEach>
                    </div>

                </div>

            </body>

            </html>