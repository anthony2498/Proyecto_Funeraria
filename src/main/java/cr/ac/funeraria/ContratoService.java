package cr.ac.funeraria;

import java.util.List;
import org.springframework.stereotype.Service;

@Service
public class ContratoService {

    private final FuneRepository repo;

    public ContratoService(FuneRepository repo) {
        this.repo = repo;
    }

    public List<Contrato> getContratos() {
        return repo.listarContratos();
    }

    // Busca un contrato dentro de la lista por su ID (null si no existe)
    public Contrato buscar(Long id) {
        for (Contrato c : repo.listarContratos()) {
            if (c.getId().equals(id)) {
                return c;
            }
        }
        return null;
    }

    public void editar(Long idContrato, String estado) {
        repo.editarContrato(idContrato, estado);
    }

    public void eliminar(Long idContrato) {
        repo.eliminarContrato(idContrato);
    }

    public List<ContratoServicio> getServicios(Long idContrato) {
        return repo.listarServiciosContrato(idContrato);
    }
}
