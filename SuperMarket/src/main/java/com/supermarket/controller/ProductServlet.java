package com.supermarket.controller;

import javax.servlet.*;
import javax.servlet.http.*;
import java.io.IOException;
import java.util.List;

import com.supermarket.dao.ProductDAO;
import com.supermarket.model.Product;

public class ProductServlet extends HttpServlet {

    protected void doGet(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        try {

            ProductDAO dao = new ProductDAO();
            List<Product> list = dao.getAllProducts();

            req.setAttribute("productList", list);

            RequestDispatcher rd = req.getRequestDispatcher("products.jsp");
            rd.forward(req, res);

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}