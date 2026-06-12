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

@WebServlet(name = "RegistroUsuarioServlet", urlPatterns = {"/registrarse"})
public class RegistroUsuarioServlet extends HttpServlet {
    private final UsuarioDAO usuarioDAO = new UsuarioDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.getRequestDispatcher("registro.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        Usuario usuario = new Usuario();
        usuario.setNombre(request.getParameter("nombre"));
        usuario.setCorreo(request.getParameter("correo"));
        usuario.setClave(request.getParameter("clave"));
        usuario.setRol("Distribuidor");
        try {
            boolean guardado = usuarioDAO.registrar(usuario);
            if (guardado) {
                request.setAttribute("exito", "Usuario registrado correctamente. Ya puede iniciar sesión.");
            } else {
                request.setAttribute("mensaje", "El correo ya se encuentra registrado en el sistema.");
            }
            request.getRequestDispatcher("registro.jsp").forward(request, response);
        } catch (SQLException ex) {
            request.setAttribute("mensaje", "Error al registrar usuario: " + ex.getMessage());
            request.getRequestDispatcher("error.jsp").forward(request, response);
        }
    }
}
