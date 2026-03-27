/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package com.sporty.model;
import jakarta.persistence.*;
import java.sql.Timestamp;

@Entity
@Table(name = "Comment")
public class Comment {

    @Id
    @Column(name = "commentId", length = 10)
    private String commentId;

    @Column(name = "user_Id", nullable = false, length = 10)
    private String userId;

    @Column(name = "productId", nullable = false, length = 10)
    private String productId;

    @Column(name = "rating")
    private int rating;

    @Column(name = "commentText", length = 10000)
    private String commentText;

    @Column(name = "createdAt")
    private Timestamp createdAt;

    @Column(name = "staffReply", length = 10000)
    private String staffReply;

    @Column(name = "replyDate")
    private Timestamp replyDate;

    public Comment() {
    }
    
    public Comment(String commentId, String userId, String productId, int rating, String commentText, Timestamp createdAt, String staffReply, Timestamp replyDate) {
        this.commentId = commentId;
        this.userId = userId;
        this.productId = productId;
        this.rating = rating;
        this.commentText = commentText;
        if (createdAt == null) {
            this.createdAt = new Timestamp(System.currentTimeMillis());  // Current time in milliseconds
        } else {
            this.createdAt = createdAt;
        }
        this.staffReply = staffReply;
        this.replyDate = replyDate;
    }

    // Getters and Setters

    public String getCommentId() {
        return commentId;
    }

    public void setCommentId(String commentId) {
        this.commentId = commentId;
    }

    public String getUserId() {
        return userId;
    }

    public void setUserId(String userId) {
        this.userId = userId;
    }

    public String getProductId() {
        return productId;
    }

    public void setProductId(String productId) {
        this.productId = productId;
    }

    public int getRating() {
        return rating;
    }

    public void setRating(int rating) {
        this.rating = rating;
    }

    public String getCommentText() {
        return commentText;
    }

    public void setCommentText(String commentText) {
        this.commentText = commentText;
    }

    public Timestamp getCreatedAt() {
        return createdAt;
    }

    public void setCreatedAt(Timestamp createdAt) {
        this.createdAt = createdAt;
    }

    public String getStaffReply() {
        return staffReply;
    }

    public void setStaffReply(String staffReply) {
        this.staffReply = staffReply;
    }

    public Timestamp getReplyDate() {
        return replyDate;
    }

    public void setReplyDate(Timestamp replyDate) {
        this.replyDate = replyDate;
    }
}

