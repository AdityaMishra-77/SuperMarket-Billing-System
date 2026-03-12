package com.supermarket.controller;

import javax.servlet.*;
import javax.servlet.http.*;
import java.io.IOException;
import java.util.*;

import com.supermarket.dao.ProductDAO;
import com.supermarket.model.*;

public class CartServlet extends HttpServlet {

    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        try {

            int id = Integer.parseInt(req.getParameter("id"));
            String action = req.getParameter("action");

            HttpSession session = req.getSession();
            List<CartItem> cart = (List<CartItem>) session.getAttribute("cart");

            if (cart == null) {
                cart = new ArrayList<>();
            }

            ProductDAO dao = new ProductDAO();
            Product product = dao.getProductById(id);

            if (product == null) {
                res.sendRedirect("ProductServlet");
                return;
            }

            CartItem existingItem = null;

            for (CartItem item : cart) {
                if (item.getProduct().getId() == id) {
                    existingItem = item;
                    break;
                }
            }

            // ADD or INCREASE
            if ("add".equals(action) || "increase".equals(action)) {

                if (existingItem != null) {
                    existingItem.setQuantity(existingItem.getQuantity() + 1);
                } else {
                    cart.add(new CartItem(product, 1));
                }
            }

            // DECREASE
            else if ("decrease".equals(action)) {

                if (existingItem != null) {
                    int newQty = existingItem.getQuantity() - 1;

                    if (newQty <= 0) {
                        cart.remove(existingItem);
                    } else {
                        existingItem.setQuantity(newQty);
                    }
                }
            }

            session.setAttribute("cart", cart);

            res.sendRedirect("cart.jsp");

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}