/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package com.sporty.dao;

import java.sql.*;
/**
 *
 * @author LENOVO IDEAPAD
 */
public class DBConnection {
    private static final String URL = "jdbc:derby://localhost:1527/assignmentdb"; // Change to your DB
    private static final String USER = "nbuser"; // Change to your DB user
    private static final String PASSWORD = "nbuser"; // Change to your DB password
    
    public static Connection getConnection() {
        try {
            return DriverManager.getConnection(URL, USER, PASSWORD);
        } catch (SQLException ex) {
            ex.printStackTrace();
            return null;
        }
    }
    
    public static String generateID(String ColumnName,String TableName){
        String ID = null;
        String selectQuery = "SELECT "+ ColumnName+"\n" + //this query find the biggest value in the table and generate the next value of the id
                             "FROM "+ TableName + "\n" +
                             "ORDER BY INT(SUBSTR("+ColumnName+", 2)) DESC \n" +
                             "FETCH FIRST 1 ROWS ONLY";
        try(Connection conn = getConnection();
            PreparedStatement stmt = conn.prepareStatement(selectQuery);){
            ResultSet rs = stmt.executeQuery();
            if(rs.next()){
                ID = rs.getString(ColumnName);
                ID = incrementUID(ID);
            }else{
                return null;
            }
        }catch(SQLException ex){
            ex.printStackTrace();
        }
        return ID;
    }
     public static String generateTwoWordID(String ColumnName,String TableName){
        String ID = null;
        String selectQuery = "SELECT "+ ColumnName+"\n" + //this query find the biggest value in the table and generate the next value of the id
                             "FROM "+ TableName + "\n" +
                             "ORDER BY INT(SUBSTR("+ColumnName+", 3)) DESC \n" +
                             "FETCH FIRST 1 ROWS ONLY";
        try(Connection conn = getConnection();
            PreparedStatement stmt = conn.prepareStatement(selectQuery);){
            ResultSet rs = stmt.executeQuery();
            if(rs.next()){
                ID = rs.getString(ColumnName);
                ID = incrementUID(ID);
            }else{
                return null;
            }
        }catch(SQLException ex){
            ex.printStackTrace();
        }
        return ID;
    }
    public static String incrementUID(String id) {
        String numericPart;
        String wordPart;
        if(id.substring(1,2).matches("\\d")){
             numericPart = id.substring(1);
             wordPart = id.substring(0,1);
        }else{
            numericPart = id.substring(2);
             wordPart = id.substring(0,2);
        }
        // Convert to integer and increment
        int number = Integer.parseInt(numericPart) + 1;

        // Format back with leading zeros (assuming 3-digit numbers)
        if(number<1000){
            return wordPart + String.format("%03d", number);
        }else{
            return wordPart + number;
        }
    }
    
}
