package com.library.servlet;

import java.io.IOException;
import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.annotation.WebServlet;
import com.library.dao.*;
import com.library.model.Book;

@WebServlet("/addBook")   // ✅ URL mapping here
public class AddBookServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.getRequestDispatcher("/view/add_book.jsp").forward(request, response);
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String title = request.getParameter("title");
        String author = request.getParameter("author");
        String genre = request.getParameter("genre");
        String status = request.getParameter("status");

        Book book = new Book(title, author, genre, status);
        new BookDAOImpl().addBook(book);
        System.out.println("Book Added Successfully");

        response.sendRedirect("viewBooks");
    }
}
