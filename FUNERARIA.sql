CREATE TABLE FIDE_ROLES_TB(
    ID_ROL      NUMBER,
    NOMBRE_ROL  VARCHAR2(20) NOT NULL,
    DESCRIPCION VARCHAR2(50),
 
    CONSTRAINT FIDE_ROLES_ID_ROL_PK PRIMARY KEY(ID_ROL),
    CONSTRAINT FIDE_ROLES_NOMBRE_ROL_UQ UNIQUE(NOMBRE_ROL)
)
TABLESPACE DATA;

CREATE TABLE FIDE_USUARIOS_TB(
    ID_USUARIO     NUMBER,
    NOMBRE_USUARIO VARCHAR2(30)  NOT NULL,
    CONTRASENA     VARCHAR2(100) NOT NULL,
    ID_ROL         NUMBER        NOT NULL,
    ESTADO         VARCHAR2(10)  DEFAULT 'ACTIVO' NOT NULL,
 
    CONSTRAINT FIDE_USUARIOS_ID_USUARIO_PK PRIMARY KEY(ID_USUARIO),
    CONSTRAINT FIDE_USUARIOS_NOMBRE_USUARIO_UQ UNIQUE(NOMBRE_USUARIO),
    CONSTRAINT FIDE_USUARIOS_ID_ROL_FK FOREIGN KEY(ID_ROL)
    REFERENCES FIDE_ROLES_TB(ID_ROL)
)
TABLESPACE DATA;

CREATE TABLE FIDE_CLIENTES_TB(
    ID_CLIENTE      NUMBER,
    CEDULA          VARCHAR2(20)  NOT NULL,
    NOMBRE_COMPLETO VARCHAR2(150) NOT NULL,
    TELEFONO        VARCHAR2(20)  NOT NULL,
    CORREO          VARCHAR2(100),
    DIRECCION       VARCHAR2(250),
    ESTADO          VARCHAR2(20)  NOT NULL,
 
    CONSTRAINT FIDE_CLIENTES_ID_CLIENTE_PK PRIMARY KEY(ID_CLIENTE),
    CONSTRAINT FIDE_CLIENTES_CEDULA_UQ UNIQUE(CEDULA)
)
TABLESPACE DATA;

CREATE TABLE FIDE_FALLECIDOS_TB(
    ID_FALLECIDO    NUMBER,
    CEDULA          VARCHAR2(20)  NOT NULL,
    NOMBRE_COMPLETO VARCHAR2(150) NOT NULL,
    FECHA_DEFUNCION DATE NOT      NULL,
    LUGAR_DEFUNCION VARCHAR2(200),
    CAUSA_DEFUNCION VARCHAR2(250),
    ID_CLIENTE      NUMBER        NOT NULL,
 
    CONSTRAINT FIDE_FALLECIDOS_ID_FALLECIDO_PK PRIMARY KEY(ID_FALLECIDO),
    CONSTRAINT FIDE_FALLECIDOS_CEDULA_UQ UNIQUE(CEDULA),
    CONSTRAINT FIDE_FALLECIDOS_ID_CLIENTE_FK FOREIGN KEY(ID_CLIENTE)
    REFERENCES FIDE_CLIENTES_TB(ID_CLIENTE)
)
TABLESPACE DATA;

CREATE TABLE FIDE_SERVICIOS_TB(
    ID_SERVICIO NUMBER,
    NOMBRE      VARCHAR2(100) NOT NULL,
    DESCRIPCION VARCHAR2(250),
    PRECIO      NUMBER NOT NULL,
    ESTADO      VARCHAR2(20) NOT NULL,
 
    CONSTRAINT FIDE_SERVICIOS_ID_SERVICIO_PK PRIMARY KEY(ID_SERVICIO),
    CONSTRAINT FIDE_SERVICIOS_NOMBRE_UQ UNIQUE(NOMBRE)
)
TABLESPACE DATA;

CREATE TABLE FIDE_CONTRATOS_TB(
    ID_CONTRATO     NUMBER,
    NUMERO_CONTRATO VARCHAR2(30) NOT NULL,
    ID_CLIENTE      NUMBER       NOT NULL,
    ID_FALLECIDO    NUMBER       NOT NULL,
    FECHA_CONTRATO  DATE         NOT NULL,
    TOTAL           NUMBER(10)   NOT NULL,
    ADELANTO        NUMBER(10)   NOT NULL,
    SALDO           NUMBER(10)   NOT NULL,
    ESTADO          VARCHAR2(20) NOT NULL,
 
    CONSTRAINT FIDE_CONTRATOS_ID_CONTRATO_PK PRIMARY KEY(ID_CONTRATO),
    CONSTRAINT FIDE_CONTRATOS_NUMERO_CONTRATO_UQ UNIQUE(NUMERO_CONTRATO),
    CONSTRAINT FIDE_CONTRATOS_ID_FALLECIDO_UQ UNIQUE(ID_FALLECIDO),
    CONSTRAINT FIDE_CONTRATOS_ID_CLIENTE_FK FOREIGN KEY(ID_CLIENTE)
    REFERENCES FIDE_CLIENTES_TB(ID_CLIENTE),
    CONSTRAINT FIDE_CONTRATOS_ID_FALLECIDO_FK FOREIGN KEY(ID_FALLECIDO)
    REFERENCES FIDE_FALLECIDOS_TB(ID_FALLECIDO)
)
TABLESPACE DATA;

CREATE TABLE FIDE_CONTRATO_SERVICIOS_TB(
    ID_CONTRATO     NUMBER,
    ID_SERVICIO     NUMBER,
    CANTIDAD        NUMBER(5)  NOT NULL,
    PRECIO_UNITARIO NUMBER(10) NOT NULL,   
 
    CONSTRAINT FIDE_CONTRATO_SERVICIOS_PK PRIMARY KEY(ID_CONTRATO, ID_SERVICIO),
    CONSTRAINT FIDE_CONTRATO_SERVICIOS_ID_CONTRATO_FK FOREIGN KEY(ID_CONTRATO)
    REFERENCES FIDE_CONTRATOS_TB(ID_CONTRATO),
    CONSTRAINT FIDE_CONTRATO_SERVICIOS_ID_SERVICIO_FK FOREIGN KEY(ID_SERVICIO)
    REFERENCES FIDE_SERVICIOS_TB(ID_SERVICIO)
)
TABLESPACE DATA;

CREATE TABLE FIDE_PAGOS_TB(
    ID_PAGO     NUMBER,
    ID_CONTRATO NUMBER       NOT NULL,
    METODO_PAGO VARCHAR2(50) NOT NULL,
    MONTO       NUMBER(10)   NOT NULL,
    FECHA_PAGO  DATE         NOT NULL,
    COMPROBANTE VARCHAR2(100),
 
    CONSTRAINT FIDE_PAGOS_ID_PAGO_PK PRIMARY KEY(ID_PAGO),
    CONSTRAINT FIDE_PAGOS_ID_CONTRATO_FK FOREIGN KEY(ID_CONTRATO)
    REFERENCES FIDE_CONTRATOS_TB(ID_CONTRATO)
)
TABLESPACE DATA;

CREATE TABLE FIDE_PROVEEDORES_TB(
    ID_PROVEEDOR NUMBER,
    NOMBRE       VARCHAR2(150) NOT NULL,
    TELEFONO     VARCHAR2(20)  NOT NULL,
    CORREO       VARCHAR2(100),
    ESTADO       VARCHAR2(20)  NOT NULL,
 
    CONSTRAINT FIDE_PROVEEDORES_ID_PROVEEDOR_PK PRIMARY KEY(ID_PROVEEDOR),
    CONSTRAINT FIDE_PROVEEDORES_NOMBRE_UQ UNIQUE(NOMBRE)
)
TABLESPACE DATA;

CREATE TABLE FIDE_COMPRAS_TB(
    ID_COMPRA    NUMBER, 
    ID_PROVEEDOR NUMBER       NOT NULL,
    FECHA_COMPRA DATE         NOT NULL,
    TOTAL        NUMBER(10)   NOT NULL,
    ESTADO       VARCHAR2(20) NOT NULL,
 
    CONSTRAINT FIDE_COMPRAS_ID_COMPRA_PK PRIMARY KEY(ID_COMPRA),
    CONSTRAINT FIDE_COMPRAS_ID_PROVEEDOR_FK FOREIGN KEY(ID_PROVEEDOR)
        REFERENCES FIDE_PROVEEDORES_TB(ID_PROVEEDOR)
)
TABLESPACE DATA;

CREATE TABLE FIDE_PRODUCTOS_TB(
    ID_PRODUCTO NUMBER,
    NOMBRE      VARCHAR2(100) NOT NULL,
    DESCRIPCION VARCHAR2(250),
    PRECIO      NUMBER(10)    NOT NULL,
    EXISTENCIAS NUMBER(10)    NOT NULL,
    ESTADO      VARCHAR2(20)  NOT NULL,
  
    CONSTRAINT FIDE_PRODUCTOS_ID_PRODUCTO_PK PRIMARY KEY(ID_PRODUCTO),
    CONSTRAINT FIDE_PRODUCTOS_NOMBRE_UQ UNIQUE(NOMBRE)
)
TABLESPACE DATA;

CREATE TABLE FIDE_DETALLES_COMPRA_TB(
    ID_COMPRA      NUMBER,
    ID_PRODUCTO    NUMBER,
    CANTIDAD       NUMBER     NOT NULL,
    COSTO_UNITARIO NUMBER(10) NOT NULL,
 
    CONSTRAINT FIDE_DETALLES_COMPRA_PK PRIMARY KEY(ID_COMPRA, ID_PRODUCTO),
    CONSTRAINT FIDE_DETALLES_COMPRA_ID_COMPRA_FK FOREIGN KEY(ID_COMPRA)
    REFERENCES FIDE_COMPRAS_TB(ID_COMPRA),
    CONSTRAINT FIDE_DETALLES_COMPRA_ID_PRODUCTO_FK FOREIGN KEY(ID_PRODUCTO)
    REFERENCES FIDE_PRODUCTOS_TB(ID_PRODUCTO)
)
TABLESPACE DATA;

CREATE TABLE FIDE_CONTRATO_PRODUCTOS_TB(
    ID_CONTRATO     NUMBER,
    ID_PRODUCTO     NUMBER,
    CANTIDAD        NUMBER(5)  NOT NULL,
    PRECIO_UNITARIO NUMBER(10) NOT NULL,
 
    CONSTRAINT FIDE_CONTRATO_PRODUCTOS_PK PRIMARY KEY(ID_CONTRATO, ID_PRODUCTO),
    CONSTRAINT FIDE_CONTRATO_PRODUCTOS_ID_CONTRATO_FK FOREIGN KEY(ID_CONTRATO)
    REFERENCES FIDE_CONTRATOS_TB(ID_CONTRATO),
    CONSTRAINT FIDE_CONTRATO_PRODUCTOS_ID_PRODUCTO_FK FOREIGN KEY(ID_PRODUCTO)
    REFERENCES FIDE_PRODUCTOS_TB(ID_PRODUCTO)
)
TABLESPACE DATA;

CREATE TABLE FIDE_SALAS_TB(
    ID_SALA   NUMBER,
    ESTADO    VARCHAR2(20)  NOT NULL,
    CAPACIDAD NUMBER(5)     NOT NULL,
    NOMBRE    VARCHAR2(100) NOT NULL,
 
    CONSTRAINT FIDE_SALAS_ID_SALA_PK PRIMARY KEY(ID_SALA),
    CONSTRAINT FIDE_SALAS_NOMBRE_UQ UNIQUE(NOMBRE)
)
TABLESPACE DATA; 
 
CREATE TABLE FIDE_RESERVAS_SALAS_TB(
    ID_RESERVA   NUMBER,
    ID_CONTRATO  NUMBER       NOT NULL,
    ID_SALA      NUMBER       NOT NULL,
    FECHA_INICIO DATE         NOT NULL,
    FECHA_FIN    DATE         NOT NULL,
    ESTADO       VARCHAR2(20) NOT NULL,
 
    CONSTRAINT FIDE_RESERVAS_SALAS_ID_RESERVA_PK PRIMARY KEY(ID_RESERVA),
    CONSTRAINT FIDE_RESERVAS_SALAS_ID_CONTRATO_FK FOREIGN KEY(ID_CONTRATO)
    REFERENCES FIDE_CONTRATOS_TB(ID_CONTRATO),
    CONSTRAINT FIDE_RESERVAS_SALAS_ID_SALA_FK FOREIGN KEY(ID_SALA)
    REFERENCES FIDE_SALAS_TB(ID_SALA)
)
TABLESPACE DATA;
 
CREATE TABLE FIDE_VEHICULOS_TB(
    ID_VEHICULO NUMBER,
    PLACA       VARCHAR2(15)  NOT NULL,
    DESCRIPCION VARCHAR2(150),
    ESTADO      VARCHAR2(20)  NOT NULL,
 
    CONSTRAINT FIDE_VEHICULOS_ID_VEHICULO_PK PRIMARY KEY(ID_VEHICULO),
    CONSTRAINT FIDE_VEHICULOS_PLACA_UQ UNIQUE(PLACA)
)
TABLESPACE DATA;
 
CREATE TABLE FIDE_CONDUCTORES_TB(
    ID_CONDUCTOR NUMBER,
    NOMBRE_COMPLETO VARCHAR2(150) NOT NULL,
    TELEFONO VARCHAR2(20) NOT NULL,
    LICENCIA VARCHAR2(30) NOT NULL,
    ESTADO VARCHAR2(20) NOT NULL,
 
    CONSTRAINT FIDE_CONDUCTORES_ID_CONDUCTOR_PK PRIMARY KEY(ID_CONDUCTOR),
    CONSTRAINT FIDE_CONDUCTORES_LICENCIA_UQ UNIQUE(LICENCIA)
)
TABLESPACE DATA;
 
CREATE TABLE FIDE_TRASLADOS_TB(
    ID_TRASLADO  NUMBER,
    ID_CONTRATO  NUMBER        NOT NULL,
    ID_VEHICULO  NUMBER        NOT NULL,
    ID_CONDUCTOR NUMBER        NOT NULL,
    ORIGEN       VARCHAR2(200),
    DESTINO      VARCHAR2(200),
    FECHA_HORA   DATE          NOT NULL,
    ESTADO       VARCHAR2(20)  NOT NULL,
 
    CONSTRAINT FIDE_TRASLADOS_ID_TRASLADO_PK PRIMARY KEY(ID_TRASLADO),
    CONSTRAINT FIDE_TRASLADOS_ID_CONTRATO_FK FOREIGN KEY(ID_CONTRATO)
    REFERENCES FIDE_CONTRATOS_TB(ID_CONTRATO),
    CONSTRAINT FIDE_TRASLADOS_ID_VEHICULO_FK FOREIGN KEY(ID_VEHICULO)
    REFERENCES FIDE_VEHICULOS_TB(ID_VEHICULO),
    CONSTRAINT FIDE_TRASLADOS_ID_CONDUCTOR_FK FOREIGN KEY(ID_CONDUCTOR)
    REFERENCES FIDE_CONDUCTORES_TB(ID_CONDUCTOR)
)
TABLESPACE DATA;
 

CREATE TABLE FIDE_DESTINOS_FINALES_TB(
    ID_DESTINO   NUMBER,
    NOMBRE       VARCHAR2(100) NOT NULL,
    TIPO_DESTINO VARCHAR2(30)  NOT NULL,
    UBICACION    VARCHAR2(200),
 
    CONSTRAINT FIDE_DESTINOS_FINALES_ID_DESTINO_PK PRIMARY KEY(ID_DESTINO),
    CONSTRAINT FIDE_DESTINOS_FINALES_NOMBRE_UQ UNIQUE(NOMBRE)
)
TABLESPACE DATA;
 
CREATE TABLE FIDE_DESTINOS_CONTRATOS_TB(
    ID_DESTINO_CONTRATO NUMBER,
    ID_CONTRATO         NUMBER NOT NULL,
    ID_DESTINO          NUMBER NOT NULL,
    FECHA_HORA          DATE   NOT NULL,
 
    CONSTRAINT FIDE_DESTINOS_CONTRATOS_PK PRIMARY KEY(ID_DESTINO_CONTRATO),
    CONSTRAINT FIDE_DESTINOS_CONTRATOS_ID_CONTRATO_FK FOREIGN KEY(ID_CONTRATO)
    REFERENCES FIDE_CONTRATOS_TB(ID_CONTRATO),
    CONSTRAINT FIDE_DESTINOS_CONTRATOS_ID_DESTINO_FK FOREIGN KEY(ID_DESTINO)
    REFERENCES FIDE_DESTINOS_FINALES_TB(ID_DESTINO)
)
TABLESPACE DATA;

/*
-------------------------------------------------
PACKAGE: PAQ_CLIENTES

Descripción:
Contiene el CRUD completo de la tabla
FIDE_CLIENTES_TB.

Permite:

- Insertar clientes
- Consultar clientes
- Actualizar clientes
- Eliminar clientes
- Listar clientes

*/
CREATE OR REPLACE PACKAGE paq_clientes AS
    PROCEDURE pro_insertar (
        p_id_cliente      fide_clientes_tb.id_cliente%TYPE,
        p_cedula          fide_clientes_tb.cedula%TYPE,
        p_nombre_completo fide_clientes_tb.nombre_completo%TYPE,
        p_telefono        fide_clientes_tb.telefono%TYPE,
        p_correo          fide_clientes_tb.correo%TYPE,
        p_direccion       fide_clientes_tb.direccion%TYPE,
        p_estado          fide_clientes_tb.estado%TYPE
    );

    PROCEDURE pro_consultar (
        p_id_cliente fide_clientes_tb.id_cliente%TYPE
    );

    PROCEDURE pro_actualizar (
        p_id_cliente      fide_clientes_tb.id_cliente%TYPE,
        p_cedula          fide_clientes_tb.cedula%TYPE,
        p_nombre_completo fide_clientes_tb.nombre_completo%TYPE,
        p_telefono        fide_clientes_tb.telefono%TYPE,
        p_correo          fide_clientes_tb.correo%TYPE,
        p_direccion       fide_clientes_tb.direccion%TYPE,
        p_estado          fide_clientes_tb.estado%TYPE
    );

    PROCEDURE pro_eliminar (
        p_id_cliente fide_clientes_tb.id_cliente%TYPE
    );

    PROCEDURE pro_listar;

END paq_clientes;
/

CREATE OR REPLACE PACKAGE BODY paq_clientes AS

    -- Inserta un registro nuevo en FIDE_CLIENTES_TB.
    PROCEDURE pro_insertar (
        p_id_cliente      fide_clientes_tb.id_cliente%TYPE,
        p_cedula          fide_clientes_tb.cedula%TYPE,
        p_nombre_completo fide_clientes_tb.nombre_completo%TYPE,
        p_telefono        fide_clientes_tb.telefono%TYPE,
        p_correo          fide_clientes_tb.correo%TYPE,
        p_direccion       fide_clientes_tb.direccion%TYPE,
        p_estado          fide_clientes_tb.estado%TYPE
    ) IS
    BEGIN
        INSERT INTO fide_clientes_tb (
            id_cliente,
            cedula,
            nombre_completo,
            telefono,
            correo,
            direccion,
            estado
        ) VALUES ( p_id_cliente,
                   p_cedula,
                   p_nombre_completo,
                   p_telefono,
                   p_correo,
                   p_direccion,
                   p_estado );

        COMMIT;
    END pro_insertar;

    -- Busca un registro de FIDE_CLIENTES_TB por su llave y muestra sus datos.
    PROCEDURE pro_consultar (
        p_id_cliente fide_clientes_tb.id_cliente%TYPE
    ) IS
        v_cliente fide_clientes_tb%rowtype;
    BEGIN
        SELECT
            *
        INTO v_cliente
        FROM
            fide_clientes_tb
        WHERE
            id_cliente = p_id_cliente;

        dbms_output.put_line('ID: ' || v_cliente.id_cliente);
        dbms_output.put_line('Nombre: ' || v_cliente.nombre_completo);
        dbms_output.put_line('Cedula: ' || v_cliente.cedula);
    END pro_consultar;

    -- Modifica un registro de FIDE_CLIENTES_TB según su llave.
    PROCEDURE pro_actualizar (
        p_id_cliente      fide_clientes_tb.id_cliente%TYPE,
        p_cedula          fide_clientes_tb.cedula%TYPE,
        p_nombre_completo fide_clientes_tb.nombre_completo%TYPE,
        p_telefono        fide_clientes_tb.telefono%TYPE,
        p_correo          fide_clientes_tb.correo%TYPE,
        p_direccion       fide_clientes_tb.direccion%TYPE,
        p_estado          fide_clientes_tb.estado%TYPE
    ) IS
    BEGIN
        UPDATE fide_clientes_tb
        SET
            cedula = p_cedula,
            nombre_completo = p_nombre_completo,
            telefono = p_telefono,
            correo = p_correo,
            direccion = p_direccion,
            estado = p_estado
        WHERE
            id_cliente = p_id_cliente;

        COMMIT;
    END pro_actualizar;

    -- Elimina un registro de FIDE_CLIENTES_TB según su llave.
    PROCEDURE pro_eliminar (
        p_id_cliente fide_clientes_tb.id_cliente%TYPE
    ) IS
    BEGIN
        DELETE FROM fide_clientes_tb
        WHERE
            id_cliente = p_id_cliente;

        COMMIT;
    END pro_eliminar;

    -- Muestra todos los registros de FIDE_CLIENTES_TB recorriéndolos con un ciclo FOR.
    PROCEDURE pro_listar IS
    BEGIN
        FOR r IN (
            SELECT
                *
            FROM
                fide_clientes_tb
            ORDER BY
                id_cliente
        ) LOOP
            dbms_output.put_line(r.id_cliente
                                 || ' - '
                                 || r.nombre_completo);
        END LOOP;
    END pro_listar;

END paq_clientes;
/
/*
-------------------------------------------------
PACKAGE: PAQ_FALLECIDOS

Descripción:
Contiene el CRUD completo de la tabla
FIDE_FALLECIDOS_TB.

Permite:

- Insertar fallecidos
- Consultar fallecidos
- Actualizar fallecidos
- Eliminar fallecidos
- Listar fallecidos

*/
CREATE OR REPLACE PACKAGE paq_fallecidos AS
    PROCEDURE pro_insertar (
        p_id_fallecido    fide_fallecidos_tb.id_fallecido%TYPE,
        p_cedula          fide_fallecidos_tb.cedula%TYPE,
        p_nombre_completo fide_fallecidos_tb.nombre_completo%TYPE,
        p_fecha_defuncion fide_fallecidos_tb.fecha_defuncion%TYPE,
        p_lugar_defuncion fide_fallecidos_tb.lugar_defuncion%TYPE,
        p_causa_defuncion fide_fallecidos_tb.causa_defuncion%TYPE,
        p_id_cliente      fide_fallecidos_tb.id_cliente%TYPE
    );

    PROCEDURE pro_consultar (
        p_id_fallecido fide_fallecidos_tb.id_fallecido%TYPE
    );

    PROCEDURE pro_actualizar (
        p_id_fallecido    fide_fallecidos_tb.id_fallecido%TYPE,
        p_cedula          fide_fallecidos_tb.cedula%TYPE,
        p_nombre_completo fide_fallecidos_tb.nombre_completo%TYPE,
        p_fecha_defuncion fide_fallecidos_tb.fecha_defuncion%TYPE,
        p_lugar_defuncion fide_fallecidos_tb.lugar_defuncion%TYPE,
        p_causa_defuncion fide_fallecidos_tb.causa_defuncion%TYPE,
        p_id_cliente      fide_fallecidos_tb.id_cliente%TYPE
    );

    PROCEDURE pro_eliminar (
        p_id_fallecido fide_fallecidos_tb.id_fallecido%TYPE
    );

    PROCEDURE pro_listar;

END paq_fallecidos;
/

CREATE OR REPLACE PACKAGE BODY paq_fallecidos AS

    -- Inserta un registro nuevo en FIDE_FALLECIDOS_TB.
    PROCEDURE pro_insertar (
        p_id_fallecido    fide_fallecidos_tb.id_fallecido%TYPE,
        p_cedula          fide_fallecidos_tb.cedula%TYPE,
        p_nombre_completo fide_fallecidos_tb.nombre_completo%TYPE,
        p_fecha_defuncion fide_fallecidos_tb.fecha_defuncion%TYPE,
        p_lugar_defuncion fide_fallecidos_tb.lugar_defuncion%TYPE,
        p_causa_defuncion fide_fallecidos_tb.causa_defuncion%TYPE,
        p_id_cliente      fide_fallecidos_tb.id_cliente%TYPE
    ) IS
    BEGIN
        INSERT INTO fide_fallecidos_tb (
            id_fallecido,
            cedula,
            nombre_completo,
            fecha_defuncion,
            lugar_defuncion,
            causa_defuncion,
            id_cliente
        ) VALUES ( p_id_fallecido,
                   p_cedula,
                   p_nombre_completo,
                   p_fecha_defuncion,
                   p_lugar_defuncion,
                   p_causa_defuncion,
                   p_id_cliente );

        COMMIT;
    END pro_insertar;

    -- Busca un registro de FIDE_FALLECIDOS_TB por su llave y muestra sus datos.
    PROCEDURE pro_consultar (
        p_id_fallecido fide_fallecidos_tb.id_fallecido%TYPE
    ) IS
        v_fallecido fide_fallecidos_tb%rowtype;
    BEGIN
        SELECT
            *
        INTO v_fallecido
        FROM
            fide_fallecidos_tb
        WHERE
            id_fallecido = p_id_fallecido;

        dbms_output.put_line('Nombre: ' || v_fallecido.nombre_completo);
    END pro_consultar;

    -- Modifica un registro de FIDE_FALLECIDOS_TB según su llave.
    PROCEDURE pro_actualizar (
        p_id_fallecido    fide_fallecidos_tb.id_fallecido%TYPE,
        p_cedula          fide_fallecidos_tb.cedula%TYPE,
        p_nombre_completo fide_fallecidos_tb.nombre_completo%TYPE,
        p_fecha_defuncion fide_fallecidos_tb.fecha_defuncion%TYPE,
        p_lugar_defuncion fide_fallecidos_tb.lugar_defuncion%TYPE,
        p_causa_defuncion fide_fallecidos_tb.causa_defuncion%TYPE,
        p_id_cliente      fide_fallecidos_tb.id_cliente%TYPE
    ) IS
    BEGIN
        UPDATE fide_fallecidos_tb
        SET
            cedula = p_cedula,
            nombre_completo = p_nombre_completo,
            fecha_defuncion = p_fecha_defuncion,
            lugar_defuncion = p_lugar_defuncion,
            causa_defuncion = p_causa_defuncion,
            id_cliente = p_id_cliente
        WHERE
            id_fallecido = p_id_fallecido;

        COMMIT;
    END pro_actualizar;

    -- Elimina un registro de FIDE_FALLECIDOS_TB según su llave.
    PROCEDURE pro_eliminar (
        p_id_fallecido fide_fallecidos_tb.id_fallecido%TYPE
    ) IS
    BEGIN
        DELETE FROM fide_fallecidos_tb
        WHERE
            id_fallecido = p_id_fallecido;

        COMMIT;
    END pro_eliminar;

    -- Muestra todos los registros de FIDE_FALLECIDOS_TB recorriéndolos con un ciclo FOR.
    PROCEDURE pro_listar IS
    BEGIN
        FOR r IN (
            SELECT
                *
            FROM
                fide_fallecidos_tb
            ORDER BY
                id_fallecido
        ) LOOP
            dbms_output.put_line(r.id_fallecido
                                 || ' - '
                                 || r.nombre_completo);
        END LOOP;
    END pro_listar;

END paq_fallecidos;
/
/*
-------------------------------------------------
PACKAGE: PAQ_SERVICIOS

Descripción:
Contiene el CRUD completo de la tabla
FIDE_SERVICIOS_TB.

Permite:

- Insertar servicios
- Consultar servicios
- Actualizar servicios
- Eliminar servicios
- Listar servicios

*/
CREATE OR REPLACE PACKAGE paq_servicios AS
    PROCEDURE pro_insertar (
        p_id_servicio fide_servicios_tb.id_servicio%TYPE,
        p_nombre      fide_servicios_tb.nombre%TYPE,
        p_descripcion fide_servicios_tb.descripcion%TYPE,
        p_precio      fide_servicios_tb.precio%TYPE,
        p_estado      fide_servicios_tb.estado%TYPE
    );

    PROCEDURE pro_consultar (
        p_id_servicio fide_servicios_tb.id_servicio%TYPE
    );

    PROCEDURE pro_actualizar (
        p_id_servicio fide_servicios_tb.id_servicio%TYPE,
        p_nombre      fide_servicios_tb.nombre%TYPE,
        p_descripcion fide_servicios_tb.descripcion%TYPE,
        p_precio      fide_servicios_tb.precio%TYPE,
        p_estado      fide_servicios_tb.estado%TYPE
    );

    PROCEDURE pro_eliminar (
        p_id_servicio fide_servicios_tb.id_servicio%TYPE
    );

    PROCEDURE pro_listar;

END paq_servicios;
/

CREATE OR REPLACE PACKAGE BODY paq_servicios AS

    -- Inserta un registro nuevo en FIDE_SERVICIOS_TB.
    PROCEDURE pro_insertar (
        p_id_servicio fide_servicios_tb.id_servicio%TYPE,
        p_nombre      fide_servicios_tb.nombre%TYPE,
        p_descripcion fide_servicios_tb.descripcion%TYPE,
        p_precio      fide_servicios_tb.precio%TYPE,
        p_estado      fide_servicios_tb.estado%TYPE
    ) IS
    BEGIN
        INSERT INTO fide_servicios_tb (
            id_servicio,
            nombre,
            descripcion,
            precio,
            estado
        ) VALUES ( p_id_servicio,
                   p_nombre,
                   p_descripcion,
                   p_precio,
                   p_estado );

        COMMIT;
    END pro_insertar;

    -- Busca un registro de FIDE_SERVICIOS_TB por su llave y muestra sus datos.
    PROCEDURE pro_consultar (
        p_id_servicio fide_servicios_tb.id_servicio%TYPE
    ) IS
        v_servicio fide_servicios_tb%rowtype;
    BEGIN
        SELECT
            *
        INTO v_servicio
        FROM
            fide_servicios_tb
        WHERE
            id_servicio = p_id_servicio;

        dbms_output.put_line('Servicio: ' || v_servicio.nombre);
        dbms_output.put_line('Precio: ' || v_servicio.precio);
    END pro_consultar;

    -- Modifica un registro de FIDE_SERVICIOS_TB según su llave.
    PROCEDURE pro_actualizar (
        p_id_servicio fide_servicios_tb.id_servicio%TYPE,
        p_nombre      fide_servicios_tb.nombre%TYPE,
        p_descripcion fide_servicios_tb.descripcion%TYPE,
        p_precio      fide_servicios_tb.precio%TYPE,
        p_estado      fide_servicios_tb.estado%TYPE
    ) IS
    BEGIN
        UPDATE fide_servicios_tb
        SET
            nombre = p_nombre,
            descripcion = p_descripcion,
            precio = p_precio,
            estado = p_estado
        WHERE
            id_servicio = p_id_servicio;

        COMMIT;
    END pro_actualizar;

    -- Elimina un registro de FIDE_SERVICIOS_TB según su llave.
    PROCEDURE pro_eliminar (
        p_id_servicio fide_servicios_tb.id_servicio%TYPE
    ) IS
    BEGIN
        DELETE FROM fide_servicios_tb
        WHERE
            id_servicio = p_id_servicio;

        COMMIT;
    END pro_eliminar;

    -- Muestra todos los registros de FIDE_SERVICIOS_TB recorriéndolos con un ciclo FOR.
    PROCEDURE pro_listar IS
    BEGIN
        FOR r IN (
            SELECT
                *
            FROM
                fide_servicios_tb
            ORDER BY
                id_servicio
        ) LOOP
            dbms_output.put_line(r.id_servicio
                                 || ' - '
                                 || r.nombre);
        END LOOP;
    END pro_listar;

END paq_servicios;
/
--==>
/*
-------------------------------------------------
PACKAGE: PAQ_CONSULTAS

Descripción:
Contiene las consultas que usa la aplicación web
sobre las tablas FIDE_CLIENTES_TB, FIDE_FALLECIDOS_TB,
FIDE_SERVICIOS_TB y FIDE_PROVEEDORES_TB.

Permite:

- Listar clientes, fallecidos, servicios y proveedores
- Obtener un cliente, fallecido, servicio o proveedor por su ID
- Obtener el siguiente ID libre de cada tabla

*/
CREATE OR REPLACE PACKAGE paq_consultas AS
    PROCEDURE pro_listar_clientes (
        p_cursor OUT SYS_REFCURSOR
    );

    PROCEDURE pro_obtener_cliente (
        p_id_cliente fide_clientes_tb.id_cliente%TYPE,
        p_cursor     OUT SYS_REFCURSOR
    );

    PROCEDURE pro_siguiente_id_cliente (
        p_id OUT fide_clientes_tb.id_cliente%TYPE
    );

    PROCEDURE pro_listar_fallecidos (
        p_cursor OUT SYS_REFCURSOR
    );

    PROCEDURE pro_obtener_fallecido (
        p_id_fallecido fide_fallecidos_tb.id_fallecido%TYPE,
        p_cursor       OUT SYS_REFCURSOR
    );

    PROCEDURE pro_siguiente_id_fallecido (
        p_id OUT fide_fallecidos_tb.id_fallecido%TYPE
    );

    PROCEDURE pro_listar_servicios (
        p_cursor OUT SYS_REFCURSOR
    );

    PROCEDURE pro_obtener_servicio (
        p_id_servicio fide_servicios_tb.id_servicio%TYPE,
        p_cursor      OUT SYS_REFCURSOR
    );

    PROCEDURE pro_siguiente_id_servicio (
        p_id OUT fide_servicios_tb.id_servicio%TYPE
    );

    PROCEDURE pro_listar_proveedores (
        p_cursor OUT SYS_REFCURSOR
    );

    PROCEDURE pro_obtener_proveedor (
        p_id_proveedor fide_proveedores_tb.id_proveedor%TYPE,
        p_cursor       OUT SYS_REFCURSOR
    );

    PROCEDURE pro_siguiente_id_proveedor (
        p_id OUT fide_proveedores_tb.id_proveedor%TYPE
    );

END paq_consultas;
/
CREATE OR REPLACE PACKAGE BODY paq_consultas AS

    -- Devuelve en un cursor todos los registros de clientes, ordenados por ID.
    PROCEDURE pro_listar_clientes (
        p_cursor OUT SYS_REFCURSOR
    ) IS
    BEGIN
        OPEN p_cursor FOR
            SELECT * FROM fide_clientes_tb ORDER BY id_cliente;
    END pro_listar_clientes;

    -- Devuelve en un cursor el cliente que tiene el ID recibido.
    PROCEDURE pro_obtener_cliente (
        p_id_cliente fide_clientes_tb.id_cliente%TYPE,
        p_cursor     OUT SYS_REFCURSOR
    ) IS
    BEGIN
        OPEN p_cursor FOR
            SELECT * FROM fide_clientes_tb WHERE id_cliente = p_id_cliente;
    END pro_obtener_cliente;

    -- Devuelve el siguiente ID libre para cliente (el mayor + 1).
    PROCEDURE pro_siguiente_id_cliente (
        p_id OUT fide_clientes_tb.id_cliente%TYPE
    ) IS
    BEGIN
        SELECT nvl(max(id_cliente), 0) + 1 INTO p_id FROM fide_clientes_tb;
    END pro_siguiente_id_cliente;

    -- Devuelve en un cursor todos los registros de fallecidos, ordenados por ID.
    PROCEDURE pro_listar_fallecidos (
        p_cursor OUT SYS_REFCURSOR
    ) IS
    BEGIN
        OPEN p_cursor FOR
            SELECT * FROM fide_fallecidos_tb ORDER BY id_fallecido;
    END pro_listar_fallecidos;

    -- Devuelve en un cursor el fallecido que tiene el ID recibido.
    PROCEDURE pro_obtener_fallecido (
        p_id_fallecido fide_fallecidos_tb.id_fallecido%TYPE,
        p_cursor       OUT SYS_REFCURSOR
    ) IS
    BEGIN
        OPEN p_cursor FOR
            SELECT * FROM fide_fallecidos_tb WHERE id_fallecido = p_id_fallecido;
    END pro_obtener_fallecido;

    -- Devuelve el siguiente ID libre para fallecido (el mayor + 1).
    PROCEDURE pro_siguiente_id_fallecido (
        p_id OUT fide_fallecidos_tb.id_fallecido%TYPE
    ) IS
    BEGIN
        SELECT nvl(max(id_fallecido), 0) + 1 INTO p_id FROM fide_fallecidos_tb;
    END pro_siguiente_id_fallecido;

    -- Devuelve en un cursor todos los registros de servicios, ordenados por ID.
    PROCEDURE pro_listar_servicios (
        p_cursor OUT SYS_REFCURSOR
    ) IS
    BEGIN
        OPEN p_cursor FOR
            SELECT * FROM fide_servicios_tb ORDER BY id_servicio;
    END pro_listar_servicios;

    -- Devuelve en un cursor el servicio que tiene el ID recibido.
    PROCEDURE pro_obtener_servicio (
        p_id_servicio fide_servicios_tb.id_servicio%TYPE,
        p_cursor      OUT SYS_REFCURSOR
    ) IS
    BEGIN
        OPEN p_cursor FOR
            SELECT * FROM fide_servicios_tb WHERE id_servicio = p_id_servicio;
    END pro_obtener_servicio;

    -- Devuelve el siguiente ID libre para servicio (el mayor + 1).
    PROCEDURE pro_siguiente_id_servicio (
        p_id OUT fide_servicios_tb.id_servicio%TYPE
    ) IS
    BEGIN
        SELECT nvl(max(id_servicio), 0) + 1 INTO p_id FROM fide_servicios_tb;
    END pro_siguiente_id_servicio;

    -- Devuelve en un cursor todos los registros de proveedores, ordenados por ID.
    PROCEDURE pro_listar_proveedores (
        p_cursor OUT SYS_REFCURSOR
    ) IS
    BEGIN
        OPEN p_cursor FOR
            SELECT * FROM fide_proveedores_tb ORDER BY id_proveedor;
    END pro_listar_proveedores;

    -- Devuelve en un cursor el proveedor que tiene el ID recibido.
    PROCEDURE pro_obtener_proveedor (
        p_id_proveedor fide_proveedores_tb.id_proveedor%TYPE,
        p_cursor       OUT SYS_REFCURSOR
    ) IS
    BEGIN
        OPEN p_cursor FOR
            SELECT * FROM fide_proveedores_tb WHERE id_proveedor = p_id_proveedor;
    END pro_obtener_proveedor;

    -- Devuelve el siguiente ID libre para proveedor (el mayor + 1).
    PROCEDURE pro_siguiente_id_proveedor (
        p_id OUT fide_proveedores_tb.id_proveedor%TYPE
    ) IS
    BEGIN
        SELECT nvl(max(id_proveedor), 0) + 1 INTO p_id FROM fide_proveedores_tb;
    END pro_siguiente_id_proveedor;

END paq_consultas;
/

/*
-------------------------------------------------
PACKAGE: PAQ_PRODUCTOS

Descripción:
Contiene el CRUD completo de la tabla
FIDE_PRODUCTOS_TB.

Permite:

- Insertar productos
- Consultar productos
- Actualizar productos
- Eliminar productos
- Listar productos

*/
CREATE OR REPLACE PACKAGE paq_productos AS
    PROCEDURE pro_insertar
     (
        p_id_producto fide_productos_tb.id_producto%TYPE,
        p_nombre      fide_productos_tb.nombre%TYPE,
        p_descripcion fide_productos_tb.descripcion%TYPE,
        p_precio      fide_productos_tb.precio%TYPE,
        p_existencias fide_productos_tb.existencias%TYPE,
        p_estado      fide_productos_tb.estado%TYPE
    );
    PROCEDURE pro_consultar
     (
        p_id_producto fide_productos_tb.id_producto%TYPE
    );
    PROCEDURE pro_actualizar
     (
        p_id_producto fide_productos_tb.id_producto%TYPE,
        p_nombre      fide_productos_tb.nombre%TYPE,
        p_descripcion fide_productos_tb.descripcion%TYPE,
        p_precio      fide_productos_tb.precio%TYPE,
        p_existencias fide_productos_tb.existencias%TYPE,
        p_estado      fide_productos_tb.estado%TYPE
    );
    PROCEDURE pro_eliminar
     (
        p_id_producto fide_productos_tb.id_producto%TYPE
    );
    PROCEDURE pro_listar;
END paq_productos;

/

CREATE OR REPLACE PACKAGE BODY paq_productos AS

    -- Inserta un registro nuevo en FIDE_PRODUCTOS_TB.
    PROCEDURE pro_insertar
     (
        p_id_producto fide_productos_tb.id_producto%TYPE,
        p_nombre      fide_productos_tb.nombre%TYPE,
        p_descripcion fide_productos_tb.descripcion%TYPE,
        p_precio      fide_productos_tb.precio%TYPE,
        p_existencias fide_productos_tb.existencias%TYPE,
        p_estado      fide_productos_tb.estado%TYPE
    )
     IS
    BEGIN
        INSERT INTO fide_productos_tb
         (
            id_producto,
            nombre,
            descripcion,
            precio,
            existencias,
            estado
        )
         VALUES
         (
         p_id_producto,
                   p_nombre,
                   p_descripcion,
                   p_precio,
                   p_existencias,
                   p_estado
                    );
        COMMIT;
    END pro_insertar;

    -- Busca un registro de FIDE_PRODUCTOS_TB por su llave y muestra sus datos.
    PROCEDURE pro_consultar
     (
        p_id_producto fide_productos_tb.id_producto%TYPE
    )
     IS
        v_reg fide_productos_tb%rowtype;
    BEGIN
        SELECT
            *
        INTO v_reg
        FROM
            fide_productos_tb
        WHERE
            id_producto = p_id_producto;
        dbms_output.put_line('ID_PRODUCTO: ' || v_reg.id_producto);
        dbms_output.put_line('NOMBRE: ' || v_reg.nombre);
        dbms_output.put_line('DESCRIPCION: ' || v_reg.descripcion);
        dbms_output.put_line('PRECIO: ' || v_reg.precio);
        dbms_output.put_line('EXISTENCIAS: ' || v_reg.existencias);
        dbms_output.put_line('ESTADO: ' || v_reg.estado);
    END pro_consultar;

    -- Modifica un registro de FIDE_PRODUCTOS_TB según su llave.
    PROCEDURE pro_actualizar
     (
        p_id_producto fide_productos_tb.id_producto%TYPE,
        p_nombre      fide_productos_tb.nombre%TYPE,
        p_descripcion fide_productos_tb.descripcion%TYPE,
        p_precio      fide_productos_tb.precio%TYPE,
        p_existencias fide_productos_tb.existencias%TYPE,
        p_estado      fide_productos_tb.estado%TYPE
    )
     IS
    BEGIN
        UPDATE fide_productos_tb
        SET
            nombre = p_nombre,
            descripcion = p_descripcion,
            precio = p_precio,
            existencias = p_existencias,
            estado = p_estado
        WHERE
            id_producto = p_id_producto;
        COMMIT;
    END pro_actualizar;

    -- Elimina un registro de FIDE_PRODUCTOS_TB según su llave.
    PROCEDURE pro_eliminar
     (
        p_id_producto fide_productos_tb.id_producto%TYPE
    )
     IS
    BEGIN
        DELETE FROM fide_productos_tb
        WHERE
            id_producto = p_id_producto;
        COMMIT;
    END pro_eliminar;

    -- Muestra todos los registros de FIDE_PRODUCTOS_TB recorriéndolos con un ciclo FOR.
    PROCEDURE pro_listar
     IS
    BEGIN
        FOR r IN
         (
            SELECT
                *
            FROM
                fide_productos_tb
            ORDER BY
                id_producto
        )
         LOOP
            dbms_output.put_line(r.id_producto
                                 || ' - '
                                 || r.nombre);
        END LOOP;
    END pro_listar;

END paq_productos;

/

/*
-------------------------------------------------
PACKAGE: PAQ_DESTINOS_FINALES

Descripción:
Contiene el CRUD completo de la tabla
FIDE_DESTINOS_FINALES_TB.

Permite:

- Insertar destinos finales
- Consultar destinos finales
- Actualizar destinos finales
- Eliminar destinos finales
- Listar destinos finales

*/
CREATE OR REPLACE PACKAGE paq_destinos_finales AS
    PROCEDURE pro_insertar
     (
        p_id_destino   fide_destinos_finales_tb.id_destino%TYPE,
        p_nombre       fide_destinos_finales_tb.nombre%TYPE,
        p_tipo_destino fide_destinos_finales_tb.tipo_destino%TYPE,
        p_ubicacion    fide_destinos_finales_tb.ubicacion%TYPE
    );
    PROCEDURE pro_consultar
     (
        p_id_destino fide_destinos_finales_tb.id_destino%TYPE
    );
    PROCEDURE pro_actualizar
     (
        p_id_destino   fide_destinos_finales_tb.id_destino%TYPE,
        p_nombre       fide_destinos_finales_tb.nombre%TYPE,
        p_tipo_destino fide_destinos_finales_tb.tipo_destino%TYPE,
        p_ubicacion    fide_destinos_finales_tb.ubicacion%TYPE
    );
    PROCEDURE pro_eliminar
     (
        p_id_destino fide_destinos_finales_tb.id_destino%TYPE
    );
    PROCEDURE pro_listar;
END paq_destinos_finales;

/

CREATE OR REPLACE PACKAGE BODY paq_destinos_finales AS

    -- Inserta un registro nuevo en FIDE_DESTINOS_FINALES_TB.
    PROCEDURE pro_insertar
     (
        p_id_destino   fide_destinos_finales_tb.id_destino%TYPE,
        p_nombre       fide_destinos_finales_tb.nombre%TYPE,
        p_tipo_destino fide_destinos_finales_tb.tipo_destino%TYPE,
        p_ubicacion    fide_destinos_finales_tb.ubicacion%TYPE
    )
     IS
    BEGIN
        INSERT INTO fide_destinos_finales_tb
         (
            id_destino,
            nombre,
            tipo_destino,
            ubicacion
        )
         VALUES
         (
         p_id_destino,
                   p_nombre,
                   p_tipo_destino,
                   p_ubicacion
                    );
        COMMIT;
    END pro_insertar;

    -- Busca un registro de FIDE_DESTINOS_FINALES_TB por su llave y muestra sus datos.
    PROCEDURE pro_consultar
     (
        p_id_destino fide_destinos_finales_tb.id_destino%TYPE
    )
     IS
        v_reg fide_destinos_finales_tb%rowtype;
    BEGIN
        SELECT
            *
        INTO v_reg
        FROM
            fide_destinos_finales_tb
        WHERE
            id_destino = p_id_destino;
        dbms_output.put_line('ID_DESTINO: ' || v_reg.id_destino);
        dbms_output.put_line('NOMBRE: ' || v_reg.nombre);
        dbms_output.put_line('TIPO_DESTINO: ' || v_reg.tipo_destino);
        dbms_output.put_line('UBICACION: ' || v_reg.ubicacion);
    END pro_consultar;

    -- Modifica un registro de FIDE_DESTINOS_FINALES_TB según su llave.
    PROCEDURE pro_actualizar
     (
        p_id_destino   fide_destinos_finales_tb.id_destino%TYPE,
        p_nombre       fide_destinos_finales_tb.nombre%TYPE,
        p_tipo_destino fide_destinos_finales_tb.tipo_destino%TYPE,
        p_ubicacion    fide_destinos_finales_tb.ubicacion%TYPE
    )
     IS
    BEGIN
        UPDATE fide_destinos_finales_tb
        SET
            nombre = p_nombre,
            tipo_destino = p_tipo_destino,
            ubicacion = p_ubicacion
        WHERE
            id_destino = p_id_destino;
        COMMIT;
    END pro_actualizar;

    -- Elimina un registro de FIDE_DESTINOS_FINALES_TB según su llave.
    PROCEDURE pro_eliminar
     (
        p_id_destino fide_destinos_finales_tb.id_destino%TYPE
    )
     IS
    BEGIN
        DELETE FROM fide_destinos_finales_tb
        WHERE
            id_destino = p_id_destino;
        COMMIT;
    END pro_eliminar;

    -- Muestra todos los registros de FIDE_DESTINOS_FINALES_TB recorriéndolos con un ciclo FOR.
    PROCEDURE pro_listar
     IS
    BEGIN
        FOR r IN
         (
            SELECT
                *
            FROM
                fide_destinos_finales_tb
            ORDER BY
                id_destino
        )
         LOOP
            dbms_output.put_line(r.id_destino
                                 || ' - '
                                 || r.nombre);
        END LOOP;
    END pro_listar;

END paq_destinos_finales;

/

/*
-------------------------------------------------
PACKAGE: PAQ_CONTRATOS

Descripción:
Contiene el CRUD completo de la tabla
FIDE_CONTRATOS_TB.

Permite:

- Insertar contratos
- Consultar contratos
- Actualizar contratos
- Eliminar contratos
- Listar contratos

*/
CREATE OR REPLACE PACKAGE paq_contratos AS
    PROCEDURE pro_insertar
     (
        p_id_contrato     fide_contratos_tb.id_contrato%TYPE,
        p_numero_contrato fide_contratos_tb.numero_contrato%TYPE,
        p_id_cliente      fide_contratos_tb.id_cliente%TYPE,
        p_id_fallecido    fide_contratos_tb.id_fallecido%TYPE,
        p_fecha_contrato  fide_contratos_tb.fecha_contrato%TYPE,
        p_total           fide_contratos_tb.total%TYPE,
        p_adelanto        fide_contratos_tb.adelanto%TYPE,
        p_saldo           fide_contratos_tb.saldo%TYPE,
        p_estado          fide_contratos_tb.estado%TYPE
    );
    PROCEDURE pro_consultar
     (
        p_id_contrato fide_contratos_tb.id_contrato%TYPE
    );
    PROCEDURE pro_actualizar
     (
        p_id_contrato     fide_contratos_tb.id_contrato%TYPE,
        p_numero_contrato fide_contratos_tb.numero_contrato%TYPE,
        p_id_cliente      fide_contratos_tb.id_cliente%TYPE,
        p_id_fallecido    fide_contratos_tb.id_fallecido%TYPE,
        p_fecha_contrato  fide_contratos_tb.fecha_contrato%TYPE,
        p_total           fide_contratos_tb.total%TYPE,
        p_adelanto        fide_contratos_tb.adelanto%TYPE,
        p_saldo           fide_contratos_tb.saldo%TYPE,
        p_estado          fide_contratos_tb.estado%TYPE
    );
    PROCEDURE pro_eliminar
     (
        p_id_contrato fide_contratos_tb.id_contrato%TYPE
    );
    PROCEDURE pro_listar;
END paq_contratos;

/

CREATE OR REPLACE PACKAGE BODY paq_contratos AS

    -- Inserta un registro nuevo en FIDE_CONTRATOS_TB.
    PROCEDURE pro_insertar
     (
        p_id_contrato     fide_contratos_tb.id_contrato%TYPE,
        p_numero_contrato fide_contratos_tb.numero_contrato%TYPE,
        p_id_cliente      fide_contratos_tb.id_cliente%TYPE,
        p_id_fallecido    fide_contratos_tb.id_fallecido%TYPE,
        p_fecha_contrato  fide_contratos_tb.fecha_contrato%TYPE,
        p_total           fide_contratos_tb.total%TYPE,
        p_adelanto        fide_contratos_tb.adelanto%TYPE,
        p_saldo           fide_contratos_tb.saldo%TYPE,
        p_estado          fide_contratos_tb.estado%TYPE
    )
     IS
    BEGIN
        INSERT INTO fide_contratos_tb
         (
            id_contrato,
            numero_contrato,
            id_cliente,
            id_fallecido,
            fecha_contrato,
            total,
            adelanto,
            saldo,
            estado
        )
         VALUES
         (
         p_id_contrato,
                   p_numero_contrato,
                   p_id_cliente,
                   p_id_fallecido,
                   p_fecha_contrato,
                   p_total,
                   p_adelanto,
                   p_saldo,
                   p_estado
                    );
        COMMIT;
    END pro_insertar;

    -- Busca un registro de FIDE_CONTRATOS_TB por su llave y muestra sus datos.
    PROCEDURE pro_consultar
     (
        p_id_contrato fide_contratos_tb.id_contrato%TYPE
    )
     IS
        v_reg fide_contratos_tb%rowtype;
    BEGIN
        SELECT
            *
        INTO v_reg
        FROM
            fide_contratos_tb
        WHERE
            id_contrato = p_id_contrato;
        dbms_output.put_line('ID_CONTRATO: ' || v_reg.id_contrato);
        dbms_output.put_line('NUMERO_CONTRATO: ' || v_reg.numero_contrato);
        dbms_output.put_line('ID_CLIENTE: ' || v_reg.id_cliente);
        dbms_output.put_line('ID_FALLECIDO: ' || v_reg.id_fallecido);
        dbms_output.put_line('FECHA_CONTRATO: ' || v_reg.fecha_contrato);
        dbms_output.put_line('TOTAL: ' || v_reg.total);
        dbms_output.put_line('ADELANTO: ' || v_reg.adelanto);
        dbms_output.put_line('SALDO: ' || v_reg.saldo);
        dbms_output.put_line('ESTADO: ' || v_reg.estado);
    END pro_consultar;

    -- Modifica un registro de FIDE_CONTRATOS_TB según su llave.
    PROCEDURE pro_actualizar
     (
        p_id_contrato     fide_contratos_tb.id_contrato%TYPE,
        p_numero_contrato fide_contratos_tb.numero_contrato%TYPE,
        p_id_cliente      fide_contratos_tb.id_cliente%TYPE,
        p_id_fallecido    fide_contratos_tb.id_fallecido%TYPE,
        p_fecha_contrato  fide_contratos_tb.fecha_contrato%TYPE,
        p_total           fide_contratos_tb.total%TYPE,
        p_adelanto        fide_contratos_tb.adelanto%TYPE,
        p_saldo           fide_contratos_tb.saldo%TYPE,
        p_estado          fide_contratos_tb.estado%TYPE
    )
     IS
    BEGIN
        UPDATE fide_contratos_tb
        SET
            numero_contrato = p_numero_contrato,
            id_cliente = p_id_cliente,
            id_fallecido = p_id_fallecido,
            fecha_contrato = p_fecha_contrato,
            total = p_total,
            adelanto = p_adelanto,
            saldo = p_saldo,
            estado = p_estado
        WHERE
            id_contrato = p_id_contrato;
        COMMIT;
    END pro_actualizar;

    -- Elimina un registro de FIDE_CONTRATOS_TB según su llave.
    PROCEDURE pro_eliminar
     (
        p_id_contrato fide_contratos_tb.id_contrato%TYPE
    )
     IS
    BEGIN
        DELETE FROM fide_contratos_tb
        WHERE
            id_contrato = p_id_contrato;
        COMMIT;
    END pro_eliminar;

    -- Muestra todos los registros de FIDE_CONTRATOS_TB recorriéndolos con un ciclo FOR.
    PROCEDURE pro_listar
     IS
    BEGIN
        FOR r IN
         (
            SELECT
                *
            FROM
                fide_contratos_tb
            ORDER BY
                id_contrato
        )
         LOOP
            dbms_output.put_line(r.id_contrato
                                 || ' - '
                                 || r.numero_contrato);
        END LOOP;
    END pro_listar;

END paq_contratos;

/

/*
-------------------------------------------------
PACKAGE: PAQ_CONTRATO_SERVICIOS

Descripción:
Contiene el CRUD completo de la tabla
FIDE_CONTRATO_SERVICIOS_TB.

Permite:

- Insertar servicios de contrato
- Consultar servicios de contrato
- Actualizar servicios de contrato
- Eliminar servicios de contrato
- Listar servicios de contrato

*/
CREATE OR REPLACE PACKAGE paq_contrato_servicios AS
    PROCEDURE pro_insertar
     (
        p_id_contrato     fide_contrato_servicios_tb.id_contrato%TYPE,
        p_id_servicio     fide_contrato_servicios_tb.id_servicio%TYPE,
        p_cantidad        fide_contrato_servicios_tb.cantidad%TYPE,
        p_precio_unitario fide_contrato_servicios_tb.precio_unitario%TYPE
    );
    PROCEDURE pro_consultar
     (
        p_id_contrato fide_contrato_servicios_tb.id_contrato%TYPE,
        p_id_servicio fide_contrato_servicios_tb.id_servicio%TYPE
    );
    PROCEDURE pro_actualizar
     (
        p_id_contrato     fide_contrato_servicios_tb.id_contrato%TYPE,
        p_id_servicio     fide_contrato_servicios_tb.id_servicio%TYPE,
        p_cantidad        fide_contrato_servicios_tb.cantidad%TYPE,
        p_precio_unitario fide_contrato_servicios_tb.precio_unitario%TYPE
    );
    PROCEDURE pro_eliminar
     (
        p_id_contrato fide_contrato_servicios_tb.id_contrato%TYPE,
        p_id_servicio fide_contrato_servicios_tb.id_servicio%TYPE
    );
    PROCEDURE pro_listar;
END paq_contrato_servicios;

/

CREATE OR REPLACE PACKAGE BODY paq_contrato_servicios AS

    -- Inserta un registro nuevo en FIDE_CONTRATO_SERVICIOS_TB.
    PROCEDURE pro_insertar
     (
        p_id_contrato     fide_contrato_servicios_tb.id_contrato%TYPE,
        p_id_servicio     fide_contrato_servicios_tb.id_servicio%TYPE,
        p_cantidad        fide_contrato_servicios_tb.cantidad%TYPE,
        p_precio_unitario fide_contrato_servicios_tb.precio_unitario%TYPE
    )
     IS
    BEGIN
        INSERT INTO fide_contrato_servicios_tb
         (
            id_contrato,
            id_servicio,
            cantidad,
            precio_unitario
        )
         VALUES
         (
         p_id_contrato,
                   p_id_servicio,
                   p_cantidad,
                   p_precio_unitario
                    );
        COMMIT;
    END pro_insertar;

    -- Busca un registro de FIDE_CONTRATO_SERVICIOS_TB por su llave y muestra sus datos.
    PROCEDURE pro_consultar
     (
        p_id_contrato fide_contrato_servicios_tb.id_contrato%TYPE,
        p_id_servicio fide_contrato_servicios_tb.id_servicio%TYPE
    )
     IS
        v_reg fide_contrato_servicios_tb%rowtype;
    BEGIN
        SELECT
            *
        INTO v_reg
        FROM
            fide_contrato_servicios_tb
        WHERE
                id_contrato = p_id_contrato
            AND id_servicio = p_id_servicio;
        dbms_output.put_line('ID_CONTRATO: ' || v_reg.id_contrato);
        dbms_output.put_line('ID_SERVICIO: ' || v_reg.id_servicio);
        dbms_output.put_line('CANTIDAD: ' || v_reg.cantidad);
        dbms_output.put_line('PRECIO_UNITARIO: ' || v_reg.precio_unitario);
    END pro_consultar;

    -- Modifica un registro de FIDE_CONTRATO_SERVICIOS_TB según su llave.
    PROCEDURE pro_actualizar
     (
        p_id_contrato     fide_contrato_servicios_tb.id_contrato%TYPE,
        p_id_servicio     fide_contrato_servicios_tb.id_servicio%TYPE,
        p_cantidad        fide_contrato_servicios_tb.cantidad%TYPE,
        p_precio_unitario fide_contrato_servicios_tb.precio_unitario%TYPE
    )
     IS
    BEGIN
        UPDATE fide_contrato_servicios_tb
        SET
            cantidad = p_cantidad,
            precio_unitario = p_precio_unitario
        WHERE
                id_contrato = p_id_contrato
            AND id_servicio = p_id_servicio;
        COMMIT;
    END pro_actualizar;

    -- Elimina un registro de FIDE_CONTRATO_SERVICIOS_TB según su llave.
    PROCEDURE pro_eliminar
     (
        p_id_contrato fide_contrato_servicios_tb.id_contrato%TYPE,
        p_id_servicio fide_contrato_servicios_tb.id_servicio%TYPE
    )
     IS
    BEGIN
        DELETE FROM fide_contrato_servicios_tb
        WHERE
                id_contrato = p_id_contrato
            AND id_servicio = p_id_servicio;
        COMMIT;
    END pro_eliminar;

    -- Muestra todos los registros de FIDE_CONTRATO_SERVICIOS_TB recorriéndolos con un ciclo FOR.
    PROCEDURE pro_listar
     IS
    BEGIN
        FOR r IN
         (
            SELECT
                *
            FROM
                fide_contrato_servicios_tb
            ORDER BY
                id_contrato,
                id_servicio
        )
         LOOP
            dbms_output.put_line(r.id_contrato
                                 || ' - '
                                 || r.id_servicio
                                 || ' - '
                                 || r.cantidad);
        END LOOP;
    END pro_listar;

END paq_contrato_servicios;

/

/*
-------------------------------------------------
PACKAGE: PAQ_CONTRATO_PRODUCTOS

Descripción:
Contiene el CRUD completo de la tabla
FIDE_CONTRATO_PRODUCTOS_TB.

Permite:

- Insertar productos de contrato
- Consultar productos de contrato
- Actualizar productos de contrato
- Eliminar productos de contrato
- Listar productos de contrato

*/
CREATE OR REPLACE PACKAGE paq_contrato_productos AS
    PROCEDURE pro_insertar
     (
        p_id_contrato     fide_contrato_productos_tb.id_contrato%TYPE,
        p_id_producto     fide_contrato_productos_tb.id_producto%TYPE,
        p_cantidad        fide_contrato_productos_tb.cantidad%TYPE,
        p_precio_unitario fide_contrato_productos_tb.precio_unitario%TYPE
    );
    PROCEDURE pro_consultar
     (
        p_id_contrato fide_contrato_productos_tb.id_contrato%TYPE,
        p_id_producto fide_contrato_productos_tb.id_producto%TYPE
    );
    PROCEDURE pro_actualizar
     (
        p_id_contrato     fide_contrato_productos_tb.id_contrato%TYPE,
        p_id_producto     fide_contrato_productos_tb.id_producto%TYPE,
        p_cantidad        fide_contrato_productos_tb.cantidad%TYPE,
        p_precio_unitario fide_contrato_productos_tb.precio_unitario%TYPE
    );
    PROCEDURE pro_eliminar
     (
        p_id_contrato fide_contrato_productos_tb.id_contrato%TYPE,
        p_id_producto fide_contrato_productos_tb.id_producto%TYPE
    );
    PROCEDURE pro_listar;
END paq_contrato_productos;

/

CREATE OR REPLACE PACKAGE BODY paq_contrato_productos AS

    -- Inserta un registro nuevo en FIDE_CONTRATO_PRODUCTOS_TB.
    PROCEDURE pro_insertar
     (
        p_id_contrato     fide_contrato_productos_tb.id_contrato%TYPE,
        p_id_producto     fide_contrato_productos_tb.id_producto%TYPE,
        p_cantidad        fide_contrato_productos_tb.cantidad%TYPE,
        p_precio_unitario fide_contrato_productos_tb.precio_unitario%TYPE
    )
     IS
    BEGIN
        INSERT INTO fide_contrato_productos_tb
         (
            id_contrato,
            id_producto,
            cantidad,
            precio_unitario
        )
         VALUES
         (
         p_id_contrato,
                   p_id_producto,
                   p_cantidad,
                   p_precio_unitario
                    );
        COMMIT;
    END pro_insertar;

    -- Busca un registro de FIDE_CONTRATO_PRODUCTOS_TB por su llave y muestra sus datos.
    PROCEDURE pro_consultar
     (
        p_id_contrato fide_contrato_productos_tb.id_contrato%TYPE,
        p_id_producto fide_contrato_productos_tb.id_producto%TYPE
    )
     IS
        v_reg fide_contrato_productos_tb%rowtype;
    BEGIN
        SELECT
            *
        INTO v_reg
        FROM
            fide_contrato_productos_tb
        WHERE
                id_contrato = p_id_contrato
            AND id_producto = p_id_producto;
        dbms_output.put_line('ID_CONTRATO: ' || v_reg.id_contrato);
        dbms_output.put_line('ID_PRODUCTO: ' || v_reg.id_producto);
        dbms_output.put_line('CANTIDAD: ' || v_reg.cantidad);
        dbms_output.put_line('PRECIO_UNITARIO: ' || v_reg.precio_unitario);
    END pro_consultar;

    -- Modifica un registro de FIDE_CONTRATO_PRODUCTOS_TB según su llave.
    PROCEDURE pro_actualizar
     (
        p_id_contrato     fide_contrato_productos_tb.id_contrato%TYPE,
        p_id_producto     fide_contrato_productos_tb.id_producto%TYPE,
        p_cantidad        fide_contrato_productos_tb.cantidad%TYPE,
        p_precio_unitario fide_contrato_productos_tb.precio_unitario%TYPE
    )
     IS
    BEGIN
        UPDATE fide_contrato_productos_tb
        SET
            cantidad = p_cantidad,
            precio_unitario = p_precio_unitario
        WHERE
                id_contrato = p_id_contrato
            AND id_producto = p_id_producto;
        COMMIT;
    END pro_actualizar;

    -- Elimina un registro de FIDE_CONTRATO_PRODUCTOS_TB según su llave.
    PROCEDURE pro_eliminar
     (
        p_id_contrato fide_contrato_productos_tb.id_contrato%TYPE,
        p_id_producto fide_contrato_productos_tb.id_producto%TYPE
    )
     IS
    BEGIN
        DELETE FROM fide_contrato_productos_tb
        WHERE
                id_contrato = p_id_contrato
            AND id_producto = p_id_producto;
        COMMIT;
    END pro_eliminar;

    -- Muestra todos los registros de FIDE_CONTRATO_PRODUCTOS_TB recorriéndolos con un ciclo FOR.
    PROCEDURE pro_listar
     IS
    BEGIN
        FOR r IN
         (
            SELECT
                *
            FROM
                fide_contrato_productos_tb
            ORDER BY
                id_contrato,
                id_producto
        )
         LOOP
            dbms_output.put_line(r.id_contrato
                                 || ' - '
                                 || r.id_producto
                                 || ' - '
                                 || r.cantidad);
        END LOOP;
    END pro_listar;

END paq_contrato_productos;

/

/*
-------------------------------------------------
PACKAGE: PAQ_DESTINOS_CONTRATOS

Descripción:
Contiene el CRUD completo de la tabla
FIDE_DESTINOS_CONTRATOS_TB.

Permite:

- Insertar destinos de contrato
- Consultar destinos de contrato
- Actualizar destinos de contrato
- Eliminar destinos de contrato
- Listar destinos de contrato

*/
CREATE OR REPLACE PACKAGE paq_destinos_contratos AS
    PROCEDURE pro_insertar
     (
        p_id_destino_contrato fide_destinos_contratos_tb.id_destino_contrato%TYPE,
        p_id_contrato         fide_destinos_contratos_tb.id_contrato%TYPE,
        p_id_destino          fide_destinos_contratos_tb.id_destino%TYPE,
        p_fecha_hora          fide_destinos_contratos_tb.fecha_hora%TYPE
    );
    PROCEDURE pro_consultar
     (
        p_id_destino_contrato fide_destinos_contratos_tb.id_destino_contrato%TYPE
    );
    PROCEDURE pro_actualizar
     (
        p_id_destino_contrato fide_destinos_contratos_tb.id_destino_contrato%TYPE,
        p_id_contrato         fide_destinos_contratos_tb.id_contrato%TYPE,
        p_id_destino          fide_destinos_contratos_tb.id_destino%TYPE,
        p_fecha_hora          fide_destinos_contratos_tb.fecha_hora%TYPE
    );
    PROCEDURE pro_eliminar
     (
        p_id_destino_contrato fide_destinos_contratos_tb.id_destino_contrato%TYPE
    );
    PROCEDURE pro_listar;
END paq_destinos_contratos;

/

CREATE OR REPLACE PACKAGE BODY paq_destinos_contratos AS

    -- Inserta un registro nuevo en FIDE_DESTINOS_CONTRATOS_TB.
    PROCEDURE pro_insertar
     (
        p_id_destino_contrato fide_destinos_contratos_tb.id_destino_contrato%TYPE,
        p_id_contrato         fide_destinos_contratos_tb.id_contrato%TYPE,
        p_id_destino          fide_destinos_contratos_tb.id_destino%TYPE,
        p_fecha_hora          fide_destinos_contratos_tb.fecha_hora%TYPE
    )
     IS
    BEGIN
        INSERT INTO fide_destinos_contratos_tb
         (
            id_destino_contrato,
            id_contrato,
            id_destino,
            fecha_hora
        )
         VALUES
         (
         p_id_destino_contrato,
                   p_id_contrato,
                   p_id_destino,
                   p_fecha_hora
                    );
        COMMIT;
    END pro_insertar;

    -- Busca un registro de FIDE_DESTINOS_CONTRATOS_TB por su llave y muestra sus datos.
    PROCEDURE pro_consultar
     (
        p_id_destino_contrato fide_destinos_contratos_tb.id_destino_contrato%TYPE
    )
     IS
        v_reg fide_destinos_contratos_tb%rowtype;
    BEGIN
        SELECT
            *
        INTO v_reg
        FROM
            fide_destinos_contratos_tb
        WHERE
            id_destino_contrato = p_id_destino_contrato;
        dbms_output.put_line('ID_DESTINO_CONTRATO: ' || v_reg.id_destino_contrato);
        dbms_output.put_line('ID_CONTRATO: ' || v_reg.id_contrato);
        dbms_output.put_line('ID_DESTINO: ' || v_reg.id_destino);
        dbms_output.put_line('FECHA_HORA: ' || v_reg.fecha_hora);
    END pro_consultar;

    -- Modifica un registro de FIDE_DESTINOS_CONTRATOS_TB según su llave.
    PROCEDURE pro_actualizar
     (
        p_id_destino_contrato fide_destinos_contratos_tb.id_destino_contrato%TYPE,
        p_id_contrato         fide_destinos_contratos_tb.id_contrato%TYPE,
        p_id_destino          fide_destinos_contratos_tb.id_destino%TYPE,
        p_fecha_hora          fide_destinos_contratos_tb.fecha_hora%TYPE
    )
     IS
    BEGIN
        UPDATE fide_destinos_contratos_tb
        SET
            id_contrato = p_id_contrato,
            id_destino = p_id_destino,
            fecha_hora = p_fecha_hora
        WHERE
            id_destino_contrato = p_id_destino_contrato;
        COMMIT;
    END pro_actualizar;

    -- Elimina un registro de FIDE_DESTINOS_CONTRATOS_TB según su llave.
    PROCEDURE pro_eliminar
     (
        p_id_destino_contrato fide_destinos_contratos_tb.id_destino_contrato%TYPE
    )
     IS
    BEGIN
        DELETE FROM fide_destinos_contratos_tb
        WHERE
            id_destino_contrato = p_id_destino_contrato;
        COMMIT;
    END pro_eliminar;

    -- Muestra todos los registros de FIDE_DESTINOS_CONTRATOS_TB recorriéndolos con un ciclo FOR.
    PROCEDURE pro_listar
     IS
    BEGIN
        FOR r IN
         (
            SELECT
                *
            FROM
                fide_destinos_contratos_tb
            ORDER BY
                id_destino_contrato
        )
         LOOP
            dbms_output.put_line(r.id_destino_contrato
                                 || ' - '
                                 || r.id_contrato);
        END LOOP;
    END pro_listar;

END paq_destinos_contratos;

/

/*
-------------------------------------------------
PACKAGE: PAQ_PAGOS

Descripción:
Contiene el CRUD completo de la tabla
FIDE_PAGOS_TB.

Permite:

- Insertar pagos
- Consultar pagos
- Actualizar pagos
- Eliminar pagos
- Listar pagos

*/
CREATE OR REPLACE PACKAGE paq_pagos AS
    PROCEDURE pro_insertar
     (
        p_id_pago     fide_pagos_tb.id_pago%TYPE,
        p_id_contrato fide_pagos_tb.id_contrato%TYPE,
        p_metodo_pago fide_pagos_tb.metodo_pago%TYPE,
        p_monto       fide_pagos_tb.monto%TYPE,
        p_fecha_pago  fide_pagos_tb.fecha_pago%TYPE,
        p_comprobante fide_pagos_tb.comprobante%TYPE
    );
    PROCEDURE pro_consultar
     (
        p_id_pago fide_pagos_tb.id_pago%TYPE
    );
    PROCEDURE pro_actualizar
     (
        p_id_pago     fide_pagos_tb.id_pago%TYPE,
        p_id_contrato fide_pagos_tb.id_contrato%TYPE,
        p_metodo_pago fide_pagos_tb.metodo_pago%TYPE,
        p_monto       fide_pagos_tb.monto%TYPE,
        p_fecha_pago  fide_pagos_tb.fecha_pago%TYPE,
        p_comprobante fide_pagos_tb.comprobante%TYPE
    );
    PROCEDURE pro_eliminar
     (
        p_id_pago fide_pagos_tb.id_pago%TYPE
    );
    PROCEDURE pro_listar;
END paq_pagos;

/

CREATE OR REPLACE PACKAGE BODY paq_pagos AS

    -- Inserta un registro nuevo en FIDE_PAGOS_TB.
    PROCEDURE pro_insertar
     (
        p_id_pago     fide_pagos_tb.id_pago%TYPE,
        p_id_contrato fide_pagos_tb.id_contrato%TYPE,
        p_metodo_pago fide_pagos_tb.metodo_pago%TYPE,
        p_monto       fide_pagos_tb.monto%TYPE,
        p_fecha_pago  fide_pagos_tb.fecha_pago%TYPE,
        p_comprobante fide_pagos_tb.comprobante%TYPE
    )
     IS
    BEGIN
        INSERT INTO fide_pagos_tb
         (
            id_pago,
            id_contrato,
            metodo_pago,
            monto,
            fecha_pago,
            comprobante
        )
         VALUES
         (
         p_id_pago,
                   p_id_contrato,
                   p_metodo_pago,
                   p_monto,
                   p_fecha_pago,
                   p_comprobante
                    );
        COMMIT;
    END pro_insertar;

    -- Busca un registro de FIDE_PAGOS_TB por su llave y muestra sus datos.
    PROCEDURE pro_consultar
     (
        p_id_pago fide_pagos_tb.id_pago%TYPE
    )
     IS
        v_reg fide_pagos_tb%rowtype;
    BEGIN
        SELECT
            *
        INTO v_reg
        FROM
            fide_pagos_tb
        WHERE
            id_pago = p_id_pago;
        dbms_output.put_line('ID_PAGO: ' || v_reg.id_pago);
        dbms_output.put_line('ID_CONTRATO: ' || v_reg.id_contrato);
        dbms_output.put_line('METODO_PAGO: ' || v_reg.metodo_pago);
        dbms_output.put_line('MONTO: ' || v_reg.monto);
        dbms_output.put_line('FECHA_PAGO: ' || v_reg.fecha_pago);
        dbms_output.put_line('COMPROBANTE: ' || v_reg.comprobante);
    END pro_consultar;

    -- Modifica un registro de FIDE_PAGOS_TB según su llave.
    PROCEDURE pro_actualizar
     (
        p_id_pago     fide_pagos_tb.id_pago%TYPE,
        p_id_contrato fide_pagos_tb.id_contrato%TYPE,
        p_metodo_pago fide_pagos_tb.metodo_pago%TYPE,
        p_monto       fide_pagos_tb.monto%TYPE,
        p_fecha_pago  fide_pagos_tb.fecha_pago%TYPE,
        p_comprobante fide_pagos_tb.comprobante%TYPE
    )
     IS
    BEGIN
        UPDATE fide_pagos_tb
        SET
            id_contrato = p_id_contrato,
            metodo_pago = p_metodo_pago,
            monto = p_monto,
            fecha_pago = p_fecha_pago,
            comprobante = p_comprobante
        WHERE
            id_pago = p_id_pago;
        COMMIT;
    END pro_actualizar;

    -- Elimina un registro de FIDE_PAGOS_TB según su llave.
    PROCEDURE pro_eliminar
     (
        p_id_pago fide_pagos_tb.id_pago%TYPE
    )
     IS
    BEGIN
        DELETE FROM fide_pagos_tb
        WHERE
            id_pago = p_id_pago;
        COMMIT;
    END pro_eliminar;

    -- Muestra todos los registros de FIDE_PAGOS_TB recorriéndolos con un ciclo FOR.
    PROCEDURE pro_listar
     IS
    BEGIN
        FOR r IN
         (
            SELECT
                *
            FROM
                fide_pagos_tb
            ORDER BY
                id_pago
        )
         LOOP
            dbms_output.put_line(r.id_pago
                                 || ' - '
                                 || r.id_contrato);
        END LOOP;
    END pro_listar;

END paq_pagos;

/

/*
-------------------------------------------------
PACKAGE: PAQ_PROVEEDORES

Descripción:
Contiene el CRUD completo de la tabla
FIDE_PROVEEDORES_TB.

Permite:

- Insertar proveedores
- Consultar proveedores
- Actualizar proveedores
- Eliminar proveedores
- Listar proveedores

*/
CREATE OR REPLACE PACKAGE paq_proveedores AS
    PROCEDURE pro_insertar
     (
        p_id_proveedor fide_proveedores_tb.id_proveedor%TYPE,
        p_nombre       fide_proveedores_tb.nombre%TYPE,
        p_telefono     fide_proveedores_tb.telefono%TYPE,
        p_correo       fide_proveedores_tb.correo%TYPE,
        p_estado       fide_proveedores_tb.estado%TYPE
    );
    PROCEDURE pro_consultar
     (
        p_id_proveedor fide_proveedores_tb.id_proveedor%TYPE
    );
    PROCEDURE pro_actualizar
     (
        p_id_proveedor fide_proveedores_tb.id_proveedor%TYPE,
        p_nombre       fide_proveedores_tb.nombre%TYPE,
        p_telefono     fide_proveedores_tb.telefono%TYPE,
        p_correo       fide_proveedores_tb.correo%TYPE,
        p_estado       fide_proveedores_tb.estado%TYPE
    );
    PROCEDURE pro_eliminar
     (
        p_id_proveedor fide_proveedores_tb.id_proveedor%TYPE
    );
    PROCEDURE pro_listar;
END paq_proveedores;

/

CREATE OR REPLACE PACKAGE BODY paq_proveedores AS

    -- Inserta un registro nuevo en FIDE_PROVEEDORES_TB.
    PROCEDURE pro_insertar
     (
        p_id_proveedor fide_proveedores_tb.id_proveedor%TYPE,
        p_nombre       fide_proveedores_tb.nombre%TYPE,
        p_telefono     fide_proveedores_tb.telefono%TYPE,
        p_correo       fide_proveedores_tb.correo%TYPE,
        p_estado       fide_proveedores_tb.estado%TYPE
    )
     IS
    BEGIN
        INSERT INTO fide_proveedores_tb
         (
            id_proveedor,
            nombre,
            telefono,
            correo,
            estado
        )
         VALUES
         (
         p_id_proveedor,
                   p_nombre,
                   p_telefono,
                   p_correo,
                   p_estado
                    );
        COMMIT;
    END pro_insertar;

    -- Busca un registro de FIDE_PROVEEDORES_TB por su llave y muestra sus datos.
    PROCEDURE pro_consultar
     (
        p_id_proveedor fide_proveedores_tb.id_proveedor%TYPE
    )
     IS
        v_reg fide_proveedores_tb%rowtype;
    BEGIN
        SELECT
            *
        INTO v_reg
        FROM
            fide_proveedores_tb
        WHERE
            id_proveedor = p_id_proveedor;
        dbms_output.put_line('ID_PROVEEDOR: ' || v_reg.id_proveedor);
        dbms_output.put_line('NOMBRE: ' || v_reg.nombre);
        dbms_output.put_line('TELEFONO: ' || v_reg.telefono);
        dbms_output.put_line('CORREO: ' || v_reg.correo);
        dbms_output.put_line('ESTADO: ' || v_reg.estado);
    END pro_consultar;

    -- Modifica un registro de FIDE_PROVEEDORES_TB según su llave.
    PROCEDURE pro_actualizar
     (
        p_id_proveedor fide_proveedores_tb.id_proveedor%TYPE,
        p_nombre       fide_proveedores_tb.nombre%TYPE,
        p_telefono     fide_proveedores_tb.telefono%TYPE,
        p_correo       fide_proveedores_tb.correo%TYPE,
        p_estado       fide_proveedores_tb.estado%TYPE
    )
     IS
    BEGIN
        UPDATE fide_proveedores_tb
        SET
            nombre = p_nombre,
            telefono = p_telefono,
            correo = p_correo,
            estado = p_estado
        WHERE
            id_proveedor = p_id_proveedor;
        COMMIT;
    END pro_actualizar;

    -- Elimina un registro de FIDE_PROVEEDORES_TB según su llave.
    PROCEDURE pro_eliminar
     (
        p_id_proveedor fide_proveedores_tb.id_proveedor%TYPE
    )
     IS
    BEGIN
        DELETE FROM fide_proveedores_tb
        WHERE
            id_proveedor = p_id_proveedor;
        COMMIT;
    END pro_eliminar;

    -- Muestra todos los registros de FIDE_PROVEEDORES_TB recorriéndolos con un ciclo FOR.
    PROCEDURE pro_listar
     IS
    BEGIN
        FOR r IN
         (
            SELECT
                *
            FROM
                fide_proveedores_tb
            ORDER BY
                id_proveedor
        )
         LOOP
            dbms_output.put_line(r.id_proveedor
                                 || ' - '
                                 || r.nombre);
        END LOOP;
    END pro_listar;

END paq_proveedores;

/

/*
-------------------------------------------------
PACKAGE: PAQ_COMPRAS

Descripción:
Contiene el CRUD completo de la tabla
FIDE_COMPRAS_TB.

Permite:

- Insertar compras
- Consultar compras
- Actualizar compras
- Eliminar compras
- Listar compras

*/
CREATE OR REPLACE PACKAGE paq_compras AS
    PROCEDURE pro_insertar
     (
        p_id_compra    fide_compras_tb.id_compra%TYPE,
        p_id_proveedor fide_compras_tb.id_proveedor%TYPE,
        p_fecha_compra fide_compras_tb.fecha_compra%TYPE,
        p_total        fide_compras_tb.total%TYPE,
        p_estado       fide_compras_tb.estado%TYPE
    );
    PROCEDURE pro_consultar
     (
        p_id_compra fide_compras_tb.id_compra%TYPE
    );
    PROCEDURE pro_actualizar
     (
        p_id_compra    fide_compras_tb.id_compra%TYPE,
        p_id_proveedor fide_compras_tb.id_proveedor%TYPE,
        p_fecha_compra fide_compras_tb.fecha_compra%TYPE,
        p_total        fide_compras_tb.total%TYPE,
        p_estado       fide_compras_tb.estado%TYPE
    );
    PROCEDURE pro_eliminar
     (
        p_id_compra fide_compras_tb.id_compra%TYPE
    );
    PROCEDURE pro_listar;
END paq_compras;

/

CREATE OR REPLACE PACKAGE BODY paq_compras AS

    -- Inserta un registro nuevo en FIDE_COMPRAS_TB.
    PROCEDURE pro_insertar
     (
        p_id_compra    fide_compras_tb.id_compra%TYPE,
        p_id_proveedor fide_compras_tb.id_proveedor%TYPE,
        p_fecha_compra fide_compras_tb.fecha_compra%TYPE,
        p_total        fide_compras_tb.total%TYPE,
        p_estado       fide_compras_tb.estado%TYPE
    )
     IS
    BEGIN
        INSERT INTO fide_compras_tb
         (
            id_compra,
            id_proveedor,
            fecha_compra,
            total,
            estado
        )
         VALUES
         (
         p_id_compra,
                   p_id_proveedor,
                   p_fecha_compra,
                   p_total,
                   p_estado
                    );
        COMMIT;
    END pro_insertar;

    -- Busca un registro de FIDE_COMPRAS_TB por su llave y muestra sus datos.
    PROCEDURE pro_consultar
     (
        p_id_compra fide_compras_tb.id_compra%TYPE
    )
     IS
        v_reg fide_compras_tb%rowtype;
    BEGIN
        SELECT
            *
        INTO v_reg
        FROM
            fide_compras_tb
        WHERE
            id_compra = p_id_compra;
        dbms_output.put_line('ID_COMPRA: ' || v_reg.id_compra);
        dbms_output.put_line('ID_PROVEEDOR: ' || v_reg.id_proveedor);
        dbms_output.put_line('FECHA_COMPRA: ' || v_reg.fecha_compra);
        dbms_output.put_line('TOTAL: ' || v_reg.total);
        dbms_output.put_line('ESTADO: ' || v_reg.estado);
    END pro_consultar;

    -- Modifica un registro de FIDE_COMPRAS_TB según su llave.
    PROCEDURE pro_actualizar
     (
        p_id_compra    fide_compras_tb.id_compra%TYPE,
        p_id_proveedor fide_compras_tb.id_proveedor%TYPE,
        p_fecha_compra fide_compras_tb.fecha_compra%TYPE,
        p_total        fide_compras_tb.total%TYPE,
        p_estado       fide_compras_tb.estado%TYPE
    )
     IS
    BEGIN
        UPDATE fide_compras_tb
        SET
            id_proveedor = p_id_proveedor,
            fecha_compra = p_fecha_compra,
            total = p_total,
            estado = p_estado
        WHERE
            id_compra = p_id_compra;
        COMMIT;
    END pro_actualizar;

    -- Elimina un registro de FIDE_COMPRAS_TB según su llave.
    PROCEDURE pro_eliminar
     (
        p_id_compra fide_compras_tb.id_compra%TYPE
    )
     IS
    BEGIN
        DELETE FROM fide_compras_tb
        WHERE
            id_compra = p_id_compra;
        COMMIT;
    END pro_eliminar;

    -- Muestra todos los registros de FIDE_COMPRAS_TB recorriéndolos con un ciclo FOR.
    PROCEDURE pro_listar
     IS
    BEGIN
        FOR r IN
         (
            SELECT
                *
            FROM
                fide_compras_tb
            ORDER BY
                id_compra
        )
         LOOP
            dbms_output.put_line(r.id_compra
                                 || ' - '
                                 || r.id_proveedor);
        END LOOP;
    END pro_listar;

END paq_compras;

/

/*
-------------------------------------------------
PACKAGE: PAQ_DETALLES_COMPRA

Descripción:
Contiene el CRUD completo de la tabla
FIDE_DETALLES_COMPRA_TB.

Permite:

- Insertar detalles de compra
- Consultar detalles de compra
- Actualizar detalles de compra
- Eliminar detalles de compra
- Listar detalles de compra

*/
CREATE OR REPLACE PACKAGE paq_detalles_compra AS
    PROCEDURE pro_insertar
     (
        p_id_compra      fide_detalles_compra_tb.id_compra%TYPE,
        p_id_producto    fide_detalles_compra_tb.id_producto%TYPE,
        p_cantidad       fide_detalles_compra_tb.cantidad%TYPE,
        p_costo_unitario fide_detalles_compra_tb.costo_unitario%TYPE
    );
    PROCEDURE pro_consultar
     (
        p_id_compra   fide_detalles_compra_tb.id_compra%TYPE,
        p_id_producto fide_detalles_compra_tb.id_producto%TYPE
    );
    PROCEDURE pro_actualizar
     (
        p_id_compra      fide_detalles_compra_tb.id_compra%TYPE,
        p_id_producto    fide_detalles_compra_tb.id_producto%TYPE,
        p_cantidad       fide_detalles_compra_tb.cantidad%TYPE,
        p_costo_unitario fide_detalles_compra_tb.costo_unitario%TYPE
    );
    PROCEDURE pro_eliminar
     (
        p_id_compra   fide_detalles_compra_tb.id_compra%TYPE,
        p_id_producto fide_detalles_compra_tb.id_producto%TYPE
    );
    PROCEDURE pro_listar;
END paq_detalles_compra;

/

CREATE OR REPLACE PACKAGE BODY paq_detalles_compra AS

    -- Inserta un registro nuevo en FIDE_DETALLES_COMPRA_TB.
    PROCEDURE pro_insertar
     (
        p_id_compra      fide_detalles_compra_tb.id_compra%TYPE,
        p_id_producto    fide_detalles_compra_tb.id_producto%TYPE,
        p_cantidad       fide_detalles_compra_tb.cantidad%TYPE,
        p_costo_unitario fide_detalles_compra_tb.costo_unitario%TYPE
    )
     IS
    BEGIN
        INSERT INTO fide_detalles_compra_tb
         (
            id_compra,
            id_producto,
            cantidad,
            costo_unitario
        )
         VALUES
         (
         p_id_compra,
                   p_id_producto,
                   p_cantidad,
                   p_costo_unitario
                    );
        COMMIT;
    END pro_insertar;

    -- Busca un registro de FIDE_DETALLES_COMPRA_TB por su llave y muestra sus datos.
    PROCEDURE pro_consultar
     (
        p_id_compra   fide_detalles_compra_tb.id_compra%TYPE,
        p_id_producto fide_detalles_compra_tb.id_producto%TYPE
    )
     IS
        v_reg fide_detalles_compra_tb%rowtype;
    BEGIN
        SELECT
            *
        INTO v_reg
        FROM
            fide_detalles_compra_tb
        WHERE
                id_compra = p_id_compra
            AND id_producto = p_id_producto;
        dbms_output.put_line('ID_COMPRA: ' || v_reg.id_compra);
        dbms_output.put_line('ID_PRODUCTO: ' || v_reg.id_producto);
        dbms_output.put_line('CANTIDAD: ' || v_reg.cantidad);
        dbms_output.put_line('COSTO_UNITARIO: ' || v_reg.costo_unitario);
    END pro_consultar;

    -- Modifica un registro de FIDE_DETALLES_COMPRA_TB según su llave.
    PROCEDURE pro_actualizar
     (
        p_id_compra      fide_detalles_compra_tb.id_compra%TYPE,
        p_id_producto    fide_detalles_compra_tb.id_producto%TYPE,
        p_cantidad       fide_detalles_compra_tb.cantidad%TYPE,
        p_costo_unitario fide_detalles_compra_tb.costo_unitario%TYPE
    )
     IS
    BEGIN
        UPDATE fide_detalles_compra_tb
        SET
            cantidad = p_cantidad,
            costo_unitario = p_costo_unitario
        WHERE
                id_compra = p_id_compra
            AND id_producto = p_id_producto;
        COMMIT;
    END pro_actualizar;

    -- Elimina un registro de FIDE_DETALLES_COMPRA_TB según su llave.
    PROCEDURE pro_eliminar
     (
        p_id_compra   fide_detalles_compra_tb.id_compra%TYPE,
        p_id_producto fide_detalles_compra_tb.id_producto%TYPE
    )
     IS
    BEGIN
        DELETE FROM fide_detalles_compra_tb
        WHERE
                id_compra = p_id_compra
            AND id_producto = p_id_producto;
        COMMIT;
    END pro_eliminar;

    -- Muestra todos los registros de FIDE_DETALLES_COMPRA_TB recorriéndolos con un ciclo FOR.
    PROCEDURE pro_listar
     IS
    BEGIN
        FOR r IN
         (
            SELECT
                *
            FROM
                fide_detalles_compra_tb
            ORDER BY
                id_compra,
                id_producto
        )
         LOOP
            dbms_output.put_line(r.id_compra
                                 || ' - '
                                 || r.id_producto
                                 || ' - '
                                 || r.cantidad);
        END LOOP;
    END pro_listar;

END paq_detalles_compra;

/

/*
-------------------------------------------------
PACKAGE: PAQ_SALAS

Descripción:
Contiene el CRUD completo de la tabla
FIDE_SALAS_TB.

Permite:

- Insertar salas
- Consultar salas
- Actualizar salas
- Eliminar salas
- Listar salas

*/
CREATE OR REPLACE PACKAGE paq_salas AS
    PROCEDURE pro_insertar
     (
        p_id_sala   fide_salas_tb.id_sala%TYPE,
        p_nombre    fide_salas_tb.nombre%TYPE,
        p_capacidad fide_salas_tb.capacidad%TYPE,
        p_estado    fide_salas_tb.estado%TYPE
    );
    PROCEDURE pro_consultar
     (
        p_id_sala fide_salas_tb.id_sala%TYPE
    );
    PROCEDURE pro_actualizar
     (
        p_id_sala   fide_salas_tb.id_sala%TYPE,
        p_nombre    fide_salas_tb.nombre%TYPE,
        p_capacidad fide_salas_tb.capacidad%TYPE,
        p_estado    fide_salas_tb.estado%TYPE
    );
    PROCEDURE pro_eliminar
     (
        p_id_sala fide_salas_tb.id_sala%TYPE
    );
    PROCEDURE pro_listar;
END paq_salas;

/

CREATE OR REPLACE PACKAGE BODY paq_salas AS

    -- Inserta un registro nuevo en FIDE_SALAS_TB.
    PROCEDURE pro_insertar
     (
        p_id_sala   fide_salas_tb.id_sala%TYPE,
        p_nombre    fide_salas_tb.nombre%TYPE,
        p_capacidad fide_salas_tb.capacidad%TYPE,
        p_estado    fide_salas_tb.estado%TYPE
    )
     IS
    BEGIN
        INSERT INTO fide_salas_tb
         (
            id_sala,
            nombre,
            capacidad,
            estado
        )
         VALUES
         (
         p_id_sala,
                   p_nombre,
                   p_capacidad,
                   p_estado
                    );
        COMMIT;
    END pro_insertar;

    -- Busca un registro de FIDE_SALAS_TB por su llave y muestra sus datos.
    PROCEDURE pro_consultar
     (
        p_id_sala fide_salas_tb.id_sala%TYPE
    )
     IS
        v_reg fide_salas_tb%rowtype;
    BEGIN
        SELECT
            *
        INTO v_reg
        FROM
            fide_salas_tb
        WHERE
            id_sala = p_id_sala;
        dbms_output.put_line('ID_SALA: ' || v_reg.id_sala);
        dbms_output.put_line('NOMBRE: ' || v_reg.nombre);
        dbms_output.put_line('CAPACIDAD: ' || v_reg.capacidad);
        dbms_output.put_line('ESTADO: ' || v_reg.estado);
    END pro_consultar;

    -- Modifica un registro de FIDE_SALAS_TB según su llave.
    PROCEDURE pro_actualizar
     (
        p_id_sala   fide_salas_tb.id_sala%TYPE,
        p_nombre    fide_salas_tb.nombre%TYPE,
        p_capacidad fide_salas_tb.capacidad%TYPE,
        p_estado    fide_salas_tb.estado%TYPE
    )
     IS
    BEGIN
        UPDATE fide_salas_tb
        SET
            nombre = p_nombre,
            capacidad = p_capacidad,
            estado = p_estado
        WHERE
            id_sala = p_id_sala;
        COMMIT;
    END pro_actualizar;

    -- Elimina un registro de FIDE_SALAS_TB según su llave.
    PROCEDURE pro_eliminar
     (
        p_id_sala fide_salas_tb.id_sala%TYPE
    )
     IS
    BEGIN
        DELETE FROM fide_salas_tb
        WHERE
            id_sala = p_id_sala;
        COMMIT;
    END pro_eliminar;

    -- Muestra todos los registros de FIDE_SALAS_TB recorriéndolos con un ciclo FOR.
    PROCEDURE pro_listar
     IS
    BEGIN
        FOR r IN
         (
            SELECT
                *
            FROM
                fide_salas_tb
            ORDER BY
                id_sala
        )
         LOOP
            dbms_output.put_line(r.id_sala
                                 || ' - '
                                 || r.nombre);
        END LOOP;
    END pro_listar;

END paq_salas;

/

/*
-------------------------------------------------
PACKAGE: PAQ_RESERVAS_SALAS

Descripción:
Contiene el CRUD completo de la tabla
FIDE_RESERVAS_SALAS_TB.

Permite:

- Insertar reservas de salas
- Consultar reservas de salas
- Actualizar reservas de salas
- Eliminar reservas de salas
- Listar reservas de salas

*/
CREATE OR REPLACE PACKAGE paq_reservas_salas AS
    PROCEDURE pro_insertar
     (
        p_id_reserva   fide_reservas_salas_tb.id_reserva%TYPE,
        p_id_contrato  fide_reservas_salas_tb.id_contrato%TYPE,
        p_id_sala      fide_reservas_salas_tb.id_sala%TYPE,
        p_fecha_inicio fide_reservas_salas_tb.fecha_inicio%TYPE,
        p_fecha_fin    fide_reservas_salas_tb.fecha_fin%TYPE,
        p_estado       fide_reservas_salas_tb.estado%TYPE
    );
    PROCEDURE pro_consultar
     (
        p_id_reserva fide_reservas_salas_tb.id_reserva%TYPE
    );
    PROCEDURE pro_actualizar
     (
        p_id_reserva   fide_reservas_salas_tb.id_reserva%TYPE,
        p_id_contrato  fide_reservas_salas_tb.id_contrato%TYPE,
        p_id_sala      fide_reservas_salas_tb.id_sala%TYPE,
        p_fecha_inicio fide_reservas_salas_tb.fecha_inicio%TYPE,
        p_fecha_fin    fide_reservas_salas_tb.fecha_fin%TYPE,
        p_estado       fide_reservas_salas_tb.estado%TYPE
    );
    PROCEDURE pro_eliminar
     (
        p_id_reserva fide_reservas_salas_tb.id_reserva%TYPE
    );
    PROCEDURE pro_listar;
END paq_reservas_salas;

/

CREATE OR REPLACE PACKAGE BODY paq_reservas_salas AS

    -- Inserta un registro nuevo en FIDE_RESERVAS_SALAS_TB.
    PROCEDURE pro_insertar
     (
        p_id_reserva   fide_reservas_salas_tb.id_reserva%TYPE,
        p_id_contrato  fide_reservas_salas_tb.id_contrato%TYPE,
        p_id_sala      fide_reservas_salas_tb.id_sala%TYPE,
        p_fecha_inicio fide_reservas_salas_tb.fecha_inicio%TYPE,
        p_fecha_fin    fide_reservas_salas_tb.fecha_fin%TYPE,
        p_estado       fide_reservas_salas_tb.estado%TYPE
    )
     IS
    BEGIN
        INSERT INTO fide_reservas_salas_tb
         (
            id_reserva,
            id_contrato,
            id_sala,
            fecha_inicio,
            fecha_fin,
            estado
        )
         VALUES
         (
         p_id_reserva,
                   p_id_contrato,
                   p_id_sala,
                   p_fecha_inicio,
                   p_fecha_fin,
                   p_estado
                    );
        COMMIT;
    END pro_insertar;

    -- Busca un registro de FIDE_RESERVAS_SALAS_TB por su llave y muestra sus datos.
    PROCEDURE pro_consultar
     (
        p_id_reserva fide_reservas_salas_tb.id_reserva%TYPE
    )
     IS
        v_reg fide_reservas_salas_tb%rowtype;
    BEGIN
        SELECT
            *
        INTO v_reg
        FROM
            fide_reservas_salas_tb
        WHERE
            id_reserva = p_id_reserva;
        dbms_output.put_line('ID_RESERVA: ' || v_reg.id_reserva);
        dbms_output.put_line('ID_CONTRATO: ' || v_reg.id_contrato);
        dbms_output.put_line('ID_SALA: ' || v_reg.id_sala);
        dbms_output.put_line('FECHA_INICIO: ' || v_reg.fecha_inicio);
        dbms_output.put_line('FECHA_FIN: ' || v_reg.fecha_fin);
        dbms_output.put_line('ESTADO: ' || v_reg.estado);
    END pro_consultar;

    -- Modifica un registro de FIDE_RESERVAS_SALAS_TB según su llave.
    PROCEDURE pro_actualizar
     (
        p_id_reserva   fide_reservas_salas_tb.id_reserva%TYPE,
        p_id_contrato  fide_reservas_salas_tb.id_contrato%TYPE,
        p_id_sala      fide_reservas_salas_tb.id_sala%TYPE,
        p_fecha_inicio fide_reservas_salas_tb.fecha_inicio%TYPE,
        p_fecha_fin    fide_reservas_salas_tb.fecha_fin%TYPE,
        p_estado       fide_reservas_salas_tb.estado%TYPE
    )
     IS
    BEGIN
        UPDATE fide_reservas_salas_tb
        SET
            id_contrato = p_id_contrato,
            id_sala = p_id_sala,
            fecha_inicio = p_fecha_inicio,
            fecha_fin = p_fecha_fin,
            estado = p_estado
        WHERE
            id_reserva = p_id_reserva;
        COMMIT;
    END pro_actualizar;

    -- Elimina un registro de FIDE_RESERVAS_SALAS_TB según su llave.
    PROCEDURE pro_eliminar
     (
        p_id_reserva fide_reservas_salas_tb.id_reserva%TYPE
    )
     IS
    BEGIN
        DELETE FROM fide_reservas_salas_tb
        WHERE
            id_reserva = p_id_reserva;
        COMMIT;
    END pro_eliminar;

    -- Muestra todos los registros de FIDE_RESERVAS_SALAS_TB recorriéndolos con un ciclo FOR.
    PROCEDURE pro_listar
     IS
    BEGIN
        FOR r IN
         (
            SELECT
                *
            FROM
                fide_reservas_salas_tb
            ORDER BY
                id_reserva
        )
         LOOP
            dbms_output.put_line(r.id_reserva
                                 || ' - '
                                 || r.id_contrato);
        END LOOP;
    END pro_listar;

END paq_reservas_salas;

/

/*
-------------------------------------------------
PACKAGE: PAQ_VEHICULOS

Descripción:
Contiene el CRUD completo de la tabla
FIDE_VEHICULOS_TB.

Permite:

- Insertar vehiculos
- Consultar vehiculos
- Actualizar vehiculos
- Eliminar vehiculos
- Listar vehiculos

*/
CREATE OR REPLACE PACKAGE paq_vehiculos AS
    PROCEDURE pro_insertar
     (
        p_id_vehiculo fide_vehiculos_tb.id_vehiculo%TYPE,
        p_placa       fide_vehiculos_tb.placa%TYPE,
        p_descripcion fide_vehiculos_tb.descripcion%TYPE,
        p_estado      fide_vehiculos_tb.estado%TYPE
    );
    PROCEDURE pro_consultar
     (
        p_id_vehiculo fide_vehiculos_tb.id_vehiculo%TYPE
    );
    PROCEDURE pro_actualizar
     (
        p_id_vehiculo fide_vehiculos_tb.id_vehiculo%TYPE,
        p_placa       fide_vehiculos_tb.placa%TYPE,
        p_descripcion fide_vehiculos_tb.descripcion%TYPE,
        p_estado      fide_vehiculos_tb.estado%TYPE
    );
    PROCEDURE pro_eliminar
     (
        p_id_vehiculo fide_vehiculos_tb.id_vehiculo%TYPE
    );
    PROCEDURE pro_listar;
END paq_vehiculos;

/

CREATE OR REPLACE PACKAGE BODY paq_vehiculos AS

    -- Inserta un registro nuevo en FIDE_VEHICULOS_TB.
    PROCEDURE pro_insertar
     (
        p_id_vehiculo fide_vehiculos_tb.id_vehiculo%TYPE,
        p_placa       fide_vehiculos_tb.placa%TYPE,
        p_descripcion fide_vehiculos_tb.descripcion%TYPE,
        p_estado      fide_vehiculos_tb.estado%TYPE
    )
     IS
    BEGIN
        INSERT INTO fide_vehiculos_tb
         (
            id_vehiculo,
            placa,
            descripcion,
            estado
        )
         VALUES
         (
         p_id_vehiculo,
                   p_placa,
                   p_descripcion,
                   p_estado
                    );
        COMMIT;
    END pro_insertar;

    -- Busca un registro de FIDE_VEHICULOS_TB por su llave y muestra sus datos.
    PROCEDURE pro_consultar
     (
        p_id_vehiculo fide_vehiculos_tb.id_vehiculo%TYPE
    )
     IS
        v_reg fide_vehiculos_tb%rowtype;
    BEGIN
        SELECT
            *
        INTO v_reg
        FROM
            fide_vehiculos_tb
        WHERE
            id_vehiculo = p_id_vehiculo;
        dbms_output.put_line('ID_VEHICULO: ' || v_reg.id_vehiculo);
        dbms_output.put_line('PLACA: ' || v_reg.placa);
        dbms_output.put_line('DESCRIPCION: ' || v_reg.descripcion);
        dbms_output.put_line('ESTADO: ' || v_reg.estado);
    END pro_consultar;

    -- Modifica un registro de FIDE_VEHICULOS_TB según su llave.
    PROCEDURE pro_actualizar
     (
        p_id_vehiculo fide_vehiculos_tb.id_vehiculo%TYPE,
        p_placa       fide_vehiculos_tb.placa%TYPE,
        p_descripcion fide_vehiculos_tb.descripcion%TYPE,
        p_estado      fide_vehiculos_tb.estado%TYPE
    )
     IS
    BEGIN
        UPDATE fide_vehiculos_tb
        SET
            placa = p_placa,
            descripcion = p_descripcion,
            estado = p_estado
        WHERE
            id_vehiculo = p_id_vehiculo;
        COMMIT;
    END pro_actualizar;

    -- Elimina un registro de FIDE_VEHICULOS_TB según su llave.
    PROCEDURE pro_eliminar
     (
        p_id_vehiculo fide_vehiculos_tb.id_vehiculo%TYPE
    )
     IS
    BEGIN
        DELETE FROM fide_vehiculos_tb
        WHERE
            id_vehiculo = p_id_vehiculo;
        COMMIT;
    END pro_eliminar;

    -- Muestra todos los registros de FIDE_VEHICULOS_TB recorriéndolos con un ciclo FOR.
    PROCEDURE pro_listar
     IS
    BEGIN
        FOR r IN
         (
            SELECT
                *
            FROM
                fide_vehiculos_tb
            ORDER BY
                id_vehiculo
        )
         LOOP
            dbms_output.put_line(r.id_vehiculo
                                 || ' - '
                                 || r.placa);
        END LOOP;
    END pro_listar;

END paq_vehiculos;

/

/*
-------------------------------------------------
PACKAGE: PAQ_CONDUCTORES

Descripción:
Contiene el CRUD completo de la tabla
FIDE_CONDUCTORES_TB.

Permite:

- Insertar conductores
- Consultar conductores
- Actualizar conductores
- Eliminar conductores
- Listar conductores

*/
CREATE OR REPLACE PACKAGE paq_conductores AS
    PROCEDURE pro_insertar
     (
        p_id_conductor    fide_conductores_tb.id_conductor%TYPE,
        p_nombre_completo fide_conductores_tb.nombre_completo%TYPE,
        p_telefono        fide_conductores_tb.telefono%TYPE,
        p_licencia        fide_conductores_tb.licencia%TYPE,
        p_estado          fide_conductores_tb.estado%TYPE
    );
    PROCEDURE pro_consultar
     (
        p_id_conductor fide_conductores_tb.id_conductor%TYPE
    );
    PROCEDURE pro_actualizar
     (
        p_id_conductor    fide_conductores_tb.id_conductor%TYPE,
        p_nombre_completo fide_conductores_tb.nombre_completo%TYPE,
        p_telefono        fide_conductores_tb.telefono%TYPE,
        p_licencia        fide_conductores_tb.licencia%TYPE,
        p_estado          fide_conductores_tb.estado%TYPE
    );
    PROCEDURE pro_eliminar
     (
        p_id_conductor fide_conductores_tb.id_conductor%TYPE
    );
    PROCEDURE pro_listar;
END paq_conductores;

/

CREATE OR REPLACE PACKAGE BODY paq_conductores AS

    -- Inserta un registro nuevo en FIDE_CONDUCTORES_TB.
    PROCEDURE pro_insertar
     (
        p_id_conductor    fide_conductores_tb.id_conductor%TYPE,
        p_nombre_completo fide_conductores_tb.nombre_completo%TYPE,
        p_telefono        fide_conductores_tb.telefono%TYPE,
        p_licencia        fide_conductores_tb.licencia%TYPE,
        p_estado          fide_conductores_tb.estado%TYPE
    )
     IS
    BEGIN
        INSERT INTO fide_conductores_tb
         (
            id_conductor,
            nombre_completo,
            telefono,
            licencia,
            estado
        )
         VALUES
         (
         p_id_conductor,
                   p_nombre_completo,
                   p_telefono,
                   p_licencia,
                   p_estado
                    );
        COMMIT;
    END pro_insertar;

    -- Busca un registro de FIDE_CONDUCTORES_TB por su llave y muestra sus datos.
    PROCEDURE pro_consultar
     (
        p_id_conductor fide_conductores_tb.id_conductor%TYPE
    )
     IS
        v_reg fide_conductores_tb%rowtype;
    BEGIN
        SELECT
            *
        INTO v_reg
        FROM
            fide_conductores_tb
        WHERE
            id_conductor = p_id_conductor;
        dbms_output.put_line('ID_CONDUCTOR: ' || v_reg.id_conductor);
        dbms_output.put_line('NOMBRE_COMPLETO: ' || v_reg.nombre_completo);
        dbms_output.put_line('TELEFONO: ' || v_reg.telefono);
        dbms_output.put_line('LICENCIA: ' || v_reg.licencia);
        dbms_output.put_line('ESTADO: ' || v_reg.estado);
    END pro_consultar;

    -- Modifica un registro de FIDE_CONDUCTORES_TB según su llave.
    PROCEDURE pro_actualizar
     (
        p_id_conductor    fide_conductores_tb.id_conductor%TYPE,
        p_nombre_completo fide_conductores_tb.nombre_completo%TYPE,
        p_telefono        fide_conductores_tb.telefono%TYPE,
        p_licencia        fide_conductores_tb.licencia%TYPE,
        p_estado          fide_conductores_tb.estado%TYPE
    )
     IS
    BEGIN
        UPDATE fide_conductores_tb
        SET
            nombre_completo = p_nombre_completo,
            telefono = p_telefono,
            licencia = p_licencia,
            estado = p_estado
        WHERE
            id_conductor = p_id_conductor;
        COMMIT;
    END pro_actualizar;

    -- Elimina un registro de FIDE_CONDUCTORES_TB según su llave.
    PROCEDURE pro_eliminar
     (
        p_id_conductor fide_conductores_tb.id_conductor%TYPE
    )
     IS
    BEGIN
        DELETE FROM fide_conductores_tb
        WHERE
            id_conductor = p_id_conductor;
        COMMIT;
    END pro_eliminar;

    -- Muestra todos los registros de FIDE_CONDUCTORES_TB recorriéndolos con un ciclo FOR.
    PROCEDURE pro_listar
     IS
    BEGIN
        FOR r IN
         (
            SELECT
                *
            FROM
                fide_conductores_tb
            ORDER BY
                id_conductor
        )
         LOOP
            dbms_output.put_line(r.id_conductor
                                 || ' - '
                                 || r.nombre_completo);
        END LOOP;
    END pro_listar;

END paq_conductores;

/

/*
-------------------------------------------------
PACKAGE: PAQ_TRASLADOS

Descripción:
Contiene el CRUD completo de la tabla
FIDE_TRASLADOS_TB.

Permite:

- Insertar traslados
- Consultar traslados
- Actualizar traslados
- Eliminar traslados
- Listar traslados

*/
CREATE OR REPLACE PACKAGE paq_traslados AS
    PROCEDURE pro_insertar
     (
        p_id_traslado  fide_traslados_tb.id_traslado%TYPE,
        p_id_contrato  fide_traslados_tb.id_contrato%TYPE,
        p_id_vehiculo  fide_traslados_tb.id_vehiculo%TYPE,
        p_id_conductor fide_traslados_tb.id_conductor%TYPE,
        p_origen       fide_traslados_tb.origen%TYPE,
        p_destino      fide_traslados_tb.destino%TYPE,
        p_fecha_hora   fide_traslados_tb.fecha_hora%TYPE,
        p_estado       fide_traslados_tb.estado%TYPE
    );
    PROCEDURE pro_consultar
     (
        p_id_traslado fide_traslados_tb.id_traslado%TYPE
    );
    PROCEDURE pro_actualizar
     (
        p_id_traslado  fide_traslados_tb.id_traslado%TYPE,
        p_id_contrato  fide_traslados_tb.id_contrato%TYPE,
        p_id_vehiculo  fide_traslados_tb.id_vehiculo%TYPE,
        p_id_conductor fide_traslados_tb.id_conductor%TYPE,
        p_origen       fide_traslados_tb.origen%TYPE,
        p_destino      fide_traslados_tb.destino%TYPE,
        p_fecha_hora   fide_traslados_tb.fecha_hora%TYPE,
        p_estado       fide_traslados_tb.estado%TYPE
    );
    PROCEDURE pro_eliminar
     (
        p_id_traslado fide_traslados_tb.id_traslado%TYPE
    );
    PROCEDURE pro_listar;
END paq_traslados;

/

CREATE OR REPLACE PACKAGE BODY paq_traslados AS

    -- Inserta un registro nuevo en FIDE_TRASLADOS_TB.
    PROCEDURE pro_insertar
     (
        p_id_traslado  fide_traslados_tb.id_traslado%TYPE,
        p_id_contrato  fide_traslados_tb.id_contrato%TYPE,
        p_id_vehiculo  fide_traslados_tb.id_vehiculo%TYPE,
        p_id_conductor fide_traslados_tb.id_conductor%TYPE,
        p_origen       fide_traslados_tb.origen%TYPE,
        p_destino      fide_traslados_tb.destino%TYPE,
        p_fecha_hora   fide_traslados_tb.fecha_hora%TYPE,
        p_estado       fide_traslados_tb.estado%TYPE
    )
     IS
    BEGIN
        INSERT INTO fide_traslados_tb
         (
            id_traslado,
            id_contrato,
            id_vehiculo,
            id_conductor,
            origen,
            destino,
            fecha_hora,
            estado
        )
         VALUES
         (
         p_id_traslado,
                   p_id_contrato,
                   p_id_vehiculo,
                   p_id_conductor,
                   p_origen,
                   p_destino,
                   p_fecha_hora,
                   p_estado
                    );
        COMMIT;
    END pro_insertar;

    -- Busca un registro de FIDE_TRASLADOS_TB por su llave y muestra sus datos.
    PROCEDURE pro_consultar
     (
        p_id_traslado fide_traslados_tb.id_traslado%TYPE
    )
     IS
        v_reg fide_traslados_tb%rowtype;
    BEGIN
        SELECT
            *
        INTO v_reg
        FROM
            fide_traslados_tb
        WHERE
            id_traslado = p_id_traslado;
        dbms_output.put_line('ID_TRASLADO: ' || v_reg.id_traslado);
        dbms_output.put_line('ID_CONTRATO: ' || v_reg.id_contrato);
        dbms_output.put_line('ID_VEHICULO: ' || v_reg.id_vehiculo);
        dbms_output.put_line('ID_CONDUCTOR: ' || v_reg.id_conductor);
        dbms_output.put_line('ORIGEN: ' || v_reg.origen);
        dbms_output.put_line('DESTINO: ' || v_reg.destino);
        dbms_output.put_line('FECHA_HORA: ' || v_reg.fecha_hora);
        dbms_output.put_line('ESTADO: ' || v_reg.estado);
    END pro_consultar;

    -- Modifica un registro de FIDE_TRASLADOS_TB según su llave.
    PROCEDURE pro_actualizar
     (
        p_id_traslado  fide_traslados_tb.id_traslado%TYPE,
        p_id_contrato  fide_traslados_tb.id_contrato%TYPE,
        p_id_vehiculo  fide_traslados_tb.id_vehiculo%TYPE,
        p_id_conductor fide_traslados_tb.id_conductor%TYPE,
        p_origen       fide_traslados_tb.origen%TYPE,
        p_destino      fide_traslados_tb.destino%TYPE,
        p_fecha_hora   fide_traslados_tb.fecha_hora%TYPE,
        p_estado       fide_traslados_tb.estado%TYPE
    )
     IS
    BEGIN
        UPDATE fide_traslados_tb
        SET
            id_contrato = p_id_contrato,
            id_vehiculo = p_id_vehiculo,
            id_conductor = p_id_conductor,
            origen = p_origen,
            destino = p_destino,
            fecha_hora = p_fecha_hora,
            estado = p_estado
        WHERE
            id_traslado = p_id_traslado;
        COMMIT;
    END pro_actualizar;

    -- Elimina un registro de FIDE_TRASLADOS_TB según su llave.
    PROCEDURE pro_eliminar
     (
        p_id_traslado fide_traslados_tb.id_traslado%TYPE
    )
     IS
    BEGIN
        DELETE FROM fide_traslados_tb
        WHERE
            id_traslado = p_id_traslado;
        COMMIT;
    END pro_eliminar;

    -- Muestra todos los registros de FIDE_TRASLADOS_TB recorriéndolos con un ciclo FOR.
    PROCEDURE pro_listar
     IS
    BEGIN
        FOR r IN
         (
            SELECT
                *
            FROM
                fide_traslados_tb
            ORDER BY
                id_traslado
        )
         LOOP
            dbms_output.put_line(r.id_traslado
                                 || ' - '
                                 || r.id_contrato);
        END LOOP;
    END pro_listar;

END paq_traslados;

/

/*
-------------------------------------------------
PACKAGE: PAQ_ROLES

Descripción:
Contiene el CRUD completo de la tabla
FIDE_ROLES_TB.

Permite:

- Insertar roles
- Consultar roles
- Actualizar roles
- Eliminar roles
- Listar roles

*/
CREATE OR REPLACE PACKAGE paq_roles AS
    PROCEDURE pro_insertar
     (
        p_id_rol      fide_roles_tb.id_rol%TYPE,
        p_nombre_rol  fide_roles_tb.nombre_rol%TYPE,
        p_descripcion fide_roles_tb.descripcion%TYPE
    );
    PROCEDURE pro_consultar
     (
        p_id_rol fide_roles_tb.id_rol%TYPE
    );
    PROCEDURE pro_actualizar
     (
        p_id_rol      fide_roles_tb.id_rol%TYPE,
        p_nombre_rol  fide_roles_tb.nombre_rol%TYPE,
        p_descripcion fide_roles_tb.descripcion%TYPE
    );
    PROCEDURE pro_eliminar
     (
        p_id_rol fide_roles_tb.id_rol%TYPE
    );
    PROCEDURE pro_listar;
END paq_roles;

/

CREATE OR REPLACE PACKAGE BODY paq_roles AS

    -- Inserta un registro nuevo en FIDE_ROLES_TB.
    PROCEDURE pro_insertar
     (
        p_id_rol      fide_roles_tb.id_rol%TYPE,
        p_nombre_rol  fide_roles_tb.nombre_rol%TYPE,
        p_descripcion fide_roles_tb.descripcion%TYPE
    )
     IS
    BEGIN
        INSERT INTO fide_roles_tb
         (
            id_rol,
            nombre_rol,
            descripcion
        )
         VALUES
         (
         p_id_rol,
                   p_nombre_rol,
                   p_descripcion
                    );
        COMMIT;
    END pro_insertar;

    -- Busca un registro de FIDE_ROLES_TB por su llave y muestra sus datos.
    PROCEDURE pro_consultar
     (
        p_id_rol fide_roles_tb.id_rol%TYPE
    )
     IS
        v_reg fide_roles_tb%rowtype;
    BEGIN
        SELECT
            *
        INTO v_reg
        FROM
            fide_roles_tb
        WHERE
            id_rol = p_id_rol;
        dbms_output.put_line('ID_ROL: ' || v_reg.id_rol);
        dbms_output.put_line('NOMBRE_ROL: ' || v_reg.nombre_rol);
        dbms_output.put_line('DESCRIPCION: ' || v_reg.descripcion);
    END pro_consultar;

    -- Modifica un registro de FIDE_ROLES_TB según su llave.
    PROCEDURE pro_actualizar
     (
        p_id_rol      fide_roles_tb.id_rol%TYPE,
        p_nombre_rol  fide_roles_tb.nombre_rol%TYPE,
        p_descripcion fide_roles_tb.descripcion%TYPE
    )
     IS
    BEGIN
        UPDATE fide_roles_tb
        SET
            nombre_rol = p_nombre_rol,
            descripcion = p_descripcion
        WHERE
            id_rol = p_id_rol;
        COMMIT;
    END pro_actualizar;

    -- Elimina un registro de FIDE_ROLES_TB según su llave.
    PROCEDURE pro_eliminar
     (
        p_id_rol fide_roles_tb.id_rol%TYPE
    )
     IS
    BEGIN
        DELETE FROM fide_roles_tb
        WHERE
            id_rol = p_id_rol;
        COMMIT;
    END pro_eliminar;

    -- Muestra todos los registros de FIDE_ROLES_TB recorriéndolos con un ciclo FOR.
    PROCEDURE pro_listar
     IS
    BEGIN
        FOR r IN
         (
            SELECT
                *
            FROM
                fide_roles_tb
            ORDER BY
                id_rol
        )
         LOOP
            dbms_output.put_line(r.id_rol
                                 || ' - '
                                 || r.nombre_rol);
        END LOOP;
    END pro_listar;

END paq_roles;

/

/*
-------------------------------------------------
PACKAGE: PAQ_USUARIOS

Descripción:
Contiene el CRUD completo de la tabla
FIDE_USUARIOS_TB.

Permite:

- Insertar usuarios
- Consultar usuarios
- Actualizar usuarios
- Eliminar usuarios
- Listar usuarios

*/
CREATE OR REPLACE PACKAGE paq_usuarios AS
    PROCEDURE pro_insertar
     (
        p_id_usuario     fide_usuarios_tb.id_usuario%TYPE,
        p_nombre_usuario fide_usuarios_tb.nombre_usuario%TYPE,
        p_contrasena     fide_usuarios_tb.contrasena%TYPE,
        p_id_rol         fide_usuarios_tb.id_rol%TYPE,
        p_estado         fide_usuarios_tb.estado%TYPE
    );
    PROCEDURE pro_consultar
     (
        p_id_usuario fide_usuarios_tb.id_usuario%TYPE
    );
    PROCEDURE pro_actualizar
     (
        p_id_usuario     fide_usuarios_tb.id_usuario%TYPE,
        p_nombre_usuario fide_usuarios_tb.nombre_usuario%TYPE,
        p_contrasena     fide_usuarios_tb.contrasena%TYPE,
        p_id_rol         fide_usuarios_tb.id_rol%TYPE,
        p_estado         fide_usuarios_tb.estado%TYPE
    );
    PROCEDURE pro_eliminar
     (
        p_id_usuario fide_usuarios_tb.id_usuario%TYPE
    );
    PROCEDURE pro_listar;

    -- -> CORREGIDO: aqui solo van las firmas (el codigo va en el PACKAGE BODY)
    FUNCTION fun_login
     (
        p_nombre fide_usuarios_tb.nombre_usuario%TYPE,
        p_clave  fide_usuarios_tb.contrasena%TYPE
    ) RETURN NUMBER;
    PROCEDURE pro_registrar
     (
        p_nombre fide_usuarios_tb.nombre_usuario%TYPE,
        p_clave  fide_usuarios_tb.contrasena%TYPE
    );
END paq_usuarios;

/

CREATE OR REPLACE PACKAGE BODY paq_usuarios AS

    -- Inserta un registro nuevo en FIDE_USUARIOS_TB.
    PROCEDURE pro_insertar
     (
        p_id_usuario     fide_usuarios_tb.id_usuario%TYPE,
        p_nombre_usuario fide_usuarios_tb.nombre_usuario%TYPE,
        p_contrasena     fide_usuarios_tb.contrasena%TYPE,
        p_id_rol         fide_usuarios_tb.id_rol%TYPE,
        p_estado         fide_usuarios_tb.estado%TYPE
    )
     IS
    BEGIN
        INSERT INTO fide_usuarios_tb
         (
            id_usuario,
            nombre_usuario,
            contrasena,
            id_rol,
            estado
        )
         VALUES
         (
         p_id_usuario,
                   p_nombre_usuario,
                   p_contrasena,
                   p_id_rol,
                   p_estado
                    );
        COMMIT;
    END pro_insertar;

    -- Busca un registro de FIDE_USUARIOS_TB por su llave y muestra sus datos.
    PROCEDURE pro_consultar
     (
        p_id_usuario fide_usuarios_tb.id_usuario%TYPE
    )
     IS
        v_reg fide_usuarios_tb%rowtype;
    BEGIN
        SELECT
            *
        INTO v_reg
        FROM
            fide_usuarios_tb
        WHERE
            id_usuario = p_id_usuario;
        dbms_output.put_line('ID_USUARIO: ' || v_reg.id_usuario);
        dbms_output.put_line('NOMBRE_USUARIO: ' || v_reg.nombre_usuario);
        dbms_output.put_line('CONTRASENA: ' || v_reg.contrasena);
        dbms_output.put_line('ID_ROL: ' || v_reg.id_rol);
        dbms_output.put_line('ESTADO: ' || v_reg.estado);
    END pro_consultar;

    -- Modifica un registro de FIDE_USUARIOS_TB según su llave.
    PROCEDURE pro_actualizar
     (
        p_id_usuario     fide_usuarios_tb.id_usuario%TYPE,
        p_nombre_usuario fide_usuarios_tb.nombre_usuario%TYPE,
        p_contrasena     fide_usuarios_tb.contrasena%TYPE,
        p_id_rol         fide_usuarios_tb.id_rol%TYPE,
        p_estado         fide_usuarios_tb.estado%TYPE
    )
     IS
    BEGIN
        UPDATE fide_usuarios_tb
        SET
            nombre_usuario = p_nombre_usuario,
            contrasena = p_contrasena,
            id_rol = p_id_rol,
            estado = p_estado
        WHERE
            id_usuario = p_id_usuario;
        COMMIT;
    END pro_actualizar;

    -- Elimina un registro de FIDE_USUARIOS_TB según su llave.
    PROCEDURE pro_eliminar
     (
        p_id_usuario fide_usuarios_tb.id_usuario%TYPE
    )
     IS
    BEGIN
        DELETE FROM fide_usuarios_tb
        WHERE
            id_usuario = p_id_usuario;
        COMMIT;
    END pro_eliminar;

    -- Muestra todos los registros de FIDE_USUARIOS_TB recorriéndolos con un ciclo FOR.
    PROCEDURE pro_listar
     IS
    BEGIN
        FOR r IN
         (
            SELECT
                *
            FROM
                fide_usuarios_tb
            ORDER BY
                id_usuario
        )
         LOOP
            dbms_output.put_line(r.id_usuario
                                 || ' - '
                                 || r.nombre_usuario);
        END LOOP;
    END pro_listar;


  
    FUNCTION fun_login
     (
        p_nombre fide_usuarios_tb.nombre_usuario%TYPE,
        p_clave  fide_usuarios_tb.contrasena%TYPE
    ) RETURN NUMBER IS
        v_cant NUMBER;
    BEGIN
        SELECT COUNT(*)
          INTO v_cant
          FROM fide_usuarios_tb
         WHERE nombre_usuario = p_nombre
           AND contrasena = p_clave
           AND estado = 'ACTIVO';
        RETURN v_cant;
    END fun_login;

    -- Crea un usuario nuevo con ID automático, rol 2 y estado ACTIVO.
    PROCEDURE pro_registrar
     (
        p_nombre fide_usuarios_tb.nombre_usuario%TYPE,
        p_clave  fide_usuarios_tb.contrasena%TYPE
     ) IS
        v_id fide_usuarios_tb.id_usuario%TYPE;
    BEGIN
        SELECT NVL(MAX(id_usuario), 0) + 1 INTO v_id FROM fide_usuarios_tb;
        INSERT INTO fide_usuarios_tb (id_usuario, nombre_usuario, contrasena, id_rol, estado)
        VALUES (v_id, p_nombre, p_clave, 2, 'ACTIVO');
        COMMIT;
    END pro_registrar;

END paq_usuarios;

/

-- ==>
-- PAQ_CONTRATACION: al contratar un servicio desde la pestaña Servicios

CREATE OR REPLACE PACKAGE paq_contratacion AS
    PROCEDURE pro_contratar_servicio
     (
        p_id_fallecido fide_contratos_tb.id_fallecido%TYPE,
        p_id_servicio  fide_servicios_tb.id_servicio%TYPE,
        p_cantidad     fide_contrato_servicios_tb.cantidad%TYPE
    );

    PROCEDURE pro_eliminar_contrato (
        p_id_contrato fide_contratos_tb.id_contrato%TYPE
    );

    PROCEDURE pro_editar_contrato (
        p_id_contrato fide_contratos_tb.id_contrato%TYPE,
        p_estado      fide_contratos_tb.estado%TYPE
    );
END paq_contratacion;
/

-- Cuerpo: el codigo
CREATE OR REPLACE PACKAGE BODY paq_contratacion AS

    -- Contrata un servicio: busca o crea el contrato y suma el servicio
    PROCEDURE pro_contratar_servicio
     (
        p_id_fallecido fide_contratos_tb.id_fallecido%TYPE,
        p_id_servicio  fide_servicios_tb.id_servicio%TYPE,
        p_cantidad     fide_contrato_servicios_tb.cantidad%TYPE
    )
     IS
        v_id_contrato fide_contratos_tb.id_contrato%TYPE;          -- contrato donde se agrega el servicio
        v_precio      fide_servicios_tb.precio%TYPE;               -- precio actual del servicio
        v_estado      fide_servicios_tb.estado%TYPE;               -- estado del servicio
        v_existe      NUMBER;                                      -- 1 si el servicio ya estaba en el contrato
        v_id_cliente  fide_contratos_tb.id_cliente%TYPE;           -- cliente responsable del fallecido
        v_est_con     fide_contratos_tb.estado%TYPE;               -- estado del contrato que ya existe
    BEGIN
        -- la cantidad tiene que ser al menos 1
        IF p_cantidad IS NULL OR p_cantidad < 1 THEN
            RAISE_APPLICATION_ERROR(-20010, 'La cantidad debe ser al menos 1');
        END IF;

        -- el cliente es el responsable que ya tiene el fallecido en FIDE_FALLECIDOS_TB
        BEGIN
            SELECT id_cliente
              INTO v_id_cliente
              FROM fide_fallecidos_tb
             WHERE id_fallecido = p_id_fallecido;
        EXCEPTION
            WHEN NO_DATA_FOUND THEN
                RAISE_APPLICATION_ERROR(-20015, 'El fallecido no existe');
        END;

        -- trae el precio del servicio y revisa que este disponible
        BEGIN
            SELECT precio, estado
              INTO v_precio, v_estado
              FROM fide_servicios_tb
             WHERE id_servicio = p_id_servicio;
        EXCEPTION
            WHEN NO_DATA_FOUND THEN
                RAISE_APPLICATION_ERROR(-20011, 'El servicio no existe');
        END;
        IF v_estado <> 'ACTIVO' THEN
            RAISE_APPLICATION_ERROR(-20012, 'El servicio no esta disponible');
        END IF;

        -- busca el contrato de ese fallecido (la tabla solo permite uno por fallecido)
        BEGIN
            SELECT id_contrato, estado
              INTO v_id_contrato, v_est_con
              FROM fide_contratos_tb
             WHERE id_fallecido = p_id_fallecido;
        EXCEPTION
            WHEN NO_DATA_FOUND THEN
                v_id_contrato := NULL;                             -- todavia no tiene contrato
        END;

        -- si ya tiene contrato, tiene que seguir ACTIVO para agregarle servicios
        IF v_id_contrato IS NOT NULL AND v_est_con <> 'ACTIVO' THEN
            RAISE_APPLICATION_ERROR(-20014, 'El contrato de ese fallecido no esta activo');
        END IF;

        -- si no hay contrato, lo crea nuevo con total 0 (numero con el formato FUN-AAAA-001)
        IF v_id_contrato IS NULL THEN
            SELECT NVL(MAX(id_contrato), 0) + 1
              INTO v_id_contrato
              FROM fide_contratos_tb;
            INSERT INTO fide_contratos_tb
             (id_contrato, numero_contrato, id_cliente, id_fallecido, fecha_contrato, total, adelanto, saldo, estado)
             VALUES
             (v_id_contrato, 'FUN-' || TO_CHAR(SYSDATE, 'YYYY') || '-' || LPAD(v_id_contrato, 3, '0'), v_id_cliente, p_id_fallecido, SYSDATE, 0, 0, 0, 'ACTIVO');
        END IF;

        -- mira si el servicio ya estaba en ese contrato
        SELECT COUNT(*)
          INTO v_existe
          FROM fide_contrato_servicios_tb
         WHERE id_contrato = v_id_contrato
           AND id_servicio = p_id_servicio;

        IF v_existe = 0 THEN
            -- servicio nuevo en el contrato
            INSERT INTO fide_contrato_servicios_tb (id_contrato, id_servicio, cantidad, precio_unitario)
             VALUES (v_id_contrato, p_id_servicio, p_cantidad, v_precio);
        ELSE
            -- ya estaba: solo suma la cantidad
            UPDATE fide_contrato_servicios_tb
               SET cantidad = cantidad + p_cantidad
             WHERE id_contrato = v_id_contrato
               AND id_servicio = p_id_servicio;
        END IF;

        -- recalcula el total y el saldo del contrato
        UPDATE fide_contratos_tb
           SET total = (SELECT SUM(cantidad * precio_unitario)
                          FROM fide_contrato_servicios_tb
                         WHERE id_contrato = v_id_contrato),
               saldo = (SELECT SUM(cantidad * precio_unitario)
                          FROM fide_contrato_servicios_tb
                         WHERE id_contrato = v_id_contrato) - adelanto
         WHERE id_contrato = v_id_contrato;

        COMMIT;   -- todo se guarda junto; si algo falla antes, no queda nada a medias
    END pro_contratar_servicio;

    -- Elimina un contrato junto con sus servicios y productos. Si tiene pagos, el trigger TRG_CON_BD lo impide.
    PROCEDURE pro_eliminar_contrato (
        p_id_contrato fide_contratos_tb.id_contrato%TYPE
    ) IS
        v_existe NUMBER;                                           -- 1 si el contrato existe
    BEGIN
        -- desactiva el DML en paralelo de la sesion: evita el ORA-12839 al borrar hijos y padre en la misma transaccion
        BEGIN
            EXECUTE IMMEDIATE 'ALTER SESSION DISABLE PARALLEL DML';
        EXCEPTION
            WHEN OTHERS THEN
                NULL;                                              -- si no hay permiso, sigue igual
        END;

        -- revisa que el contrato exista
        SELECT COUNT(*)
          INTO v_existe
          FROM fide_contratos_tb
         WHERE id_contrato = p_id_contrato;
        IF v_existe = 0 THEN
            RAISE_APPLICATION_ERROR(-20016, 'El contrato no existe');
        END IF;

        -- borra primero lo que depende del contrato
        DELETE FROM fide_contrato_servicios_tb WHERE id_contrato = p_id_contrato;
        DELETE FROM fide_contrato_productos_tb WHERE id_contrato = p_id_contrato;

        -- borra el contrato (si tiene pagos, traslados, reservas o destinos, Oracle lo rechaza y no se borra nada)
        DELETE FROM fide_contratos_tb WHERE id_contrato = p_id_contrato;

        COMMIT;
    END pro_eliminar_contrato;

    -- Edita el estado de un contrato (ACTIVO o INACTIVO).
    PROCEDURE pro_editar_contrato (
        p_id_contrato fide_contratos_tb.id_contrato%TYPE,
        p_estado      fide_contratos_tb.estado%TYPE
    ) IS
        v_existe NUMBER;                                           -- 1 si el contrato existe
    BEGIN
        -- revisa que el contrato exista
        SELECT COUNT(*)
          INTO v_existe
          FROM fide_contratos_tb
         WHERE id_contrato = p_id_contrato;
        IF v_existe = 0 THEN
            RAISE_APPLICATION_ERROR(-20016, 'El contrato no existe');
        END IF;

        -- el estado tiene que ser ACTIVO o INACTIVO
        IF UPPER(p_estado) NOT IN ('ACTIVO', 'INACTIVO') THEN
            RAISE_APPLICATION_ERROR(-20019, 'El estado debe ser ACTIVO o INACTIVO');
        END IF;

        UPDATE fide_contratos_tb
           SET estado = UPPER(p_estado)
         WHERE id_contrato = p_id_contrato;

        COMMIT;
    END pro_editar_contrato;

END paq_contratacion;
/
--==>
/*
-------------------------------------------------
PACKAGE: PAQ_CONSULTAS_CONTRATOS

Descripción:
Contiene las consultas de contratos que usa la
aplicación web (pestaña Contratos), con el nombre
del cliente y del fallecido.

Permite:

- Listar los contratos
- Listar los servicios de un contrato

*/
CREATE OR REPLACE PACKAGE paq_consultas_contratos AS
    PROCEDURE pro_listar_contratos (
        p_cursor OUT SYS_REFCURSOR
    );

    PROCEDURE pro_servicios_contrato (
        p_id_contrato fide_contratos_tb.id_contrato%TYPE,
        p_cursor      OUT SYS_REFCURSOR
    );
END paq_consultas_contratos;
/

CREATE OR REPLACE PACKAGE BODY paq_consultas_contratos AS

    -- Devuelve en un cursor todos los contratos con cliente y fallecido, el más antiguo primero.
    PROCEDURE pro_listar_contratos (
        p_cursor OUT SYS_REFCURSOR
    ) IS
    BEGIN
        OPEN p_cursor FOR
            SELECT c.id_contrato,
                   c.numero_contrato,
                   cl.nombre_completo AS cliente,
                   f.nombre_completo  AS fallecido,
                   c.fecha_contrato,
                   c.total,
                   c.adelanto,
                   c.saldo,
                   c.estado
              FROM fide_contratos_tb c
              JOIN fide_clientes_tb cl ON cl.id_cliente = c.id_cliente
              JOIN fide_fallecidos_tb f ON f.id_fallecido = c.id_fallecido
             ORDER BY c.id_contrato ASC;
    END pro_listar_contratos;

    -- Devuelve en un cursor los servicios de un contrato con su subtotal.
    PROCEDURE pro_servicios_contrato (
        p_id_contrato fide_contratos_tb.id_contrato%TYPE,
        p_cursor      OUT SYS_REFCURSOR
    ) IS
    BEGIN
        OPEN p_cursor FOR
            SELECT s.nombre,
                   cs.cantidad,
                   cs.precio_unitario,
                   cs.cantidad * cs.precio_unitario AS subtotal
              FROM fide_contrato_servicios_tb cs
              JOIN fide_servicios_tb s ON s.id_servicio = cs.id_servicio
             WHERE cs.id_contrato = p_id_contrato
             ORDER BY s.nombre;
    END pro_servicios_contrato;

END paq_consultas_contratos;
/


--==>
/*
-------------------------------------------------
PACKAGE: PAQ_CURSORES

Descripción:
Contiene los procedimientos que usan cursores
sobre las tablas FIDE_CLIENTES_TB, FIDE_FALLECIDOS_TB
y FIDE_SERVICIOS_TB.

Permite:

- Listar clientes con sus fallecidos
- Listar clientes por estado
- Subir los precios de los servicios activos
- Listar servicios por estado
--==>
*/
CREATE OR REPLACE PACKAGE paq_cursores AS
    PROCEDURE proc_clientes_fallecidos;

    PROCEDURE proc_clientes_estado (
        p_estado fide_clientes_tb.estado%TYPE
    );

    PROCEDURE proc_subir_precios (
        p_porcentaje NUMBER
    );

    PROCEDURE proc_servicios_estado (
        p_estado VARCHAR2
    );
END paq_cursores;
/

CREATE OR REPLACE PACKAGE BODY paq_cursores AS
--==>
    -- 1. Muestra cada fallecido con el cliente que se hace cargo, usando un cursor.
    PROCEDURE proc_clientes_fallecidos IS

        CURSOR c_fallecidos IS --hacemos la declaracion del cursor
        SELECT
            c.nombre_completo AS cliente, --C Y F alias
            f.nombre_completo AS fallecido,
            f.fecha_defuncion
        FROM
            fide_clientes_tb   c,
            fide_fallecidos_tb f
        WHERE
            c.id_cliente = f.id_cliente --union de las 2 tablas
        ORDER BY
            c.id_cliente,
            f.fecha_defuncion; --orden de cada una

        v_fila c_fallecidos%rowtype; --almacenamos los 3 valores de cada fila
        --v_nombre fide_clientes_tb.nombre_completo%TYPE; --PRUEBA 1 (parte A)
    BEGIN
        OPEN c_fallecidos; --abre el cursor
        --SELECT nombre_completo INTO v_nombre FROM fide_clientes_tb WHERE id_cliente = -1; --PRUEBA 1 (parte B)
        --OPEN c_fallecidos; --PRUEBA 2

        LOOP
            FETCH c_fallecidos --trae la fila y avanza hacia la siguiente
             INTO v_fila; --la guarda aca
            EXIT WHEN c_fallecidos%notfound; --se sale cuando ya no hay mas filas

            dbms_output.put_line(v_fila.cliente
                                 || ' - '
                                 || v_fila.fallecido
                                 || ' ('
                                 || to_char(v_fila.fecha_defuncion, 'DD/MM/YYYY')
                                 || ')');
            --to_char para cambiar el formato de fecha a texto
        END LOOP;

        CLOSE c_fallecidos; --cierra el cursor
        --CLOSE c_fallecidos; --PRUEBA 3
    EXCEPTION
        WHEN cursor_already_open THEN
            IF c_fallecidos%isopen THEN
                CLOSE c_fallecidos;
            END IF;
            dbms_output.put_line('Error numero: '
                                 || sqlcode
                                 || ' (CURSOR_ALREADY_OPEN): El cursor ya esta abierto');
        WHEN invalid_cursor THEN
            dbms_output.put_line('Error numero: '
                                 || sqlcode
                                 || ' (INVALID_CURSOR): Operacion no valida con el cursor');
        WHEN OTHERS THEN
            IF c_fallecidos%isopen THEN
                CLOSE c_fallecidos;
            END IF;
            dbms_output.put_line('Error numero: '
                                 || sqlcode
                                 || ' (OTHERS): '
                                 || sqlerrm);
    END proc_clientes_fallecidos;
--==>
    -- 2. Muestra los clientes que tengan el estado recibido, usando un cursor.
    PROCEDURE proc_clientes_estado (
        p_estado fide_clientes_tb.estado%TYPE
    ) IS
        --p_estado es el parametro: el estado de los clientes que se quiere ver
        --por ejemplo ACTIVO o INACTIVO, y tiene el mismo tipo que la columna estado

        CURSOR c_clientes IS --declaracion de la consulta
        SELECT
            id_cliente,
            nombre_completo,
            estado
        FROM
            fide_clientes_tb
        WHERE
            estado = p_estado --va a utilizar el estado recibido
        ORDER BY
            id_cliente;

        v_cliente c_clientes%rowtype; --almacena valores para cada columna
    BEGIN
        OPEN c_clientes; --abre el cursor
        LOOP--repite el proceso
            FETCH c_clientes INTO v_cliente;--agarra la fila hasta v_cliente
            EXIT WHEN c_clientes%notfound;--se sale cuando no hay datos, antes de imprimir una fila vacia
            dbms_output.put_line(v_cliente.id_cliente
                                 || ' - '
                                 || v_cliente.nombre_completo
                                 || ' [ '
                                 || v_cliente.estado
                                 || ']');

        END LOOP;

        IF c_clientes%rowcount = 0 THEN --verifica si no leyo ninguna fila
            RAISE no_data_found;
        END IF;
        dbms_output.put_line('El total de clientes seria: ' || c_clientes%rowcount);--row count para ver cuantas filas lee

        CLOSE c_clientes;--cierra el cursor y libera memoria

    EXCEPTION
        WHEN cursor_already_open THEN
            IF c_clientes%isopen THEN
                CLOSE c_clientes;
            END IF;
            dbms_output.put_line('Error numero: '
                                 || sqlcode
                                 || ' (CURSOR_ALREADY_OPEN): El cursor ya esta abierto');
        WHEN invalid_cursor THEN
            dbms_output.put_line('Error numero: '
                                 || sqlcode
                                 || ' (INVALID_CURSOR): Operacion no valida con el cursor');
        WHEN no_data_found THEN
            IF c_clientes%isopen THEN
                CLOSE c_clientes;
            END IF;
            dbms_output.put_line('Error numero: '
                                 || sqlcode
                                 || ' (NO_DATA_FOUND): No hay clientes con ese estado '
                                 || p_estado);
        WHEN OTHERS THEN
            IF c_clientes%isopen THEN
                CLOSE c_clientes;
            END IF;
            dbms_output.put_line('Error numero: '
                                 || sqlcode
                                 || ' (OTHERS): '
                                 || sqlerrm);
    END proc_clientes_estado;
--==>
    -- 3. Sube el precio de los servicios ACTIVOS segun un porcentaje, usando un cursor.
    PROCEDURE proc_subir_precios (
        p_porcentaje NUMBER      -- parametro porcentaje de aumento
    ) IS

        CURSOR c_servicios IS       -- solo servicios ACTIVOS
        SELECT
            id_servicio,
            nombre,
            precio
        FROM
            fide_servicios_tb
        WHERE
            estado = 'ACTIVO'
        ORDER BY
            id_servicio;

        v_servicio c_servicios%rowtype;       -- almacena cada fila
        v_nuevo    NUMBER;          -- guarda el precio nuevo
    BEGIN
        IF p_porcentaje IS NULL
           OR p_porcentaje <= 0 THEN
            dbms_output.put_line('El porcentaje debe ser mayor que cero');
        ELSE
            OPEN c_servicios;          -- abre el cursor
            LOOP
                FETCH c_servicios INTO v_servicio; --trae el servicio
                EXIT WHEN c_servicios%notfound;  -- se sale cuando no hay mas datos
                v_nuevo := round(v_servicio.precio *(1 + p_porcentaje / 100));
                --redondea v_nuevo
                UPDATE fide_servicios_tb --tabla que modifica
                SET
                    precio = v_nuevo --precio calculado nuevo
                WHERE
                    id_servicio = v_servicio.id_servicio; --solo cambia el servicio de esta vuelta del ciclo

                dbms_output.put_line(v_servicio.nombre
                                     || ' - '
                                     || v_servicio.precio
                                     || ' -> '
                                     || v_nuevo);

            END LOOP;

            CLOSE c_servicios;
        END IF;
    EXCEPTION
        WHEN cursor_already_open THEN
            IF c_servicios%isopen THEN
                CLOSE c_servicios;
            END IF;
            ROLLBACK;
            dbms_output.put_line('Error numero: '
                                 || sqlcode
                                 || ' (CURSOR_ALREADY_OPEN): El cursor ya esta abierto');
        WHEN invalid_cursor THEN
            ROLLBACK;
            dbms_output.put_line('Error numero: '
                                 || sqlcode
                                 || ' (INVALID_CURSOR): Operacion no valida con el cursor');
        WHEN OTHERS THEN
            IF c_servicios%isopen THEN
                CLOSE c_servicios;
            END IF;
            ROLLBACK;
            dbms_output.put_line('Error numero: '
                                 || sqlcode
                                 || ' (OTHERS): '
                                 || sqlerrm);
    END proc_subir_precios;
--==>
    -- 4. Muestra los servicios del estado recibido y si estan disponibles, usando un cursor.
    PROCEDURE proc_servicios_estado (
        p_estado VARCHAR2     -- estado a buscar
    ) IS

        CURSOR c_servicios IS -- crea el cursor
        SELECT -- columnas que se leen
            id_servicio,
            nombre,
            precio,
            --
            decode(estado, 'ACTIVO', 'Disponible', 'INACTIVO', 'No disponible',
                   'Desconocido') AS situacion --nombre de columna nueva
        FROM
            fide_servicios_tb
        WHERE
            estado = upper(p_estado)--pasa el texto a mayusculas
        ORDER BY
            upper(nombre);     -- ordena cada dato sin distinguir mayusculas

        v_servicio c_servicios%rowtype; --almacena los datos que buscaron
    BEGIN
        OPEN c_servicios;--abre el cursor
        LOOP --repite el proceso
            FETCH c_servicios INTO v_servicio;--lee una fila y la guarda en v_servicio
            EXIT WHEN c_servicios%notfound;--se sale cuando no hay mas filas
            dbms_output.put_line(v_servicio.id_servicio
                                 || ' - '
                                 || v_servicio.nombre
                                 || ' - '
                                 || v_servicio.precio
                                 || ' - '
                                 || v_servicio.situacion);

        END LOOP;--finaliza la busqueda

        IF c_servicios%rowcount = 0 THEN--si no se leyo ninguna fila
            RAISE no_data_found;--lanza el error a mano
        END IF;
        CLOSE c_servicios;--cierre de cursor
    EXCEPTION
        WHEN no_data_found THEN--no encuentra datos
            IF c_servicios%isopen THEN
                CLOSE c_servicios;
            END IF;
            dbms_output.put_line('Error numero: 100 (NO_DATA_FOUND): No hay servicios: ' || p_estado);
        WHEN cursor_already_open THEN--cursor ya estaba abierto
            IF c_servicios%isopen THEN
                CLOSE c_servicios;
            END IF;
            dbms_output.put_line('Error numero: '
                                 || sqlcode
                                 || ' (CURSOR_ALREADY_OPEN): El cursor ya esta abierto');
        WHEN invalid_cursor THEN
            dbms_output.put_line('Error numero: '
                                 || sqlcode
                                 || ' (INVALID_CURSOR): Operacion no valida con el cursor');
        WHEN OTHERS THEN
            IF c_servicios%isopen THEN--si el cursor esta abierto lo cierra
                CLOSE c_servicios;
            END IF;
            dbms_output.put_line('Error numero: '
                                 || sqlcode
                                 || ' (OTHERS): '
                                 || sqlerrm);
    END proc_servicios_estado;

END paq_cursores;
/
--==> 1.Procedimiento
--primero consulta sobre los datos que queremos entre ellos cada fallecido
--con su cliente que se hace a cargo
SELECT c.nombre_completo AS cliente,
       f.nombre_completo AS fallecido,
       f.fecha_defuncion
  FROM fide_clientes_tb c, fide_fallecidos_tb f
 WHERE c.id_cliente = f.id_cliente
 ORDER BY c.id_cliente, f.fecha_defuncion;

EXEC paq_cursores.proc_clientes_fallecidos;

--==>Segundo procedimiento
--clientes que esten activos de la tabla fide_cliente_tb
SELECT id_cliente, nombre_completo, estado
  FROM fide_clientes_tb
 WHERE estado = 'ACTIVO'
 ORDER BY id_cliente;

EXEC paq_cursores.proc_clientes_estado('ACTIVO');
EXEC paq_cursores.proc_clientes_estado('INACTIVO');
EXEC paq_cursores.proc_clientes_estado('XYZ');

--==>
--Tercer procedimiento
--modificacion de precios
SELECT id_servicio, nombre, precio, estado
  FROM fide_servicios_tb
 ORDER BY id_servicio;

--Pruebas
SELECT id_servicio, nombre, precio
FROM fide_servicios_tb
ORDER BY id_servicio;   -- precios actuales

EXEC paq_cursores.proc_subir_precios(13);
COMMIT;
SELECT id_servicio, nombre, precio
FROM fide_servicios_tb
ORDER BY id_servicio;   -- precios despues del 13%
ROLLBACK;

EXEC paq_cursores.proc_subir_precios(0);                 -- El porcentaje debe ser mayor que cero
--respaldo
CREATE TABLE fide_servicios_resp AS SELECT * FROM fide_servicios_tb;
UPDATE fide_servicios_tb s
   SET precio = (SELECT r.precio FROM fide_servicios_resp r WHERE r.id_servicio = s.id_servicio);
COMMIT;

--Cuarto procedimiento brindamos el estado y da los servicios disponibles
--lista de servicios activos y si estan disponibles
EXEC paq_cursores.proc_servicios_estado('ACTIVO');       -- servicios  que siguen Disponibles
--muestra los serivios inactivos
EXEC paq_cursores.proc_servicios_estado('inactivo');     -- minuscula de inactivo
--no existen servicios con esa letras
EXEC paq_cursores.proc_servicios_estado('012sd');         -- estado que no existe: NO_DATA_FOUND

--==>
/*
-------------------------------------------------
PACKAGE: PAQ_REGEX

Descripción:
Contiene las consultas que usan expresiones regulares
sobre las tablas FIDE_CLIENTES_TB y FIDE_SERVICIOS_TB.

Permite:

- Mostrar los clientes con telefono valido (8 digitos)
- Mostrar el telefono limpio de cada cliente
- Mostrar el dominio del correo de cada cliente
- Contar las palabras del nombre de cada servicio
--==>
*/
CREATE OR REPLACE PACKAGE paq_regex AS
    PROCEDURE pro_telefonos_validos;

    PROCEDURE pro_telefonos_limpios;

    PROCEDURE pro_dominios_correo;

    PROCEDURE pro_palabras_servicios;
END paq_regex;
/
--==>
CREATE OR REPLACE PACKAGE BODY paq_regex AS

    --1. VALIDACION DE NUMEROS TELEFONICOS
    -- 1. Muestra los clientes cuyo telefono tiene exactamente 8 numeros (REGEXP_LIKE).
    PROCEDURE pro_telefonos_validos IS
    BEGIN
        FOR r IN (
            SELECT id_cliente, nombre_completo, telefono
              FROM fide_clientes_tb
             WHERE REGEXP_LIKE(telefono, '^[0-9]{8}$') -- inicio, 8 numeros seguidos, fin
             ORDER BY id_cliente
        ) LOOP
            dbms_output.put_line(r.id_cliente
                                 || ' - '
                                 || r.nombre_completo
                                 || ' - '
                                 || r.telefono);
        END LOOP;
    END pro_telefonos_validos;
--==>
    --2. NUMERO DE TELEFONO LIMPIO
    -- 2. Muestra el telefono de cada cliente dejando solo los numeros (REGEXP_REPLACE).
    PROCEDURE pro_telefonos_limpios IS
    BEGIN
        FOR r IN (
            SELECT nombre_completo,
                   telefono,
                   REGEXP_REPLACE(telefono, '[^0-9]', '') AS telefono_limpio -- quita todo lo que no sea numero
              FROM fide_clientes_tb
             ORDER BY id_cliente
        ) LOOP
            dbms_output.put_line(r.nombre_completo
                                 || ' - '
                                 || r.telefono
                                 || ' -> '
                                 || r.telefono_limpio);
        END LOOP;
    END pro_telefonos_limpios;
--==>
    --3. CORREO Y DOMINIO
    -- 3. Muestra el dominio del correo de cada cliente (REGEXP_SUBSTR).
    PROCEDURE pro_dominios_correo IS
    BEGIN
        FOR r IN (
            SELECT nombre_completo,
                   correo,
                   REGEXP_SUBSTR(correo, '[^@]+$') AS dominio -- todo lo que esta despues de la arroba
              FROM fide_clientes_tb
             ORDER BY id_cliente
        ) LOOP
            dbms_output.put_line(r.nombre_completo
                                 || ' - '
                                 || r.correo
                                 || ' -> '
                                 || r.dominio);
        END LOOP;
    END pro_dominios_correo;
--==>
    --4. CANTIDAD DE PALABRAS EN SERVICIOS
    -- 4. Muestra cuantas palabras tiene el nombre de cada servicio (REGEXP_COUNT).
    PROCEDURE pro_palabras_servicios IS
    BEGIN
        FOR r IN (
            SELECT id_servicio,
                   nombre,
                   REGEXP_COUNT(nombre, '[^[:space:]]+') AS cantidad_palabras -- cuenta los grupos de letras sin espacios
              FROM fide_servicios_tb
             ORDER BY id_servicio
        ) LOOP
            dbms_output.put_line(r.id_servicio
                                 || ' - '
                                 || r.nombre
                                 || ' - '
                                 || r.cantidad_palabras
                                 || ' palabra(s)');
        END LOOP;
    END pro_palabras_servicios;

END paq_regex;
/
--=>
-- PRUEBAS DE PAQ_REGEX
EXEC paq_regex.pro_telefonos_validos;
EXEC paq_regex.pro_telefonos_limpios;
EXEC paq_regex.pro_dominios_correo;
EXEC paq_regex.pro_palabras_servicios;

CREATE TABLE FIDE_BITACORA_TB(
    ID_BITACORA NUMBER GENERATED ALWAYS AS IDENTITY, -- ID automatico, no se envia
    TABLA       VARCHAR2(50)  NOT NULL,              -- tabla que sufrio el cambio
    ACCION      VARCHAR2(10)  NOT NULL,              -- INSERT, UPDATE o DELETE
    USUARIO     VARCHAR2(50),                        -- usuario de Oracle que hizo el cambio
    FECHA       DATE DEFAULT SYSDATE NOT NULL,       -- fecha y hora del cambio
    DETALLE     VARCHAR2(500),                       -- descripcion del registro afectado

    CONSTRAINT FIDE_BITACORA_ID_PK PRIMARY KEY(ID_BITACORA) -- llave primaria
)
TABLESPACE DATA;


/*
-------------------------------------------------
PACKAGE: PAQ_BITACORA

Descripción:
Contiene las consultas de la tabla
FIDE_BITACORA_TB.

Los registros de la bitacora los crean solos los
triggers, por eso aqui solo se consulta y se lista;
no se inserta, actualiza ni elimina a mano para no
alterar la auditoria.

Permite:

- Consultar un registro de la bitacora
- Listar la bitacora

*/
CREATE OR REPLACE PACKAGE paq_bitacora AS
    PROCEDURE pro_consultar (
        p_id_bitacora fide_bitacora_tb.id_bitacora%TYPE
    );

    PROCEDURE pro_listar;
END paq_bitacora;
/
--==>
CREATE OR REPLACE PACKAGE BODY paq_bitacora AS

    -- Busca un registro de FIDE_BITACORA_TB por su llave y muestra sus datos.
    PROCEDURE pro_consultar (
        p_id_bitacora fide_bitacora_tb.id_bitacora%TYPE
    ) IS
        v_reg fide_bitacora_tb%rowtype;
    BEGIN
        SELECT
            *
        INTO v_reg
        FROM
            fide_bitacora_tb
        WHERE
            id_bitacora = p_id_bitacora;
        dbms_output.put_line('ID_BITACORA: ' || v_reg.id_bitacora);
        dbms_output.put_line('TABLA: ' || v_reg.tabla);
        dbms_output.put_line('ACCION: ' || v_reg.accion);
        dbms_output.put_line('USUARIO: ' || v_reg.usuario);
        dbms_output.put_line('FECHA: ' || to_char(v_reg.fecha, 'DD/MM/YYYY HH24:MI:SS'));
        dbms_output.put_line('DETALLE: ' || v_reg.detalle);
    END pro_consultar;

    -- Muestra todos los registros de FIDE_BITACORA_TB recorriéndolos con un ciclo FOR.
    PROCEDURE pro_listar IS
    BEGIN
        FOR r IN (
            SELECT
                *
            FROM
                fide_bitacora_tb
            ORDER BY
                id_bitacora
        ) LOOP
            dbms_output.put_line(r.id_bitacora
                                 || ' - '
                                 || r.tabla
                                 || ' - '
                                 || r.accion);
        END LOOP;
    END pro_listar;

END paq_bitacora;
/
--==>
-- 1. BEFORE INSERT: valida el formato del correo y guarda el nombre en mayusculas
CREATE OR REPLACE TRIGGER TRG_CLI_BI
BEFORE INSERT ON FIDE_CLIENTES_TB
FOR EACH ROW
BEGIN
    IF :NEW.CORREO IS NOT NULL                                                 -- el correo es opcional, solo se valida si viene
       AND NOT REGEXP_LIKE(:NEW.CORREO, '^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}$') THEN -- expresion regular: texto@dominio.extension
        RAISE_APPLICATION_ERROR(-20001, 'Correo con formato invalido');
    END IF;
    :NEW.NOMBRE_COMPLETO := UPPER(:NEW.NOMBRE_COMPLETO);                       -- guarda el nombre en mayusculas
END TRG_CLI_BI;
/
--==>
-- 2. AFTER UPDATE: registra en la bitacora los cambios de telefono y estado
CREATE OR REPLACE TRIGGER TRG_CLI_AU
AFTER UPDATE ON FIDE_CLIENTES_TB
FOR EACH ROW
BEGIN
    INSERT INTO FIDE_BITACORA_TB (TABLA, ACCION, USUARIO, DETALLE)             -- inserta el registro de auditoria
    VALUES ('FIDE_CLIENTES_TB', 'UPDATE', USER,                                -- tabla, accion y usuario de Oracle que hizo el cambio
            'Cliente ' || :OLD.ID_CLIENTE ||
            ': telefono ' || :OLD.TELEFONO || ' -> ' || :NEW.TELEFONO ||       -- valor anterior (:OLD) y nuevo (:NEW)
            ', estado ' || :OLD.ESTADO || ' -> ' || :NEW.ESTADO);
END TRG_CLI_AU;
/

--==>
-- 3. BEFORE INSERT: valida el monto, completa la fecha si no viene y normaliza el metodo
CREATE OR REPLACE TRIGGER TRG_PAG_BI
BEFORE INSERT ON FIDE_PAGOS_TB
FOR EACH ROW
BEGIN
    IF :NEW.MONTO <= 0 THEN                                                    -- un pago debe ser un monto positivo
        RAISE_APPLICATION_ERROR(-20002, 'El monto del pago debe ser mayor a 0');
    END IF;
    IF :NEW.FECHA_PAGO IS NULL THEN                                            -- si no se envia fecha de pago
        :NEW.FECHA_PAGO := SYSDATE;                                            -- se usa la fecha y hora actuales
    END IF;
    :NEW.METODO_PAGO := UPPER(:NEW.METODO_PAGO);                               -- guarda el metodo en mayusculas
END TRG_PAG_BI;
/
--==>
-- 4. AFTER DELETE: registra en la bitacora el pago que fue eliminado
CREATE OR REPLACE TRIGGER TRG_PAG_AD
AFTER DELETE ON FIDE_PAGOS_TB
FOR EACH ROW
BEGIN
    INSERT INTO FIDE_BITACORA_TB (TABLA, ACCION, USUARIO, DETALLE)             -- inserta el registro de auditoria
    VALUES ('FIDE_PAGOS_TB', 'DELETE', USER,                                   -- tabla, accion y usuario que elimino
            'Pago eliminado: ' || :OLD.ID_PAGO ||
            ', contrato ' || :OLD.ID_CONTRATO || ', monto ' || :OLD.MONTO);    -- datos que tenia el registro borrado
END TRG_PAG_AD;
/

--==>
-- 5. BEFORE UPDATE: impide dejar un servicio con precio invalido y normaliza el estado
CREATE OR REPLACE TRIGGER TRG_SER_BU
BEFORE UPDATE ON FIDE_SERVICIOS_TB
FOR EACH ROW
BEGIN
    IF :NEW.PRECIO <= 0 THEN                                                   -- el precio debe seguir siendo positivo
        RAISE_APPLICATION_ERROR(-20003, 'El precio del servicio debe ser mayor a 0');
    END IF;
    :NEW.ESTADO := UPPER(:NEW.ESTADO);                                         -- guarda el estado en mayusculas
END TRG_SER_BU;
/
--==>
-- 6. BEFORE DELETE: no permite eliminar un servicio que esta en contratos
CREATE OR REPLACE TRIGGER TRG_SER_BD
BEFORE DELETE ON FIDE_SERVICIOS_TB
FOR EACH ROW
DECLARE
    V_USOS NUMBER;                                                             -- veces que el servicio esta en contratos
BEGIN
    SELECT COUNT(*) INTO V_USOS                                                -- cuenta los contratos que usan el servicio
    FROM FIDE_CONTRATO_SERVICIOS_TB
    WHERE ID_SERVICIO = :OLD.ID_SERVICIO;                                      -- solo este servicio
    IF V_USOS > 0 THEN                                                         -- si esta en uso, no se puede borrar
        RAISE_APPLICATION_ERROR(-20004, 'El servicio esta en contratos, no se puede eliminar');
    END IF;
END TRG_SER_BD;
/

--==>
-- 7. BEFORE INSERT: la fecha de defuncion no puede ser futura; nombre en mayusculas
CREATE OR REPLACE TRIGGER TRG_FAL_BI
BEFORE INSERT ON FIDE_FALLECIDOS_TB
FOR EACH ROW
BEGIN
    IF :NEW.FECHA_DEFUNCION > SYSDATE THEN                                     -- una defuncion no puede ocurrir en el futuro
        RAISE_APPLICATION_ERROR(-20005, 'La fecha de defuncion no puede ser futura');
    END IF;
    :NEW.NOMBRE_COMPLETO := UPPER(:NEW.NOMBRE_COMPLETO);                       -- guarda el nombre en mayusculas
END TRG_FAL_BI;
/
--==>
-- 8. AFTER UPDATE: registra en la bitacora los cambios de lugar y causa de defuncion
CREATE OR REPLACE TRIGGER TRG_FAL_AU
AFTER UPDATE ON FIDE_FALLECIDOS_TB
FOR EACH ROW
BEGIN
    INSERT INTO FIDE_BITACORA_TB (TABLA, ACCION, USUARIO, DETALLE)             -- inserta el registro de auditoria
    VALUES ('FIDE_FALLECIDOS_TB', 'UPDATE', USER,                              -- tabla, accion y usuario que hizo el cambio
            'Fallecido ' || :OLD.ID_FALLECIDO ||
            ': lugar ' || :OLD.LUGAR_DEFUNCION || ' -> ' || :NEW.LUGAR_DEFUNCION ||
            ', causa ' || :OLD.CAUSA_DEFUNCION || ' -> ' || :NEW.CAUSA_DEFUNCION);
END TRG_FAL_AU;
/

--==>
-- 9. BEFORE INSERT: el adelanto no puede superar el total; numero de contrato en mayusculas
CREATE OR REPLACE TRIGGER TRG_CON_BI
BEFORE INSERT ON FIDE_CONTRATOS_TB
FOR EACH ROW
BEGIN
    IF :NEW.ADELANTO > :NEW.TOTAL THEN                                         -- no se puede adelantar mas de lo que cuesta el contrato
        RAISE_APPLICATION_ERROR(-20006, 'El adelanto no puede ser mayor al total');
    END IF;
    :NEW.NUMERO_CONTRATO := UPPER(:NEW.NUMERO_CONTRATO);                       -- guarda el numero en mayusculas
END TRG_CON_BI;
/
--==>
-- 10. BEFORE DELETE: no permite eliminar un contrato que ya tiene pagos
CREATE OR REPLACE TRIGGER TRG_CON_BD
BEFORE DELETE ON FIDE_CONTRATOS_TB
FOR EACH ROW
DECLARE
    V_PAGOS NUMBER;                                                            -- cantidad de pagos del contrato
BEGIN
    SELECT COUNT(*) INTO V_PAGOS                                               -- cuenta los pagos del contrato
    FROM FIDE_PAGOS_TB
    WHERE ID_CONTRATO = :OLD.ID_CONTRATO;                                      -- solo los de este contrato
    IF V_PAGOS > 0 THEN                                                        -- si tiene pagos, no se puede borrar
        RAISE_APPLICATION_ERROR(-20007, 'El contrato tiene pagos, no se puede eliminar');
    END IF;
END TRG_CON_BD;
/

--==>
-- 11. BEFORE UPDATE: el precio debe ser positivo y las existencias no pueden ser negativas
CREATE OR REPLACE TRIGGER TRG_PRO_BU
BEFORE UPDATE ON FIDE_PRODUCTOS_TB
FOR EACH ROW
BEGIN
    IF :NEW.PRECIO <= 0 THEN                                                   -- el precio debe seguir siendo positivo
        RAISE_APPLICATION_ERROR(-20008, 'El precio del producto debe ser mayor a 0');
    END IF;
    IF :NEW.EXISTENCIAS < 0 THEN                                               -- no se puede vender mas de lo que hay en inventario
        RAISE_APPLICATION_ERROR(-20009, 'Las existencias no pueden ser negativas');
    END IF;
END TRG_PRO_BU;
/
--==>
-- 12. AFTER DELETE: registra en la bitacora el producto que fue eliminado
CREATE OR REPLACE TRIGGER TRG_PRO_AD
AFTER DELETE ON FIDE_PRODUCTOS_TB
FOR EACH ROW
BEGIN
    INSERT INTO FIDE_BITACORA_TB (TABLA, ACCION, USUARIO, DETALLE)             -- inserta el registro de auditoria
    VALUES ('FIDE_PRODUCTOS_TB', 'DELETE', USER,                               -- tabla, accion y usuario que elimino
            'Producto eliminado: ' || :OLD.ID_PRODUCTO || ' - ' || :OLD.NOMBRE ||
            ', existencias ' || :OLD.EXISTENCIAS);                             -- datos que tenia el registro borrado
END TRG_PRO_AD;
/

--SELECT ID_CLIENTE, NOMBRE_COMPLETO, CORREO, TELEFONO, ESTADO
--FROM FIDE_CLIENTES_TB ORDER BY ID_CLIENTE DESC;

--SELECT ID_BITACORA, TABLA, ACCION, USUARIO,
   --    TO_CHAR(FECHA,'DD/MM/YYYY HH24:MI:SS') AS FECHA, DETALLE
--FROM FIDE_BITACORA_TB ORDER BY ID_BITACORA DESC;






























































