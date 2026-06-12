package com.streaminggestor.servlet;

import com.streaminggestor.dao.ServicioDAO;
import com.streaminggestor.model.Servicio;
import java.io.IOException;
import java.sql.SQLException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet(name = "ServicioServlet", urlPatterns = {"/servicios"})
public class ServicioServlet extends HttpServlet {
    private final ServicioDAO servicioDAO = new ServicioDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        try {
            request.setAttribute("servicios", servicioDAO.listar());
            request.getRequestDispatcher("servicios.jsp").forward(request, response);
        } catch (SQLException ex) {
            request.setAttribute("mensaje", "Error al consultar servicios: " + ex.getMessage());
            request.getRequestDispatcher("error.jsp").forward(request, response);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        Servicio servicio = new Servicio();
        servicio.setNombre(request.getParameter("nombre"));
        servicio.setPlan(request.getParameter("plan"));
        servicio.setPrecio(Double.parseDouble(request.getParameter("precio")));
        servicio.setMoneda(request.getParameter("moneda"));
        servicio.setEstado(request.getParameter("estado"));
        try {
            boolean guardado = servicioDAO.registrar(servicio);
            if (guardado) {
                request.setAttribute("exito", "Servicio registrado correctamente.");
            } else {
                request.setAttribute("mensaje", "El servicio y plan ya se encuentran registrados.");
            }
            request.setAttribute("servicios", servicioDAO.listar());
            request.getRequestDispatcher("servicios.jsp").forward(request, response);
        } catch (SQLException ex) {
            request.setAttribute("mensaje", "Error al registrar servicio: " + ex.getMessage());
            request.getRequestDispatcher("error.jsp").forward(request, response);
        }
    }
}
