package com.supermarket.controller;

import javax.servlet.*;
import javax.servlet.http.*;
import java.io.IOException;

import com.supermarket.dao.UserDAO;
import com.supermarket.model.User;

public class LoginServlet extends HttpServlet {

    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        try {

            String username = req.getParameter("username");
            String password = req.getParameter("password");

            UserDAO dao = new UserDAO();
            User user = dao.validateUser(username, password);

            if (user != null) {

                HttpSession session = req.getSession();
                session.setAttribute("user", user);
                session.setAttribute("role", user.getRole());

                if ("ADMIN".equals(user.getRole())) {
                    res.sendRedirect("adminDashboard.jsp");
                } else {
                    res.sendRedirect("employeeDashboard.jsp");
                }

            } else {
                res.sendRedirect("error.jsp");
            }

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}