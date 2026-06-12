<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Inicio de sesión - StreamingGestor</title>
    <link href="https://fonts.googleapis.com/icon?family=Material+Icons" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/materialize/1.0.0/css/materialize.min.css">
    <link rel="stylesheet" href="css/styles.css">
</head>
<body>
    <%@include file="includes/navbar.jsp"%>
    <div class="container">
        <div class="row">
            <div class="col s12 m6 offset-m3">
                <div class="card login-card">
                    <div class="card-content">
                        <span class="card-title center"><b>Inicio de sesión</b></span>
                        <p class="center grey-text">Acceso seguro al sistema StreamingGestor</p>
                        <% if(request.getAttribute("mensaje") != null){ %>
                            <div class="card-panel red lighten-4 red-text"><%= request.getAttribute("mensaje") %></div>
                        <% } %>
                        <form action="login" method="post">
                            <div class="input-field">
                                <i class="material-icons prefix">email</i>
                                <input id="correo" name="correo" type="text" autocomplete="username" required>
                                <label for="correo" class="active">Usuario o correo electrónico</label>
                            </div>
                            <div class="input-field">
                                <i class="material-icons prefix">lock</i>
                                <input id="clave" name="clave" type="password" autocomplete="current-password" required>
                                <label for="clave" class="active">Contraseña</label>
                            </div>
                            <button type="submit" class="btn indigo waves-effect waves-light full-width">Ingresar</button>
                            <br><br>
                            <a href="recuperar">¿Olvidó su contraseña?</a> | <a href="registrarse">Crear cuenta</a>
                        </form>
                    </div>
                </div>
            </div>
        </div>
    </div>
</body>
</html>
