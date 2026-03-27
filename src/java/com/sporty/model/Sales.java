/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package com.sporty.model;

import jakarta.persistence.Basic;
import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.Id;
import jakarta.persistence.NamedQueries;
import jakarta.persistence.NamedQuery;
import jakarta.persistence.Table;
import jakarta.persistence.Temporal;
import jakarta.persistence.TemporalType;
import jakarta.validation.constraints.NotNull;
import jakarta.validation.constraints.Size;
import jakarta.xml.bind.annotation.XmlRootElement;
import java.io.Serializable;
import java.sql.Timestamp;
import java.util.Date;

/**
 *
 * @author LENOVO IDEAPAD
 */
@Entity
@Table(name = "SALES")
@XmlRootElement
@NamedQueries({
    @NamedQuery(name = "Sales.findAll", query = "SELECT s FROM Sales s"),
    @NamedQuery(name = "Sales.findBySalesid", query = "SELECT s FROM Sales s WHERE s.salesid = :salesid"),
    @NamedQuery(name = "Sales.findBySalesdate", query = "SELECT s FROM Sales s WHERE s.salesdate = :salesdate"),
    @NamedQuery(name = "Sales.findByQuantity", query = "SELECT s FROM Sales s WHERE s.quantity = :quantity"),
    @NamedQuery(name = "Sales.findByPriceatpurchase", query = "SELECT s FROM Sales s WHERE s.priceatpurchase = :priceatpurchase")})
public class Sales implements Serializable {

    private static final long serialVersionUID = 1L;
    @Id
    @Basic(optional = false)
    @NotNull
    @Size(min = 1, max = 10)
    @Column(name = "SALESID")
    private String salesid;
    @Column(name = "PRODUCTID")
    private String productId;
    @Column(name = "SALESDATE")
    @Temporal(TemporalType.TIMESTAMP)
    private Date salesdate;
    @Column(name = "QUANTITY")
    private Integer quantity;
    // @Max(value=?)  @Min(value=?)//if you know range of your decimal fields consider using these annotations to enforce field validation
    @Column(name = "PRICEATPURCHASE")
    private Double priceatpurchase;

    public Sales() {
    }

    public Sales(String salesid, String productId, Date salesdate, Integer quantity, Double priceatpurchase) {
        this.salesid = salesid;
        this.productId = productId;
        if (salesdate == null) {
            this.salesdate = new Timestamp(System.currentTimeMillis());  // Current time in milliseconds
        } else {
            this.salesdate = salesdate;
        }
        this.quantity = quantity;
        this.priceatpurchase = priceatpurchase;
    }

    
    
    public String getProductId() {
        return productId;
    }

    public void setProductId(String productId) {
        this.productId = productId;
    }
    
    public String getSalesid() {
        return salesid;
    }

    public void setSalesid(String salesid) {
        this.salesid = salesid;
    }

    public Date getSalesdate() {
        return salesdate;
    }

    public void setSalesdate(Date salesdate) {
        this.salesdate = salesdate;
    }

    public Integer getQuantity() {
        return quantity;
    }

    public void setQuantity(Integer quantity) {
        this.quantity = quantity;
    }

    public Double getPriceatpurchase() {
        return priceatpurchase;
    }

    public void setPriceatpurchase(Double priceatpurchase) {
        this.priceatpurchase = priceatpurchase;
    }

    @Override
    public int hashCode() {
        int hash = 0;
        hash += (salesid != null ? salesid.hashCode() : 0);
        return hash;
    }

    @Override
    public boolean equals(Object object) {
        // TODO: Warning - this method won't work in the case the id fields are not set
        if (!(object instanceof Sales)) {
            return false;
        }
        Sales other = (Sales) object;
        if ((this.salesid == null && other.salesid != null) || (this.salesid != null && !this.salesid.equals(other.salesid))) {
            return false;
        }
        return true;
    }

    @Override
    public String toString() {
        return "com.sporty.model.Sales[ salesid=" + salesid + " ]";
    }
    
}
