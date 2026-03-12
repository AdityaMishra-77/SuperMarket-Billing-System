package com.supermarket.controller;

import javax.servlet.*;
import javax.servlet.http.*;
import java.io.IOException;

import com.supermarket.dao.ProductDAO;

public class AdminProductServlet extends HttpServlet {

    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        try {

            String action = req.getParameter("action");
            ProductDAO dao = new ProductDAO();

            if ("add".equals(action)) {

                String name = req.getParameter("name");
                double price = Double.parseDouble(req.getParameter("price"));
                int quantity = Integer.parseInt(req.getParameter("quantity"));

                dao.addProduct(name, price, quantity);
            }

            else if ("delete".equals(action)) {

                int id = Integer.parseInt(req.getParameter("id"));
                dao.deleteProduct(id);
            }

            else if ("update".equals(action)) {

                int id = Integer.parseInt(req.getParameter("id"));
                String name = req.getParameter("name");
                double price = Double.parseDouble(req.getParameter("price"));
                int quantity = Integer.parseInt(req.getParameter("quantity"));

                dao.updateProduct(id, name, price, quantity);
            }

            res.sendRedirect("manageProducts.jsp");

        } catch (Exception e) {
            e.printStackTrace();
            res.sendRedirect("manageProducts.jsp?error=true");
        }
    }
}