package com.streaminggestor.dao;

import com.streaminggestor.config.ConexionBD;
import com.streaminggestor.model.Servicio;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class ServicioDAO {
    public boolean existeServicio(String nombre, String plan) throws SQLException {
        String sql = "SELECT id FROM servicios WHERE nombre = ? AND plan = ?";
        try (Connection con = ConexionBD.obtenerConexion(); PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, nombre);
            ps.setString(2, plan);
            try (ResultSet rs = ps.executeQuery()) {
                return rs.next();
            }
        }
    }

    public boolean registrar(Servicio servicio) throws SQLException {
        if (existeServicio(servicio.getNombre(), servicio.getPlan())) {
            return false;
        }
        String sql = "INSERT INTO servicios(nombre, plan, precio, moneda, estado) VALUES (?, ?, ?, ?, ?)";
        try (Connection con = ConexionBD.obtenerConexion(); PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, servicio.getNombre());
            ps.setString(2, servicio.getPlan());
            ps.setDouble(3, servicio.getPrecio());
            ps.setString(4, servicio.getMoneda());
            ps.setString(5, servicio.getEstado());
            return ps.executeUpdate() > 0;
        }
    }

    public List<Servicio> listar() throws SQLException {
        List<Servicio> lista = new ArrayList<>();
        String sql = "SELECT id, nombre, plan, precio, moneda, estado FROM servicios ORDER BY id DESC";
        try (Connection con = ConexionBD.obtenerConexion(); PreparedStatement ps = con.prepareStatement(sql); ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                Servicio s = new Servicio();
                s.setId(rs.getInt("id"));
                s.setNombre(rs.getString("nombre"));
                s.setPlan(rs.getString("plan"));
                s.setPrecio(rs.getDouble("precio"));
                s.setMoneda(rs.getString("moneda"));
                s.setEstado(rs.getString("estado"));
                lista.add(s);
            }
        }
        return lista;
    }
}
