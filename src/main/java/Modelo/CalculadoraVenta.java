/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package Modelo;

/**
 *
 * @author Notebook Lenovo
 */
public class CalculadoraVenta {
    
    public static double calcularTotalPagar(double[] valores) {
        double totalPagar = 0.00;
        
        for (double valor : valores) {
            totalPagar += valor;
        }
        
        return totalPagar;
    }

    public static double calcularDescuento(double totalPagar) {
        if (totalPagar > 100) {
            return totalPagar * 0.1;
        } else {
            return 0.0;
        }
    }

    public static double calcularIgv(double totalPagar) {
        return totalPagar * 0.18;
    }

    public static double calcularPrecioOp(double totalPagar, double igv) {
        return totalPagar - igv;
    }
}
