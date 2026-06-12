<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>StreamingGestor - Página principal</title>
    <link href="https://fonts.googleapis.com/icon?family=Material+Icons" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/materialize/1.0.0/css/materialize.min.css">
    <link rel="stylesheet" href="css/styles.css">
</head>
<body>
    <%@include file="includes/navbar.jsp"%>
    <div class="brand-gradient hero">
        <div class="container">
            <h3><b>StreamingGestor</b></h3>
            <p class="flow-text">Sistema web para gestionar clientes, servicios de streaming, precios y suscripciones.</p>
            <a href="login" class="btn-large teal btn-rounded">Ingresar al sistema</a>
            <a href="registrarse" class="btn-large white indigo-text btn-rounded">Registrarse</a>
        </div>
    </div>
    <div class="container section">
        <div class="row">
            <div class="col s12 m4"><div class="card main-card"><div class="card-content"><i class="material-icons indigo-text">people</i><span class="card-title">Clientes</span><p>Registra y consulta clientes evitando duplicidad de cédula o correo.</p></div></div></div>
            <div class="col s12 m4"><div class="card main-card"><div class="card-content"><i class="material-icons purple-text">subscriptions</i><span class="card-title">Servicios</span><p>Administra plataformas, planes, precios y estado del servicio.</p></div></div></div>
            <div class="col s12 m4"><div class="card main-card"><div class="card-content"><i class="material-icons teal-text">event_available</i><span class="card-title">Suscripciones</span><p>Registra el proceso principal del proyecto y controla vencimientos.</p></div></div></div>
        </div>
    </div>
</body>
</html>
