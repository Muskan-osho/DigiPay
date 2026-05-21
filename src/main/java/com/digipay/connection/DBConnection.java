package com.digipay.connection;
import com.digipay.connection.DBConnection;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class DBConnection {
    // Database connection
    private static final String URL = "jdbc:mysql://localhost:3306/digipay_official";
    private static final String USER = "root";
    private static final String PASS = "$Muskan12345"; // Change to your MySQL password

    public static Connection getConnection() {
        Connection conn = null;
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/digipay_official", "root", "$Muskan12345");
        } catch (Exception e) {
            e.printStackTrace();
        }
        return conn;
    }

}