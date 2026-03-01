<%@ page import="com.library.model.Book" %>
<link rel="stylesheet" href="style.css">

<%
Book b = (Book)request.getAttribute("book");
%>

<div class="form-container">
    <h2>Update Book</h2>

    <form action="updateBook" method="post">

        <input type="hidden" name="id" value="<%=b.getId()%>">

        <label>Title</label>
        <input type="text" name="title" value="<%=b.getTitle()%>">

        <label>Author</label>
        <input type="text" name="author" value="<%=b.getAuthor()%>">

        <label>Genre</label>
        <input type="text" name="genre" value="<%=b.getGenre()%>">

        <label>Status</label>
        <select name="status">
            <option <%=b.getStatus().equals("Available")?"selected":""%>>Available</option>
            <option <%=b.getStatus().equals("Borrowed")?"selected":""%>>Borrowed</option>
        </select>

        <input type="submit" value="Update Book">
    </form>
</div>