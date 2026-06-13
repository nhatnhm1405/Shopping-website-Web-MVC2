package model;

import java.io.Serializable;

public class CartItem implements Serializable {

    private Products product;
    private int quantity;

    public CartItem() {
    }

    public CartItem(Products product, int quantity) {
        this.product = product;
        this.quantity = quantity;
    }

    public Products getProduct() {
        return product;
    }

    public void setProduct(Products product) {
        this.product = product;
    }

    public int getQuantity() {
        return quantity;
    }

    public void setQuantity(int quantity) {
        this.quantity = quantity;
    }

    public double getFinalPrice() {
        double price = product.getPrice();
        double discount = product.getDiscount();
        return price - (price * discount / 100.0);
    }

    public double getSubtotal() {
        return getFinalPrice() * quantity;
    }
}