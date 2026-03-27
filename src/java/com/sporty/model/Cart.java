/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package com.sporty.model;


import jakarta.persistence.*;
import java.sql.Timestamp;
import java.util.Date;

/**
 *
 * @author LENOVO IDEAPAD
 */
@Entity
@Table(name = "Cart")
public class Cart {

    @Id
    @Column(name = "CartId", length = 10)
    private String cartid;

    @Column(name = "User_Id", length = 10, nullable = false)
    private String userid;

    @Temporal(TemporalType.TIMESTAMP)
    @Column(name = "CreateDate", nullable = false, updatable = false)
    private Date createdate;


    public Cart() {
    }

    public Cart(String cartid, String userid) {
        this.cartid = cartid;
        this.userid = userid;
        this.createdate = new Timestamp(System.currentTimeMillis());  // Current time in milliseconds
    }


    

    public String getUserid() {
        return userid;
    }

    public void setUserid(String userid) {
        this.userid = userid;
    }

    public String getCartid() {
        return cartid;
    }

    public void setCartid(String cartid) {
        this.cartid = cartid;
    }

    public Date getCreatedate() {
        return createdate;
    }

    public void setCreatedate(Date createdate) {
        this.createdate = createdate;
    }

   
}
