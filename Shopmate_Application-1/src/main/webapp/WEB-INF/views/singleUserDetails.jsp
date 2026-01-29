<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
    <title>User Profile</title>
    <link rel="stylesheet" href="/css/style.css">
</head>
<body class="bg">
	<jsp:include page="header.jsp" />
<div class="profile-container">
    <h2>My Profile Details </h2>

    <table class="profile-table">
        <tr>
            <th>User ID</th>
            <td>${user.id}</td>
        </tr>
        <tr>
            <th>Name</th>
            <td>${user.name}</td>
        </tr>
        <tr>
            <th>Email</th>
            <td>${user.email}</td>
        </tr>
        <tr>
            <th>Mobile</th>
            <td>${user.mobile}</td>
        </tr>
        <tr>
            <th>Address</th>
            <td>${user.address}</td>
        </tr>
        <tr>
            <th>Username</th>
            <td>${user.username}</td>
        </tr>
    </table>
	<div class="action-buttons">

	    <form action="/update-req/${user.id}" method="post">
	        <button type="submit" class="btn btn-update">
	            Update Profile
	        </button>
	    </form>

	    <form action="/delete-req/${user.id}" method="post"
	          onsubmit="return confirm('Are you sure you want to delete your profile?');">
	        <button type="submit" class="btn btn-delete">
	            Delete Profile
	        </button>
	    </form>
	</div>

</div>
<jsp:include page="footer.jsp" />

</body>
</html>
