package com.sporty.model;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.Id;
import jakarta.persistence.Table;
import jakarta.persistence.Transient;
import java.io.InputStream;

/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
/**
 *
 * @author LENOVO IDEAPAD
 */
@Entity
@Table(name = "PRODUCTS")
public class Product {

    @Id
    @Column(name = "PRODUCTID")
    private String productId;
    @Column(name = "PRODUCTNAME")
    private String productName;
    @Column(name = "DESCIPTION")
    private String desciption;
    @Column(name = "CATEGORY")
    private String category;
    @Column(name = "WEIGHT")
    private double weight;
    @Column(name = "HEIGHT")
    private double height;
    @Column(name = "UNITPRICE")
    private double unitPrice;
    @Column(name = "STOCKQUANTITY")
    private int stockQuantity;
    @Transient // Not persisted in DB directly via JPA, since it's a stream (you use JDBC for this probably)
    private InputStream productImage;
    @Column(name = "STATUS")
    private String status;

    public Product() {

    }

    public Product(String productId, String productName, String desciption, String category, double weight, double height, double unitPrice, int stockQuantity, InputStream productImage, String status) {
        this.productId = productId;
        this.productName = productName;
        this.desciption = desciption;
        this.category = category;
        this.weight = weight;
        this.height = height;
        this.unitPrice = unitPrice;
        this.stockQuantity = stockQuantity;
        this.productImage = productImage;
        if (status == null) {
            status = "Available";
        }
        this.status = status;
    }

    public String getStatus() {
        return status;
    }

    public void setStatus(String status) {
        this.status = status;
    }

    public InputStream getProductImage() {
        return productImage;
    }

    public void setProductImage(InputStream productImage) {
        this.productImage = productImage;
    }

    public String getProductId() {
        return productId;
    }

    public void setProductId(String productId) {
        this.productId = productId;
    }

    public String getProductName() {
        return productName;
    }

    public void setProductName(String productName) {
        this.productName = productName;
    }

    public String getDesciption() {
        return desciption;
    }

    public void setDesciption(String desciption) {
        this.desciption = desciption;
    }

    public String getCategory() {
        return category;
    }

    public void setCategory(String category) {
        this.category = category;
    }

    public double getWeight() {
        return weight;
    }

    public void setWeight(double weight) {
        this.weight = weight;
    }

    public double getHeight() {
        return height;
    }

    public void setHeight(double height) {
        this.height = height;
    }

    public double getUnitPrice() {
        return unitPrice;
    }

    public void setUnitPrice(double unitPrice) {
        this.unitPrice = unitPrice;
    }

    public int getStockQuantity() {
        return stockQuantity;
    }

    public void setStockQuantity(int stockQuantity) {
        this.stockQuantity = stockQuantity;
    }

}
