/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package classes;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class JDBC {

    private static final String URL  = "jdbc:mysql://localhost:3306/test?useSSL=false&serverTimezone=Asia/Jakarta&connectTimeout=5000&socketTimeout=10000";
    private static final String USER = "root";
    private static final String PASS = "";

    private Connection conn;
    private final List<Statement> statements = new ArrayList<>();
    public boolean isConnected = false;
    public String message = "";

    public JDBC() {
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            conn = DriverManager.getConnection(URL, USER, PASS);
            isConnected = true;
        } catch (ClassNotFoundException | SQLException e) {
            message = "Koneksi gagal: " + e.getMessage();
        }
    }

    // Untuk INSERT, UPDATE, DELETE
    public void runQuery(String sql, Object... params) {
        if (!isConnected) return;
        try (PreparedStatement ps = conn.prepareStatement(sql)) {
            setParams(ps, params);
            ps.executeUpdate();
        } catch (SQLException e) {
            message = "Query gagal: " + e.getMessage();
        }
    }

    // Untuk SELECT
    public ResultSet getData(String sql, Object... params) {
        if (!isConnected) return null;
        try {
            PreparedStatement ps = conn.prepareStatement(sql);
            statements.add(ps);          // ditutup saat disconnect()
            setParams(ps, params);
            return ps.executeQuery();
        } catch (SQLException e) {
            message = "Query gagal: " + e.getMessage();
            return null;
        }
    }

    private void setParams(PreparedStatement ps, Object... params) throws SQLException {
        for (int i = 0; i < params.length; i++) {
            ps.setObject(i + 1, params[i]);
        }
    }

    public void disconnect() {
        try {
            for (Statement s : statements) s.close();
            statements.clear();
            if (conn != null) conn.close();
            isConnected = false;
        } catch (SQLException e) {
            message = "Gagal menutup koneksi: " + e.getMessage();
        }
    }
}