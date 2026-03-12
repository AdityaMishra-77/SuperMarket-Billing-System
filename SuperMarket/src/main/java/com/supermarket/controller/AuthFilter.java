package com.supermarket.controller;

import javax.servlet.*;
import javax.servlet.http.*;
import java.io.IOException;

public class AuthFilter implements Filter {

    public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain)
            throws IOException, ServletException {

        HttpServletRequest req = (HttpServletRequest) request;
        HttpServletResponse res = (HttpServletResponse) response;

        HttpSession session = req.getSession(false);
        String uri = req.getRequestURI();
        String contextPath = req.getContextPath();

        // ✅ Allow public pages + ROOT URL
        if (uri.equals(contextPath + "/") ||      // allow http://localhost:8082/SuperMarket/
            uri.endsWith("home.jsp") ||
            uri.endsWith("login.jsp") ||
            uri.contains("LoginServlet") ||
            uri.contains("css") ||
            uri.contains("DownloadInvoiceServlet")) {

            chain.doFilter(request, response);
            return;
        }

        // ✅ If logged in
        if (session != null && session.getAttribute("user") != null) {
            chain.doFilter(request, response);
        } else {
            res.sendRedirect(contextPath + "/login.jsp");
        }
    }
}