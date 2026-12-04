package cr.ac.funeraria;

import java.time.LocalDate;
import java.util.List;
import org.springframework.stereotype.Service;

@Service
public class FallecidoService {

    private final FuneRepository repo;

    public FallecidoService(FuneRepository repo) {
        this.repo = repo;
    }

    public List<Fallecido> getFallecidos() {
        return repo.listarFallecidos();
    }

    public long getTotal() {
        return repo.listarFallecidos().size();
    }

    public Fallecido buscar(Long id) {
        return repo.obtenerFallecido(id);
    }

    public boolean existeCedula(String cedula) {
        return repo.listarFallecidos().stream()
                .anyMatch(f -> cedula.equals(f.getCedula()));
    }

    public void guardar(String cedula, String nombre, LocalDate fecha, String lugar, String causa, Long clienteId) {
        repo.insertarFallecido(cedula, nombre, fecha, lugar, causa, clienteId);
    }

    public void actualizar(Long id, String cedula, String nombre, LocalDate fecha, String lugar, String causa, Long clienteId) {
        repo.actualizarFallecido(id, cedula, nombre, fecha, lugar, causa, clienteId);
    }

    public void eliminar(Long id) {
        repo.eliminarFallecido(id);
    }
}