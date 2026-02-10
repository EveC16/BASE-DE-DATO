-- Generado por Oracle SQL Developer Data Modeler 23.1.0.087.0806
--   en:        2026-02-09 23:40:38 CLST
--   sitio:      Oracle Database 11g
--   tipo:      Oracle Database 11g



-- predefined type, no DDL - MDSYS.SDO_GEOMETRY

-- predefined type, no DDL - XMLTYPE

CREATE TABLE boleta (
    id_boleta          NUMBER(10) NOT NULL,
    fecha_emitida      DATE NOT NULL,
    cliente_id_cliente NUMBER(10) NOT NULL
);

ALTER TABLE boleta ADD CONSTRAINT boleta_pk PRIMARY KEY ( id_boleta,
                                                          cliente_id_cliente );

CREATE TABLE ciudad (
    id_ciudad           NUMBER(10) NOT NULL,
    nombre_ciudad       VARCHAR2(15 CHAR) NOT NULL,
    region_id_region    VARCHAR2(10 CHAR) NOT NULL,
    region_pais_id_pais VARCHAR2(10 CHAR) NOT NULL
);

ALTER TABLE ciudad
    ADD CONSTRAINT ciudad_pk PRIMARY KEY ( id_ciudad,
                                           region_id_region,
                                           region_pais_id_pais );

CREATE TABLE cliente (
    id_cliente             NUMBER(10) NOT NULL,
    documento_identidad    VARCHAR2(20 CHAR) NOT NULL,
    nombre                 VARCHAR2(20 CHAR) NOT NULL,
    apellido               VARCHAR2(10 CHAR) NOT NULL,
    telefono               VARCHAR2(15 CHAR) NOT NULL,
    direccion_id_direccion NUMBER(10) NOT NULL
);

ALTER TABLE cliente ADD CONSTRAINT cliente_pk PRIMARY KEY ( id_cliente );

ALTER TABLE cliente ADD CONSTRAINT cliente_documento_identidad_un UNIQUE ( documento_identidad );

CREATE TABLE comuna (
    id_comuna        NUMBER(10) NOT NULL,
    nombre_comuna    VARCHAR2(15 CHAR) NOT NULL,
    ciudad_id_ciudad NUMBER(10) NOT NULL,
    ciudad_id_region VARCHAR2(10 CHAR) NOT NULL,
    ciudad_id_pais   VARCHAR2(10 CHAR) NOT NULL
);

ALTER TABLE comuna
    ADD CONSTRAINT comuna_pk PRIMARY KEY ( id_comuna,
                                           ciudad_id_ciudad,
                                           ciudad_id_region,
                                           ciudad_id_pais );

CREATE TABLE direccion (
    id_direccion  NUMBER(10) NOT NULL,
    nombre_calle  VARCHAR2(50 CHAR) NOT NULL,
    numero_calle  NUMBER(10) NOT NULL,
    codigo_postal VARCHAR2(15)
);

ALTER TABLE direccion ADD CONSTRAINT direccion_pk PRIMARY KEY ( id_direccion );

CREATE TABLE marca_producto (
    id_marca     NUMBER(10) NOT NULL,
    nombre_marca VARCHAR2(20 CHAR) NOT NULL
);

ALTER TABLE marca_producto ADD CONSTRAINT marca_producto_pk PRIMARY KEY ( id_marca );

CREATE TABLE modelo_producto (
    id_modelo               NUMBER(10) NOT NULL,
    nombre_modelo           VARCHAR2(20 CHAR) NOT NULL,
    marca_producto_id_marca NUMBER(10) NOT NULL
);

ALTER TABLE modelo_producto ADD CONSTRAINT modelo_producto_pk PRIMARY KEY ( id_modelo,
                                                                            marca_producto_id_marca );

CREATE TABLE pais (
    id_pais     VARCHAR2(10 CHAR) NOT NULL,
    nombre_pais VARCHAR2(20 CHAR) NOT NULL
);

ALTER TABLE pais ADD CONSTRAINT pais_pk PRIMARY KEY ( id_pais );

CREATE TABLE precio (
    id_precio NUMBER(10) NOT NULL,
    monto_p   NUMBER(10, 2) NOT NULL
);

ALTER TABLE precio ADD CONSTRAINT precio_pk PRIMARY KEY ( id_precio );

CREATE TABLE producto (
    id_producto                             NUMBER(10) NOT NULL,
    nombre_producto                         VARCHAR2(20 CHAR) NOT NULL,
    descripcion_p                           VARCHAR2(50 CHAR) NOT NULL,
    fecha_vencimiento                       DATE,
    modelo_producto_id_modelo               NUMBER(10) NOT NULL, 
--  ERROR: Column name length exceeds maximum allowed length(30) 
    modelo_producto_marca_producto_id_marca NUMBER(10) NOT NULL,
    sucursal_id_sucursal                    NUMBER(10) NOT NULL,
    boleta_id_boleta                        NUMBER(10) NOT NULL,
    precio_id_precio                        NUMBER(10) NOT NULL,
    boleta_id_cliente                       NUMBER(10) NOT NULL,
    cantidad                                NUMBER(6) NOT NULL
);

ALTER TABLE producto
    ADD CONSTRAINT producto_pk PRIMARY KEY ( id_producto,
                                             modelo_producto_id_modelo,
                                             modelo_producto_marca_producto_id_marca,
                                             sucursal_id_sucursal,
                                             precio_id_precio );

CREATE TABLE proveedor (
    rut                    VARCHAR2(15) NOT NULL,
    telefono               VARCHAR2(15 CHAR) NOT NULL,
    email                  VARCHAR2(50 CHAR) NOT NULL,
    direccion_id_direccion NUMBER(10) NOT NULL
);

ALTER TABLE proveedor ADD CONSTRAINT proveedor_pk PRIMARY KEY ( rut,
                                                                direccion_id_direccion );

CREATE TABLE proveedor_empresa (
    rut          VARCHAR2(15) NOT NULL,
    sitio_web    VARCHAR2(50 CHAR),
    id_direccion NUMBER(10) NOT NULL
);

ALTER TABLE proveedor_empresa ADD CONSTRAINT proveedor_empresa_pk PRIMARY KEY ( rut,
                                                                                id_direccion );

CREATE TABLE proveedor_persona (
    rut              VARCHAR2(15) NOT NULL,
    primer_nombre    VARCHAR2(15 CHAR) NOT NULL,
    segundo_nombre   VARCHAR2(15 CHAR),
    id_direccion     NUMBER(10) NOT NULL,
    primer_apellido  VARCHAR2(15 CHAR) NOT NULL,
    segundo_apellido VARCHAR2(15 CHAR) NOT NULL
);

ALTER TABLE proveedor_persona ADD CONSTRAINT proveedor_persona_pk PRIMARY KEY ( rut,
                                                                                id_direccion );

CREATE TABLE region (
    id_region     VARCHAR2(10 CHAR) NOT NULL,
    nombre_region VARCHAR2(30 CHAR) NOT NULL,
    pais_id_pais  VARCHAR2(10 CHAR) NOT NULL
);

ALTER TABLE region ADD CONSTRAINT region_pk PRIMARY KEY ( id_region,
                                                          pais_id_pais );

CREATE TABLE sucursal (
    id_sucursal             NUMBER(10) NOT NULL,
    nombre_sucursal         VARCHAR2(50 CHAR) NOT NULL,
    comuna_id_comuna        NUMBER(10) NOT NULL,
    comuna_ciudad_id_ciudad NUMBER(10) NOT NULL,
    comuna_ciudad_id_region VARCHAR2(10 CHAR) NOT NULL,
    comuna_ciudad_id_pais   VARCHAR2(10 CHAR) NOT NULL
);

ALTER TABLE sucursal ADD CONSTRAINT sucursal_pk PRIMARY KEY ( id_sucursal );

ALTER TABLE boleta
    ADD CONSTRAINT boleta_cliente_fk FOREIGN KEY ( cliente_id_cliente )
        REFERENCES cliente ( id_cliente );

ALTER TABLE ciudad
    ADD CONSTRAINT ciudad_region_fk FOREIGN KEY ( region_id_region,
                                                  region_pais_id_pais )
        REFERENCES region ( id_region,
                            pais_id_pais );

ALTER TABLE comuna
    ADD CONSTRAINT comuna_ciudad_fk FOREIGN KEY ( ciudad_id_ciudad,
                                                  ciudad_id_region,
                                                  ciudad_id_pais )
        REFERENCES ciudad ( id_ciudad,
                            region_id_region,
                            region_pais_id_pais );

ALTER TABLE cliente
    ADD CONSTRAINT fk_cliente_direccion FOREIGN KEY ( direccion_id_direccion )
        REFERENCES direccion ( id_direccion );

--  ERROR: FK name length exceeds maximum allowed length(30) 
ALTER TABLE modelo_producto
    ADD CONSTRAINT fk_modelo_producto_marca_producto FOREIGN KEY ( marca_producto_id_marca )
        REFERENCES marca_producto ( id_marca );

ALTER TABLE producto
    ADD CONSTRAINT fk_producto_sucursal FOREIGN KEY ( sucursal_id_sucursal )
        REFERENCES sucursal ( id_sucursal );

ALTER TABLE proveedor_empresa
    ADD CONSTRAINT fk_proveedor_empresa_proveedor FOREIGN KEY ( rut,
                                                                id_direccion )
        REFERENCES proveedor ( rut,
                               direccion_id_direccion );

ALTER TABLE region
    ADD CONSTRAINT fk_region_pais FOREIGN KEY ( pais_id_pais )
        REFERENCES pais ( id_pais );

ALTER TABLE producto
    ADD CONSTRAINT producto_boleta_fk FOREIGN KEY ( boleta_id_boleta,
                                                    boleta_id_cliente )
        REFERENCES boleta ( id_boleta,
                            cliente_id_cliente );

ALTER TABLE producto
    ADD CONSTRAINT producto_modelo_producto_fk FOREIGN KEY ( modelo_producto_id_modelo,
                                                             modelo_producto_marca_producto_id_marca )
        REFERENCES modelo_producto ( id_modelo,
                                     marca_producto_id_marca );

ALTER TABLE producto
    ADD CONSTRAINT producto_precio_fk FOREIGN KEY ( precio_id_precio )
        REFERENCES precio ( id_precio );

ALTER TABLE proveedor
    ADD CONSTRAINT proveedor_direccion_fk FOREIGN KEY ( direccion_id_direccion )
        REFERENCES direccion ( id_direccion );

ALTER TABLE proveedor_persona
    ADD CONSTRAINT proveedor_persona_proveedor_fk FOREIGN KEY ( rut,
                                                                id_direccion )
        REFERENCES proveedor ( rut,
                               direccion_id_direccion );

ALTER TABLE sucursal
    ADD CONSTRAINT sucursal_comuna_fk FOREIGN KEY ( comuna_id_comuna,
                                                    comuna_ciudad_id_ciudad,
                                                    comuna_ciudad_id_region,
                                                    comuna_ciudad_id_pais )
        REFERENCES comuna ( id_comuna,
                            ciudad_id_ciudad,
                            ciudad_id_region,
                            ciudad_id_pais );

--  ERROR: No Discriminator Column found in Arc FKArc_1 - constraint trigger for Arc cannot be generated 

--  ERROR: No Discriminator Column found in Arc FKArc_1 - constraint trigger for Arc cannot be generated

--  ERROR: No Discriminator Column found in Arc Arc_1 - constraint trigger for Arc cannot be generated 

--  ERROR: No Discriminator Column found in Arc Arc_1 - constraint trigger for Arc cannot be generated



-- Informe de Resumen de Oracle SQL Developer Data Modeler: 
-- 
-- CREATE TABLE                            15
-- CREATE INDEX                             0
-- ALTER TABLE                             30
-- CREATE VIEW                              0
-- ALTER VIEW                               0
-- CREATE PACKAGE                           0
-- CREATE PACKAGE BODY                      0
-- CREATE PROCEDURE                         0
-- CREATE FUNCTION                          0
-- CREATE TRIGGER                           0
-- ALTER TRIGGER                            0
-- CREATE COLLECTION TYPE                   0
-- CREATE STRUCTURED TYPE                   0
-- CREATE STRUCTURED TYPE BODY              0
-- CREATE CLUSTER                           0
-- CREATE CONTEXT                           0
-- CREATE DATABASE                          0
-- CREATE DIMENSION                         0
-- CREATE DIRECTORY                         0
-- CREATE DISK GROUP                        0
-- CREATE ROLE                              0
-- CREATE ROLLBACK SEGMENT                  0
-- CREATE SEQUENCE                          0
-- CREATE MATERIALIZED VIEW                 0
-- CREATE MATERIALIZED VIEW LOG             0
-- CREATE SYNONYM                           0
-- CREATE TABLESPACE                        0
-- CREATE USER                              0
-- 
-- DROP TABLESPACE                          0
-- DROP DATABASE                            0
-- 
-- REDACTION POLICY                         0
-- 
-- ORDS DROP SCHEMA                         0
-- ORDS ENABLE SCHEMA                       0
-- ORDS ENABLE OBJECT                       0
-- 
-- ERRORS                                   6
-- WARNINGS                                 0
