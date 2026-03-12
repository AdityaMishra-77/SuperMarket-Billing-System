package com.supermarket.dao;

import java.sql.*;
import java.util.*;
import com.supermarket.model.CartItem;

public class BillDAO {

    

    public int saveBill(double totalAmount, List<CartItem> cart, int userId) throws Exception {

        Connection con = DBConnection.getConnection();
        con.setAutoCommit(false);

        int billId = 0;

        try {

           
            String billSql = "INSERT INTO bills (total_amount, generated_by) VALUES (?, ?)";
            PreparedStatement billPs = con.prepareStatement(billSql, Statement.RETURN_GENERATED_KEYS);

            billPs.setDouble(1, totalAmount);
            billPs.setInt(2, userId);
            billPs.executeUpdate();

            ResultSet rs = billPs.getGeneratedKeys();
            if (rs.next()) {
                billId = rs.getInt(1);
            }

            String itemSql = "INSERT INTO bill_items (bill_id, product_id, quantity, subtotal) VALUES (?, ?, ?, ?)";
            PreparedStatement itemPs = con.prepareStatement(itemSql);

            for (CartItem item : cart) {
                itemPs.setInt(1, billId);
                itemPs.setInt(2, item.getProduct().getId());
                itemPs.setInt(3, item.getQuantity());
                itemPs.setDouble(4, item.getSubtotal());
                itemPs.addBatch();
            }

            itemPs.executeBatch();

            con.commit();
            con.close();

        } catch (Exception e) {
            con.rollback();
            con.close();
            throw e;
        }

        return billId;
    }

   

    public List<Map<String, Object>> getEmployeeSalesReport() throws Exception {

        List<Map<String, Object>> list = new ArrayList<>();
        Connection con = DBConnection.getConnection();

        
        String sql =
            "SELECT u.username, " +
            "COUNT(b.id) AS total_bills, " +
            "COALESCE(SUM(b.total_amount),0) AS total_sales " +
            "FROM users u " +
            "LEFT JOIN bills b ON u.id = b.generated_by " +
            "WHERE u.role = 'EMPLOYEE' " +
            "GROUP BY u.id, u.username";

        PreparedStatement ps = con.prepareStatement(sql);
        ResultSet rs = ps.executeQuery();

        while (rs.next()) {

            Map<String, Object> row = new HashMap<>();
            row.put("username", rs.getString("username"));
            row.put("totalBills", rs.getInt("total_bills"));
            row.put("totalSales", rs.getDouble("total_sales"));

            list.add(row);
        }

        con.close();
        return list;
    }
}