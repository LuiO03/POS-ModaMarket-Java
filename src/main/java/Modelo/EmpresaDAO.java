package Modelo;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.SQLException;
import java.sql.ResultSet;

public class EmpresaDAO {
    Connection con;
    Conexion cn = new Conexion();
    PreparedStatement ps;
    ResultSet rs;
    
    //En ColumnLabel debe escribirse los datos de la base de datos tal cual están escritos
    public Empresa BuscarDatos(){
        Empresa emp = new Empresa();
        String sql = "SELECT * FROM empresa";
        try {
            con = cn.getConnection();
            ps = con.prepareStatement(sql);
            rs = ps.executeQuery();
            if (rs.next()) {
                emp.setId(rs.getInt("id"));
                emp.setNombre(rs.getString("nombre"));
                emp.setRuc(rs.getInt("ruc"));
                emp.setTelefono(rs.getInt("telefono"));
                emp.setDireccion(rs.getString("direccion"));
                emp.setRazon(rs.getString("razon"));
            }
        } catch (Exception e) {
            System.out.println(e.toString());
        }
        return emp;
    }
    
    public boolean ModificarDatos(Empresa config){
        String sql = "UPDATE empresa SET ruc=?, nombre=?, telefono=?, direccion=?, razon=? WHERE id=?";
        try {
            ps = con.prepareStatement(sql);   
            ps.setInt(1, config.getRuc());
            ps.setString(2, config.getNombre());
            ps.setInt(3, config.getTelefono());
            ps.setString(4, config.getDireccion());
            ps.setString(5, config.getRazon());
            ps.setInt(6, config.getId());
            ps.execute();
            return true;
        } catch (SQLException e) {
            System.out.println(e.toString());
            return false;
        }finally{
            try {
                con.close();
            } catch (SQLException e) {
                System.out.println(e.toString());
            }
        }
    }
}

