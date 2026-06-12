package com.streaminggestor.servlet;

import com.streaminggestor.dao.ClienteDAO;
import com.streaminggestor.dao.ServicioDAO;
import com.streaminggestor.dao.SuscripcionDAO;
import java.io.IOException;
import java.sql.SQLException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet(name = "SuscripcionServlet", urlPatterns = {"/suscripciones"})
public class SuscripcionServlet extends HttpServlet {
    private final SuscripcionDAO suscripcionDAO = new SuscripcionDAO();
    private final ClienteDAO clienteDAO = new ClienteDAO();
    private final ServicioDAO servicioDAO = new ServicioDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        cargarDatos(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        try {
            int clienteId = Integer.parseInt(request.getParameter("clienteId"));
            int servicioId = Integer.parseInt(request.getParameter("servicioId"));
            String fechaInicio = request.getParameter("fechaInicio");
            String fechaVencimiento = request.getParameter("fechaVencimiento");
            String estadoPago = request.getParameter("estadoPago");
            String observacion = request.getParameter("observacion");
            boolean guardado = suscripcionDAO.registrar(clienteId, servicioId, fechaInicio, fechaVencimiento, estadoPago, observacion);
            request.setAttribute(guardado ? "exito" : "mensaje", guardado ? "Suscripción registrada correctamente." : "No se pudo registrar la suscripción.");
            cargarDatos(request, response);
        } catch (SQLException | NumberFormatException ex) {
            request.setAttribute("mensaje", "Error al registrar la suscripción: " + ex.getMessage());
            request.getRequestDispatcher("error.jsp").forward(request, response);
        }
    }

    private void cargarDatos(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        try {
            request.setAttribute("clientes", clienteDAO.listar());
            request.setAttribute("servicios", servicioDAO.listar());
            request.setAttribute("suscripciones", suscripcionDAO.listar());
            request.getRequestDispatcher("suscripciones.jsp").forward(request, response);
        } catch (SQLException ex) {
            request.setAttribute("mensaje", "Error al cargar datos: " + ex.getMessage());
            request.getRequestDispatcher("error.jsp").forward(request, response);
        }
    }
}
