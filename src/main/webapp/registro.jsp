<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Registro de usuario - StreamingGestor</title>
    <link href="https://fonts.googleapis.com/icon?family=Material+Icons" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/materialize/1.0.0/css/materialize.min.css">
    <link rel="stylesheet" href="css/styles.css">
</head>
<body>
    <%@include file="includes/navbar.jsp"%>
    <div class="container section">
        <h4 class="section-title">Registro de usuario</h4>
        <% if(request.getAttribute("mensaje") != null){ %><div class="card-panel red lighten-4"><%= request.getAttribute("mensaje") %></div><% } %>
        <% if(request.getAttribute("exito") != null){ %><div class="card-panel green lighten-4"><%= request.getAttribute("exito") %></div><% } %>
        <div class="card main-card"><div class="card-content">
            <form method="post" action="registrarse">
                <div class="row">
                    <div class="input-field col s12 m6"><input id="nombre" name="nombre" type="text" required><label for="nombre" class="active">Nombre completo</label></div>
                    <div class="input-field col s12 m6"><input id="correo" name="correo" type="email" required><label for="correo" class="active">Correo</label></div>
                    <div class="input-field col s12 m6"><input id="clave" name="clave" type="password" minlength="6" required><label for="clave" class="active">Contraseña</label></div>
                </div>
                <button type="submit" class="btn teal">Guardar usuario</button>
            </form>
        </div></div>
    </div>
</body>
</html>
