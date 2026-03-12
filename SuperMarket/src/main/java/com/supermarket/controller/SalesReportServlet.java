package com.supermarket.controller;

import javax.servlet.*;
import javax.servlet.http.*;
import java.io.IOException;
import java.util.*;

import com.supermarket.dao.BillDAO;

public class SalesReportServlet extends HttpServlet {

    protected void doGet(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        try {

            BillDAO dao = new BillDAO();
            List<Map<String, Object>> report = dao.getEmployeeSalesReport();

            double totalSales = 0;
            int totalBills = 0;

            String topEmployee = "";
            String lowEmployee = "";
            double maxSale = -1;
            double minSale = Double.MAX_VALUE;

            for (Map<String, Object> row : report) {

                double sale = (double) row.get("totalSales");

                totalSales += sale;
                totalBills += (int) row.get("totalBills");

                if (sale > maxSale) {
                    maxSale = sale;
                    topEmployee = (String) row.get("username");
                }

                if (sale < minSale) {
                    minSale = sale;
                    lowEmployee = (String) row.get("username");
                }
            }

            req.setAttribute("report", report);
            req.setAttribute("totalSales", totalSales);
            req.setAttribute("totalBills", totalBills);
            req.setAttribute("topEmployee", topEmployee);
            req.setAttribute("lowEmployee", lowEmployee);

            RequestDispatcher rd = req.getRequestDispatcher("salesReport.jsp");
            rd.forward(req, res);

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}