package cr.ac.funeraria;

import java.util.List;
import org.springframework.stereotype.Service;

@Service
public class ProveedorService {

    private final FuneRepository repositorio;   // si tu clase se llama distinto, cambia el nombre

    public ProveedorService(FuneRepository repositorio) {
        this.repositorio = repositorio;
    }

    // Lista todos los proveedores para la tabla
    public List<Proveedor> getProveedores() {
        return repositorio.listarProveedores();
    }

    // Busca un proveedor por ID (null si no existe)
    public Proveedor buscar(Long id) {
        return repositorio.obtenerProveedor(id);
    }

    // Guarda un proveedor nuevo
    public void guardar(String nombre, String telefono, String correo) {
        repositorio.insertarProveedor(nombre, telefono, correo);
    }

    // Actualiza un proveedor existente
    public void actualizar(Long id, String nombre, String telefono, String correo, String estado) {
        repositorio.actualizarProveedor(id, nombre, telefono, correo, estado);
    }

    // Elimina un proveedor
    public void eliminar(Long id) {
        repositorio.eliminarProveedor(id);
    }
}