package com.streaminggestor.servlet;

import com.streaminggestor.dao.UsuarioDAO;
import com.streaminggestor.model.Usuario;
import java.io.IOException;
import java.sql.SQLException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet(name = "LoginServlet", urlPatterns = {"/login"})
public class LoginServlet extends HttpServlet {
    private final UsuarioDAO usuarioDAO = new UsuarioDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.getRequestDispatcher("login.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String correo = request.getParameter("correo");
        String clave = request.getParameter("clave");

        if (correo != null) {
            correo = correo.trim();
            if (correo.equalsIgnoreCase("admin")) {
                correo = "admin@streaminggestor.com";
            }
        }
        if (clave != null) {
            clave = clave.trim();
        }
        try {
            Usuario usuario = usuarioDAO.validarAcceso(correo, clave);
            if (usuario != null) {
                HttpSession session = request.getSession();
                session.setAttribute("usuario", usuario);
                response.sendRedirect("dashboard.jsp");
            } else {
                request.setAttribute("mensaje", "Credenciales incorrectas. Verifique usuario y contraseña.");
                request.getRequestDispatcher("login.jsp").forward(request, response);
            }
        } catch (SQLException ex) {
            request.setAttribute("mensaje", "Error al validar el acceso: " + ex.getMessage());
            request.getRequestDispatcher("error.jsp").forward(request, response);
        }
    }
}
