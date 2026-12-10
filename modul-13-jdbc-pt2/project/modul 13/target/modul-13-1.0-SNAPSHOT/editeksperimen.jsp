<%@page import="classes.JDBC, java.sql.ResultSet"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    String id = request.getParameter("id");
    String namaModel = "";
    String algoritma = "";
    String akurasi = "";
    String pesan = "";

    // Ambil data lama sesuai id, untuk diisikan ke form
    JDBC db = new JDBC();
    if (db.isConnected) {
        ResultSet rs = db.getData("select * from eksperimen where id = '" + id + "'");
        if (rs != null && rs.next()) {
            namaModel = rs.getString("nama_model");
            algoritma = rs.getString("algoritma");
            akurasi = String.valueOf(rs.getDouble("akurasi"));
        } else {
            pesan = "Data dengan ID " + id + " tidak ditemukan.";
        }
        db.disconnect();
    } else {
        pesan = db.message;
    }
%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Edit Eksperimen</title>
    </head>
    <body>
        <h2>Form Edit Eksperimen</h2>

        <%
            // Muncul kalau Servlet mengembalikan ke sini karena akurasi tidak valid
            if ("1".equals(request.getParameter("error"))) {
                out.print("<p style='color:red'>Akurasi harus berupa angka antara 0 sampai 100. Data tidak disimpan.</p>");
            }
            if (!pesan.isEmpty()) {
                out.print("<p>" + pesan + "</p>");
            }
        %>

        <form method="post" action="EksperimenServlet?m=upd&id=<%= id %>">
            ID: <%= id %><br /><br />
            Nama Model: <input type="text" name="nama_model" value="<%= namaModel %>" maxlength="50" required /><br /><br />
            Algoritma: <input type="text" name="algoritma" value="<%= algoritma %>" maxlength="30" required /><br /><br />
            Akurasi (%): <input type="text" name="akurasi" value="<%= akurasi %>" placeholder="0 - 100" required /><br /><br />
            <input type="submit" value="Simpan Perubahan" />
        </form>
        <br />
        <a href="daftareksperimen.jsp">&larr; Kembali ke Daftar Eksperimen</a>
    </body>
</html>