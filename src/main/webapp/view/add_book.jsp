<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Add Book</title>

<!-- ✅ Link common CSS -->
<link rel="stylesheet" href="style.css">

</head>
<body>

<div class="form-container">
    <h2>Add New Book</h2>

    <form action="<%= request.getContextPath() %>/addBook" method="post">

        <label>Title</label>
        <input type="text" name="title" required>

        <label>Author</label>
        <input type="text" name="author" required>

        <label>Genre</label>
        <input type="text" name="genre" required>

        <label>Status</label>
        <select name="status">
            <option>Available</option>
            <option>Borrowed</option>
        </select>

        <input type="submit" value="Add Book">
    </form>
</div>

</body>
</html>