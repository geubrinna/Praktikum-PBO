<%@page import="classes.JDBC, java.sql.ResultSet"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    String id = request.getParameter("id");
    String nama = "";
    String pesan = "";

    JDBC db = new JDBC();
    if (db.isConnected) {
        ResultSet rs = db.getData("select * from barang where id_barang = '" + id + "'");
        if (rs != null && rs.next()) {
            nama = rs.getString("nama");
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
        <title>Edit Barang</title>
    </head>
    <body>
        <h2>Form Edit Barang</h2>
        <p><%= pesan %></p>

        <form method="post" action="BarangServlet?m=upd&id=<%= id %>">
            ID Barang: <%= id %><br /><br />
            Nama Barang: <input type="text" name="nama" value="<%= nama %>" maxlength="20" required /><br /><br />
            <input type="submit" value="Edit" />
        </form>
        <br />
        <a href="daftarbarang.jsp">&larr; Kembali ke Daftar Barang</a>
    </body>
</html>