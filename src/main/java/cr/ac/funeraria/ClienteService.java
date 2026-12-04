package cr.ac.funeraria;

import java.util.List;
import org.springframework.stereotype.Service;

@Service
public class ClienteService {

    private final FuneRepository repo;

    public ClienteService(FuneRepository repo) {
        this.repo = repo;
    }

    public List<Cliente> getClientes() {
        return repo.listarClientes();
    }

    public long getTotal() {
        return repo.listarClientes().size();
    }

    public Cliente buscar(Long id) {
        return repo.obtenerCliente(id);
    }

    public boolean existeCedula(String cedula) {
        return repo.listarClientes().stream()
                .anyMatch(c -> cedula.equals(c.getCedula()));
    }
        
    public boolean existeId(Long id) {
        return repo.obtenerCliente(id) != null;
    }

    public void guardar(String cedula, String nombre, String telefono, String correo, String direccion) {
        repo.insertarCliente(cedula, nombre, telefono, correo, direccion);
    }

    public void actualizar(Long id, String cedula, String nombre, String telefono, String correo, String direccion, String estado) {
        repo.actualizarCliente(id, cedula, nombre, telefono, correo, direccion, estado);
    }

    public void eliminar(Long id) {
        repo.eliminarCliente(id);
    }
}