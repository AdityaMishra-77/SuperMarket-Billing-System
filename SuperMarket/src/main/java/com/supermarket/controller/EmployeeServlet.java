package com.supermarket.controller;

import javax.servlet.*;
import javax.servlet.http.*;
import java.io.IOException;

import com.supermarket.dao.UserDAO;

public class EmployeeServlet extends HttpServlet {

    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        try {

            String action = req.getParameter("action");
            UserDAO dao = new UserDAO();

            if ("add".equals(action)) {

                String username = req.getParameter("username");
                String password = req.getParameter("password");

                dao.addEmployee(username, password);

            } else if ("delete".equals(action)) {

                int id = Integer.parseInt(req.getParameter("id"));
                dao.deleteEmployee(id);
            }

            res.sendRedirect("manageEmployees.jsp");

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}