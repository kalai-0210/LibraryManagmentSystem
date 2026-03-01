<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Library Home</title>

<!-- ✅ Common CSS -->
<link rel="stylesheet" href="style.css">

</head>
<body>

<div class="container">
    <h2>📚 Library Management System</h2>

    <div style="text-align:center; margin-top:30px;">

        <a href="<%= request.getContextPath() %>/addBook" class="add-btn">
            ➕ Add Book
        </a>

        <a href="<%= request.getContextPath() %>/viewBooks" class="edit-btn">
            📖 View Books
        </a>

    </div>
</div>

</body>
</html>