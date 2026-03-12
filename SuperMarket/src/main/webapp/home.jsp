<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.util.*" %><!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Supermarket Billing System</title>
<link rel="stylesheet" href="css/style.css">
</head>

<body>

<!-- ================= NAVBAR ================= -->
<div style="background:#0D1B2A; padding:20px 60px; display:flex; justify-content:space-between; align-items:center;">

    <h2 style="margin:0; color:#E0E1DD;">Supermarket System</h2>

    <a href="login.jsp" class="small-btn">
        Login
    </a>

</div>


<!-- ================= HERO SECTION ================= -->
<section style="text-align:center; padding:120px 20px;">

    <h1 style="font-size:52px; margin-bottom:20px;">
        Modern Retail Billing Platform
    </h1>

    <p style="font-size:20px; max-width:800px; margin:auto; opacity:0.85;">
        Powerful, secure and performance-driven billing system
        with real-time analytics, role-based access and
        professional invoice generation.
    </p>

    <div style="margin-top:50px;">
        <a href="login.jsp" class="small-btn" style="padding:15px 40px; font-size:18px;">
            Get Started
        </a>
    </div>

</section>


<!-- ================= FEATURES SECTION ================= -->
<section style="background:#E0E1DD; color:#0D1B2A; padding:100px 60px;">

    <h2 style="text-align:center; font-size:40px; margin-bottom:80px;">
        Why Choose Our System?
    </h2>

    <div style="
        display:grid;
        grid-template-columns:repeat(auto-fit,minmax(280px,1fr));
        gap:50px;
        max-width:1200px;
        margin:auto;
    ">

        <div style="background:white; padding:40px; border-radius:16px; box-shadow:0 15px 35px rgba(0,0,0,0.1);">
            <h3>🔐 Enterprise Security</h3>
            <p>Encrypted authentication with role-based system for Admin and Employees.</p>
        </div>

        <div style="background:white; padding:40px; border-radius:16px; box-shadow:0 15px 35px rgba(0,0,0,0.1);">
            <h3>📊 Smart Analytics</h3>
            <p>Track sales performance, employee revenue and detailed transaction insights.</p>
        </div>

        <div style="background:white; padding:40px; border-radius:16px; box-shadow:0 15px 35px rgba(0,0,0,0.1);">
            <h3>📄 Instant PDF Invoices</h3>
            <p>Generate GST-ready professional invoices downloadable in one click.</p>
        </div>

        <div style="background:white; padding:40px; border-radius:16px; box-shadow:0 15px 35px rgba(0,0,0,0.1);">
            <h3>⚡ High Performance</h3>
            <p>Optimized backend using Servlets, JDBC and MySQL for fast operations.</p>
        </div>

    </div>

</section>


<!-- ================= CTA SECTION ================= -->
<section style="text-align:center; padding:100px 20px;">

    <h2 style="font-size:38px; margin-bottom:20px;">
        Ready to Manage Your Retail Smarter?
    </h2>

    <p style="opacity:0.8; margin-bottom:40px;">
        Secure, scalable and performance-driven retail solution.
    </p>

    <a href="login.jsp" class="small-btn" style="padding:15px 40px; font-size:18px;">
        Start Now
    </a>

</section>


<!-- ================= FOOTER ================= -->
<footer style="background:#0D1B2A; color:#E0E1DD; text-align:center; padding:30px; font-size:14px;">
                        © 2026 Supermarket Billing System 
</footer>

</body>
</html>