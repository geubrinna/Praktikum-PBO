<%@page import="classes.JDBC, java.sql.ResultSet, java.util.Locale"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Daftar Eksperimen</title>
    </head>
    <body>
        <h2>Daftar Eksperimen Model</h2>

        <%
            JDBC db = new JDBC();
            if (db.isConnected) {

                // ===== 1. Ringkasan statistik, dihitung oleh SQL =====
                int jumlah = 0;
                double rataRata = 0;
                double tertinggi = 0;

                ResultSet stat = db.getData(
                    "select count(*) as jumlah, avg(akurasi) as rata, max(akurasi) as tertinggi from eksperimen");
                if (stat != null && stat.next()) {
                    jumlah = stat.getInt("jumlah");
                    rataRata = stat.getDouble("rata");
                    tertinggi = stat.getDouble("tertinggi");
                }

                out.print("<h3>Ringkasan Statistik</h3>");
                out.print("<ul>");
                out.print("<li>Jumlah total eksperimen: " + jumlah + "</li>");
                if (jumlah > 0) {
                    out.print("<li>Rata-rata akurasi: " + String.format(Locale.US, "%.2f", rataRata) + "%</li>");
                    out.print("<li>Akurasi tertinggi: " + String.format(Locale.US, "%.2f", tertinggi) + "%</li>");
                } else {
                    out.print("<li>Rata-rata akurasi: -</li>");
                    out.print("<li>Akurasi tertinggi: -</li>");
                }
                out.print("</ul>");

                out.print("<p><a href='tambaheksperimen.jsp'>+ Tambah Eksperimen</a></p>");

                // ===== 2. Tabel data =====
                out.print("<table border='1' cellpadding='6' cellspacing='0'>");
                out.print("<tr><th>ID</th><th>Nama Model</th><th>Algoritma</th>"
                        + "<th>Akurasi (%)</th><th>Status</th><th>Aksi</th></tr>");

                ResultSet rs = db.getData("select * from eksperimen order by id");
                while (rs != null && rs.next()) {
                    int id = rs.getInt("id");
                    double akurasi = rs.getDouble("akurasi");

                    // Status dihitung di JSP
                    String status = (akurasi >= 80) ? "Baik" : "Perlu Ditingkatkan";

                    out.print("<tr>");
                    out.print("<td>" + id + "</td>");
                    out.print("<td>" + rs.getString("nama_model") + "</td>");
                    out.print("<td>" + rs.getString("algoritma") + "</td>");
                    out.print("<td>" + akurasi + "</td>");
                    out.print("<td>" + status + "</td>");
                    out.print("<td><a href='editeksperimen.jsp?id=" + id + "'>Update</a></td>");
                    out.print("</tr>");
                }
                out.print("</table>");

                db.disconnect();
            } else {
                out.print("<p>" + db.message + "</p>");
            }
        %>
    </body>
</html>