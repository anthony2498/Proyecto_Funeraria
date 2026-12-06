package cr.ac.funeraria;

import java.math.BigDecimal;
import java.time.LocalDate;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;
import org.springframework.format.annotation.DateTimeFormat;
import org.springframework.web.bind.annotation.PathVariable;

@Controller
public class PantallasController {

    private final ClienteService clienteService;
    private final ServicioService servicioService;
    private final FallecidoService fallecidoService;
    private final ProveedorService proveedorService;

    public PantallasController(ClienteService clienteService, ServicioService servicioService,
            FallecidoService fallecidoService, ProveedorService proveedorService) {
        this.clienteService = clienteService;
        this.servicioService = servicioService;
        this.fallecidoService = fallecidoService;
        this.proveedorService = proveedorService;
    }

    private void datosBase(Model model, String pagina) {
        model.addAttribute("actual", pagina);
    }

    @GetMapping("/")
    public String inicio(Model model) {
        datosBase(model, "inicio");
        model.addAttribute("totalClientes", clienteService.getTotal());
        model.addAttribute("totalServicios", servicioService.getTotal());
        model.addAttribute("totalFallecidos", fallecidoService.getTotal());
        return "inicio";
    }

    @GetMapping("/clientes")
    public String clientes(Model model) {
        datosBase(model, "clientes");
        model.addAttribute("clientes", clienteService.getClientes());
        return "clientes";
    }

    @GetMapping("/clientes/editar/{id}")
    public String editarCliente(@PathVariable Long id, Model model) {
        datosBase(model, "clientes");
        model.addAttribute("clientes", clienteService.getClientes());
        model.addAttribute("edicion", clienteService.buscar(id));
        return "clientes";
    }

    @PostMapping("/clientes/actualizar")
    public String actualizarCliente(@RequestParam Long id, @RequestParam String cedula, @RequestParam String nombre, @RequestParam String telefono, @RequestParam(defaultValue = "") String correo, @RequestParam(defaultValue = "") String direccion, @RequestParam String estado, RedirectAttributes mensaje) {
        try {
            clienteService.actualizar(id, cedula, nombre, telefono, correo, direccion, estado);
            mensaje.addFlashAttribute("mensaje", "Cliente actualizado correctamente.");
        } catch (Exception e) {
            mensaje.addFlashAttribute("error", "No se pudo actualizar: la cédula ya existe o los datos no son válidos.");
        }
        return "redirect:/clientes";
    }

    @PostMapping("/clientes/guardar")
    public String guardarCliente(@RequestParam String cedula, @RequestParam String nombre, @RequestParam String telefono, @RequestParam(defaultValue = "") String correo, @RequestParam(defaultValue = "") String direccion, RedirectAttributes mensaje) {
        if (clienteService.existeCedula(cedula)) {
            mensaje.addFlashAttribute("error", "La cédula ya está registrada.");
            return "redirect:/clientes";
        }
        clienteService.guardar(cedula, nombre, telefono, correo, direccion);
        mensaje.addFlashAttribute("mensaje", "Cliente guardado en Oracle.");
        return "redirect:/clientes";
    }

    @GetMapping("/servicios")
    public String servicios(Model model) {
        datosBase(model, "servicios");
        model.addAttribute("servicios", servicioService.getServicios());
        return "servicios";
    }

    @GetMapping("/fallecidos")
    public String fallecidos(Model model) {
        datosBase(model, "fallecidos");
        model.addAttribute("fallecidos", fallecidoService.getFallecidos());
        model.addAttribute("clientes", clienteService.getClientes());
        return "fallecidos";
    }

    @PostMapping("/fallecidos/guardar")
    public String guardarFallecido(@RequestParam String cedula, @RequestParam String nombre, @RequestParam @DateTimeFormat(iso = DateTimeFormat.ISO.DATE) LocalDate fecha, @RequestParam(defaultValue = "") String lugar, @RequestParam(defaultValue = "") String causa, @RequestParam Long clienteId, RedirectAttributes mensaje) {
        if (fallecidoService.existeCedula(cedula)) {
            mensaje.addFlashAttribute("error", "La cédula ya está registrada.");
            return "redirect:/fallecidos";
        }
        if (!clienteService.existeId(clienteId)) {
            mensaje.addFlashAttribute("error", "El cliente seleccionado no existe.");
            return "redirect:/fallecidos";
        }
        fallecidoService.guardar(cedula, nombre, fecha, lugar, causa, clienteId);
        mensaje.addFlashAttribute("mensaje", "Fallecido guardado en Oracle.");
        return "redirect:/fallecidos";
    }

    @GetMapping("/clientes/eliminar/{id}")
    public String eliminarCliente(
            @PathVariable Long id,
            RedirectAttributes mensaje) {

        clienteService.eliminar(id);

        mensaje.addFlashAttribute(
                "mensaje",
                "Cliente eliminado correctamente."
        );

        return "redirect:/clientes";
    }

    @GetMapping("/fallecidos/editar/{id}")
    public String editarFallecido(@PathVariable Long id, Model model) {
        datosBase(model, "fallecidos");
        model.addAttribute("fallecidos", fallecidoService.getFallecidos());
        model.addAttribute("clientes", clienteService.getClientes());
        model.addAttribute("edicion", fallecidoService.buscar(id));
        return "fallecidos";
    }

    @PostMapping("/fallecidos/actualizar")
    public String actualizarFallecido(@RequestParam Long id, @RequestParam String cedula, @RequestParam String nombre,
            @RequestParam @DateTimeFormat(iso = DateTimeFormat.ISO.DATE) LocalDate fecha,
            @RequestParam(defaultValue = "") String lugar, @RequestParam(defaultValue = "") String causa,
            @RequestParam Long clienteId, RedirectAttributes mensaje) {
        try {
            fallecidoService.actualizar(id, cedula, nombre, fecha, lugar, causa, clienteId);
            mensaje.addFlashAttribute("mensaje", "Registro actualizado.");
        } catch (RuntimeException e) {
            mensaje.addFlashAttribute("error", e.getMessage());
        }
        return "redirect:/fallecidos";
    }

    @GetMapping("/fallecidos/eliminar/{id}")
    public String eliminarFallecido(
            @PathVariable Long id,
            RedirectAttributes mensaje) {

        fallecidoService.eliminar(id);

        mensaje.addFlashAttribute(
                "mensaje",
                "Fallecido eliminado correctamente."
        );

        return "redirect:/fallecidos";
    }

    @GetMapping("/servicios/editar/{id}")
    public String editarServicio(@PathVariable Long id, Model model) {
        datosBase(model, "servicios");
        model.addAttribute("servicios", servicioService.getServicios());
        model.addAttribute("edicion", servicioService.buscar(id));
        return "servicios";
    }

    @PostMapping("/servicios/guardar")
    public String guardarServicio(@RequestParam String nombre, @RequestParam(defaultValue = "") String descripcion,
            @RequestParam BigDecimal precio, RedirectAttributes mensaje) {
        try {
            servicioService.guardar(nombre, descripcion, precio);
            mensaje.addFlashAttribute("mensaje", "Servicio guardado en Oracle.");
        } catch (RuntimeException e) {
            mensaje.addFlashAttribute("error", e.getMessage());
        }
        return "redirect:/servicios";
    }

    @PostMapping("/servicios/actualizar")
    public String actualizarServicio(@RequestParam Long id, @RequestParam String nombre,
            @RequestParam(defaultValue = "") String descripcion, @RequestParam BigDecimal precio,
            @RequestParam String estado, RedirectAttributes mensaje) {
        try {
            servicioService.actualizar(id, nombre, descripcion, precio, estado);
            mensaje.addFlashAttribute("mensaje", "Servicio actualizado.");
        } catch (RuntimeException e) {
            mensaje.addFlashAttribute("error", e.getMessage());
        }
        return "redirect:/servicios";
    }

    @GetMapping("/servicios/eliminar/{id}")
    public String eliminarServicio(@PathVariable Long id, RedirectAttributes mensaje) {
        try {
            servicioService.eliminar(id);
            mensaje.addFlashAttribute("mensaje", "Servicio eliminado.");
        } catch (RuntimeException e) {
            mensaje.addFlashAttribute("error", e.getMessage());
        }
        return "redirect:/servicios";
    }
    // Busca un cliente por ID y muestra sus datos en un panel de solo lectura
    @GetMapping("/clientes/consultar")
    public String consultarCliente(@RequestParam Long id, Model model) {
        datosBase(model, "clientes");
        model.addAttribute("clientes", clienteService.getClientes());
        Cliente c = clienteService.buscar(id);
        if (c == null) {
            model.addAttribute("errorConsulta", "No existe un cliente con el ID " + id);
        } else {
            model.addAttribute("consulta", c);
        }
        return "clientes";
    }

    // Busca un fallecido por ID y muestra sus datos en un panel de solo lectura
    @GetMapping("/fallecidos/consultar")
    public String consultarFallecido(@RequestParam Long id, Model model) {
        datosBase(model, "fallecidos");
        model.addAttribute("fallecidos", fallecidoService.getFallecidos());
        model.addAttribute("clientes", clienteService.getClientes());
        Fallecido f = fallecidoService.buscar(id);
        if (f == null) {
            model.addAttribute("errorConsulta", "No existe un fallecido con el ID " + id);
        } else {
            model.addAttribute("consulta", f);
            model.addAttribute("responsable", clienteService.buscar(f.getClienteId()).getNombre());
        }
        return "fallecidos";
    }

    // Muestra la tabla de proveedores
    @GetMapping("/proveedores")
    public String proveedores(Model model) {
        datosBase(model, "proveedores");
        model.addAttribute("proveedores", proveedorService.getProveedores());
        return "proveedores";
    }

    // Busca un proveedor por ID y muestra el resultado en la misma pagina
    @GetMapping("/proveedores/consultar")
    public String consultarProveedor(@RequestParam Long id, Model model) {
        datosBase(model, "proveedores");
        model.addAttribute("proveedores", proveedorService.getProveedores());
        Proveedor p = proveedorService.buscar(id);
        if (p == null) {
            model.addAttribute("errorConsulta", "No existe un proveedor con ese ID.");
        } else {
            model.addAttribute("consulta", p);
        }
        return "proveedores";
    }

    // Muestra la pagina con el formulario lleno para editar
    @GetMapping("/proveedores/editar/{id}")
    public String editarProveedor(@PathVariable Long id, Model model) {
        datosBase(model, "proveedores");
        model.addAttribute("proveedores", proveedorService.getProveedores());
        model.addAttribute("edicion", proveedorService.buscar(id));
        return "proveedores";
    }

    // Recibe el formulario y llama a PAQ_PROVEEDORES.PRO_INSERTAR
    @PostMapping("/proveedores/guardar")
    public String guardarProveedor(@RequestParam String nombre, @RequestParam String telefono,
            @RequestParam(defaultValue = "") String correo, RedirectAttributes mensaje) {
        try {
            proveedorService.guardar(nombre, telefono, correo);
            mensaje.addFlashAttribute("mensaje", "Proveedor guardado en Oracle.");
        } catch (Exception e) {
            mensaje.addFlashAttribute("error", "No se pudo guardar: el nombre ya existe o los datos no son válidos.");
        }
        return "redirect:/proveedores";
    }

    // Recibe el formulario de edicion y llama a PAQ_PROVEEDORES.PRO_ACTUALIZAR
    @PostMapping("/proveedores/actualizar")
    public String actualizarProveedor(@RequestParam Long id, @RequestParam String nombre,
            @RequestParam String telefono, @RequestParam(defaultValue = "") String correo,
            @RequestParam String estado, RedirectAttributes mensaje) {
        try {
            proveedorService.actualizar(id, nombre, telefono, correo, estado);
            mensaje.addFlashAttribute("mensaje", "Proveedor actualizado correctamente.");
        } catch (Exception e) {
            mensaje.addFlashAttribute("error", "No se pudo actualizar: el nombre ya existe o los datos no son válidos.");
        }
        return "redirect:/proveedores";
    }

    // Llama a PAQ_PROVEEDORES.PRO_ELIMINAR
    @GetMapping("/proveedores/eliminar/{id}")
    public String eliminarProveedor(@PathVariable Long id, RedirectAttributes mensaje) {
        try {
            proveedorService.eliminar(id);
            mensaje.addFlashAttribute("mensaje", "Proveedor eliminado correctamente.");
        } catch (Exception e) {
            mensaje.addFlashAttribute("error", "No se puede eliminar: el proveedor tiene compras relacionadas.");
        }
        return "redirect:/proveedores";
    }
}