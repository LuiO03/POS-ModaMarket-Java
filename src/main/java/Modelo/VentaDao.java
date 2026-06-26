
package Modelo;

/**
 *
 * @author Luis
 */

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class VentaDao {
    
    Conexion cn = new Conexion();
    Connection con;
    PreparedStatement ps;
    ResultSet rs;
    int resultado;
    
    public int idVenta(){
        int id = 0;
        String sql = "SELECT MAX(id) FROM ventas";
        
        try {
            con = cn.getConnection();
            ps = con.prepareStatement(sql);
            rs = ps.executeQuery();
            
            if (rs.next()) {
                id = rs.getInt(1);
            }
        } catch (Exception e){
            System.out.println(e.toString());
        }
        return id;
    }
    
    public int RegitrarVenta(Venta vnta){
        String sql = "INSERT INTO ventas (cliente, vendedor, total, fecha) VALUES (?,?,?,?)";
        
        try {
            con = cn.getConnection();
            ps = con.prepareStatement(sql);
            ps.setString(1, vnta.getCliente());
            ps.setString(2, vnta.getVendedor());
            ps.setDouble(3, vnta.getTotal());
            ps.setString(4, vnta.getFecha());
            ps.execute();
        } catch (Exception e){
            System.out.println(e.toString());
        } finally{
            try {
                con.close();
            } catch (Exception e) {
                System.out.println(e.toString());
            }
        }
        return resultado;
    }
    
    public int registrarDetalle(Detalle objDetalle){
        
        String sql = "INSERT INTO detalle (cod_pro, cantidad, precio, id_venta) VALUES (?,?,?,?)";
        
        try {
            con = cn.getConnection();
            ps = con.prepareStatement(sql);
            ps.setString(1, objDetalle.getCodigoProducto());
            ps.setInt(2, objDetalle.getCantidad());
            ps.setDouble(3, objDetalle.getPrecio());
            ps.setInt(4, objDetalle.getId());
            ps.execute();
            
        }catch (Exception e){
            System.out.println(e.toString());
        } finally{
            try {
                con.close();
            } catch (Exception e) {
                System.out.println(e.toString());
            }
        }
        return resultado;
    }
    
    public boolean ActualizarStock(int cant, String cod){
        
        String sql = "UPDATE productos SET stock = ? WHERE codigo = ?";
        
        try {
            con = cn.getConnection();
            ps = con.prepareStatement(sql);
            
            ps.setInt(1, cant);
            ps.setString(2, cod);
            ps.execute();
            return true;
        }catch (Exception e){
            System.out.println(e.toString());
            return false;
        }
    }
    
    public List Listarventas(){
       List<Venta> ListaVenta = new ArrayList();
       String sql = "SELECT * FROM ventas";
       
       try {
           
           con = cn.getConnection();
           ps = con.prepareStatement(sql);
           rs = ps.executeQuery();
           
           while (rs.next()) {  
               
               Venta vent = new Venta();
               
               vent.setId(rs.getInt("id"));
               vent.setCliente(rs.getString("cliente"));
               vent.setVendedor(rs.getString("vendedor"));
               vent.setTotal(rs.getDouble("total"));
               vent.setFecha(rs.getString("fecha"));
               ListaVenta.add(vent);
           }
       } catch (SQLException e) {
           System.out.println(e.toString());
       }
       return ListaVenta;
    }
    
    public Venta BuscarVenta(int id){
        Venta cl = new Venta();
        String sql = "SELECT * FROM ventas WHERE id = ?";
        try {
            con = cn.getConnection();
            ps = con.prepareStatement(sql);
            ps.setInt(1, id);
            rs = ps.executeQuery();
            if (rs.next()) {
                cl.setId(rs.getInt("id"));
                cl.setCliente(rs.getString("cliente"));
                cl.setTotal(rs.getDouble("total"));
                cl.setVendedor(rs.getString("vendedor"));
            }
        } catch (SQLException e) {
            System.out.println(e.toString());
        }
        return cl;
    }
}
