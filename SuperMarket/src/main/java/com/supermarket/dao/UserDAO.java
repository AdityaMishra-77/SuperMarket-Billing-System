package com.supermarket.dao;

import java.sql.*;
import java.util.*;

import com.supermarket.model.User;

public class UserDAO {

    
    public User validateUser(String username, String password) throws Exception {

        Connection con = DBConnection.getConnection();

        PreparedStatement ps =
                con.prepareStatement(
                        "SELECT * FROM users WHERE username=? AND password=?");

        ps.setString(1, username);
        ps.setString(2, password);

        ResultSet rs = ps.executeQuery();

        if (rs.next()) {

            return new User(
                    rs.getInt("id"),
                    rs.getString("username"),
                    rs.getString("password"),
                    rs.getString("role")
            );
        }

        con.close();
        return null;
    }

    
    public void addEmployee(String username, String password) throws Exception {

        Connection con = DBConnection.getConnection();

        PreparedStatement ps =
                con.prepareStatement(
                        "INSERT INTO users(username,password,role) VALUES(?,?,?)");

        ps.setString(1, username);
        ps.setString(2, password);
        ps.setString(3, "EMPLOYEE");

        ps.executeUpdate();
        con.close();
    }

    
    public void deleteEmployee(int id) throws Exception {

        Connection con = DBConnection.getConnection();

        PreparedStatement ps =
                con.prepareStatement(
                        "DELETE FROM users WHERE id=? AND role='EMPLOYEE'");

        ps.setInt(1, id);
        ps.executeUpdate();
        con.close();
    }

    
    public List<User> getAllEmployees() throws Exception {

        List<User> list = new ArrayList<>();

        Connection con = DBConnection.getConnection();

        PreparedStatement ps =
                con.prepareStatement(
                        "SELECT * FROM users WHERE role='EMPLOYEE'");

        ResultSet rs = ps.executeQuery();

        while (rs.next()) {
            User user = new User(
                    rs.getInt("id"),
                    rs.getString("username"),
                    rs.getString("password"),
                    rs.getString("role")
            );
            list.add(user);
        }

        con.close();
        return list;
    }
}