package com.streaminggestor.dao;

import com.streaminggestor.config.ConexionBD;
import com.streaminggestor.model.Cliente;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class ClienteDAO {
    public boolean existeCliente(String cedula, String correo) throws SQLException {
        String sql = "SELECT id FROM clientes WHERE cedula = ? OR correo = ?";
        try (Connection con = ConexionBD.obtenerConexion(); PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, cedula);
            ps.setString(2, correo);
            try (ResultSet rs = ps.executeQuery()) {
                return rs.next();
            }
        }
    }

    public boolean registrar(Cliente cliente) throws SQLException {
        if (existeCliente(cliente.getCedula(), cliente.getCorreo())) {
            return false;
        }
        String sql = "INSERT INTO clientes(nombres, apellidos, cedula, correo, telefono, fecha_nacimiento) VALUES (?, ?, ?, ?, ?, ?)";
        try (Connection con = ConexionBD.obtenerConexion(); PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, cliente.getNombres());
            ps.setString(2, cliente.getApellidos());
            ps.setString(3, cliente.getCedula());
            ps.setString(4, cliente.getCorreo());
            ps.setString(5, cliente.getTelefono());
            ps.setString(6, cliente.getFechaNacimiento());
            return ps.executeUpdate() > 0;
        }
    }

    public List<Cliente> listar() throws SQLException {
        List<Cliente> lista = new ArrayList<>();
        String sql = "SELECT id, nombres, apellidos, cedula, correo, telefono, fecha_nacimiento FROM clientes ORDER BY id DESC";
        try (Connection con = ConexionBD.obtenerConexion(); PreparedStatement ps = con.prepareStatement(sql); ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                Cliente c = new Cliente();
                c.setId(rs.getInt("id"));
                c.setNombres(rs.getString("nombres"));
                c.setApellidos(rs.getString("apellidos"));
                c.setCedula(rs.getString("cedula"));
                c.setCorreo(rs.getString("correo"));
                c.setTelefono(rs.getString("telefono"));
                c.setFechaNacimiento(rs.getString("fecha_nacimiento"));
                lista.add(c);
            }
        }
        return lista;
    }
}
