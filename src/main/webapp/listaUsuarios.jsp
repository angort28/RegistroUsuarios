<%@ page import="java.sql.*" %>
<%@ page contentType="text/html" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
    <title>Lista de usuarios</title>

    <style>
        body{
            font-family: Arial;
            background: #f5f7ff;
            text-align:center;
        }

        table{
            margin:auto;
            border-collapse: collapse;
            width: 60%;
            background:white;
            box-shadow:0px 5px 15px rgba(0,0,0,0.1);
        }

        th{
            background:#7c3aed;
            color:white;
            padding:10px;
        }

        td{
            padding:10px;
            border-bottom:1px solid #ddd;
        }

        tr:hover{
            background:#f3f0ff;
        }
    </style>

</head>
<body>

<h2>Usuarios registrados </h2>

<table border ="1">
<tr>
<th>ID</th>
<th>Usuario</th>
<th>Clave</th>
</tr>

<%
try {

Class.forName("com.mysql.cj.jdbc.Driver");

Connection conn = DriverManager.getConnection(
"jdbc:mysql://localhost:3306/registrobd",
"root",
""
);

Statement stmt = conn.createStatement();

ResultSet rs = stmt.executeQuery("SELECT * FROM usuarios");

while(rs.next()){
%>

<tr>
<td><%= rs.getInt("id") %></td>
<td><%= rs.getString("usuario") %></td>
<td><%= rs.getString("clave") %></td>
</tr>

<%
}

conn.close();

}catch(Exception e){
out.println("Error: " + e.getMessage());
}
%>

</table>
<br><br>

<a href="index.html">
<button>Registrar nuevo usuario ➕</button>
</a>

</body>
</html>