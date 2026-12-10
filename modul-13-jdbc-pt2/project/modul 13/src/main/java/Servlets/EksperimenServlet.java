package servlets;

import classes.JDBC;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet(name = "EksperimenServlet", urlPatterns = {"/EksperimenServlet"})
public class EksperimenServlet extends HttpServlet {

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");

        String menu = request.getParameter("m");
        String id = request.getParameter("id");
        String namaModel = request.getParameter("nama_model");
        String algoritma = request.getParameter("algoritma");
        String akurasiText = request.getParameter("akurasi");

        // ===== Validasi akurasi: harus angka 0 sampai 100 =====
        double akurasi = -1;
        boolean valid = true;
        try {
            // Koma diganti titik, supaya input "87,5" tetap terbaca sebagai 87.5
            akurasi = Double.parseDouble(akurasiText.trim().replace(",", "."));
            if (Double.isNaN(akurasi) || akurasi < 0 || akurasi > 100) {
                valid = false;
            }
        } catch (Exception e) {
            // Masuk sini kalau input kosong atau bukan angka (misalnya "abc")
            valid = false;
        }

        if (!valid) {
            // Data TIDAK disimpan, pengguna dikembalikan ke halaman form
            if ("upd".equals(menu)) {
                response.sendRedirect("editeksperimen.jsp?id=" + id + "&error=1");
            } else {
                response.sendRedirect("tambaheksperimen.jsp?error=1");
            }
            return;
        }

        // ===== Simpan ke database =====
        JDBC db = new JDBC();
        if (db.isConnected) {
            if ("upd".equals(menu)) {
                // UPDATE: ubah data sesuai id
                db.runQuery("update eksperimen set "
                        + "nama_model = '" + namaModel + "', "
                        + "algoritma = '" + algoritma + "', "
                        + "akurasi = " + akurasi + " "
                        + "where id = '" + id + "'");
            } else {
                // INSERT: tambah data baru
                db.runQuery("insert into eksperimen (nama_model, algoritma, akurasi) values ('"
                        + namaModel + "', '" + algoritma + "', " + akurasi + ")");
            }
            db.disconnect();
        }

        response.sendRedirect("daftareksperimen.jsp");
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }
}