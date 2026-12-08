package cr.ac.funeraria;

import java.math.BigDecimal;
import java.util.List;
import org.springframework.stereotype.Service;

@Service
public class ServicioService {

    private final FuneRepository repo;

    public ServicioService(FuneRepository repo) {
        this.repo = repo;
    }

    public List<Servicio> getServicios() {
        return repo.listarServicios();
    }

    public long getTotal() {
        return repo.listarServicios().size();
    }

    public Servicio buscar(Long id) {
        return repo.obtenerServicio(id);
    }

    public void guardar(String nombre, String descripcion, BigDecimal precio) {
        repo.insertarServicio(nombre, descripcion, precio);
    }

    public void actualizar(Long id, String nombre, String descripcion, BigDecimal precio, String estado) {
        repo.actualizarServicio(id, nombre, descripcion, precio, estado);
    }

    public void eliminar(Long id) {
        repo.eliminarServicio(id);
    }

    // Contrata un servicio: llama a PAQ_CONTRATACION.PRO_CONTRATAR_SERVICIO
    public void contratar(Long idFallecido, Long idServicio, int cantidad) {
        repo.contratarServicio(idFallecido, idServicio, cantidad);
    }
}
