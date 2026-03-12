package com.supermarket.model;

import java.util.List;

public class Bill {

    private int id;
    private double totalAmount;
    private int generatedBy;   // user id
    private List<CartItem> items;

    public Bill(int id, double totalAmount, int generatedBy, List<CartItem> items) {
        this.id = id;
        this.totalAmount = totalAmount;
        this.generatedBy = generatedBy;
        this.items = items;
    }

    public int getId() {
        return id;
    }

    public double getTotalAmount() {
        return totalAmount;
    }

    public int getGeneratedBy() {
        return generatedBy;
    }

    public List<CartItem> getItems() {
        return items;
    }
}