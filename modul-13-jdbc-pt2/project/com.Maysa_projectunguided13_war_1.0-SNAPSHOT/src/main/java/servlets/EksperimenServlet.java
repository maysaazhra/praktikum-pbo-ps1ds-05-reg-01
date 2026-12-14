/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package servlets;

import classes.JDBC;
import java.io.IOException;
import java.net.URLEncoder;
import java.nio.charset.StandardCharsets;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/EksperimenServlet")
public class EksperimenServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String menu       = request.getParameter("m");
        String id         = request.getParameter("id");
        String namaModel  = trim(request.getParameter("nama_model"));
        String algoritma  = trim(request.getParameter("algoritma"));
        String akurasiStr = trim(request.getParameter("akurasi"));

        boolean isUpdate = "upd".equals(menu);

        // ===== Validasi =====
        Double akurasi = parseAkurasi(akurasiStr);
        boolean valid = !namaModel.isEmpty() && namaModel.length() <= 50
                     && !algoritma.isEmpty() && algoritma.length() <= 30
                     && akurasi != null;
        if (isUpdate) valid = valid && isNumeric(id);

        if (!valid) {
            if (isUpdate) {
                response.sendRedirect("editeksperimen.jsp?id=" + enc(id) + "&err=1");
            } else {
                response.sendRedirect("tambaheksperimen.jsp?err=1");
            }
            return;
        }

        // ===== Simpan ke database =====
        JDBC db = new JDBC();
        if (!db.isConnected) {
            response.setContentType("text/html;charset=UTF-8");
            response.getWriter().print(db.message);
            return;
        }

        if (isUpdate) {
            db.runQuery("UPDATE eksperimen SET nama_model = ?, algoritma = ?, akurasi = ? WHERE id = ?",
                    namaModel, algoritma, akurasi, Integer.parseInt(id));
        } else {
            db.runQuery("INSERT INTO eksperimen (nama_model, algoritma, akurasi) VALUES (?, ?, ?)",
                    namaModel, algoritma, akurasi);
        }

        String hasil = db.message;
        db.disconnect();

        if (hasil.startsWith("Query gagal")) {
            response.setContentType("text/html;charset=UTF-8");
            response.getWriter().print(hasil);
            return;
        }
        response.sendRedirect("daftareksperimen.jsp");
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doPost(request, response);
    }

    // ===== Helper =====
    private String trim(String s) {
        return s == null ? "" : s.trim();
    }

    private Double parseAkurasi(String s) {
        if (s.isEmpty()) return null;
        try {
            double v = Double.parseDouble(s.replace(',', '.'));
            if (Double.isNaN(v) || v < 0 || v > 100) return null;
            return v;
        } catch (NumberFormatException e) {
            return null;
        }
    }

    private boolean isNumeric(String s) {
        return s != null && s.matches("\\d+");
    }

    private String enc(String s) {
        return URLEncoder.encode(s == null ? "" : s, StandardCharsets.UTF_8);
    }
}