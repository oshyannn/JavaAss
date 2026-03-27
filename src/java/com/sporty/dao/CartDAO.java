/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package com.sporty.dao;

import com.sporty.model.Cart;
import com.sporty.model.Cartitem;
import jakarta.persistence.EntityManager;
import jakarta.persistence.TypedQuery;
import jakarta.transaction.UserTransaction;
import java.util.List;

/**
 *
 * @author LENOVO IDEAPAD
 */
public class CartDAO {

    private EntityManager em;
    private UserTransaction utx;

    public CartDAO(EntityManager em, UserTransaction utx) {
        this.em = em;
        this.utx = utx;
    }

    public boolean addCart(String userId) {
        try {
            String id = DBConnection.generateTwoWordID("CARTID", "CART");
            if (id == null) {
                id = "CA001";
            }
            utx.begin();
            Cart cart = new Cart(id, userId);
            em.persist(cart);
            utx.commit();
            return true;
        } catch (Exception ex) {
            System.out.println(ex.getMessage());
            return false;
        }
    }

    public Cart findUserCart(String userId) {
        try {
            TypedQuery<Cart> query = em.createQuery(
                    "SELECT c FROM Cart c WHERE c.userid = :userId", Cart.class);
            query.setParameter("userId", userId);
            return query.getSingleResult();
        } catch (Exception ex) {
            System.out.println(ex.getMessage());
            return null;
        }
    }

    public boolean addCartItem(String cartId, String productId, int qty) {
        try {
            String cartItemid = checkItemExistInCart(cartId, productId);
            if (cartItemid != null) {
                utx.begin();
                Cartitem item = em.find(Cartitem.class, cartItemid);
                item.setQuantity(item.getQuantity() + qty);
                utx.commit();
                return true;
            } else {
                String id = DBConnection.generateTwoWordID("CARTITEMID", "CARTITEM");
                if (id == null) {
                    id = "CI001";
                }
                utx.begin();
                Cartitem cartitem = new Cartitem(id, cartId, productId, qty);
                em.persist(cartitem);
                utx.commit();
                return true;
            }
        } catch (Exception ex) {
            System.out.println(ex.getMessage());
            return false;
        }
    }

    public String checkItemExistInCart(String cartId, String productId) {
        try {

            TypedQuery<Cartitem> query = em.createQuery(
                    "SELECT c FROM Cartitem c WHERE c.cartid = :cartid AND c.productid = :productid", Cartitem.class);
            query.setParameter("cartid", cartId);
            query.setParameter("productid", productId);
            Cartitem cartItem = query.getSingleResult();
            return cartItem.getCartitemid();
        } catch (Exception ex) {
            System.out.println(ex.getMessage());
            return null;
        }
    }

    public List<Cartitem> findAllCartItem(String userId) {
        try {
            Cart cart = findUserCart(userId);
            TypedQuery<Cartitem> query = em.createQuery(
                    "SELECT c FROM Cartitem c WHERE c.cartid = :cartid", Cartitem.class);
            query.setParameter("cartid", cart.getCartid());
            return query.getResultList();
        } catch (Exception ex) {
            System.out.println(ex.getMessage());
            return null;
        }

    }

    public boolean updateCartItemQty(String cartItemId, int qty) {
        try {

            Cartitem cartItem = em.find(Cartitem.class, cartItemId);
            cartItem.setQuantity(qty);
            utx.begin();
            em.merge(cartItem);
            utx.commit();
            return true;
        } catch (Exception ex) {
            System.out.println(ex.getMessage());
            return false;
        }
    }

    public boolean RemoveCartItem(String cartItemId) {
        try {

            Cartitem cartItem = em.find(Cartitem.class, cartItemId);
            utx.begin();
            if (cartItem != null) {
                em.remove(em.contains(cartItem) ? cartItem : em.merge(cartItem));
            }
            utx.commit();
            return true;
        } catch (Exception ex) {
            System.out.println(ex.getMessage());
            return false;
        }
    }

}
