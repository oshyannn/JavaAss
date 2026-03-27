
import java.io.File;
import java.io.FileInputStream;
import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.SQLException;

/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */

/**
 *
 * @author LENOVO IDEAPAD
 */
public class SetupProductImage {
    public static void main(String[] args) {
        String directoryPath = "src/java/ProductImage"; // Change this to your folder
        String jdbcUrl = "jdbc:derby://localhost:1527/assignmentdb"; // Change DB details
        String dbUser = "nbuser";
        String dbPassword = "nbuser";

        try {
            Connection connection = DriverManager.getConnection(jdbcUrl, dbUser, dbPassword);

            File folder = new File(directoryPath);
            File[] files = folder.listFiles();

            if (files != null) {
                System.out.println("Found " + files.length + " files.");
                for (File file : files) {
                    System.out.println("File found: " + file.getName());

                    if (file.isFile()) {
                        System.out.println("Running for: " + file.getName());
                        String filenameWithoutExt = "P" + file.getName().split("\\.")[0];
                        uploadImage(connection, file, filenameWithoutExt);
                    }
                }
            }

            connection.close();
            System.out.println("All images uploaded.");
        } catch (SQLException | IOException e) {
            e.printStackTrace();
        }
    }

    private static void uploadImage(Connection conn, File imageFile, String id) throws SQLException, IOException {
        String sql = "UPDATE PRODUCTS SET PRODUCTIMAGE = ? WHERE PRODUCTID = ?"; // Adjust your table and columns
        PreparedStatement pstmt = conn.prepareStatement(sql);
        FileInputStream fis = new FileInputStream(imageFile);
        pstmt.setBinaryStream(1, fis, (int) imageFile.length());
        pstmt.setString(2, id);
        pstmt.executeUpdate();
        fis.close();
    }
}
