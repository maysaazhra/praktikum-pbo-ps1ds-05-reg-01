<%-- 
    Document   : daftareksperimen
    Created on : Dec 14, 2026, 10:27:40 PM
    Author     : ASUS
--%>

<%@page import="classes.JDBC, java.sql.ResultSet"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%!
    String esc(String s) {
        if (s == null) return "";
        return s.replace("&", "&amp;").replace("\"", "&quot;").replace("<", "&lt;").replace(">", "&gt;");
    }
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Daftar Eksperimen</title>
    <style>
        table { border-collapse: collapse; margin-top: 10px; }
        th, td { border: 1px solid #888; padding: 6px 10px; }
        th { background: #ddd; }
    </style>
</head>
<body>
<h2>Daftar Eksperimen</h2>
<%
    JDBC db = new JDBC();
    if (!db.isConnected) {
        out.print("<p>" + esc(db.message) + "</p>");
    } else {
        // Ringkasan statistik dengan query SQL
        ResultSet stat = db.getData("SELECT COUNT(*) AS total, ROUND(AVG(akurasi), 2) AS rata, MAX(akurasi) AS tertinggi FROM eksperimen");
        int total = 0;
        double rata = 0, tertinggi = 0;
        if (stat != null && stat.next()) {
            total     = stat.getInt("total");
            rata      = stat.getDouble("rata");
            tertinggi = stat.getDouble("tertinggi");
        }
%>
<table>
    <tr>
        <th>Jumlah Eksperimen</th>
        <th>Rata-rata Akurasi (%)</th>
        <th>Akurasi Tertinggi (%)</th>
    </tr>
    <tr>
        <td><%= total %></td>
        <td><%= rata %></td>
        <td><%= tertinggi %></td>
    </tr>
</table>

<p><a href="tambaheksperimen.jsp">Tambah Eksperimen</a></p>

<table>
    <tr>
        <th>ID</th>
        <th>Nama Model</th>
        <th>Algoritma</th>
        <th>Akurasi (%)</th>
        <th>Status</th>
        <th>Aksi</th>
    </tr>
<%
        ResultSet rs = db.getData("SELECT * FROM eksperimen ORDER BY id");
        if (rs != null) {
            while (rs.next()) {
                int id = rs.getInt("id");
                double akurasi = rs.getDouble("akurasi");
                String status = akurasi >= 80 ? "Baik" : "Perlu Ditingkatkan";
%>
    <tr>
        <td><%= id %></td>
        <td><%= esc(rs.getString("nama_model")) %></td>
        <td><%= esc(rs.getString("algoritma")) %></td>
        <td><%= akurasi %></td>
        <td><%= status %></td>
        <td><a href="editeksperimen.jsp?id=<%= id %>">Update</a></td>
    </tr>
<%
            }
        }
        db.disconnect();
%>
</table>
<%
    }
%>
</body>
</html>
