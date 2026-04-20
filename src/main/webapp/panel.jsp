
<%@ page language="java" %>
<%@ page contentType="text/html" pageEncoding="UTF-8"%>

<%
String usuario = (String) session.getAttribute("usuario");

if (usuario == null) {
    response.sendRedirect("index.html");
    return;
}
%>

<!DOCTYPE html>
<html>
<head>
    <title>Panel</title>
</head>
<body>

<h2>Bienvenida al sistema, <%= usuario %> :)</h2>
<br><br>
<a href="listaUsuarios.jsp">
    <button>Ver usuarios registrados </button>
</a>

</body>
</html>