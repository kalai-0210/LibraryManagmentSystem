package com.library.servlet;

import java.io.IOException;
import java.util.List;

import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import com.library.dao.BookDAOImpl;
import com.library.model.Book;

@WebServlet("/viewBooks")
public class ViewBookServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        BookDAOImpl dao = new BookDAOImpl();

        List<Book> list = dao.getAllBooks();

        System.out.println("Books size: " + list.size());

        request.setAttribute("bookList", list);
        request.getRequestDispatcher("/view/view_books.jsp")
               .forward(request, response);
    }
}