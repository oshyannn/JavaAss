/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package com.sporty.model;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.Id;
import jakarta.persistence.Table;
import jakarta.persistence.Transient;

/**
 *
 * @author chiay
 */
@Entity
@Table(name = "ORDERDETAIL")
public class OrderDetail {

    @Id
    @Column(name = "OrderDetailId", length = 10)
    private String OrderDetailId;

    @Column(name = "OrderId", length = 10, nullable = false)
    private String OrderId;

    @Column(name = "ProductId", length = 10, nullable = false)
    private String ProductId;

    @Column(name = "Quantity")
    private int Quantity;

    @Column(name = "DeliveryId", length = 10)
    private String DeliveryId;

    @Column(name = "TotalPrice")
    private double TotalPrice;
    @Column(name = "COMMENTID", length = 10)
    private String commentId;
    @Transient
    private Product product;
    @Transient
    private Delivery delivery;

    public String getOrderDetailId() {
        return OrderDetailId;
    }

    public OrderDetail() {
    }

    public OrderDetail(String OrderDetailId, String OrderId, String ProductId, int Quantity, double TotalPrice, String DeliveryId,String commentId) {
        this.OrderDetailId = OrderDetailId;
        this.OrderId = OrderId;
        this.ProductId = ProductId;
        this.Quantity = Quantity;
        this.TotalPrice = TotalPrice;
        this.DeliveryId = DeliveryId;
        this.commentId = commentId;
    }

    public void setOrderDetailId(String OrderDetailId) {
        this.OrderDetailId = OrderDetailId;
    }

    public String getOrderId() {
        return OrderId;
    }

    public void setOrderId(String OrderId) {
        this.OrderId = OrderId;
    }

    public String getProductId() {
        return ProductId;
    }

    public void setProductId(String ProductId) {
        this.ProductId = ProductId;
    }

    public int getQuantity() {
        return Quantity;
    }

    public void setQuantity(int Quantity) {
        this.Quantity = Quantity;
    }

    public String getDeliveryId() {
        return DeliveryId;
    }

    public void setDeliveryId(String DeliveryId) {
        this.DeliveryId = DeliveryId;
    }

    public double getTotalPrice() {
        return TotalPrice;
    }

    public void setTotalPrice(double TotalPrice) {
        this.TotalPrice = TotalPrice;
    }

    public Product getProduct() {
        return product;
    }

    public void setProduct(Product product) {
        this.product = product;
    }

    public Delivery getDelivery() {
        return delivery;
    }

    public void setDelivery(Delivery delivery) {
        this.delivery = delivery;
    }

}
