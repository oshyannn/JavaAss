
package com.sporty.model;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.Id;
import jakarta.persistence.Table;

@Entity
@Table(name = "Payment")
public class Payment {

    @Id
    @Column(name = "paymentId", length = 10)
    private String paymentId;

    @Column(name = "paymentStatus", length = 50)
    private String paymentstatus;

    @Column(name = "amount")
    private double amount;

    @Column(name = "paymentMethod", length = 50)
    private String paymentmethod;

    public Payment() {
    }

    public Payment(String paymentId, String paymentstatus, double amount, String paymentmethod) {
        this.paymentId = paymentId;
        this.paymentstatus = paymentstatus;
        this.amount = amount;
        this.paymentmethod = paymentmethod;
    }

    public String getPaymentId() {
        return paymentId;
    }

    public void setPaymentId(String paymentId) {
        this.paymentId = paymentId;
    }

    public String getPaymentstatus() {
        return paymentstatus;
    }

    public void setPaymentstatus(String paymentstatus) {
        this.paymentstatus = paymentstatus;
    }

    public double getAmount() {
        return amount;
    }

    public void setAmount(double amount) {
        this.amount = amount;
    }

    public String getPaymentmethod() {
        return paymentmethod;
    }

    public void setPaymentmethod(String paymentmethod) {
        this.paymentmethod = paymentmethod;
    }

    
}
