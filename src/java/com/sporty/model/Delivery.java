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
import jakarta.persistence.Temporal;
import jakarta.persistence.TemporalType;
import jakarta.persistence.Transient;
import java.util.Date;

@Entity
@Table(name = "Delivery")
public class Delivery {

    @Id
    @Column(name = "deliveryId", length = 10)
    private String DeliveryId;

    @Column(name = "trackingNumber", length = 100)
    private String TrackingNumber;

    @Column(name = "deliveryStatus", length = 50)
    private String DeliveryStatus;

    @Column(name = "recipientName", length = 100)
    private String RecipientName;

    @Column(name = "address_id", length = 10, nullable = false)
    private String Address_Id;

    @Column(name = "estimatedArrival")
    @Temporal(TemporalType.DATE)
    private Date EstimatedArrival;
    @Transient
    private Address address;

    public Delivery() {
    }
    public Delivery(String DeliveryId, String TrackingNumber, String DeliveryStatus, String RecipientName, String Address_Id, Date EstimatedArrival) {
        this.DeliveryId = DeliveryId;
        this.TrackingNumber = TrackingNumber;
        this.DeliveryStatus = DeliveryStatus;
        this.RecipientName = RecipientName;
        this.Address_Id = Address_Id;
        this.EstimatedArrival = EstimatedArrival;
    }

    public String getDeliveryId() {
        return DeliveryId;
    }

    public void setDeliveryId(String DeliveryId) {
        this.DeliveryId = DeliveryId;
    }

    public String getTrackingNumber() {
        return TrackingNumber;
    }

    public void setTrackingNumber(String TrackingNumber) {
        this.TrackingNumber = TrackingNumber;
    }

    public String getDeliveryStatus() {
        return DeliveryStatus;
    }

    public void setDeliveryStatus(String DeliveryStatus) {
        this.DeliveryStatus = DeliveryStatus;
    }

    public String getRecipientName() {
        return RecipientName;
    }

    public void setRecipientName(String RecipientName) {
        this.RecipientName = RecipientName;
    }

    public String getAddress_Id() {
        return Address_Id;
    }

    public void setAddress_Id(String Address_Id) {
        this.Address_Id = Address_Id;
    }

    public Date getEstimatedArrival() {
        return EstimatedArrival;
    }

    public void setEstimatedArrival(Date EstimatedArrival) {
        this.EstimatedArrival = EstimatedArrival;
    }

    public Address getAddress() {
        return address;
    }

    public void setAddress(Address address) {
        this.address = address;
    }

}
