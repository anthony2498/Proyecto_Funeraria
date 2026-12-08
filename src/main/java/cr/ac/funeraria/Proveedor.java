package cr.ac.funeraria;

public class Proveedor {

    private final Long id;
    private final String nombre;
    private final String telefono;
    private final String correo;
    private final String estado;

    public Proveedor(Long id, String nombre, String telefono, String correo, String estado) {
        this.id = id;
        this.nombre = nombre;
        this.telefono = telefono;
        this.correo = correo;
        this.estado = estado;
    }

    public Long getId() { return id; }
    public String getNombre() { return nombre; }
    public String getTelefono() { return telefono; }
    public String getCorreo() { return correo; }
    public String getEstado() { return estado; }
}