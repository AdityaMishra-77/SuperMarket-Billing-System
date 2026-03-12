package com.supermarket.dao;

import java.sql.*;
import java.util.*;

import com.supermarket.model.Product;

public class ProductDAO {

   

    public List<Product> getAllProducts() throws Exception {

        List<Product> list = new ArrayList<>();

        Connection con = DBConnection.getConnection();
        PreparedStatement ps = con.prepareStatement("SELECT * FROM products");
        ResultSet rs = ps.executeQuery();

        while (rs.next()) {

            Product p = new Product(
                    rs.getInt("id"),
                    rs.getString("name"),
                    rs.getDouble("price"),
                    rs.getInt("quantity")
            );

            list.add(p);
        }

        con.close();
        return list;
    }

    

    public Product getProductById(int id) throws Exception {

        Connection con = DBConnection.getConnection();

        PreparedStatement ps =
                con.prepareStatement("SELECT * FROM products WHERE id=?");

        ps.setInt(1, id);

        ResultSet rs = ps.executeQuery();

        Product product = null;

        if (rs.next()) {

            product = new Product(
                    rs.getInt("id"),
                    rs.getString("name"),
                    rs.getDouble("price"),
                    rs.getInt("quantity")
            );
        }

        con.close();
        return product;
    }

   

    public void addProduct(String name, double price, int quantity) throws Exception {

        Connection con = DBConnection.getConnection();

        PreparedStatement ps =
                con.prepareStatement(
                        "INSERT INTO products(name,price,quantity) VALUES(?,?,?)");

        ps.setString(1, name);
        ps.setDouble(2, price);
        ps.setInt(3, quantity);

        ps.executeUpdate();
        con.close();
    }

    public void deleteProduct(int id) throws Exception {

        Connection con = DBConnection.getConnection();
        con.setAutoCommit(false);

        try {

           
            PreparedStatement ps1 =
                    con.prepareStatement(
                            "DELETE FROM bill_items WHERE product_id=?");

            ps1.setInt(1, id);
            ps1.executeUpdate();

            
            PreparedStatement ps2 =
                    con.prepareStatement(
                            "DELETE FROM products WHERE id=?");

            ps2.setInt(1, id);
            ps2.executeUpdate();

            con.commit();
            con.close();

        } catch (Exception e) {
            con.rollback();
            con.close();
            throw e;
        }
    }

  

    public void updateProduct(int id, String name, double price, int quantity) throws Exception {

        Connection con = DBConnection.getConnection();

        PreparedStatement ps =
                con.prepareStatement(
                        "UPDATE products SET name=?, price=?, quantity=? WHERE id=?");

        ps.setString(1, name);
        ps.setDouble(2, price);
        ps.setInt(3, quantity);
        ps.setInt(4, id);

        ps.executeUpdate();
        con.close();
    }

   

    public void updateStock(int id, int quantitySold) throws Exception {

        Connection con = DBConnection.getConnection();

        PreparedStatement ps =
                con.prepareStatement(
                        "UPDATE products SET quantity = quantity - ? WHERE id=?");

        ps.setInt(1, quantitySold);
        ps.setInt(2, id);

        ps.executeUpdate();
        con.close();
    }

    

    public boolean productExists(int id) throws Exception {

        Connection con = DBConnection.getConnection();

        PreparedStatement ps =
                con.prepareStatement(
                        "SELECT id FROM products WHERE id=?");

        ps.setInt(1, id);

        ResultSet rs = ps.executeQuery();

        boolean exists = rs.next();

        con.close();
        return exists;
    }
}