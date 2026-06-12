<%@page import="java.util.List"%>
<%@page import="com.streaminggestor.model.Servicio"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<% if(session.getAttribute("usuario") == null){ response.sendRedirect("login"); return; } %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Servicios - StreamingGestor</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/materialize/1.0.0/css/materialize.min.css">
    <link rel="stylesheet" href="css/styles.css">
</head>
<body>
    <%@include file="includes/navbar.jsp"%>
    <div class="container section">
        <h4 class="section-title">Configuración de servicios y precios</h4>
        <% if(request.getAttribute("mensaje") != null){ %><div class="card-panel red lighten-4"><%= request.getAttribute("mensaje") %></div><% } %>
        <% if(request.getAttribute("exito") != null){ %><div class="card-panel green lighten-4"><%= request.getAttribute("exito") %></div><% } %>
        <div class="card main-card"><div class="card-content">
            <form method="post" action="servicios">
                <div class="row">
                    <div class="input-field col s12 m3"><input name="nombre" id="nombre" required><label for="nombre" class="active">Servicio</label></div>
                    <div class="input-field col s12 m3"><input name="plan" id="plan" required><label for="plan" class="active">Plan</label></div>
                    <div class="input-field col s12 m2"><input name="precio" id="precio" type="number" min="0" step="0.01" required><label for="precio" class="active">Precio</label></div>
                    <div class="input-field col s12 m2"><input name="moneda" id="moneda" value="COP" required><label for="moneda" class="active">Moneda</label></div>
                    <div class="input-field col s12 m2"><select name="estado"><option value="Activo">Activo</option><option value="Inactivo">Inactivo</option></select><label>Estado</label></div>
                </div>
                <button type="submit" class="btn indigo">Guardar servicio</button>
            </form>
        </div></div>
        <div class="card table-card"><div class="card-content">
            <span class="card-title">Listado de servicios</span>
            <table class="striped responsive-table">
                <thead><tr><th>ID</th><th>Servicio</th><th>Plan</th><th>Precio</th><th>Moneda</th><th>Estado</th></tr></thead>
                <tbody>
                <%
                    List<Servicio> servicios = (List<Servicio>) request.getAttribute("servicios");
                    if(servicios != null){
                        for(Servicio s : servicios){
                %>
                    <tr><td><%=s.getId()%></td><td><%=s.getNombre()%></td><td><%=s.getPlan()%></td><td><%=s.getPrecio()%></td><td><%=s.getMoneda()%></td><td><span class="badge-soft"><%=s.getEstado()%></span></td></tr>
                <%      }
                    }
                %>
                </tbody>
            </table>
        </div></div>
    </div>
    <script src="https://cdnjs.cloudflare.com/ajax/libs/materialize/1.0.0/js/materialize.min.js"></script>
    <script>document.addEventListener('DOMContentLoaded', function(){ M.FormSelect.init(document.querySelectorAll('select')); });</script>
</body>
</html>
