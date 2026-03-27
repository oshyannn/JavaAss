/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package com.sporty.dao;

import com.sporty.model.*;
import jakarta.persistence.EntityManager;
import jakarta.transaction.UserTransaction;

/**
 *
 * @author LENOVO IDEAPAD
 */
public class AddressDAO {
    
    private EntityManager em;
    private UserTransaction utx;
    public AddressDAO(EntityManager em, UserTransaction utx) {
        this.em = em;
        this.utx = utx;
    }
    public String addAddress(Address address) {
        try {
            String id =DBConnection.generateID("ADDRESS_ID", "ADDRESS");
            if(id==null){
                id = "A001";
            }
            address.setAddressId(id);
            utx.begin();
            em.persist(address);
            utx.commit();
            return id;
        } catch (Exception ex) {
            System.out.println(ex.getMessage());
            return null;
        }
    }
    public boolean UpdateAddress(String id,String street,String city,String state,String postalCode,String country) {
        try {
            utx.begin();
            em.joinTransaction();
            Address address = em.find(Address.class,id);
            if (address == null) {
               utx.rollback();
               return false;
            }
            address.setStreet(street);
            address.setCity(city);
            address.setState(state);
            address.setPostalCode(postalCode);
            address.setCountry(country);
            utx.commit();
            return true;
        } catch (Exception ex) {
            System.out.println(ex.getMessage());
            return false;
        }
    }
        public boolean UpdatePhoneNumber(String id,String number) {
        try {
            utx.begin();
            Address address = em.find(Address.class,id);
            if (address == null) {
               utx.rollback();
               return false;
            }
            address.setPhoneNumber(number);
            utx.commit();
            return true;
        } catch (Exception ex) {
            System.out.println(ex.getMessage());
            return false;
        }
    }
}
