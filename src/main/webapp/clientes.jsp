<%@page import="java.util.List"%>
<%@page import="com.streaminggestor.model.Cliente"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<% if(session.getAttribute("usuario") == null){ response.sendRedirect("login"); return; } %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Clientes - StreamingGestor</title>
    <link href="https://fonts.googleapis.com/icon?family=Material+Icons" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/materialize/1.0.0/css/materialize.min.css">
    <link rel="stylesheet" href="css/styles.css">
</head>
<body>
    <%@include file="includes/navbar.jsp"%>
    <div class="container section">
        <h4 class="section-title">Registro y consulta de clientes</h4>
        <% if(request.getAttribute("mensaje") != null){ %><div class="card-panel red lighten-4"><%= request.getAttribute("mensaje") %></div><% } %>
        <% if(request.getAttribute("exito") != null){ %><div class="card-panel green lighten-4"><%= request.getAttribute("exito") %></div><% } %>
        <div class="card main-card"><div class="card-content">
            <form method="post" action="clientes">
                <div class="row">
                    <div class="input-field col s12 m4"><input name="nombres" id="nombres" required><label for="nombres" class="active">Nombres</label></div>
                    <div class="input-field col s12 m4"><input name="apellidos" id="apellidos" required><label for="apellidos" class="active">Apellidos</label></div>
                    <div class="input-field col s12 m4"><input name="cedula" id="cedula" required><label for="cedula" class="active">Cédula</label></div>
                    <div class="input-field col s12 m4"><input name="correo" id="correo" type="email" required><label for="correo" class="active">Correo</label></div>
                    <div class="input-field col s12 m4"><input name="telefono" id="telefono" required><label for="telefono" class="active">Teléfono</label></div>
                    <div class="input-field col s12 m4"><input name="fechaNacimiento" id="fechaNacimiento" type="date" required><label for="fechaNacimiento" class="active">Fecha de nacimiento</label></div>
                </div>
                <button type="submit" class="btn teal">Registrar cliente</button>
            </form>
        </div></div>
        <div class="card table-card"><div class="card-content">
            <span class="card-title">Listado de clientes</span>
            <table class="striped responsive-table">
                <thead><tr><th>ID</th><th>Nombre</th><th>Cédula</th><th>Correo</th><th>Teléfono</th><th>Fecha nacimiento</th></tr></thead>
                <tbody>
                <%
                    List<Cliente> clientes = (List<Cliente>) request.getAttribute("clientes");
                    if(clientes != null){
                        for(Cliente c : clientes){
                %>
                    <tr><td><%=c.getId()%></td><td><%=c.getNombres()%> <%=c.getApellidos()%></td><td><%=c.getCedula()%></td><td><%=c.getCorreo()%></td><td><%=c.getTelefono()%></td><td><%=c.getFechaNacimiento()%></td></tr>
                <%      }
                    }
                %>
                </tbody>
            </table>
        </div></div>
    </div>
</body>
</html>
