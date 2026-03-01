package com.library.servlet;

import java.io.IOException;
import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.annotation.WebServlet;
import com.library.dao.*;
import com.library.model.Book;

@WebServlet("/updateBook")
public class UpdateBookServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        int id = Integer.parseInt(request.getParameter("id"));
        request.setAttribute("book", new BookDAOImpl().getBookById(id));
        request.getRequestDispatcher("/view/update_book.jsp").forward(request, response);
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        Book book = new Book(
                Integer.parseInt(request.getParameter("id")),
                request.getParameter("title"),
                request.getParameter("author"),
                request.getParameter("genre"),
                request.getParameter("status")
        );

        new BookDAOImpl().updateBook(book);
        response.sendRedirect("viewBooks");
    }
}