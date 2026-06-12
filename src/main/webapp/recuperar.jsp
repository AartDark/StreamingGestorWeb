<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Recuperar contraseña</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/materialize/1.0.0/css/materialize.min.css">
    <link rel="stylesheet" href="css/styles.css">
</head>
<body>
    <%@include file="includes/navbar.jsp"%>
    <div class="container section">
        <h4 class="section-title">Recuperar contraseña</h4>
        <% if(request.getAttribute("exito") != null){ %><div class="card-panel green lighten-4"><%= request.getAttribute("exito") %></div><% } %>
        <form action="recuperar" method="post" class="card main-card"><div class="card-content">
            <div class="input-field"><input id="correo" name="correo" type="email" required><label for="correo" class="active">Correo registrado</label></div>
            <button class="btn indigo" type="submit">Enviar instrucciones</button>
        </div></form>
    </div>
</body>
</html>
