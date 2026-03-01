<%@ page import="java.util.*, com.library.model.Book" %>
<link rel="stylesheet" href="style.css">
<div class="container">
    <h2>Library Books</h2>

    <a href="addBook" class="add-btn">+ Add Book</a>

    <table border="1">
        <tr>
            <th>ID</th>
            <th>Title</th>
            <th>Author</th>
            <th>Genre</th>
            <th>Status</th>
            <th>Action</th>
        </tr>

        <%
        List<Book> list = (List<Book>) request.getAttribute("bookList");
        for(Book b : list){
        %>
        <tr>
            <td><%= b.getId() %></td>
            <td><%= b.getTitle() %></td>
            <td><%= b.getAuthor() %></td>
            <td><%= b.getGenre() %></td>
            <td><%= b.getStatus() %></td>
            <td>
                <a href="updateBook?id=<%= b.getId() %>" class="edit-btn">Edit</a>
                <a href="deleteBook?id=<%= b.getId() %>" class="delete-btn">Delete</a>
            </td>
        </tr>
        <% } %>
    </table>
</div>