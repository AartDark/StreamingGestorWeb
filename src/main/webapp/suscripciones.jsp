<%@page import="java.util.List"%>
<%@page import="com.streaminggestor.model.Cliente"%>
<%@page import="com.streaminggestor.model.Servicio"%>
<%@page import="com.streaminggestor.model.Suscripcion"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<% if(session.getAttribute("usuario") == null){ response.sendRedirect("login"); return; } %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Suscripciones - StreamingGestor</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/materialize/1.0.0/css/materialize.min.css">
    <link rel="stylesheet" href="css/styles.css">
</head>
<body>
    <%@include file="includes/navbar.jsp"%>
    <div class="container section">
        <h4 class="section-title">Registro del proceso principal: suscripción</h4>
        <% if(request.getAttribute("mensaje") != null){ %><div class="card-panel red lighten-4"><%= request.getAttribute("mensaje") %></div><% } %>
        <% if(request.getAttribute("exito") != null){ %><div class="card-panel green lighten-4"><%= request.getAttribute("exito") %></div><% } %>
        <div class="card main-card"><div class="card-content">
            <form method="post" action="suscripciones">
                <div class="row">
                    <div class="input-field col s12 m4">
                        <select name="clienteId" required>
                            <option value="" disabled selected>Seleccione cliente</option>
                            <% List<Cliente> clientes = (List<Cliente>) request.getAttribute("clientes"); if(clientes != null){ for(Cliente c: clientes){ %>
                                <option value="<%=c.getId()%>"><%=c.getNombres()%> <%=c.getApellidos()%></option>
                            <% }} %>
                        </select><label>Cliente</label>
                    </div>
                    <div class="input-field col s12 m4">
                        <select name="servicioId" required>
                            <option value="" disabled selected>Seleccione servicio</option>
                            <% List<Servicio> servicios = (List<Servicio>) request.getAttribute("servicios"); if(servicios != null){ for(Servicio s: servicios){ %>
                                <option value="<%=s.getId()%>"><%=s.getNombre()%> - <%=s.getPlan()%></option>
                            <% }} %>
                        </select><label>Servicio</label>
                    </div>
                    <div class="input-field col s12 m4"><select name="estadoPago"><option value="Pagado">Pagado</option><option value="Pendiente">Pendiente</option><option value="Vencido">Vencido</option></select><label>Estado pago</label></div>
                    <div class="input-field col s12 m4"><input type="date" name="fechaInicio" required><label class="active">Fecha inicio</label></div>
                    <div class="input-field col s12 m4"><input type="date" name="fechaVencimiento" required><label class="active">Fecha vencimiento</label></div>
                    <div class="input-field col s12 m4"><input name="observacion" id="observacion"><label for="observacion" class="active">Observación</label></div>
                </div>
                <button class="btn teal" type="submit">Registrar suscripción</button>
            </form>
        </div></div>
        <div class="card table-card"><div class="card-content">
            <span class="card-title">Suscripciones registradas</span>
            <table class="striped responsive-table">
                <thead><tr><th>ID</th><th>Cliente</th><th>Servicio</th><th>Inicio</th><th>Vencimiento</th><th>Estado</th><th>Observación</th></tr></thead>
                <tbody>
                <% List<Suscripcion> suscripciones = (List<Suscripcion>) request.getAttribute("suscripciones"); if(suscripciones != null){ for(Suscripcion s: suscripciones){ %>
                    <tr><td><%=s.getId()%></td><td><%=s.getCliente()%></td><td><%=s.getServicio()%></td><td><%=s.getFechaInicio()%></td><td><%=s.getFechaVencimiento()%></td><td><%=s.getEstadoPago()%></td><td><%=s.getObservacion()%></td></tr>
                <% }} %>
                </tbody>
            </table>
        </div></div>
    </div>
    <script src="https://cdnjs.cloudflare.com/ajax/libs/materialize/1.0.0/js/materialize.min.js"></script>
    <script>document.addEventListener('DOMContentLoaded', function(){ M.FormSelect.init(document.querySelectorAll('select')); });</script>
</body>
</html>
