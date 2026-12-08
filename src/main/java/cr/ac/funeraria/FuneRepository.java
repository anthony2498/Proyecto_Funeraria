package cr.ac.funeraria;

import java.math.BigDecimal;
import java.sql.CallableStatement;
import java.sql.Date;
import java.sql.ResultSet;
import java.sql.Types;
import java.time.LocalDate;
import java.util.ArrayList;
import java.util.List;
import org.hibernate.dialect.OracleTypes;
import org.springframework.jdbc.core.CallableStatementCallback;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Repository;

// Esta clase habla con Oracle. Solo llama a los paquetes, no tiene SQL de tablas.
@Repository
public class FuneRepository {

    // Herramienta de Spring para ejecutar cosas en Oracle
    private final JdbcTemplate jdbc;

    public FuneRepository(JdbcTemplate jdbc) {
        this.jdbc = jdbc;
    }

    // ============================ CLIENTES ============================

    // Llama a PRO_LISTAR_CLIENTES, que devuelve un cursor con todas las filas
    public List<Cliente> listarClientes() {
        return jdbc.execute("{call PAQ_CONSULTAS.PRO_LISTAR_CLIENTES(?)}",
                (CallableStatementCallback<List<Cliente>>) cs -> {
                    cs.registerOutParameter(1, Types.REF_CURSOR);   // el ? es de salida (cursor)
                    cs.execute();                                    // ejecuta el procedimiento
                    ResultSet rs = (ResultSet) cs.getObject(1);      // filas que devolvio Oracle
                    List<Cliente> lista = new ArrayList<>();
                    while (rs.next()) {                              // recorre fila por fila
                        lista.add(new Cliente(
                                rs.getLong("ID_CLIENTE"),
                                rs.getString("CEDULA"),
                                rs.getString("NOMBRE_COMPLETO"),
                                rs.getString("TELEFONO"),
                                rs.getString("CORREO"),
                                rs.getString("DIRECCION"),
                                rs.getString("ESTADO")));
                    }
                    return lista;
                });
    }

    // Llama a PRO_OBTENER_CLIENTE con un ID y devuelve un solo cliente (o null)
    public Cliente obtenerCliente(Long id) {
        return jdbc.execute("{call PAQ_CONSULTAS.PRO_OBTENER_CLIENTE(?,?)}",
                (CallableStatementCallback<Cliente>) cs -> {
                    cs.setLong(1, id);                               // primer ? = el ID que buscamos
                    cs.registerOutParameter(2, Types.REF_CURSOR);    // segundo ? = cursor de salida
                    cs.execute();
                    ResultSet rs = (ResultSet) cs.getObject(2);
                    if (rs.next()) {
                        return new Cliente(
                                rs.getLong("ID_CLIENTE"),
                                rs.getString("CEDULA"),
                                rs.getString("NOMBRE_COMPLETO"),
                                rs.getString("TELEFONO"),
                                rs.getString("CORREO"),
                                rs.getString("DIRECCION"),
                                rs.getString("ESTADO"));
                    }
                    return null;                                     // no existe ese ID
                });
    }

    // Pide el siguiente ID a Oracle y luego llama a PRO_INSERTAR
    public void insertarCliente(String cedula, String nombre, String telefono, String correo, String direccion) {
        Long id = jdbc.execute("{call PAQ_CONSULTAS.PRO_SIGUIENTE_ID_CLIENTE(?)}",
                (CallableStatementCallback<Long>) cs -> {
                    cs.registerOutParameter(1, Types.NUMERIC);       // el ? devuelve el nuevo ID
                    cs.execute();
                    return cs.getLong(1);
                });
        jdbc.update("BEGIN PAQ_CLIENTES.PRO_INSERTAR(?,?,?,?,?,?,?); END;",
                id, cedula, nombre, telefono, correo, direccion, "ACTIVO");
    }

    // Llama a PRO_ACTUALIZAR del paquete
    public void actualizarCliente(Long id, String cedula, String nombre, String telefono, String correo, String direccion, String estado) {
        jdbc.update("BEGIN PAQ_CLIENTES.PRO_ACTUALIZAR(?,?,?,?,?,?,?); END;",
                id, cedula, nombre, telefono, correo, direccion, estado);
    }

    // Llama a PRO_ELIMINAR del paquete
    public void eliminarCliente(Long id) {
        jdbc.update("BEGIN PAQ_CLIENTES.PRO_ELIMINAR(?); END;", id);
    }

    // ============================ FALLECIDOS ==========================

    public List<Fallecido> listarFallecidos() {
        return jdbc.execute("{call PAQ_CONSULTAS.PRO_LISTAR_FALLECIDOS(?)}",
                (CallableStatementCallback<List<Fallecido>>) cs -> {
                    cs.registerOutParameter(1, Types.REF_CURSOR);
                    cs.execute();
                    ResultSet rs = (ResultSet) cs.getObject(1);
                    List<Fallecido> lista = new ArrayList<>();
                    while (rs.next()) {
                        Date fecha = rs.getDate("FECHA_DEFUNCION");
                        LocalDate fechaLocal = null;
                        if (fecha != null) {
                            fechaLocal = fecha.toLocalDate();        // convierte la fecha de Oracle a LocalDate
                        }
                        lista.add(new Fallecido(
                                rs.getLong("ID_FALLECIDO"),
                                rs.getString("CEDULA"),
                                rs.getString("NOMBRE_COMPLETO"),
                                fechaLocal,
                                rs.getString("LUGAR_DEFUNCION"),
                                rs.getString("CAUSA_DEFUNCION"),
                                rs.getLong("ID_CLIENTE")));
                    }
                    return lista;
                });
    }

    public Fallecido obtenerFallecido(Long id) {
        return jdbc.execute("{call PAQ_CONSULTAS.PRO_OBTENER_FALLECIDO(?,?)}",
                (CallableStatementCallback<Fallecido>) cs -> {
                    cs.setLong(1, id);
                    cs.registerOutParameter(2, Types.REF_CURSOR);
                    cs.execute();
                    ResultSet rs = (ResultSet) cs.getObject(2);
                    if (rs.next()) {
                        Date fecha = rs.getDate("FECHA_DEFUNCION");
                        LocalDate fechaLocal = null;
                        if (fecha != null) {
                            fechaLocal = fecha.toLocalDate();
                        }
                        return new Fallecido(
                                rs.getLong("ID_FALLECIDO"),
                                rs.getString("CEDULA"),
                                rs.getString("NOMBRE_COMPLETO"),
                                fechaLocal,
                                rs.getString("LUGAR_DEFUNCION"),
                                rs.getString("CAUSA_DEFUNCION"),
                                rs.getLong("ID_CLIENTE"));
                    }
                    return null;
                });
    }

    public void insertarFallecido(String cedula, String nombre, LocalDate fecha, String lugar, String causa, Long clienteId) {
        Long id = jdbc.execute("{call PAQ_CONSULTAS.PRO_SIGUIENTE_ID_FALLECIDO(?)}",
                (CallableStatementCallback<Long>) cs -> {
                    cs.registerOutParameter(1, Types.NUMERIC);
                    cs.execute();
                    return cs.getLong(1);
                });
        jdbc.update("BEGIN PAQ_FALLECIDOS.PRO_INSERTAR(?,?,?,?,?,?,?); END;",
                id, cedula, nombre, Date.valueOf(fecha), lugar, causa, clienteId);
    }

    public void actualizarFallecido(Long id, String cedula, String nombre, LocalDate fecha, String lugar, String causa, Long clienteId) {
        jdbc.update("BEGIN PAQ_FALLECIDOS.PRO_ACTUALIZAR(?,?,?,?,?,?,?); END;",
                id, cedula, nombre, Date.valueOf(fecha), lugar, causa, clienteId);
    }

    public void eliminarFallecido(Long id) {
        jdbc.update("BEGIN PAQ_FALLECIDOS.PRO_ELIMINAR(?); END;", id);
    }

    // ============================ SERVICIOS ===========================

    public List<Servicio> listarServicios() {
        return jdbc.execute("{call PAQ_CONSULTAS.PRO_LISTAR_SERVICIOS(?)}",
                (CallableStatementCallback<List<Servicio>>) cs -> {
                    cs.registerOutParameter(1, Types.REF_CURSOR);
                    cs.execute();
                    ResultSet rs = (ResultSet) cs.getObject(1);
                    List<Servicio> lista = new ArrayList<>();
                    while (rs.next()) {
                        lista.add(new Servicio(
                                rs.getLong("ID_SERVICIO"),
                                rs.getString("NOMBRE"),
                                rs.getString("DESCRIPCION"),
                                rs.getBigDecimal("PRECIO"),
                                rs.getString("ESTADO")));
                    }
                    return lista;
                });
    }

    public Servicio obtenerServicio(Long id) {
        return jdbc.execute("{call PAQ_CONSULTAS.PRO_OBTENER_SERVICIO(?,?)}",
                (CallableStatementCallback<Servicio>) cs -> {
                    cs.setLong(1, id);
                    cs.registerOutParameter(2, Types.REF_CURSOR);
                    cs.execute();
                    ResultSet rs = (ResultSet) cs.getObject(2);
                    if (rs.next()) {
                        return new Servicio(
                                rs.getLong("ID_SERVICIO"),
                                rs.getString("NOMBRE"),
                                rs.getString("DESCRIPCION"),
                                rs.getBigDecimal("PRECIO"),
                                rs.getString("ESTADO"));
                    }
                    return null;
                });
    }

    public void insertarServicio(String nombre, String descripcion, BigDecimal precio) {
        Long id = jdbc.execute("{call PAQ_CONSULTAS.PRO_SIGUIENTE_ID_SERVICIO(?)}",
                (CallableStatementCallback<Long>) cs -> {
                    cs.registerOutParameter(1, Types.NUMERIC);
                    cs.execute();
                    return cs.getLong(1);
                });
        jdbc.update("BEGIN PAQ_SERVICIOS.PRO_INSERTAR(?,?,?,?,?); END;",
                id, nombre, descripcion, precio, "ACTIVO");
    }

    public void actualizarServicio(Long id, String nombre, String descripcion, BigDecimal precio, String estado) {
        jdbc.update("BEGIN PAQ_SERVICIOS.PRO_ACTUALIZAR(?,?,?,?,?); END;",
                id, nombre, descripcion, precio, estado);
    }

    public void eliminarServicio(Long id) {
        jdbc.update("BEGIN PAQ_SERVICIOS.PRO_ELIMINAR(?); END;", id);
    }
        // Convierte una fila del cursor en un objeto Proveedor
    private Proveedor mapaProveedor(ResultSet rs) throws java.sql.SQLException {
        return new Proveedor(
                rs.getLong("ID_PROVEEDOR"),
                rs.getString("NOMBRE"),
                rs.getString("TELEFONO"),
                rs.getString("CORREO"),
                rs.getString("ESTADO"));
    }

    // PAQ_CONSULTAS.PRO_LISTAR_PROVEEDORES: devuelve todos los proveedores
    public List<Proveedor> listarProveedores() {
        return jdbc.execute((java.sql.Connection con) -> {
            List<Proveedor> lista = new ArrayList<>();
            try (CallableStatement cs = con.prepareCall("{call PAQ_CONSULTAS.PRO_LISTAR_PROVEEDORES(?)}")) {
                cs.registerOutParameter(1, OracleTypes.CURSOR);
                cs.execute();
                try (ResultSet rs = (ResultSet) cs.getObject(1)) {
                    while (rs.next()) {
                        lista.add(mapaProveedor(rs));
                    }
                }
            }
            return lista;
        });
    }

    // PAQ_CONSULTAS.PRO_OBTENER_PROVEEDOR: devuelve uno por ID (null si no existe)
    public Proveedor obtenerProveedor(Long id) {
        return jdbc.execute((java.sql.Connection con) -> {
            try (CallableStatement cs = con.prepareCall("{call PAQ_CONSULTAS.PRO_OBTENER_PROVEEDOR(?, ?)}")) {
                cs.setLong(1, id);
                cs.registerOutParameter(2, OracleTypes.CURSOR);
                cs.execute();
                try (ResultSet rs = (ResultSet) cs.getObject(2)) {
                    return rs.next() ? mapaProveedor(rs) : null;
                }
            }
        });
    }

    // PAQ_CONSULTAS.PRO_SIGUIENTE_ID_PROVEEDOR: calcula el ID nuevo (mayor + 1)
    private Long siguienteIdProveedor() {
        return jdbc.execute((java.sql.Connection con) -> {
            try (CallableStatement cs = con.prepareCall("{call PAQ_CONSULTAS.PRO_SIGUIENTE_ID_PROVEEDOR(?)}")) {
                cs.registerOutParameter(1, Types.NUMERIC);
                cs.execute();
                return cs.getLong(1);
            }
        });
    }

    // PAQ_PROVEEDORES.PRO_INSERTAR: guarda un proveedor nuevo
    public void insertarProveedor(String nombre, String telefono, String correo) {
        Long id = siguienteIdProveedor();
        jdbc.execute((java.sql.Connection con) -> {
            try (CallableStatement cs = con.prepareCall("{call PAQ_PROVEEDORES.PRO_INSERTAR(?, ?, ?, ?, ?)}")) {
                cs.setLong(1, id);
                cs.setString(2, nombre);
                cs.setString(3, telefono);
                cs.setString(4, correo);
                cs.setString(5, "ACTIVO");
                cs.execute();
            }
            return null;
        });
    }

    // PAQ_PROVEEDORES.PRO_ACTUALIZAR: modifica un proveedor
    public void actualizarProveedor(Long id, String nombre, String telefono, String correo, String estado) {
        jdbc.execute((java.sql.Connection con) -> {
            try (CallableStatement cs = con.prepareCall("{call PAQ_PROVEEDORES.PRO_ACTUALIZAR(?, ?, ?, ?, ?)}")) {
                cs.setLong(1, id);
                cs.setString(2, nombre);
                cs.setString(3, telefono);
                cs.setString(4, correo);
                cs.setString(5, estado);
                cs.execute();
            }
            return null;
        });
    }

    // PAQ_PROVEEDORES.PRO_ELIMINAR: borra un proveedor
    public void eliminarProveedor(Long id) {
        jdbc.execute((java.sql.Connection con) -> {
            try (CallableStatement cs = con.prepareCall("{call PAQ_PROVEEDORES.PRO_ELIMINAR(?)}")) {
                cs.setLong(1, id);
                cs.execute();
            }
            return null;
        });
    }
    
    // PAQ_CONTRATACION.PRO_CONTRATAR_SERVICIO: crea o actualiza el contrato del fallecido
    public void contratarServicio(Long idFallecido, Long idServicio, int cantidad) {
        jdbc.update("BEGIN PAQ_CONTRATACION.PRO_CONTRATAR_SERVICIO(?, ?, ?); END;",
                idFallecido, idServicio, cantidad);
    }

    // ============================ CONTRATOS ===========================

    // PAQ_CONSULTAS_CONTRATOS.PRO_LISTAR_CONTRATOS: todos los contratos
    public List<Contrato> listarContratos() {
        return jdbc.execute("{call PAQ_CONSULTAS_CONTRATOS.PRO_LISTAR_CONTRATOS(?)}",
                (CallableStatementCallback<List<Contrato>>) cs -> {
                    cs.registerOutParameter(1, Types.REF_CURSOR);
                    cs.execute();
                    ResultSet rs = (ResultSet) cs.getObject(1);
                    List<Contrato> lista = new ArrayList<>();
                    while (rs.next()) {
                        Date fecha = rs.getDate("FECHA_CONTRATO");
                        LocalDate fechaLocal = null;
                        if (fecha != null) {
                            fechaLocal = fecha.toLocalDate();
                        }
                        lista.add(new Contrato(
                                rs.getLong("ID_CONTRATO"),
                                rs.getString("NUMERO_CONTRATO"),
                                rs.getString("CLIENTE"),
                                rs.getString("FALLECIDO"),
                                fechaLocal,
                                rs.getBigDecimal("TOTAL"),
                                rs.getBigDecimal("ADELANTO"),
                                rs.getBigDecimal("SALDO"),
                                rs.getString("ESTADO")));
                    }
                    return lista;
                });
    }

    // PAQ_CONTRATACION.PRO_ELIMINAR_CONTRATO: borra el contrato con sus servicios y productos
    public void eliminarContrato(Long idContrato) {
        jdbc.update("BEGIN PAQ_CONTRATACION.PRO_ELIMINAR_CONTRATO(?); END;", idContrato);
    }

    // PAQ_CONTRATACION.PRO_EDITAR_CONTRATO: cambia el estado del contrato
    public void editarContrato(Long idContrato, String estado) {
        jdbc.update("BEGIN PAQ_CONTRATACION.PRO_EDITAR_CONTRATO(?, ?); END;",
                idContrato, estado);
    }

    // PAQ_CONSULTAS_CONTRATOS.PRO_SERVICIOS_CONTRATO: servicios de un contrato
    public List<ContratoServicio> listarServiciosContrato(Long idContrato) {
        return jdbc.execute("{call PAQ_CONSULTAS_CONTRATOS.PRO_SERVICIOS_CONTRATO(?,?)}",
                (CallableStatementCallback<List<ContratoServicio>>) cs -> {
                    cs.setLong(1, idContrato);
                    cs.registerOutParameter(2, Types.REF_CURSOR);
                    cs.execute();
                    ResultSet rs = (ResultSet) cs.getObject(2);
                    List<ContratoServicio> lista = new ArrayList<>();
                    while (rs.next()) {
                        lista.add(new ContratoServicio(
                                rs.getString("NOMBRE"),
                                rs.getInt("CANTIDAD"),
                                rs.getBigDecimal("PRECIO_UNITARIO"),
                                rs.getBigDecimal("SUBTOTAL")));
                    }
                    return lista;
                });
    }
}
