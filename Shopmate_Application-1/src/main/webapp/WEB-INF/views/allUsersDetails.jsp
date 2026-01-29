<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html>
<head>
    <title>All Users Details</title>
    <link rel="stylesheet" href="/css/style.css">
</head>
<body class="bg">
	<jsp:include page="header.jsp" />

<div class="list-container">

    <h2>All Registered Users</h2>

    <c:if test="${empty usersList}">
        <p class="no-data">No users found.</p>
    </c:if>

    <c:if test="${not empty usersList}">
        <table>
            <thead>
                <tr>
                    <th>ID</th>
                    <th>Name</th>
                    <th>Email</th>
                    <th>Mobile</th>
                    <th>Address</th>
                    <th>Username</th>
                    <th>--Update--</th>
                    <th>--Delete--</th>
                </tr>
            </thead>
            <tbody>
                <c:forEach var="user" items="${usersList}">
                    <tr>
                        <td>${user.id}</td>
                        <td>${user.name}</td>
                        <td>${user.email}</td>
                        <td>${user.mobile}</td>
                        <td>${user.address}</td>
                        <td>${user.username}</td>
                        <td>
							<form action="/update-req/${user.id}" method="post">
								        <button type="submit" class="btn btn-update">
								            Update Profile
								        </button>
							</form>
						</td>
						
						<td>
							<form action="/delete-req/${user.id}" method="post"
								          onsubmit="return confirm('Are you sure you want to delete your profile?');">
								        <button type="submit" class="btn btn-delete">
								            Delete Profile
								        </button>
							</form>
						</td>
                    </tr>
                </c:forEach>
            </tbody>
        </table>
    </c:if>

</div>
<jsp:include page="footer.jsp" />

</body>
</html>
