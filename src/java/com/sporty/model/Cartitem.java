package com.sporty.model;

import jakarta.persistence.*;
import java.sql.Timestamp;
import java.util.Date;

@Entity
@Table(name = "CartItem")
public class Cartitem {

    @Id
    @Column(name = "CartItemId", length = 10)
    private String cartitemid;

    @Column(name = "CartId", length = 10, nullable = false)
    private String cartid;

    @Column(name = "ProductId", length = 10, nullable = false)
    private String productid;

    @Column(name = "Quantity")
    private Integer quantity;

    @Column(name = "AddDate")
    @Temporal(TemporalType.TIMESTAMP)
    private Date adddate;

    public Cartitem() {
    }

    public Cartitem(String cartitemid, String cartid, String productid, Integer quantity) {
        this.cartitemid = cartitemid;
        this.cartid = cartid;
        this.productid = productid;
        this.quantity = quantity;
        this.adddate = new Timestamp(System.currentTimeMillis());  // Current time in milliseconds
        
    }

    public String getCartitemid() {
        return cartitemid;
    }

    public void setCartitemid(String cartitemid) {
        this.cartitemid = cartitemid;
    }

    public Integer getQuantity() {
        return quantity;
    }

    public void setQuantity(Integer quantity) {
        this.quantity = quantity;
    }

    public Date getAdddate() {
        return adddate;
    }

    public void setAdddate(Date adddate) {
        this.adddate = adddate;
    }

    public String getCartid() {
        return cartid;
    }

    public void setCartid(String cartid) {
        this.cartid = cartid;
    }

    public String getProductid() {
        return productid;
    }

    public void setProductid(String productid) {
        this.productid = productid;
    }
}
