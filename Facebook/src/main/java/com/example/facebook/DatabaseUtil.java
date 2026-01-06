package com.example.facebook;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;
import java.sql.Statement;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

public class DatabaseUtil {
    private static final String url = "jdbc:mysql://localhost:3306/facebook";
    private static final String username = "root";
    private static final String pass = "gamma123";

    static {
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
        } catch (ClassNotFoundException e) {
            throw new RuntimeException(e);
        }
    }

    public static Connection getConnection() throws SQLException {
        return DriverManager.getConnection(url, username, pass);
    }

    public static void initDatabase() throws SQLException {
        String urlNoDb = "jdbc:mysql://localhost:3306/";
        try (Connection conn = DriverManager.getConnection(urlNoDb, username, pass)) {
            Statement stmt = conn.createStatement();
            stmt.executeUpdate("create database if not exists facebook");
        }

        try (Connection conn = getConnection();
                Statement stmt = conn.createStatement()) {
            String query = "create table if not exists users(" +
                    "id int primary key auto_increment, " +
                    "fname varchar(50) not null, " +
                    "lname varchar(50) not null," +
                    "dob varchar(50) not null," +
                    "gender varchar(10) not null," +
                    "number varchar(50) not null," +
                    "password varchar(50) not null)";
            stmt.executeUpdate(query);
        }
    }

    public static void addUser(String fname, String lname, String dob, String gender, String number, String password)
            throws SQLException {
        String query = "insert into users(fname, lname, dob, gender, number, password) values(?, ?, ?, ?, ?, ?)";
        try (Connection conn = getConnection();
                PreparedStatement pstmt = conn.prepareStatement(query)) {
            pstmt.setString(1, fname);
            pstmt.setString(2, lname);
            pstmt.setString(3, dob);
            pstmt.setString(4, gender);
            pstmt.setString(5, number);
            pstmt.setString(6, password);
            pstmt.executeUpdate();
        }
    }

    public static String userLogin(String numberInput, String passwordInput) throws SQLException {
        String sql = "select number from users where number = ? and password = ? limit 1";
        try (Connection conn = getConnection();
                PreparedStatement pstmt = conn.prepareStatement(sql)) {
            pstmt.setString(1, numberInput);
            pstmt.setString(2, passwordInput);
            try (ResultSet rs = pstmt.executeQuery()) {
                if (rs.next()) {
                    return rs.getString("number");
                }
            }
            return null;
        }
    }

    public static String userDetails(String numberInput) throws SQLException {
        String sql = "select fname from users where number = ? limit 1";
        try (Connection conn = getConnection();
                PreparedStatement pstmt = conn.prepareStatement(sql)) {
            pstmt.setString(1, numberInput);
            try (ResultSet result = pstmt.executeQuery()) {
                if (result.next()) {
                    return result.getString("fname");
                }
            }
            return null;
        }
    }

    public static String userImage(String numberInput) throws SQLException {
        String sql = "select image from users where number = ? limit 1";
        try (Connection conn = getConnection();
                PreparedStatement pstmt = conn.prepareStatement(sql)) {
            pstmt.setString(1, numberInput);
            try (ResultSet set = pstmt.executeQuery()) {
                if (set.next()) {
                    return set.getString("image");
                }
            }
            return null;
        }
    }

    /*
     * public static List<String> getAllUsers() throws SQLException {
     * List<String> users = new ArrayList<>();
     * String sql = "select fname ,image from users";
     * try (Connection conn = getConnection();
     * Statement stmt = conn.createStatement();
     * ResultSet rs = stmt.executeQuery(sql)) {
     * while (rs.next()) {
     * users.add(rs.getString("fname") + ":" + rs.getString("image"));
     * }
     * }
     * return users;
     * }
     */
}
