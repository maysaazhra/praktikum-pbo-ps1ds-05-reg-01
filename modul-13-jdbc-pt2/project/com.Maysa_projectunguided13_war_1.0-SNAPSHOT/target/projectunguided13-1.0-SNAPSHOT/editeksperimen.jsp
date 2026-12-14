<%-- 
    Document   : editeksperimen
    Created on : Dec 14, 2026, 10:30:20 PM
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
    <title>Edit Eksperimen</title>
</head>
<body>
<h2>Edit Eksperimen</h2>
<%
    String id = request.getParameter("id");
    String namaModel = "", algoritma = "", akurasi = "";
    boolean ditemukan = false;
    String pesan = "";

    if (id == null || !id.matches("\\d+")) {
        pesan = "ID tidak valid.";
    } else {
        JDBC db = new JDBC();
        if (!db.isConnected) {
            pesan = db.message;
        } else {
            ResultSet rs = db.getData("SELECT * FROM eksperimen WHERE id = ?", Integer.parseInt(id));
            if (rs != null && rs.next()) {
                ditemukan = true;
                namaModel = rs.getString("nama_model");
                algoritma = rs.getString("algoritma");
                akurasi   = String.valueOf(rs.getDouble("akurasi"));
            } else {
                pesan = "Data dengan ID " + id + " tidak ditemukan.";
            }
            db.disconnect();
        }
    }

    if ("1".equals(request.getParameter("err"))) {
        pesan = "Data tidak valid! Akurasi harus angka 0-100 dan semua kolom wajib diisi.";
    }
%>

<% if (!pesan.isEmpty()) { %>
    <p style="color:red"><%= esc(pesan) %></p>
<% } %>

<% if (ditemukan) { %>
<form method="post" action="EksperimenServlet?m=upd&id=<%= esc(id) %>">
    Nama Model: <input type="text" name="nama_model" maxlength="50" value="<%= esc(namaModel) %>" required><br><br>
    Algoritma: <input type="text" name="algoritma" maxlength="30" value="<%= esc(algoritma) %>" required><br><br>
    Akurasi (%): <input type="text" name="akurasi" value="<%= esc(akurasi) %>" required><br><br>
    <input type="submit" value="Simpan">
</form>
<% } %>

<p><a href="daftareksperimen.jsp">Kembali ke daftar</a></p>
</body>
</html>
