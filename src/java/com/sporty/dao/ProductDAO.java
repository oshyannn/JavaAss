/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package com.sporty.dao;

import com.sporty.model.Product;
import java.io.InputStream;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

/**
 *
 * @author LENOVO IDEAPAD
 */
public class ProductDAO {

    public void AddProduct(Product product) {
        String sql = "INSERT INTO PRODUCTS (productId, productName, description, category, weight, height, unitPrice, stockQuantity, productImage, status) "
                + "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";

        try (Connection conn = DBConnection.getConnection(); PreparedStatement stmt = conn.prepareStatement(sql)) {
            String id = DBConnection.generateID("PRODUCTID", "PRODUCTS");
            if (id == null) {
                id = "P001";
            }
            stmt.setString(1, id);
            stmt.setString(2, product.getProductName());
            stmt.setString(3, product.getDesciption());
            stmt.setString(4, product.getCategory());
            stmt.setDouble(5, product.getWeight());
            stmt.setDouble(6, product.getHeight());
            stmt.setDouble(7, product.getUnitPrice());
            stmt.setInt(8, product.getStockQuantity());
            stmt.setBinaryStream(9, product.getProductImage());
            stmt.setString(10, product.getStatus());

            stmt.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    public int getTotalProduct() {
        int total = 0;
        String sql = "SELECT COUNT(*) AS total FROM products WHERE Status != 'Deleted'";

        try (Connection conn = DBConnection.getConnection(); PreparedStatement stmt = conn.prepareStatement(sql); ResultSet rs = stmt.executeQuery()) {

            if (rs.next()) {
                total = rs.getInt("total");
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }
        return total;
    }

    public InputStream getProductImageById(String productId) {
        String sql = "SELECT productImage FROM products WHERE productId = ?";
        try (Connection conn = DBConnection.getConnection(); PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setString(1, productId);
            ResultSet rs = stmt.executeQuery();

            if (rs.next()) {
                return rs.getBinaryStream("productImage");
            }
        } catch (SQLException e) {
            e.printStackTrace(); // Proper logging in real app
        }
        return null;
    }

    public List<Product> getProductsByPage(int pageNumber, String[] filters, String search) {
        List<Product> products = new ArrayList<>();
        int pageSize = 30;
        int offset = (pageNumber - 1) * pageSize;

        // Derby syntax — use literals for OFFSET and FETCH
        StringBuilder sql = new StringBuilder("SELECT * FROM products WHERE Status != 'Deleted' ");
        boolean hasCondition = false;
        if (search != null || (filters != null && filters.length > 0)) {
            sql.append(" AND ("); // Grouping the optional filters

            if (search != null) {
                sql.append("PRODUCTNAME LIKE ?");
                hasCondition = true;
            }

            if (filters != null && filters.length > 0) {
                for (int i = 0; i < filters.length; i++) {
                    if (hasCondition) {
                        sql.append(" OR ");
                    }
                    sql.append("category = ?");
                    hasCondition = true;
                }
            }
            sql.append(")");
        }

        sql.append(" ORDER BY productId ASC OFFSET ? ROWS FETCH NEXT ? ROWS ONLY");
//    String sql1 = "SELECT * FROM products ORDER BY productId ASC OFFSET " + offset + " ROWS FETCH NEXT " + pageSize + " ROWS ONLY";

        try (Connection conn = DBConnection.getConnection(); PreparedStatement stmt = conn.prepareStatement(sql.toString())) {
            int index = 1;
            if (search != null) {
                stmt.setString(index, "%" + search + "%");
                index++;
            }
            if (filters != null) {
                for (String f : filters) {
                    stmt.setString(index, f);
                    index++;
                }
            }
            stmt.setInt(index, offset);
            index++;
            stmt.setInt(index, pageSize);
            /////need to do logic 
        ResultSet rs = stmt.executeQuery();
            while (rs.next()) {
                Product product = new Product();
                product.setProductId(rs.getString("productId"));
                product.setProductName(rs.getString("productName"));
                product.setDesciption(rs.getString("description"));
                product.setCategory(rs.getString("category"));
                product.setWeight(rs.getDouble("weight"));
                product.setHeight(rs.getDouble("height"));
                product.setUnitPrice(rs.getDouble("unitPrice"));
                product.setStockQuantity(rs.getInt("stockQuantity"));
                InputStream productImage = rs.getBinaryStream("productImage");
                product.setProductImage(productImage);
                product.setStatus("Available");
                products.add(product);
            }

        } catch (SQLException e) {
            e.printStackTrace(); // Proper logging in real app
        }

        return products;
    }

    public int getTotalProductCount(String[] filters, String search) {
        int total = 0;

        StringBuilder sql = new StringBuilder("SELECT COUNT(*) FROM products WHERE STATUS != 'Deleted'");
        boolean hasWhereClause = false;

        if (search != null || (filters != null && filters.length > 0)) {
            sql.append(" AND (");
            if (search != null) {
                sql.append("PRODUCTNAME LIKE ?");
                hasWhereClause = true;
            }
            if (filters != null && filters.length > 0) {
                if (hasWhereClause) {
                    sql.append(" OR ");
                }
                for (int i = 0; i < filters.length; i++) {
                    sql.append("category = ?");
                    if (i < filters.length - 1) {
                        sql.append(" OR ");
                    }
                }
            }
            sql.append(")");
        }

        try (Connection conn = DBConnection.getConnection(); PreparedStatement stmt = conn.prepareStatement(sql.toString())) {
            int index = 1;
            if (search != null) {
                stmt.setString(index, "%" + search + "%");
                index++;
            }
            if (filters != null) {
                for (String f : filters) {
                    stmt.setString(index, f);
                    index++;
                }
            }

            ResultSet rs = stmt.executeQuery();
            if (rs.next()) {
                total = rs.getInt(1);
            }

        } catch (SQLException e) {
            e.printStackTrace(); // Proper logging in real app
        }

        return total;
    }

    // Method to retrieve a product by its ID
    public Product getProductById(String productId) {
        String sql = "SELECT * FROM products WHERE productId = ?";
        try (Connection conn = DBConnection.getConnection(); PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setString(1, productId);
            ResultSet rs = stmt.executeQuery();

            if (rs.next()) {
                String productName = rs.getString("productName");
                String description = rs.getString("description");
                String category = rs.getString("category");
                double weight = rs.getDouble("weight");
                double height = rs.getDouble("height");
                double unitPrice = rs.getDouble("unitPrice");
                int stockQuantity = rs.getInt("stockQuantity");
                InputStream productImage = rs.getBinaryStream("productImage");
                String status = rs.getString("status");

                return new Product(productId, productName, description, category, weight, height, unitPrice, stockQuantity, productImage, status);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }

    // Method to retrieve all products from the database
    public List<Product> getAllProducts() {
        List<Product> productList = new ArrayList<>();
        String sql = "SELECT * FROM products WHERE STATUS != 'Deleted'";

        try (Connection conn = DBConnection.getConnection(); Statement stmt = conn.createStatement(); ResultSet rs = stmt.executeQuery(sql)) {

            while (rs.next()) {
                String productId = rs.getString("productId");
                String productName = rs.getString("productName");
                String description = rs.getString("description");
                String category = rs.getString("category");
                double weight = rs.getDouble("weight");
                double height = rs.getDouble("height");
                double unitPrice = rs.getDouble("unitPrice");
                int stockQuantity = rs.getInt("stockQuantity");
                InputStream productImage = rs.getBinaryStream("productImage");
                String status = rs.getString("status");

                Product product = new Product(productId, productName, description, category, weight, height, unitPrice, stockQuantity, productImage, status);
                productList.add(product);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return productList;
    }

    public List<Product> getProductsByCategory(String CatPara) {
        List<Product> productList = new ArrayList<>();
        String sql = "SELECT * FROM products WHERE STATUS != 'Deleted' AND CATEGORY = ?";

        try (Connection conn = DBConnection.getConnection(); PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setString(1, CatPara);
            ResultSet rs = stmt.executeQuery();

            while (rs.next()) {
                String productId = rs.getString("productId");
                String productName = rs.getString("productName");
                String description = rs.getString("description");
                String category = rs.getString("category");
                double weight = rs.getDouble("weight");
                double height = rs.getDouble("height");
                double unitPrice = rs.getDouble("unitPrice");
                int stockQuantity = rs.getInt("stockQuantity");
                InputStream productImage = rs.getBinaryStream("productImage");
                String status = rs.getString("status");
                Product product = new Product(productId, productName, description, category, weight, height, unitPrice, stockQuantity, productImage, status);
                productList.add(product);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return productList;
    }

    public List<String> getProductCategory() {
        List<String> catList = new ArrayList();
        String sql = "SELECT DISTINCT category FROM products";
        try (Connection conn = DBConnection.getConnection(); PreparedStatement stmt = conn.prepareStatement(sql)) {
            ResultSet rs = stmt.executeQuery();
            while (rs.next()) {
                catList.add(rs.getString("category"));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return catList;
    }

    public void EditProduct(Product product) {
        String sqlWithImage = "UPDATE products SET productName = ?, description = ?, category = ?, weight = ?, height = ?, unitPrice = ?, stockQuantity = ?, productImage = ?, status = ? WHERE productId = ?";
        String sqlWithoutImage = "UPDATE products SET productName = ?, description = ?, category = ?, weight = ?, height = ?, unitPrice = ?, stockQuantity = ?, status = ? WHERE productId = ?";

        try (Connection conn = DBConnection.getConnection()) {
            PreparedStatement stmt;

            if (product.getProductImage() != null) {
                stmt = conn.prepareStatement(sqlWithImage);
                stmt.setString(1, product.getProductName());
                stmt.setString(2, product.getDesciption());
                stmt.setString(3, product.getCategory());
                stmt.setDouble(4, product.getWeight());
                stmt.setDouble(5, product.getHeight());
                stmt.setDouble(6, product.getUnitPrice());
                stmt.setInt(7, product.getStockQuantity());
                stmt.setBinaryStream(8, product.getProductImage());
                stmt.setString(9, product.getStatus());
                stmt.setString(10, product.getProductId());
            } else {
                stmt = conn.prepareStatement(sqlWithoutImage);
                stmt.setString(1, product.getProductName());
                stmt.setString(2, product.getDesciption());
                stmt.setString(3, product.getCategory());
                stmt.setDouble(4, product.getWeight());
                stmt.setDouble(5, product.getHeight());
                stmt.setDouble(6, product.getUnitPrice());
                stmt.setInt(7, product.getStockQuantity());
                stmt.setString(8, product.getStatus());
                stmt.setString(9, product.getProductId());
            }

            stmt.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    public boolean deleteProductById(String productId) {
        String sql = "UPDATE PRODUCTS SET STATUS = ? WHERE PRODUCTID = ?";
        boolean rowDeleted = false;

        try (Connection conn = DBConnection.getConnection(); PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setString(1, "Deleted");
            stmt.setString(2, productId);

            int affectedRows = stmt.executeUpdate();
            rowDeleted = affectedRows > 0;

        } catch (SQLException e) {
            e.printStackTrace(); // Optionally replace with proper logging
        }

        return rowDeleted;
    }

}
