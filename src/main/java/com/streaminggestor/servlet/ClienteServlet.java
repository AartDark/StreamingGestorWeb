package com.streaminggestor.servlet;

import com.streaminggestor.dao.ClienteDAO;
import com.streaminggestor.model.Cliente;
import java.io.IOException;
import java.sql.SQLException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet(name = "ClienteServlet", urlPatterns = {"/clientes"})
public class ClienteServlet extends HttpServlet {
    private final ClienteDAO clienteDAO = new ClienteDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        try {
            request.setAttribute("clientes", clienteDAO.listar());
            request.getRequestDispatcher("clientes.jsp").forward(request, response);
        } catch (SQLException ex) {
            request.setAttribute("mensaje", "Error al consultar clientes: " + ex.getMessage());
            request.getRequestDispatcher("error.jsp").forward(request, response);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        Cliente cliente = new Cliente();
        cliente.setNombres(request.getParameter("nombres"));
        cliente.setApellidos(request.getParameter("apellidos"));
        cliente.setCedula(request.getParameter("cedula"));
        cliente.setCorreo(request.getParameter("correo"));
        cliente.setTelefono(request.getParameter("telefono"));
        cliente.setFechaNacimiento(request.getParameter("fechaNacimiento"));
        try {
            boolean guardado = clienteDAO.registrar(cliente);
            if (guardado) {
                request.setAttribute("exito", "Cliente registrado correctamente.");
            } else {
                request.setAttribute("mensaje", "No se registró el cliente porque la cédula o el correo ya existen.");
            }
            request.setAttribute("clientes", clienteDAO.listar());
            request.getRequestDispatcher("clientes.jsp").forward(request, response);
        } catch (SQLException ex) {
            request.setAttribute("mensaje", "Error al registrar cliente: " + ex.getMessage());
            request.getRequestDispatcher("error.jsp").forward(request, response);
        }
    }
}
