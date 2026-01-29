<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
    <title>Update Profile</title>
    <link rel="stylesheet" href="/css/style.css">
</head>
<body class="bg">
	<jsp:include page="header.jsp" />

	<h3>  ${msg}  </h3>


<div class="update-container">

    <h2>Update My Profile</h2>

    <form action="/update-user" method="post">

        <label>User ID : </label>
		<input type="text" name="id" value="${user.id}" readonly/>

        <label>Name</label>
        <input type="text" name="name" value="${user.name}" required/>

        <label>Email</label>
        <input type="email" name="email" value="${user.email}" required/>

        <label>Mobile</label>
        <input type="text" name="mobile" value="${user.mobile}" required/>

        <label>Address</label>
        <input type="text" name="address" value="${user.address}" required/>

        <label>Username</label>
        <input type="text" name="username" value="${user.username}" readonly/>
		
		<label>Password</label>
		       <input type="text" name="password" value="${user.password}" required/>

        <div class="form-buttons">
            <button type="submit" class="btn btn-save">Update</button>
            <a href="/single-user" class="btn btn-cancel">Cancel</a>
        </div>

    </form>

</div>
<jsp:include page="footer.jsp" />

</body>
</html>
