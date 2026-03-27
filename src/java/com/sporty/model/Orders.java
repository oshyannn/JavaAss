/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package com.sporty.model;

/**
 *
 * @author chiay
 */
import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.Id;
import jakarta.persistence.Table;
import jakarta.persistence.Transient;
import java.sql.Timestamp;
import java.time.LocalDateTime;

@Entity
@Table(name = "orders")
public class Orders {

    @Id
    @Column(name = "OrderId", length = 10)
    private String OrderId;

    @Column(name = "user_Id", length = 10, nullable = false)
    private String user_Id;

    @Column(name = "OrderDate")
    private LocalDateTime OrderDate;

    @Column(name = "PaymentId", length = 10, nullable = false)
    private String PaymentId;

    @Column(name = "ShippingFee")
    private Double ShippingFee;

    @Column(name = "Discount")
    private Double Discount;

    @Column(name = "TotalAmount")
    private Double TotalAmount;

    @Transient
    private Payment payment;

    public Orders(String OrderId, String user_Id, LocalDateTime OrderDate, String PaymentId, Double ShippingFee, Double Discount, Double TotalAmount) {
        this.OrderId = OrderId;
        this.user_Id = user_Id;
        if (OrderDate == null) {
            this.OrderDate = LocalDateTime.now();
        } else {
            this.OrderDate = OrderDate;
        }
        this.PaymentId = PaymentId;
        this.ShippingFee = ShippingFee;
        this.Discount = Discount;
        this.TotalAmount = TotalAmount;
    }

    public Orders() {
    }
    public String getOrderId() {
        return OrderId;
    }

    public void setOrderId(String OrderId) {
        this.OrderId = OrderId;
    }

    public String getUser_Id() {
        return user_Id;
    }

    public void setUser_Id(String user_Id) {
        this.user_Id = user_Id;
    }

    public LocalDateTime getOrderDate() {
        return OrderDate;
    }

    public void setOrderDate(LocalDateTime OrderDate) {
        this.OrderDate = OrderDate;
    }

    public String getPaymentId() {
        return PaymentId;
    }

    public void setPaymentId(String PaymentId) {
        this.PaymentId = PaymentId;
    }

    public Double getShippingFee() {
        return ShippingFee;
    }

    public void setShippingFee(Double ShippingFee) {
        this.ShippingFee = ShippingFee;
    }

    public Double getDiscount() {
        return Discount;
    }

    public void setDiscount(Double Discount) {
        this.Discount = Discount;
    }

    public Double getTotalAmount() {
        return TotalAmount;
    }

    public void setTotalAmount(Double TotalAmount) {
        this.TotalAmount = TotalAmount;
    }

    public Payment getPayment() {
        return payment;
    }

    public void setPayment(Payment payment) {
        this.payment = payment;
    }

}
