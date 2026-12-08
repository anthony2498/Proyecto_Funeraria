package cr.ac.funeraria;

import java.math.BigDecimal;
import java.time.LocalDate;

// Un contrato tal como lo devuelve PAQ_CONSULTAS_CONTRATOS.PRO_LISTAR_CONTRATOS
public class Contrato {

    private final Long id;
    private final String numero;
    private final String cliente;
    private final String fallecido;
    private final LocalDate fecha;
    private final BigDecimal total;
    private final BigDecimal adelanto;
    private final BigDecimal saldo;
    private final String estado;

    public Contrato(Long id, String numero, String cliente, String fallecido, LocalDate fecha,
            BigDecimal total, BigDecimal adelanto, BigDecimal saldo, String estado) {
        this.id = id;
        this.numero = numero;
        this.cliente = cliente;
        this.fallecido = fallecido;
        this.fecha = fecha;
        this.total = total;
        this.adelanto = adelanto;
        this.saldo = saldo;
        this.estado = estado;
    }

    public Long getId() { return id; }
    public String getNumero() { return numero; }
    public String getCliente() { return cliente; }
    public String getFallecido() { return fallecido; }
    public LocalDate getFecha() { return fecha; }
    public BigDecimal getTotal() { return total; }
    public BigDecimal getAdelanto() { return adelanto; }
    public BigDecimal getSaldo() { return saldo; }
    public String getEstado() { return estado; }
}
