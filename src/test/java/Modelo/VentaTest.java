/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/UnitTests/JUnit4TestClass.java to edit this template
 */
package Modelo;

import org.junit.After;
import org.junit.AfterClass;
import org.junit.Before;
import org.junit.BeforeClass;
import org.junit.Test;
import static org.junit.Assert.*;

/**
 *
 * @author Notebook Lenovo
 */
public class VentaTest {
    
    public VentaTest() {
    }
    
    @BeforeClass
    public static void setUpClass() {
    }
    
    @AfterClass
    public static void tearDownClass() {
    }
    
    @Before
    public void setUp() {
    }
    
    @After
    public void tearDown() {
    }

    @Test
    public void testCalcularTotalPagar() {
        double[] valores = {50.0, 30.0, 20.0};
        double resultado = CalculadoraVenta.calcularTotalPagar(valores);
        assertEquals(100.0, resultado, 0.01);
    }

    @Test
    public void testCalcularDescuento() {
        double totalPagar = 150.0;
        double resultado = CalculadoraVenta.calcularDescuento(totalPagar);
        assertEquals(15.0, resultado, 0.01);

        totalPagar = 90.0;
        resultado = CalculadoraVenta.calcularDescuento(totalPagar);
        assertEquals(0.0, resultado, 0.01);
    }

    @Test
    public void testCalcularIgv() {
        double totalPagar = 100.0;
        double resultado = CalculadoraVenta.calcularIgv(totalPagar);
        assertEquals(18.0, resultado, 0.01);
    }

    @Test
    public void testCalcularPrecioOp() {
        double totalPagar = 100.0;
        double igv = 18.0;
        double resultado = CalculadoraVenta.calcularPrecioOp(totalPagar, igv);
        assertEquals(82.0, resultado, 0.01);
    }
    
}
