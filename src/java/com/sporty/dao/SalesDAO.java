/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package com.sporty.dao;

import com.sporty.model.Sales;
import jakarta.persistence.EntityManager;
import jakarta.persistence.Query;
import jakarta.persistence.TypedQuery;
import jakarta.transaction.UserTransaction;
import java.util.ArrayList;
import java.util.Date;
import java.util.List;

/**
 *
 * @author LENOVO IDEAPAD
 */
public class SalesDAO {

    private EntityManager em;
    private UserTransaction utx;

    public SalesDAO(EntityManager em, UserTransaction utx) {
        this.em = em;
        this.utx = utx;
    }

//    public double getTotalRevenueByDateRange(Date start, Date end) {
//        try {
//            utx.begin();
//
//            String jpql = "SELECT SUM(s.quantity * s.priceatpurchase) FROM Sales s";
//            boolean hasStart = start != null;
//            boolean hasEnd = end != null;
//
//            if (hasStart || hasEnd) {
//                jpql += " WHERE";
//                if (hasStart) {
//                    jpql += " s.salesdate >= :start";
//                }
//                if (hasEnd) {
//                    if (hasStart) {
//                        jpql += " AND";
//                    }
//                    jpql += " s.salesdate <= :end";
//                }
//            }
//
//            TypedQuery<Double> query = em.createQuery(jpql, Double.class);
//            if (hasStart) {
//                query.setParameter("start", start);
//            }
//            if (hasEnd) {
//                query.setParameter("end", end);
//            }
//
//            Double result = query.getSingleResult();
//            utx.commit();
//
//            return result != null ? result : 0.0;
//
//        } catch (Exception e) {
//            try {
//                utx.rollback();
//            } catch (Exception rollbackEx) {
//                rollbackEx.printStackTrace();
//            }
//            e.printStackTrace();
//            return 0.0;
//        }
//    }
    public List<Object[]> getTopSalesProduct(String category, Date start, Date end) {
        try {
            // JPQL to calculate top selling products
            String jpql = "SELECT p.productId, p.productName, SUM(s.quantity) AS total_sold "
                    + "FROM Sales s, Product p ";

            boolean hasCategory = category != null && !category.isEmpty();
            boolean hasStart = start != null;
            boolean hasEnd = end != null;

            boolean whereAdded = false;

            // Always add join condition
            jpql += "WHERE s.productId = p.productId ";

            // Optional filters
            if (hasCategory) {
                jpql += "AND p.category = :category ";
            }

            if (hasStart) {
                jpql += "AND s.salesdate >= :start ";
            }

            if (hasEnd) {
                jpql += "AND s.salesdate <= :end ";
            }

            // Grouping and ordering
            jpql += "GROUP BY p.productId, p.productName "
                    + "ORDER BY total_sold DESC";

            // Create query
            TypedQuery<Object[]> query = em.createQuery(jpql, Object[].class);
            query.setMaxResults(10);

            // Set parameters
            if (hasCategory) {
                query.setParameter("category", category);
            }
            if (hasStart) {
                query.setParameter("start", start);
            }
            if (hasEnd) {
                query.setParameter("end", end);
            }

            // Execute
            List<Object[]> result = query.getResultList();
            return result != null ? result : new ArrayList<>();

        } catch (Exception e) {
            e.printStackTrace();
            return new ArrayList<>();
        }
    }

    public long getTotalOrderByDateRange(String category, Date start, Date end) {
        try {
            String jpql = "SELECT COUNT(s) FROM Sales s, Product p";
            boolean hasCategory = category != null && !category.isEmpty();
            boolean hasStart = start != null;
            boolean hasEnd = end != null;

            boolean whereAdded = false;

            // Always join condition first
            jpql += " WHERE s.productId = p.productId";
            whereAdded = true;

            if (hasCategory) {
                jpql += " AND p.category = :category";
            }

            if (hasStart) {
                jpql += " AND s.salesdate >= :start";
            }

            if (hasEnd) {
                jpql += " AND s.salesdate <= :end";
            }

            TypedQuery<Long> query = em.createQuery(jpql, Long.class);

            if (hasCategory) {
                query.setParameter("category", category);
            }
            if (hasStart) {
                query.setParameter("start", start);
            }
            if (hasEnd) {
                query.setParameter("end", end);
            }

            Long result = query.getSingleResult();
            return result != null ? result : 0L;

        } catch (Exception e) {
            e.printStackTrace();
            return 0L;
        }
    }

    public double getTotalRevenueByCategory(String category, Date start, Date end) {
        try {
            String jpql = "SELECT SUM(s.quantity * s.priceatpurchase) FROM Sales s, Product p";
            boolean hasCategory = category != null && !category.isEmpty();
            boolean hasStart = start != null;
            boolean hasEnd = end != null;

            boolean whereAdded = false;

            // Always join condition first
            jpql += " WHERE s.productId = p.productId";
            whereAdded = true;

            if (hasCategory) {
                jpql += " AND p.category = :category";
            }

            if (hasStart) {
                jpql += " AND s.salesdate >= :start";
            }

            if (hasEnd) {
                jpql += " AND s.salesdate <= :end";
            }

            TypedQuery<Double> query = em.createQuery(jpql, Double.class);

            if (hasCategory) {
                query.setParameter("category", category);
            }
            if (hasStart) {
                query.setParameter("start", start);
            }
            if (hasEnd) {
                query.setParameter("end", end);
            }

            Double result = query.getSingleResult();
            return result != null ? result : 0.0;

        } catch (Exception e) {
            e.printStackTrace();
            return 0.0;
        }
    }

    public void addSales(String productId, int quantity, double priceatpurchase) {
        try {
            String id = DBConnection.generateID("SALESID", "SALES");
            if (id == null) {
                id = "S001";
            }
            utx.begin();
            Sales sales = new Sales(id, productId, null, quantity, priceatpurchase);
            em.persist(sales);
            utx.commit();
        } catch (Exception ex) {
            System.out.println(ex.getMessage());
        }
    }

    public List<Object[]> getDailyRevenueByDateRange(String category, Date start, Date end) {
        try {
            // JPQL query to calculate daily revenue
            String jpql = "SELECT FUNCTION('DATE', s.salesdate), SUM(s.quantity * s.priceatpurchase) "
                    + "FROM Sales s, Product p ";

            boolean hasCategory = category != null && !category.isEmpty();
            boolean hasStart = start != null;
            boolean hasEnd = end != null;

            boolean whereAdded = false;

            // Always join condition first
            jpql += "WHERE s.productId = p.productId "; // Assuming raw 'productId' in Sales

            if (hasCategory) {
                jpql += "AND p.category = :category ";
            }

            if (hasStart) {
                jpql += "AND s.salesdate >= :start ";
            }

            if (hasEnd) {
                jpql += "AND s.salesdate <= :end ";
            }

            // Group by sales date and order by sales date
            jpql += "GROUP BY FUNCTION('DATE', s.salesdate) ORDER BY FUNCTION('DATE', s.salesdate)";

            // Create the query
            TypedQuery<Object[]> query = em.createQuery(jpql, Object[].class);

            // Set parameters if applicable
            if (hasCategory) {
                query.setParameter("category", category);
            }
            if (hasStart) {
                query.setParameter("start", start);
            }
            if (hasEnd) {
                query.setParameter("end", end);
            }

            // Execute and get result list
            List<Object[]> result = query.getResultList();

            return result != null ? result : new ArrayList<>();

        } catch (Exception e) {
            e.printStackTrace();
            return new ArrayList<>();
        }
    }

}
