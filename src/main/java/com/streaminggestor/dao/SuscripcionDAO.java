package com.streaminggestor.dao;

import com.streaminggestor.config.ConexionBD;
import com.streaminggestor.model.Suscripcion;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class SuscripcionDAO {
    public boolean registrar(int clienteId, int servicioId, String fechaInicio, String fechaVencimiento, String estadoPago, String observacion) throws SQLException {
        String sql = "INSERT INTO suscripciones(cliente_id, servicio_id, fecha_inicio, fecha_vencimiento, estado_pago, observacion) VALUES (?, ?, ?, ?, ?, ?)";
        try (Connection con = ConexionBD.obtenerConexion(); PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, clienteId);
            ps.setInt(2, servicioId);
            ps.setString(3, fechaInicio);
            ps.setString(4, fechaVencimiento);
            ps.setString(5, estadoPago);
            ps.setString(6, observacion);
            return ps.executeUpdate() > 0;
        }
    }

    public List<Suscripcion> listar() throws SQLException {
        List<Suscripcion> lista = new ArrayList<>();
        String sql = "SELECT s.id, CONCAT(c.nombres, ' ', c.apellidos) AS cliente, CONCAT(se.nombre, ' - ', se.plan) AS servicio, "
                + "s.fecha_inicio, s.fecha_vencimiento, s.estado_pago, s.observacion "
                + "FROM suscripciones s "
                + "INNER JOIN clientes c ON s.cliente_id = c.id "
                + "INNER JOIN servicios se ON s.servicio_id = se.id "
                + "ORDER BY s.id DESC";
        try (Connection con = ConexionBD.obtenerConexion(); PreparedStatement ps = con.prepareStatement(sql); ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                Suscripcion s = new Suscripcion();
                s.setId(rs.getInt("id"));
                s.setCliente(rs.getString("cliente"));
                s.setServicio(rs.getString("servicio"));
                s.setFechaInicio(rs.getString("fecha_inicio"));
                s.setFechaVencimiento(rs.getString("fecha_vencimiento"));
                s.setEstadoPago(rs.getString("estado_pago"));
                s.setObservacion(rs.getString("observacion"));
                lista.add(s);
            }
        }
        return lista;
    }
}
