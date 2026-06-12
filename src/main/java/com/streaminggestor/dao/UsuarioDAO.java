package com.streaminggestor.dao;

import com.streaminggestor.config.ConexionBD;
import com.streaminggestor.model.Usuario;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

public class UsuarioDAO {

    public Usuario validarAcceso(String correo, String clave) throws SQLException {
        String sql = "SELECT id, nombre, correo, clave, rol FROM usuarios WHERE correo = ? AND clave = ?";
        try (Connection con = ConexionBD.obtenerConexion();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, correo);
            ps.setString(2, clave);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return new Usuario(
                            rs.getInt("id"),
                            rs.getString("nombre"),
                            rs.getString("correo"),
                            rs.getString("clave"),
                            rs.getString("rol")
                    );
                }
            }
        }
        return null;
    }

    public boolean existeCorreo(String correo) throws SQLException {
        String sql = "SELECT id FROM usuarios WHERE correo = ?";
        try (Connection con = ConexionBD.obtenerConexion();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, correo);
            try (ResultSet rs = ps.executeQuery()) {
                return rs.next();
            }
        }
    }

    public boolean registrar(Usuario usuario) throws SQLException {
        if (existeCorreo(usuario.getCorreo())) {
            return false;
        }
        String sql = "INSERT INTO usuarios(nombre, correo, clave, rol) VALUES (?, ?, ?, ?)";
        try (Connection con = ConexionBD.obtenerConexion();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, usuario.getNombre());
            ps.setString(2, usuario.getCorreo());
            ps.setString(3, usuario.getClave());
            ps.setString(4, usuario.getRol());
            return ps.executeUpdate() > 0;
        }
    }
}
