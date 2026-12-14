<%-- 
    Document   : tambaheksperimen
    Created on : Dec 14, 2026, 10:28:44 PM
    Author     : ASUS
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta charset="UTF-8">
        <title>Tambah Eksperimen</title>
    </head>
    <body>
        <h2>Tambah Eksperimen</h2>
        <% if ("1".equals(request.getParameter("err"))) { %>
        <p style="color:red">Data tidak valid! Akurasi harus angka 0-100 dan semua kolom wajib diisi.</p>
        <% }%>
        <form method="post" action="EksperimenServlet">
            Nama Model: <input type="text" name="nama_model" maxlength="50" required><br><br>
            Algoritma: <input type="text" name="algoritma" maxlength="30" required><br><br>
            Akurasi (%): <input type="text" name="akurasi" required><br><br>
            <input type="submit" value="Simpan">
        </form>
        <p><a href="daftareksperimen.jsp">Kembali ke daftar</a></p>
    </body>
</html>
