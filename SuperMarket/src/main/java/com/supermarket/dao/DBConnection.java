package com.supermarket.dao;

import java.sql.*;

public class DBConnection {

    private static final String URL = "jdbc:mysql://localhost:3306/supermarket_db";
    private static final String USER = "root";
    private static final String PASS = "@Man7621";   

    public static Connection getConnection() throws Exception {

        Class.forName("com.mysql.cj.jdbc.Driver");

        Connection con = DriverManager.getConnection(URL, USER, PASS);

        System.out.println("DB CONNECTED SUCCESSFULLY");

        return con;
    }
}