package cr.ac.funeraria;

import java.math.BigDecimal;

// Una linea del contrato: un servicio con su cantidad y subtotal
public class ContratoServicio {

    private final String nombre;
    private final int cantidad;
    private final BigDecimal precioUnitario;
    private final BigDecimal subtotal;

    public ContratoServicio(String nombre, int cantidad, BigDecimal precioUnitario, BigDecimal subtotal) {
        this.nombre = nombre;
        this.cantidad = cantidad;
        this.precioUnitario = precioUnitario;
        this.subtotal = subtotal;
    }

    public String getNombre() { return nombre; }
    public int getCantidad() { return cantidad; }
    public BigDecimal getPrecioUnitario() { return precioUnitario; }
    public BigDecimal getSubtotal() { return subtotal; }
}
