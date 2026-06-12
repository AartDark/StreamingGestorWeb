<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Error - StreamingGestor</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/materialize/1.0.0/css/materialize.min.css">
    <link rel="stylesheet" href="css/styles.css">
</head>
<body>
    <%@include file="includes/navbar.jsp"%>
    <div class="container section">
        <div class="card-panel red lighten-4 red-text text-darken-4">
            <h5>Error del sistema</h5>
            <p><%= request.getAttribute("mensaje") != null ? request.getAttribute("mensaje") : "Se presentó un error inesperado." %></p>
            <a href="dashboard.jsp" class="btn red">Volver</a>
        </div>
    </div>
</body>
</html>
