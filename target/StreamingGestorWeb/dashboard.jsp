<%@page contentType="text/html" pageEncoding="UTF-8"%>
<% if(session.getAttribute("usuario") == null){ response.sendRedirect("login"); return; } %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Panel principal - StreamingGestor</title>
    <link href="https://fonts.googleapis.com/icon?family=Material+Icons" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/materialize/1.0.0/css/materialize.min.css">
    <link rel="stylesheet" href="css/styles.css">
</head>
<body>
    <%@include file="includes/navbar.jsp"%>
    <div class="container section">
        <h4 class="section-title">Panel principal</h4>
        <p>Bienvenido al módulo web codificado con JSP, Servlets, JDBC y Materialize.</p>
        <div class="row">
            <div class="col s12 m4"><a href="clientes" class="btn-large indigo full-width">Gestionar clientes</a></div>
            <div class="col s12 m4"><a href="servicios" class="btn-large purple full-width">Gestionar servicios</a></div>
            <div class="col s12 m4"><a href="suscripciones" class="btn-large teal full-width">Registrar suscripción</a></div>
        </div>
    </div>
</body>
</html>
