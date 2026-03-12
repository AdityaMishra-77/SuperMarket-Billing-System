package com.supermarket.controller;

import javax.servlet.*;
import javax.servlet.http.*;
import java.io.IOException;
import java.util.*;

import com.supermarket.dao.BillDAO;
import com.supermarket.model.*;

public class CheckoutServlet extends HttpServlet {

    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        try {

            HttpSession session = req.getSession();
            List<CartItem> cart = (List<CartItem>) session.getAttribute("cart");

            if (cart == null || cart.isEmpty()) {
                res.sendRedirect("cart.jsp");
                return;
            }

            User user = (User) session.getAttribute("user");

            double total = 0;
            for (CartItem item : cart) {
                total += item.getSubtotal();
            }

            BillDAO dao = new BillDAO();
            int billId = dao.saveBill(total, cart, user.getId());

           
            req.setAttribute("cartData", cart);
            req.setAttribute("billId", billId);
            req.setAttribute("total", total);
            session.setAttribute("lastInvoiceCart", cart);
            session.setAttribute("lastInvoiceTotal", total);
           
            session.removeAttribute("cart");

            RequestDispatcher rd = req.getRequestDispatcher("bill.jsp"); 
            rd.forward(req, res);

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}