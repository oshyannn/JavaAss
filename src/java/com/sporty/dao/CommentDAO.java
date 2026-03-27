/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package com.sporty.dao;

import com.sporty.model.*;
import jakarta.persistence.EntityManager;
import jakarta.persistence.Query;
import jakarta.transaction.UserTransaction;
import java.sql.Timestamp;
import java.util.List;

/**
 *
 * @author LENOVO IDEAPAD
 */
public class CommentDAO {

    private EntityManager em;
    private UserTransaction utx;

    public CommentDAO(EntityManager em, UserTransaction utx) {
        this.em = em;
        this.utx = utx;
    }

    public Comment getCommentByCommentId(String commentId) {
        try {
            return em.find(Comment.class, commentId);
        } catch (Exception e) {
            e.printStackTrace();
            return null;
        }
    }

    public String addComment(String userId, String productId, int rating, String commentText) {
        try {
            String id = DBConnection.generateID("COMMENTID", "COMMENT");
            if (id == null) {
                id = "C001";
            }
            utx.begin();
            Comment comment = new Comment(id, userId, productId, rating, commentText, null, null, null);
            em.persist(comment);
            utx.commit();
            return id;
        } catch (Exception ex) {
            System.out.println(ex.getMessage());
        }
        return null;
    }

    public boolean addCommentReply(String commentId, String replyMsg) {
        try {
            utx.begin();
            String jpql = "UPDATE Comment c SET c.staffReply = :staffReply, c.replyDate = :replyDate WHERE c.commentId = :commentId";
            Query query = em.createQuery(jpql);
            query.setParameter("staffReply", replyMsg);
            query.setParameter("commentId", commentId);
            query.setParameter("replyDate", new Timestamp(System.currentTimeMillis()));

            int rowsUpdated = query.executeUpdate();
            utx.commit();
            if (rowsUpdated == 0) {
                System.out.println("No rows updated, comment not found.");
                return false;
            } else {
                return true;
            }
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

    public List<Comment> getProductComment(String productId) {
        try {
            String jpql = "SELECT c FROM Comment c WHERE c.productId = :productId ORDER BY c.rating DESC";
            Query query = em.createQuery(jpql);
            query.setParameter("productId", productId);
            return query.getResultList();
        } catch (Exception e) {
            e.printStackTrace();
            return null;
        }
    }

    public int getTotalProductComment(String productId) {
        try {
            String jpql = "SELECT COUNT(c) FROM Comment c WHERE c.productId = :productId";
            Query query = em.createQuery(jpql);
            query.setParameter("productId", productId);
            Long count = (Long) query.getSingleResult(); // JPA returns Long
            return count.intValue(); // Convert to int
        } catch (Exception e) {
            e.printStackTrace();
            return 0;
        }
    }

    public List<Comment> getProductCommentWithFilter(String productId, int rating) {
        try {
            String jpql = "SELECT c FROM Comment c WHERE c.productId = :productId AND c.rating = :rating ORDER BY c.rating DESC";
            Query query = em.createQuery(jpql);
            query.setParameter("productId", productId);
            query.setParameter("rating", rating);
            return query.getResultList();
        } catch (Exception e) {
            e.printStackTrace();
            return null;
        }
    }

    public int getTotalProductCommentWithFilter(String productId, int rating) {
        try {
            String jpql = "SELECT COUNT(c) FROM Comment c WHERE c.productId = :productId AND c.rating = :rating";
            Query query = em.createQuery(jpql);
            query.setParameter("productId", productId);
            query.setParameter("rating", rating);

            Long count = (Long) query.getSingleResult(); // JPA returns Long
            return count.intValue(); // Convert to int
        } catch (Exception e) {
            e.printStackTrace();
            return 0;
        }
    }

    public boolean deleteComment(String commentId) {
        try {
            utx.begin();
            Comment comment = em.find(Comment.class, commentId);
            if (comment != null) {

                em.remove(comment);
                utx.commit();
                return true;
            } else {
                System.out.println("Comment not found!");
                return false;
            }
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }
}
