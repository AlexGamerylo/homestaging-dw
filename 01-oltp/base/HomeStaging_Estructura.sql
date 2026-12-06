--
-- PostgreSQL database dump
--


-- Dumped from database version 17.10
-- Dumped by pg_dump version 17.10

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

--
-- Name: public; Type: SCHEMA; Schema: -; Owner: postgres
--

-- *not* creating schema, since initdb creates it


ALTER SCHEMA public OWNER TO postgres;

--
-- Name: SCHEMA public; Type: COMMENT; Schema: -; Owner: postgres
--

COMMENT ON SCHEMA public IS '';


--
-- Name: ambiente_articulo_enum; Type: TYPE; Schema: public; Owner: postgres
--

CREATE TYPE public.ambiente_articulo_enum AS ENUM (
    'Sala',
    'Comedor',
    'Cocina',
    'Alcoba Principal',
    'Alcoba Secundaria',
    'Baño',
    'Terraza',
    'Estudio',
    'Jardín'
);


ALTER TYPE public.ambiente_articulo_enum OWNER TO postgres;

--
-- Name: categoria_articulo_enum; Type: TYPE; Schema: public; Owner: postgres
--

CREATE TYPE public.categoria_articulo_enum AS ENUM (
    'Mueble',
    'Cuadro',
    'Alfombra',
    'Iluminación',
    'Accesorio',
    'Textil',
    'Electrodoméstico'
);


ALTER TYPE public.categoria_articulo_enum OWNER TO postgres;

--
-- Name: categoria_proveedor_enum; Type: TYPE; Schema: public; Owner: postgres
--

CREATE TYPE public.categoria_proveedor_enum AS ENUM (
    'Muebles',
    'Decoración',
    'Iluminación',
    'Textiles',
    'Electrodomésticos',
    'Ferretería',
    'Otros'
);


ALTER TYPE public.categoria_proveedor_enum OWNER TO postgres;

--
-- Name: categoria_servicio_enum; Type: TYPE; Schema: public; Owner: postgres
--

CREATE TYPE public.categoria_servicio_enum AS ENUM (
    'Diseño Interior',
    'Fotografía',
    'Limpieza',
    'Pintura',
    'Transporte',
    'Jardinería',
    'Plomería',
    'Electricidad'
);


ALTER TYPE public.categoria_servicio_enum OWNER TO postgres;

--
-- Name: especialidad_disenadora_enum; Type: TYPE; Schema: public; Owner: postgres
--

CREATE TYPE public.especialidad_disenadora_enum AS ENUM (
    'Minimalista',
    'Clásico',
    'Moderno',
    'Escandinavo',
    'Industrial',
    'Bohemio',
    'Contemporáneo',
    'Rústico'
);


ALTER TYPE public.especialidad_disenadora_enum OWNER TO postgres;

--
-- Name: estado_compra_articulo_enum; Type: TYPE; Schema: public; Owner: postgres
--

CREATE TYPE public.estado_compra_articulo_enum AS ENUM (
    'PENDIENTE',
    'COMPRADO',
    'ALQUILADO',
    'DEVUELTO'
);


ALTER TYPE public.estado_compra_articulo_enum OWNER TO postgres;

--
-- Name: estado_pago_enum; Type: TYPE; Schema: public; Owner: postgres
--

CREATE TYPE public.estado_pago_enum AS ENUM (
    'PENDIENTE',
    'PAGADO',
    'ANULADO'
);


ALTER TYPE public.estado_pago_enum OWNER TO postgres;

--
-- Name: estado_propiedad_enum; Type: TYPE; Schema: public; Owner: postgres
--

CREATE TYPE public.estado_propiedad_enum AS ENUM (
    'Disponible',
    'Ocupada',
    'En Remodelación',
    'Vendida'
);


ALTER TYPE public.estado_propiedad_enum OWNER TO postgres;

--
-- Name: estado_proyecto_enum; Type: TYPE; Schema: public; Owner: postgres
--

CREATE TYPE public.estado_proyecto_enum AS ENUM (
    'SOLICITADO',
    'EN_VISITA',
    'EN_EJECUCION',
    'FINALIZADO',
    'CANCELADO'
);


ALTER TYPE public.estado_proyecto_enum OWNER TO postgres;

--
-- Name: estado_proyecto_servicio_enum; Type: TYPE; Schema: public; Owner: postgres
--

CREATE TYPE public.estado_proyecto_servicio_enum AS ENUM (
    'PENDIENTE',
    'EN_PROGRESO',
    'COMPLETADO',
    'CANCELADO'
);


ALTER TYPE public.estado_proyecto_servicio_enum OWNER TO postgres;

--
-- Name: metodo_pago_enum; Type: TYPE; Schema: public; Owner: postgres
--

CREATE TYPE public.metodo_pago_enum AS ENUM (
    'Efectivo',
    'Transferencia',
    'Tarjeta Crédito',
    'Tarjeta Débito',
    'Cheque'
);


ALTER TYPE public.metodo_pago_enum OWNER TO postgres;

--
-- Name: objetivo_propiedad_enum; Type: TYPE; Schema: public; Owner: postgres
--

CREATE TYPE public.objetivo_propiedad_enum AS ENUM (
    'Venta',
    'Arriendo',
    'Airbnb',
    'Vitrinismo'
);


ALTER TYPE public.objetivo_propiedad_enum OWNER TO postgres;

--
-- Name: prioridad_proyecto_enum; Type: TYPE; Schema: public; Owner: postgres
--

CREATE TYPE public.prioridad_proyecto_enum AS ENUM (
    'BAJA',
    'MEDIA',
    'ALTA',
    'URGENTE'
);


ALTER TYPE public.prioridad_proyecto_enum OWNER TO postgres;

--
-- Name: tipo_cliente_enum; Type: TYPE; Schema: public; Owner: postgres
--

CREATE TYPE public.tipo_cliente_enum AS ENUM (
    'Inmobiliaria',
    'Particular',
    'Propietario',
    'Inversionista'
);


ALTER TYPE public.tipo_cliente_enum OWNER TO postgres;

--
-- Name: tipo_documento_enum; Type: TYPE; Schema: public; Owner: postgres
--

CREATE TYPE public.tipo_documento_enum AS ENUM (
    'CÉDULA',
    'RUC',
    'PASAPORTE'
);


ALTER TYPE public.tipo_documento_enum OWNER TO postgres;

--
-- Name: tipo_pago_enum; Type: TYPE; Schema: public; Owner: postgres
--

CREATE TYPE public.tipo_pago_enum AS ENUM (
    'Abono',
    'Pago Total',
    'Anticipo'
);


ALTER TYPE public.tipo_pago_enum OWNER TO postgres;

--
-- Name: tipo_propiedad_enum; Type: TYPE; Schema: public; Owner: postgres
--

CREATE TYPE public.tipo_propiedad_enum AS ENUM (
    'Casa',
    'Apartamento',
    'Loft',
    'Penthouse',
    'Local Comercial',
    'Oficina',
    'Finca'
);


ALTER TYPE public.tipo_propiedad_enum OWNER TO postgres;

--
-- Name: actualizar_articulo(integer, character varying, character varying, character varying, integer, numeric, character varying, integer, character varying); Type: PROCEDURE; Schema: public; Owner: postgres
--

CREATE PROCEDURE public.actualizar_articulo(IN p_id_articulo integer, IN p_nombre character varying, IN p_categoria character varying, IN p_ambiente character varying, IN p_cantidad integer, IN p_precio_unitario numeric, IN p_estado_compra character varying, IN p_id_proyecto_servicio integer, IN p_proveedor_nit character varying)
    LANGUAGE plpgsql
    AS $$

BEGIN

    UPDATE articulo

    SET nombre = p_nombre, categoria = p_categoria::public.categoria_articulo_enum,

        ambiente = p_ambiente::public.ambiente_articulo_enum, cantidad = p_cantidad,

        precio_unitario = p_precio_unitario, estado_compra = p_estado_compra::public.estado_compra_articulo_enum,

        id_proyecto_servicio = p_id_proyecto_servicio, proveedor_nit = p_proveedor_nit

    WHERE id_articulo = p_id_articulo;

END;

$$;


ALTER PROCEDURE public.actualizar_articulo(IN p_id_articulo integer, IN p_nombre character varying, IN p_categoria character varying, IN p_ambiente character varying, IN p_cantidad integer, IN p_precio_unitario numeric, IN p_estado_compra character varying, IN p_id_proyecto_servicio integer, IN p_proveedor_nit character varying) OWNER TO postgres;

--
-- Name: actualizar_cliente(character varying, character varying, character varying, character varying, character varying, character varying, character varying, character varying, character varying, date); Type: PROCEDURE; Schema: public; Owner: postgres
--

CREATE PROCEDURE public.actualizar_cliente(IN p_documento character varying, IN p_tipo_documento character varying, IN p_nombre character varying, IN p_apellido character varying, IN p_tipo_cliente character varying, IN p_telefono character varying, IN p_email character varying, IN p_ciudad character varying, IN p_direccion character varying, IN p_fecha_registro date)
    LANGUAGE plpgsql
    AS $$

BEGIN

    UPDATE cliente

    SET tipo_documento = p_tipo_documento::public.tipo_documento_enum,

        nombre         = p_nombre,

        apellido       = p_apellido,

        tipo_cliente   = p_tipo_cliente::public.tipo_cliente_enum,

        telefono       = p_telefono,

        email          = p_email,

        ciudad         = p_ciudad,

        direccion      = p_direccion,

        fecha_registro = p_fecha_registro

    WHERE documento = p_documento;

END;

$$;


ALTER PROCEDURE public.actualizar_cliente(IN p_documento character varying, IN p_tipo_documento character varying, IN p_nombre character varying, IN p_apellido character varying, IN p_tipo_cliente character varying, IN p_telefono character varying, IN p_email character varying, IN p_ciudad character varying, IN p_direccion character varying, IN p_fecha_registro date) OWNER TO postgres;

--
-- Name: actualizar_disenadora(character varying, character varying, character varying, character varying, character varying, character varying, date, numeric); Type: PROCEDURE; Schema: public; Owner: postgres
--

CREATE PROCEDURE public.actualizar_disenadora(IN p_documento character varying, IN p_nombre character varying, IN p_apellido character varying, IN p_especialidad character varying, IN p_telefono character varying, IN p_email character varying, IN p_fecha_ingreso date, IN p_tarifa_hora numeric)
    LANGUAGE plpgsql
    AS $$

BEGIN

    UPDATE disenadora

    SET nombre = p_nombre, apellido = p_apellido,

        especialidad = p_especialidad::public.especialidad_disenadora_enum,

        telefono = p_telefono, email = p_email, fecha_ingreso = p_fecha_ingreso, tarifa_hora = p_tarifa_hora

    WHERE documento = p_documento;

END;

$$;


ALTER PROCEDURE public.actualizar_disenadora(IN p_documento character varying, IN p_nombre character varying, IN p_apellido character varying, IN p_especialidad character varying, IN p_telefono character varying, IN p_email character varying, IN p_fecha_ingreso date, IN p_tarifa_hora numeric) OWNER TO postgres;

--
-- Name: actualizar_fotografo(character varying, character varying, character varying, character varying, numeric, character varying); Type: PROCEDURE; Schema: public; Owner: postgres
--

CREATE PROCEDURE public.actualizar_fotografo(IN p_documento character varying, IN p_nombre character varying, IN p_telefono character varying, IN p_email character varying, IN p_tarifa_sesion numeric, IN p_portafolio_url character varying)
    LANGUAGE plpgsql
    AS $$

BEGIN

    UPDATE fotografo SET nombre = p_nombre, telefono = p_telefono, email = p_email, tarifa_sesion = p_tarifa_sesion, portafolio_url = p_portafolio_url WHERE documento = p_documento;

END;

$$;


ALTER PROCEDURE public.actualizar_fotografo(IN p_documento character varying, IN p_nombre character varying, IN p_telefono character varying, IN p_email character varying, IN p_tarifa_sesion numeric, IN p_portafolio_url character varying) OWNER TO postgres;

--
-- Name: actualizar_pago(character varying, character varying, numeric, character varying, date, character varying, character varying); Type: PROCEDURE; Schema: public; Owner: postgres
--

CREATE PROCEDURE public.actualizar_pago(IN p_numero_factura character varying, IN p_proyecto_codigo character varying, IN p_monto numeric, IN p_metodo character varying, IN p_fecha date, IN p_tipo character varying, IN p_estado character varying)
    LANGUAGE plpgsql
    AS $$

BEGIN

    UPDATE pago

    SET proyecto_codigo = p_proyecto_codigo, monto = p_monto,

        metodo = p_metodo::public.metodo_pago_enum, fecha = p_fecha,

        tipo = p_tipo::public.tipo_pago_enum, estado = p_estado::public.estado_pago_enum

    WHERE numero_factura = p_numero_factura;

END;

$$;


ALTER PROCEDURE public.actualizar_pago(IN p_numero_factura character varying, IN p_proyecto_codigo character varying, IN p_monto numeric, IN p_metodo character varying, IN p_fecha date, IN p_tipo character varying, IN p_estado character varying) OWNER TO postgres;

--
-- Name: actualizar_propiedad(integer, character varying, character varying, character varying, character varying, numeric, integer, integer, integer, character varying, boolean, character varying, bigint, character varying); Type: PROCEDURE; Schema: public; Owner: postgres
--

CREATE PROCEDURE public.actualizar_propiedad(IN p_id_propiedad integer, IN p_direccion character varying, IN p_ciudad character varying, IN p_barrio character varying, IN p_tipo character varying, IN p_m2 numeric, IN p_habitaciones integer, IN p_banos integer, IN p_estrato integer, IN p_estado character varying, IN p_amoblada boolean, IN p_objetivo character varying, IN p_valor_estimado bigint, IN p_cliente_documento character varying)
    LANGUAGE plpgsql
    AS $$

BEGIN

    UPDATE propiedad

    SET direccion = p_direccion, ciudad = p_ciudad, barrio = p_barrio,

        tipo = p_tipo::public.tipo_propiedad_enum, m2 = p_m2, habitaciones = p_habitaciones,

        banos = p_banos, estrato = p_estrato, estado = p_estado::public.estado_propiedad_enum,

        amoblada = p_amoblada, objetivo = p_objetivo::public.objetivo_propiedad_enum,

        valor_estimado = p_valor_estimado, cliente_documento = p_cliente_documento

    WHERE id_propiedad = p_id_propiedad;

END;

$$;


ALTER PROCEDURE public.actualizar_propiedad(IN p_id_propiedad integer, IN p_direccion character varying, IN p_ciudad character varying, IN p_barrio character varying, IN p_tipo character varying, IN p_m2 numeric, IN p_habitaciones integer, IN p_banos integer, IN p_estrato integer, IN p_estado character varying, IN p_amoblada boolean, IN p_objetivo character varying, IN p_valor_estimado bigint, IN p_cliente_documento character varying) OWNER TO postgres;

--
-- Name: actualizar_proveedor(character varying, character varying, character varying, character varying, character varying, character varying, smallint); Type: PROCEDURE; Schema: public; Owner: postgres
--

CREATE PROCEDURE public.actualizar_proveedor(IN p_nit character varying, IN p_nombre character varying, IN p_categoria character varying, IN p_ciudad character varying, IN p_telefono character varying, IN p_email character varying, IN p_calificacion smallint)
    LANGUAGE plpgsql
    AS $$

BEGIN

    UPDATE proveedor

    SET nombre = p_nombre, categoria = p_categoria::public.categoria_proveedor_enum,

        ciudad = p_ciudad, telefono = p_telefono, email = p_email, calificacion = p_calificacion

    WHERE nit = p_nit;

END;

$$;


ALTER PROCEDURE public.actualizar_proveedor(IN p_nit character varying, IN p_nombre character varying, IN p_categoria character varying, IN p_ciudad character varying, IN p_telefono character varying, IN p_email character varying, IN p_calificacion smallint) OWNER TO postgres;

--
-- Name: actualizar_proyecto(character varying, integer, character varying, date, date, date, date, character varying, numeric, numeric, character varying, text); Type: PROCEDURE; Schema: public; Owner: postgres
--

CREATE PROCEDURE public.actualizar_proyecto(IN p_codigo character varying, IN p_id_propiedad integer, IN p_disenadora_documento character varying, IN p_fecha_solicitud date, IN p_fecha_visita date, IN p_fecha_inicio date, IN p_fecha_fin date, IN p_estado character varying, IN p_presupuesto numeric, IN p_costo_final numeric, IN p_prioridad character varying, IN p_observaciones text)
    LANGUAGE plpgsql
    AS $$

BEGIN

    UPDATE proyecto

    SET id_propiedad = p_id_propiedad, disenadora_documento = p_disenadora_documento,

        fecha_solicitud = p_fecha_solicitud, fecha_visita = p_fecha_visita,

        fecha_inicio = p_fecha_inicio, fecha_fin = p_fecha_fin,

        estado = p_estado::public.estado_proyecto_enum, presupuesto = p_presupuesto,

        costo_final = p_costo_final, prioridad = p_prioridad::public.prioridad_proyecto_enum,

        observaciones = p_observaciones

    WHERE codigo = p_codigo;

END;

$$;


ALTER PROCEDURE public.actualizar_proyecto(IN p_codigo character varying, IN p_id_propiedad integer, IN p_disenadora_documento character varying, IN p_fecha_solicitud date, IN p_fecha_visita date, IN p_fecha_inicio date, IN p_fecha_fin date, IN p_estado character varying, IN p_presupuesto numeric, IN p_costo_final numeric, IN p_prioridad character varying, IN p_observaciones text) OWNER TO postgres;

--
-- Name: actualizar_proyecto_servicio(integer, character varying, integer, numeric, date, character varying, character varying); Type: PROCEDURE; Schema: public; Owner: postgres
--

CREATE PROCEDURE public.actualizar_proyecto_servicio(IN p_id_proyecto_servicio integer, IN p_proyecto_codigo character varying, IN p_id_servicio integer, IN p_costo numeric, IN p_fecha_ejecucion date, IN p_estado character varying, IN p_fotografo_documento character varying)
    LANGUAGE plpgsql
    AS $$

BEGIN

    UPDATE proyecto_servicio

    SET proyecto_codigo = p_proyecto_codigo, id_servicio = p_id_servicio,

        costo = p_costo, fecha_ejecucion = p_fecha_ejecucion,

        estado = p_estado::public.estado_proyecto_servicio_enum, fotografo_documento = p_fotografo_documento

    WHERE id_proyecto_servicio = p_id_proyecto_servicio;

END;

$$;


ALTER PROCEDURE public.actualizar_proyecto_servicio(IN p_id_proyecto_servicio integer, IN p_proyecto_codigo character varying, IN p_id_servicio integer, IN p_costo numeric, IN p_fecha_ejecucion date, IN p_estado character varying, IN p_fotografo_documento character varying) OWNER TO postgres;

--
-- Name: actualizar_servicio(integer, character varying, character varying, numeric, integer); Type: PROCEDURE; Schema: public; Owner: postgres
--

CREATE PROCEDURE public.actualizar_servicio(IN p_id_servicio integer, IN p_nombre character varying, IN p_categoria character varying, IN p_precio_base numeric, IN p_duracion_estimada_dias integer)
    LANGUAGE plpgsql
    AS $$

BEGIN

    UPDATE servicio

    SET nombre = p_nombre, categoria = p_categoria::public.categoria_servicio_enum,

        precio_base = p_precio_base, duracion_estimada_dias = p_duracion_estimada_dias

    WHERE id_servicio = p_id_servicio;

END;

$$;


ALTER PROCEDURE public.actualizar_servicio(IN p_id_servicio integer, IN p_nombre character varying, IN p_categoria character varying, IN p_precio_base numeric, IN p_duracion_estimada_dias integer) OWNER TO postgres;

--
-- Name: contar_clientes(); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.contar_clientes() RETURNS integer
    LANGUAGE plpgsql
    AS $$

DECLARE 

    total_clientes integer;

BEGIN

    SELECT COUNT(documento) INTO total_clientes FROM cliente;

    RETURN total_clientes;

END;

$$;


ALTER FUNCTION public.contar_clientes() OWNER TO postgres;

--
-- Name: contar_propiedades(); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.contar_propiedades() RETURNS integer
    LANGUAGE plpgsql
    AS $$

DECLARE 

    total_propiedades integer;

BEGIN

    SELECT COUNT(id_propiedad) INTO total_propiedades FROM propiedad;

    RETURN total_propiedades;

END;

$$;


ALTER FUNCTION public.contar_propiedades() OWNER TO postgres;

--
-- Name: contar_proyectos_en_progreso(); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.contar_proyectos_en_progreso() RETURNS integer
    LANGUAGE plpgsql
    AS $$

DECLARE 

    total_proyectos integer;

BEGIN

    SELECT COUNT(codigo) INTO total_proyectos 

    FROM proyecto

    WHERE UPPER(estado::text) IN ('EN_PROCESO', 'EN_EJECUCION', 'EN_VISITA', 'PLANIFICACION', 'SOLICITADO');

    RETURN total_proyectos;

END;

$$;


ALTER FUNCTION public.contar_proyectos_en_progreso() OWNER TO postgres;

--
-- Name: eliminar_articulo(integer); Type: PROCEDURE; Schema: public; Owner: postgres
--

CREATE PROCEDURE public.eliminar_articulo(IN p_id_articulo integer)
    LANGUAGE plpgsql
    AS $$

BEGIN

    DELETE FROM articulo WHERE id_articulo = p_id_articulo;

END;

$$;


ALTER PROCEDURE public.eliminar_articulo(IN p_id_articulo integer) OWNER TO postgres;

--
-- Name: eliminar_cliente(character varying); Type: PROCEDURE; Schema: public; Owner: postgres
--

CREATE PROCEDURE public.eliminar_cliente(IN p_documento character varying)
    LANGUAGE plpgsql
    AS $$

BEGIN

    DELETE FROM cliente WHERE documento = p_documento;

END;

$$;


ALTER PROCEDURE public.eliminar_cliente(IN p_documento character varying) OWNER TO postgres;

--
-- Name: eliminar_disenadora(character varying); Type: PROCEDURE; Schema: public; Owner: postgres
--

CREATE PROCEDURE public.eliminar_disenadora(IN p_documento character varying)
    LANGUAGE plpgsql
    AS $$
BEGIN
    DELETE FROM public.disenadora WHERE documento = p_documento;
END;
$$;


ALTER PROCEDURE public.eliminar_disenadora(IN p_documento character varying) OWNER TO postgres;

--
-- Name: eliminar_fotografo(character varying); Type: PROCEDURE; Schema: public; Owner: postgres
--

CREATE PROCEDURE public.eliminar_fotografo(IN p_documento character varying)
    LANGUAGE plpgsql
    AS $$

BEGIN

    DELETE FROM fotografo WHERE documento = p_documento;

END;

$$;


ALTER PROCEDURE public.eliminar_fotografo(IN p_documento character varying) OWNER TO postgres;

--
-- Name: eliminar_pago(character varying); Type: PROCEDURE; Schema: public; Owner: postgres
--

CREATE PROCEDURE public.eliminar_pago(IN p_numero_factura character varying)
    LANGUAGE plpgsql
    AS $$

BEGIN

    DELETE FROM pago WHERE numero_factura = p_numero_factura;

END;

$$;


ALTER PROCEDURE public.eliminar_pago(IN p_numero_factura character varying) OWNER TO postgres;

--
-- Name: eliminar_propiedad(integer); Type: PROCEDURE; Schema: public; Owner: postgres
--

CREATE PROCEDURE public.eliminar_propiedad(IN p_id_propiedad integer)
    LANGUAGE plpgsql
    AS $$

BEGIN

    DELETE FROM propiedad WHERE id_propiedad = p_id_propiedad;

END;

$$;


ALTER PROCEDURE public.eliminar_propiedad(IN p_id_propiedad integer) OWNER TO postgres;

--
-- Name: eliminar_proveedor(character varying); Type: PROCEDURE; Schema: public; Owner: postgres
--

CREATE PROCEDURE public.eliminar_proveedor(IN p_nit character varying)
    LANGUAGE plpgsql
    AS $$

BEGIN

    DELETE FROM proveedor WHERE nit = p_nit;

END;

$$;


ALTER PROCEDURE public.eliminar_proveedor(IN p_nit character varying) OWNER TO postgres;

--
-- Name: eliminar_proyecto(character varying); Type: PROCEDURE; Schema: public; Owner: postgres
--

CREATE PROCEDURE public.eliminar_proyecto(IN p_codigo character varying)
    LANGUAGE plpgsql
    AS $$

BEGIN

    DELETE FROM proyecto WHERE codigo = p_codigo;

END;

$$;


ALTER PROCEDURE public.eliminar_proyecto(IN p_codigo character varying) OWNER TO postgres;

--
-- Name: eliminar_proyecto_servicio(integer); Type: PROCEDURE; Schema: public; Owner: postgres
--

CREATE PROCEDURE public.eliminar_proyecto_servicio(IN p_id_proyecto_servicio integer)
    LANGUAGE plpgsql
    AS $$

BEGIN

    DELETE FROM proyecto_servicio WHERE id_proyecto_servicio = p_id_proyecto_servicio;

END;

$$;


ALTER PROCEDURE public.eliminar_proyecto_servicio(IN p_id_proyecto_servicio integer) OWNER TO postgres;

--
-- Name: eliminar_servicio(integer); Type: PROCEDURE; Schema: public; Owner: postgres
--

CREATE PROCEDURE public.eliminar_servicio(IN p_id_servicio integer)
    LANGUAGE plpgsql
    AS $$

BEGIN

    DELETE FROM servicio WHERE id_servicio = p_id_servicio;

END;

$$;


ALTER PROCEDURE public.eliminar_servicio(IN p_id_servicio integer) OWNER TO postgres;

--
-- Name: eliminardisenadora(character varying); Type: PROCEDURE; Schema: public; Owner: postgres
--

CREATE PROCEDURE public.eliminardisenadora(IN p_documento character varying)
    LANGUAGE plpgsql
    AS $$

BEGIN

    DELETE FROM disenadora WHERE documento = p_documento;

END;

$$;


ALTER PROCEDURE public.eliminardisenadora(IN p_documento character varying) OWNER TO postgres;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: articulo; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.articulo (
    id_articulo integer NOT NULL,
    nombre character varying(100) NOT NULL,
    categoria public.categoria_articulo_enum,
    ambiente public.ambiente_articulo_enum,
    cantidad integer DEFAULT 1 NOT NULL,
    precio_unitario numeric(12,0),
    estado_compra public.estado_compra_articulo_enum,
    id_proyecto_servicio integer NOT NULL,
    proveedor_nit character varying(20)
);


ALTER TABLE public.articulo OWNER TO postgres;

--
-- Name: fn_buscar_articulos(text); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.fn_buscar_articulos(p_termino text) RETURNS SETOF public.articulo
    LANGUAGE plpgsql
    AS $$
DECLARE
    v text := '%' || COALESCE(TRIM(p_termino), '') || '%';
BEGIN
    RETURN QUERY
    SELECT a.* FROM public.articulo a
     WHERE COALESCE(TRIM(p_termino), '') = ''
        OR a.id_articulo::text                ILIKE v
        OR a.nombre                           ILIKE v
        OR COALESCE(a.categoria::text, '')    ILIKE v
        OR COALESCE(a.ambiente::text, '')     ILIKE v
        OR COALESCE(a.estado_compra::text,'') ILIKE v
        OR COALESCE(a.proveedor_nit, '')      ILIKE v
     ORDER BY a.id_articulo;
END;
$$;


ALTER FUNCTION public.fn_buscar_articulos(p_termino text) OWNER TO postgres;

--
-- Name: cliente; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.cliente (
    documento character varying(20) NOT NULL,
    tipo_documento public.tipo_documento_enum NOT NULL,
    nombre character varying(50) NOT NULL,
    apellido character varying(50) NOT NULL,
    tipo_cliente public.tipo_cliente_enum NOT NULL,
    telefono character varying(15),
    email character varying(100),
    ciudad character varying(50),
    direccion character varying(100),
    fecha_registro date
);


ALTER TABLE public.cliente OWNER TO postgres;

--
-- Name: fn_buscar_clientes(text); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.fn_buscar_clientes(p_termino text) RETURNS SETOF public.cliente
    LANGUAGE plpgsql
    AS $$
DECLARE
    v text := '%' || COALESCE(TRIM(p_termino), '') || '%';
BEGIN
    RETURN QUERY
    SELECT c.* FROM public.cliente c
     WHERE COALESCE(TRIM(p_termino), '') = ''
        OR c.documento             ILIKE v
        OR c.nombre                ILIKE v
        OR c.apellido              ILIKE v
        OR (c.nombre || ' ' || c.apellido) ILIKE v
        OR COALESCE(c.email, '')   ILIKE v
        OR COALESCE(c.telefono,'') ILIKE v
        OR COALESCE(c.ciudad, '')  ILIKE v
        OR COALESCE(c.direccion,'') ILIKE v
        OR c.tipo_documento::text  ILIKE v
        OR c.tipo_cliente::text    ILIKE v
     ORDER BY c.apellido, c.nombre;
END;
$$;


ALTER FUNCTION public.fn_buscar_clientes(p_termino text) OWNER TO postgres;

--
-- Name: disenadora; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.disenadora (
    documento character varying(20) NOT NULL,
    nombre character varying(50) NOT NULL,
    apellido character varying(50) NOT NULL,
    especialidad public.especialidad_disenadora_enum,
    telefono character varying(15),
    email character varying(100),
    fecha_ingreso date,
    tarifa_hora numeric(10,0)
);


ALTER TABLE public.disenadora OWNER TO postgres;

--
-- Name: fn_buscar_disenadoras(text); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.fn_buscar_disenadoras(p_termino text) RETURNS SETOF public.disenadora
    LANGUAGE plpgsql
    AS $$
DECLARE
    v text := '%' || COALESCE(TRIM(p_termino), '') || '%';
BEGIN
    RETURN QUERY
    SELECT d.* FROM public.disenadora d
     WHERE COALESCE(TRIM(p_termino), '') = ''
        OR d.documento              ILIKE v
        OR d.nombre                 ILIKE v
        OR d.apellido               ILIKE v
        OR (d.nombre || ' ' || d.apellido) ILIKE v
        OR COALESCE(d.especialidad::text, '') ILIKE v
        OR COALESCE(d.telefono, '') ILIKE v
        OR COALESCE(d.email, '')    ILIKE v
     ORDER BY d.apellido, d.nombre;
END;
$$;


ALTER FUNCTION public.fn_buscar_disenadoras(p_termino text) OWNER TO postgres;

--
-- Name: fotografo; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.fotografo (
    documento character varying(20) NOT NULL,
    nombre character varying(100) NOT NULL,
    telefono character varying(15),
    email character varying(100),
    tarifa_sesion numeric(12,0),
    portafolio_url character varying(100)
);


ALTER TABLE public.fotografo OWNER TO postgres;

--
-- Name: fn_buscar_fotografos(text); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.fn_buscar_fotografos(p_termino text) RETURNS SETOF public.fotografo
    LANGUAGE plpgsql
    AS $$
DECLARE
    v text := '%' || COALESCE(TRIM(p_termino), '') || '%';
BEGIN
    RETURN QUERY
    SELECT f.* FROM public.fotografo f
     WHERE COALESCE(TRIM(p_termino), '') = ''
        OR f.documento                   ILIKE v
        OR f.nombre                      ILIKE v
        OR COALESCE(f.telefono, '')      ILIKE v
        OR COALESCE(f.email, '')         ILIKE v
        OR COALESCE(f.portafolio_url,'') ILIKE v
     ORDER BY f.nombre;
END;
$$;


ALTER FUNCTION public.fn_buscar_fotografos(p_termino text) OWNER TO postgres;

--
-- Name: pago; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.pago (
    numero_factura character varying(20) NOT NULL,
    proyecto_codigo character varying(20) NOT NULL,
    monto numeric(15,0) NOT NULL,
    metodo public.metodo_pago_enum,
    fecha date,
    tipo public.tipo_pago_enum,
    estado public.estado_pago_enum
);


ALTER TABLE public.pago OWNER TO postgres;

--
-- Name: fn_buscar_pagos(text); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.fn_buscar_pagos(p_termino text) RETURNS SETOF public.pago
    LANGUAGE plpgsql
    AS $$
DECLARE
    v text := '%' || COALESCE(TRIM(p_termino), '') || '%';
BEGIN
    RETURN QUERY
    SELECT pg.* FROM public.pago pg
     WHERE COALESCE(TRIM(p_termino), '') = ''
        OR pg.numero_factura            ILIKE v
        OR pg.proyecto_codigo           ILIKE v
        OR pg.monto::text               ILIKE v
        OR COALESCE(pg.metodo::text,'') ILIKE v
        OR COALESCE(pg.tipo::text, '')  ILIKE v
        OR COALESCE(pg.estado::text,'') ILIKE v
     ORDER BY pg.fecha DESC NULLS LAST, pg.numero_factura;
END;
$$;


ALTER FUNCTION public.fn_buscar_pagos(p_termino text) OWNER TO postgres;

--
-- Name: propiedad; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.propiedad (
    id_propiedad integer NOT NULL,
    direccion character varying(100) NOT NULL,
    ciudad character varying(50) NOT NULL,
    barrio character varying(50),
    tipo public.tipo_propiedad_enum NOT NULL,
    m2 numeric(8,2),
    habitaciones smallint,
    banos smallint,
    estrato smallint,
    estado public.estado_propiedad_enum,
    amoblada boolean,
    objetivo public.objetivo_propiedad_enum,
    valor_estimado numeric(15,0),
    cliente_documento character varying(20) NOT NULL
);


ALTER TABLE public.propiedad OWNER TO postgres;

--
-- Name: fn_buscar_propiedades(text); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.fn_buscar_propiedades(p_termino text) RETURNS SETOF public.propiedad
    LANGUAGE plpgsql
    AS $$
DECLARE
    v text := '%' || COALESCE(TRIM(p_termino), '') || '%';
BEGIN
    RETURN QUERY
    SELECT p.* FROM public.propiedad p
     WHERE COALESCE(TRIM(p_termino), '') = ''
        OR p.id_propiedad::text     ILIKE v
        OR p.direccion              ILIKE v
        OR p.ciudad                 ILIKE v
        OR COALESCE(p.barrio, '')   ILIKE v
        OR p.tipo::text             ILIKE v
        OR COALESCE(p.estado::text, '')    ILIKE v
        OR COALESCE(p.objetivo::text, '')  ILIKE v
        OR p.cliente_documento      ILIKE v
     ORDER BY p.id_propiedad;
END;
$$;


ALTER FUNCTION public.fn_buscar_propiedades(p_termino text) OWNER TO postgres;

--
-- Name: proveedor; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.proveedor (
    nit character varying(20) NOT NULL,
    nombre character varying(100) NOT NULL,
    categoria public.categoria_proveedor_enum,
    ciudad character varying(50),
    telefono character varying(15),
    email character varying(100),
    calificacion smallint,
    CONSTRAINT proveedor_calificacion_check CHECK (((calificacion >= 1) AND (calificacion <= 5)))
);


ALTER TABLE public.proveedor OWNER TO postgres;

--
-- Name: fn_buscar_proveedores(text); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.fn_buscar_proveedores(p_termino text) RETURNS SETOF public.proveedor
    LANGUAGE plpgsql
    AS $$
DECLARE
    v text := '%' || COALESCE(TRIM(p_termino), '') || '%';
BEGIN
    RETURN QUERY
    SELECT pv.* FROM public.proveedor pv
     WHERE COALESCE(TRIM(p_termino), '') = ''
        OR pv.nit                        ILIKE v
        OR pv.nombre                     ILIKE v
        OR COALESCE(pv.categoria::text,'') ILIKE v
        OR COALESCE(pv.ciudad, '')       ILIKE v
        OR COALESCE(pv.telefono, '')     ILIKE v
        OR COALESCE(pv.email, '')        ILIKE v
     ORDER BY pv.nombre;
END;
$$;


ALTER FUNCTION public.fn_buscar_proveedores(p_termino text) OWNER TO postgres;

--
-- Name: proyecto_servicio; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.proyecto_servicio (
    id_proyecto_servicio integer NOT NULL,
    proyecto_codigo character varying(20) NOT NULL,
    id_servicio integer NOT NULL,
    costo numeric(12,0),
    fecha_ejecucion date,
    estado public.estado_proyecto_servicio_enum,
    fotografo_documento character varying(20)
);


ALTER TABLE public.proyecto_servicio OWNER TO postgres;

--
-- Name: fn_buscar_proyecto_servicios(text); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.fn_buscar_proyecto_servicios(p_termino text) RETURNS SETOF public.proyecto_servicio
    LANGUAGE plpgsql
    AS $$
DECLARE
    v text := '%' || COALESCE(TRIM(p_termino), '') || '%';
BEGIN
    RETURN QUERY
    SELECT ps.* FROM public.proyecto_servicio ps
      LEFT JOIN public.servicio s ON s.id_servicio = ps.id_servicio
     WHERE COALESCE(TRIM(p_termino), '') = ''
        OR ps.id_proyecto_servicio::text        ILIKE v
        OR ps.proyecto_codigo                   ILIKE v
        OR COALESCE(s.nombre, '')               ILIKE v
        OR COALESCE(ps.estado::text, '')        ILIKE v
        OR COALESCE(ps.fotografo_documento, '') ILIKE v
     ORDER BY ps.id_proyecto_servicio;
END;
$$;


ALTER FUNCTION public.fn_buscar_proyecto_servicios(p_termino text) OWNER TO postgres;

--
-- Name: proyecto; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.proyecto (
    codigo character varying(20) NOT NULL,
    id_propiedad integer NOT NULL,
    disenadora_documento character varying(20) NOT NULL,
    fecha_solicitud date,
    fecha_visita date,
    fecha_inicio date,
    fecha_fin date,
    estado public.estado_proyecto_enum NOT NULL,
    presupuesto numeric(15,0),
    costo_final numeric(15,0),
    prioridad public.prioridad_proyecto_enum,
    observaciones text
);


ALTER TABLE public.proyecto OWNER TO postgres;

--
-- Name: fn_buscar_proyectos(text); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.fn_buscar_proyectos(p_termino text) RETURNS SETOF public.proyecto
    LANGUAGE plpgsql
    AS $$
DECLARE
    v text := '%' || COALESCE(TRIM(p_termino), '') || '%';
BEGIN
    RETURN QUERY
    SELECT p.* FROM public.proyecto p
     WHERE COALESCE(TRIM(p_termino), '') = ''
        OR p.codigo                        ILIKE v
        OR p.id_propiedad::text            ILIKE v
        OR p.disenadora_documento          ILIKE v
        OR p.estado::text                  ILIKE v
        OR COALESCE(p.prioridad::text, '') ILIKE v
        OR COALESCE(p.observaciones, '')   ILIKE v
     ORDER BY p.codigo;
END;
$$;


ALTER FUNCTION public.fn_buscar_proyectos(p_termino text) OWNER TO postgres;

--
-- Name: servicio; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.servicio (
    id_servicio integer NOT NULL,
    nombre character varying(50) NOT NULL,
    categoria public.categoria_servicio_enum,
    precio_base numeric(12,0) NOT NULL,
    duracion_estimada_dias smallint
);


ALTER TABLE public.servicio OWNER TO postgres;

--
-- Name: fn_buscar_servicios(text); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.fn_buscar_servicios(p_termino text) RETURNS SETOF public.servicio
    LANGUAGE plpgsql
    AS $$
DECLARE
    v text := '%' || COALESCE(TRIM(p_termino), '') || '%';
BEGIN
    RETURN QUERY
    SELECT s.* FROM public.servicio s
     WHERE COALESCE(TRIM(p_termino), '') = ''
        OR s.id_servicio::text            ILIKE v
        OR s.nombre                       ILIKE v
        OR COALESCE(s.categoria::text,'') ILIKE v
     ORDER BY s.nombre;
END;
$$;


ALTER FUNCTION public.fn_buscar_servicios(p_termino text) OWNER TO postgres;

--
-- Name: fn_clasificar_cartera_cliente(character varying); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.fn_clasificar_cartera_cliente(p_documento character varying) RETURNS TABLE(clasificacion character varying, cantidad integer, monto numeric)
    LANGUAGE plpgsql
    AS $$

DECLARE

    v_proyecto    RECORD;

    v_al_dia      INTEGER := 0;   v_monto_al_dia   NUMERIC := 0;

    v_parcial     INTEGER := 0;   v_monto_parcial  NUMERIC := 0;

    v_sin_pagos   INTEGER := 0;   v_monto_sin      NUMERIC := 0;

    v_vencido     INTEGER := 0;   v_monto_vencido  NUMERIC := 0;

    v_valor       NUMERIC;

    v_pagado      NUMERIC;

BEGIN

    FOR v_proyecto IN

        SELECT p.codigo,

               p.fecha_fin,

               p.estado,

               COALESCE(NULLIF(p.costo_final, 0), p.presupuesto, 0) AS valor,

               COALESCE((SELECT SUM(pg.monto)

                           FROM public.pago pg

                          WHERE pg.proyecto_codigo = p.codigo

                            AND pg.estado = 'PAGADO'), 0)            AS pagado

          FROM public.proyecto p

          JOIN public.propiedad pr ON pr.id_propiedad = p.id_propiedad

         WHERE pr.cliente_documento = p_documento

           AND p.estado <> 'CANCELADO'

    LOOP

        v_valor  := COALESCE(v_proyecto.valor, 0);

        v_pagado := COALESCE(v_proyecto.pagado, 0);



        IF v_pagado >= v_valor AND v_valor > 0 THEN

            v_al_dia       := v_al_dia + 1;

            v_monto_al_dia := v_monto_al_dia + v_pagado;



        ELSIF v_proyecto.fecha_fin IS NOT NULL

              AND v_proyecto.fecha_fin < CURRENT_DATE THEN

            -- El plazo ya venció y el proyecto sigue sin saldarse

            v_vencido       := v_vencido + 1;

            v_monto_vencido := v_monto_vencido + (v_valor - v_pagado);



        ELSIF v_pagado = 0 THEN

            v_sin_pagos := v_sin_pagos + 1;

            v_monto_sin := v_monto_sin + v_valor;



        ELSE

            v_parcial       := v_parcial + 1;

            v_monto_parcial := v_monto_parcial + (v_valor - v_pagado);

        END IF;

    END LOOP;



    clasificacion := 'Al día';           cantidad := v_al_dia;     monto := v_monto_al_dia;   RETURN NEXT;

    clasificacion := 'Pago parcial';     cantidad := v_parcial;    monto := v_monto_parcial;  RETURN NEXT;

    clasificacion := 'Sin pagos';        cantidad := v_sin_pagos;  monto := v_monto_sin;      RETURN NEXT;

    clasificacion := 'Vencido';          cantidad := v_vencido;    monto := v_monto_vencido;  RETURN NEXT;



    RETURN;

END;

$$;


ALTER FUNCTION public.fn_clasificar_cartera_cliente(p_documento character varying) OWNER TO postgres;

--
-- Name: fn_dashboard_actividad_proyectos(text); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.fn_dashboard_actividad_proyectos(p_vista text DEFAULT 'SEMANAL'::text) RETURNS TABLE(etiqueta text, orden integer, cantidad bigint)
    LANGUAGE plpgsql STABLE
    AS $$

BEGIN

    IF UPPER(TRIM(p_vista)) = 'SEMANAL' THEN

        RETURN QUERY

        WITH dias AS (

            SELECT fecha::date, EXTRACT(ISODOW FROM fecha)::integer AS numero_dia

            FROM generate_series(date_trunc('week', CURRENT_DATE)::date,

                                 date_trunc('week', CURRENT_DATE)::date + 6,

                                 interval '1 day') AS fecha

        )

        SELECT CASE d.numero_dia

                   WHEN 1 THEN 'Lun' WHEN 2 THEN 'Mar' WHEN 3 THEN 'Mié'

                   WHEN 4 THEN 'Jue' WHEN 5 THEN 'Vie' WHEN 6 THEN 'Sáb'

                   ELSE 'Dom'

               END,

               d.numero_dia,

               COUNT(p.codigo)::bigint

        FROM dias d

        LEFT JOIN public.proyecto p ON p.fecha_solicitud = d.fecha

        GROUP BY d.fecha, d.numero_dia

        ORDER BY d.fecha;

    ELSIF UPPER(TRIM(p_vista)) = 'MENSUAL' THEN

        RETURN QUERY

        WITH meses AS (

            SELECT fecha::date, ROW_NUMBER() OVER (ORDER BY fecha)::integer AS numero_mes

            FROM generate_series(date_trunc('month', CURRENT_DATE)::date - interval '5 months',

                                 date_trunc('month', CURRENT_DATE)::date,

                                 interval '1 month') AS fecha

        )

        SELECT to_char(m.fecha, 'TMMon'), m.numero_mes, COUNT(p.codigo)::bigint

        FROM meses m

        LEFT JOIN public.proyecto p ON date_trunc('month', p.fecha_solicitud) = m.fecha

        GROUP BY m.fecha, m.numero_mes

        ORDER BY m.fecha;

    ELSE

        RAISE EXCEPTION 'Vista no válida: %. Use SEMANAL o MENSUAL.', p_vista

            USING ERRCODE = '22023';

    END IF;

END;

$$;


ALTER FUNCTION public.fn_dashboard_actividad_proyectos(p_vista text) OWNER TO postgres;

--
-- Name: FUNCTION fn_dashboard_actividad_proyectos(p_vista text); Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON FUNCTION public.fn_dashboard_actividad_proyectos(p_vista text) IS 'Solicitudes de proyectos de la semana actual o de los últimos seis meses.';


--
-- Name: fn_dashboard_distribucion_clientes(); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.fn_dashboard_distribucion_clientes() RETURNS TABLE(tipo_cliente text, cantidad bigint)
    LANGUAGE sql STABLE
    AS $$

    SELECT c.tipo_cliente::text, COUNT(*)::bigint

    FROM public.cliente c

    GROUP BY c.tipo_cliente

    ORDER BY COUNT(*) DESC, c.tipo_cliente::text;

$$;


ALTER FUNCTION public.fn_dashboard_distribucion_clientes() OWNER TO postgres;

--
-- Name: FUNCTION fn_dashboard_distribucion_clientes(); Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON FUNCTION public.fn_dashboard_distribucion_clientes() IS 'Cantidad real de clientes agrupada por tipo para el gráfico circular.';


--
-- Name: fn_kpi_cartera_por_cobrar(); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.fn_kpi_cartera_por_cobrar() RETURNS numeric
    LANGUAGE plpgsql
    AS $$

DECLARE

    v_saldo NUMERIC := 0;

BEGIN

    SELECT COALESCE(SUM(sub.saldo), 0)

      INTO v_saldo

      FROM (

            SELECT COALESCE(NULLIF(p.costo_final, 0), p.presupuesto, 0)

                   - COALESCE(SUM(pg.monto) FILTER (WHERE pg.estado = 'PAGADO'), 0) AS saldo

              FROM public.proyecto p

              LEFT JOIN public.pago pg ON pg.proyecto_codigo = p.codigo

             WHERE p.estado <> 'CANCELADO'

             GROUP BY p.codigo, p.costo_final, p.presupuesto

           ) sub

     WHERE sub.saldo > 0;



    RETURN v_saldo;

END;

$$;


ALTER FUNCTION public.fn_kpi_cartera_por_cobrar() OWNER TO postgres;

--
-- Name: fn_kpi_dias_promedio_ejecucion(); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.fn_kpi_dias_promedio_ejecucion() RETURNS numeric
    LANGUAGE plpgsql
    AS $$

DECLARE

    v_promedio NUMERIC := 0;

BEGIN

    SELECT COALESCE(ROUND(AVG(p.fecha_fin - p.fecha_inicio), 1), 0)

      INTO v_promedio

      FROM public.proyecto p

     WHERE p.estado = 'FINALIZADO'

       AND p.fecha_inicio IS NOT NULL

       AND p.fecha_fin IS NOT NULL;



    RETURN v_promedio;

END;

$$;


ALTER FUNCTION public.fn_kpi_dias_promedio_ejecucion() OWNER TO postgres;

--
-- Name: fn_kpi_ingresos_periodo(date, date); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.fn_kpi_ingresos_periodo(p_fecha_inicio date DEFAULT (date_trunc('month'::text, (CURRENT_DATE)::timestamp with time zone))::date, p_fecha_fin date DEFAULT CURRENT_DATE) RETURNS numeric
    LANGUAGE plpgsql
    AS $$

DECLARE

    v_total NUMERIC := 0;

BEGIN

    SELECT COALESCE(SUM(pg.monto), 0)

      INTO v_total

      FROM public.pago pg

     WHERE pg.estado = 'PAGADO'

       AND pg.fecha BETWEEN p_fecha_inicio AND p_fecha_fin;



    RETURN v_total;

END;

$$;


ALTER FUNCTION public.fn_kpi_ingresos_periodo(p_fecha_inicio date, p_fecha_fin date) OWNER TO postgres;

--
-- Name: fn_kpi_proyectos_atrasados(); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.fn_kpi_proyectos_atrasados() RETURNS integer
    LANGUAGE plpgsql
    AS $$

DECLARE

    v_total INTEGER := 0;

BEGIN

    SELECT COUNT(*)

      INTO v_total

      FROM public.proyecto p

     WHERE p.estado IN ('SOLICITADO', 'EN_VISITA', 'EN_EJECUCION')

       AND p.fecha_fin IS NOT NULL

       AND p.fecha_fin < CURRENT_DATE;



    RETURN v_total;

END;

$$;


ALTER FUNCTION public.fn_kpi_proyectos_atrasados() OWNER TO postgres;

--
-- Name: fn_kpi_ticket_promedio(); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.fn_kpi_ticket_promedio() RETURNS numeric
    LANGUAGE plpgsql
    AS $$

DECLARE

    v_promedio NUMERIC := 0;

BEGIN

    SELECT COALESCE(ROUND(AVG(NULLIF(p.costo_final, 0)), 2), 0)

      INTO v_promedio

      FROM public.proyecto p

     WHERE p.estado = 'FINALIZADO';



    RETURN v_promedio;

END;

$$;


ALTER FUNCTION public.fn_kpi_ticket_promedio() OWNER TO postgres;

--
-- Name: fn_recalcular_costo_proyecto(); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.fn_recalcular_costo_proyecto() RETURNS trigger
    LANGUAGE plpgsql
    AS $$

DECLARE v_codigo_nuevo text; v_codigo_anterior text;

BEGIN

    IF TG_OP <> 'DELETE' THEN v_codigo_nuevo := NEW.proyecto_codigo; END IF;

    IF TG_OP <> 'INSERT' THEN v_codigo_anterior := OLD.proyecto_codigo; END IF;



    IF v_codigo_nuevo IS NOT NULL THEN

        UPDATE public.proyecto p

           SET costo_final = GREATEST(COALESCE(p.costo_final, 0),

                                      COALESCE((SELECT SUM(ps.costo) FROM public.proyecto_servicio ps

                                                WHERE ps.proyecto_codigo = v_codigo_nuevo), 0))

         WHERE p.codigo = v_codigo_nuevo;

    END IF;

    IF v_codigo_anterior IS NOT NULL AND v_codigo_anterior IS DISTINCT FROM v_codigo_nuevo THEN

        UPDATE public.proyecto p

           SET costo_final = GREATEST(COALESCE(p.costo_final, 0),

                                      COALESCE((SELECT SUM(ps.costo) FROM public.proyecto_servicio ps

                                                WHERE ps.proyecto_codigo = v_codigo_anterior), 0))

         WHERE p.codigo = v_codigo_anterior;

    END IF;

    IF TG_OP = 'DELETE' THEN RETURN OLD; END IF;

    RETURN NEW;

END;

$$;


ALTER FUNCTION public.fn_recalcular_costo_proyecto() OWNER TO postgres;

--
-- Name: fn_reporte_balance_proyectos(); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.fn_reporte_balance_proyectos() RETURNS TABLE(codigo_proyecto character varying, nombre_cliente text, presupuesto numeric, costo_final numeric, total_recaudado numeric, saldo_pendiente numeric, estado_proyecto character varying, porcentaje_desviacion numeric)
    LANGUAGE plpgsql
    AS $$

BEGIN

    RETURN QUERY

    SELECT 

        p.codigo AS codigo_proyecto,

        (c.nombre || ' ' || c.apellido)::TEXT AS nombre_cliente,

        p.presupuesto::numeric,

        p.costo_final::numeric,

        COALESCE(SUM(pg.monto), 0)::numeric AS total_recaudado,

        (p.costo_final - COALESCE(SUM(pg.monto), 0))::numeric AS saldo_pendiente,

        p.estado::character varying AS estado_proyecto,

        ROUND(((p.costo_final - p.presupuesto) / NULLIF(p.presupuesto, 0)) * 100, 2)::numeric AS porcentaje_desviacion

    FROM proyecto p

    JOIN propiedad pr ON p.id_propiedad = pr.id_propiedad

    JOIN cliente c ON pr.cliente_documento = c.documento

    LEFT JOIN pago pg ON pg.proyecto_codigo = p.codigo

    GROUP BY p.codigo, c.nombre, c.apellido, p.presupuesto, p.costo_final, p.estado;

END;

$$;


ALTER FUNCTION public.fn_reporte_balance_proyectos() OWNER TO postgres;

--
-- Name: fn_reporte_carga_disenadoras(); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.fn_reporte_carga_disenadoras() RETURNS TABLE(documento character varying, disenadora text, especialidad character varying, proyectos_activos bigint, proyectos_totales bigint, valor_en_curso numeric, proximo_cierre date)
    LANGUAGE plpgsql
    AS $$

BEGIN

    RETURN QUERY

    SELECT d.documento::CHARACTER VARYING,

           (d.nombre || ' ' || d.apellido)::TEXT,

           d.especialidad::CHARACTER VARYING,

           COUNT(*) FILTER (WHERE p.estado IN ('SOLICITADO','EN_VISITA','EN_EJECUCION')) AS proyectos_activos,

           COUNT(p.codigo)                                              AS proyectos_totales,

           COALESCE(SUM(COALESCE(NULLIF(p.costo_final,0), p.presupuesto, 0))

                    FILTER (WHERE p.estado IN ('SOLICITADO','EN_VISITA','EN_EJECUCION')), 0)::NUMERIC,

           MIN(p.fecha_fin) FILTER (WHERE p.estado = 'EN_EJECUCION')     AS proximo_cierre

      FROM public.disenadora d

      LEFT JOIN public.proyecto p ON p.disenadora_documento = d.documento

     GROUP BY d.documento, d.nombre, d.apellido, d.especialidad

     ORDER BY 4 DESC, 5 DESC;

END;

$$;


ALTER FUNCTION public.fn_reporte_carga_disenadoras() OWNER TO postgres;

--
-- Name: fn_reporte_cartera_clientes(); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.fn_reporte_cartera_clientes() RETURNS TABLE(documento character varying, cliente text, tipo_cliente character varying, proyectos_activos bigint, total_contratado numeric, total_pagado numeric, saldo_pendiente numeric, pct_cobrado numeric)
    LANGUAGE plpgsql
    AS $$

BEGIN

    RETURN QUERY

    -- Primero se resuelve el valor y lo pagado de CADA proyecto (una fila por proyecto),

    -- y recién después se agrupa por cliente. Así se evita el doble conteo que produciría

    -- unir cliente, propiedad, proyecto y pago en una sola consulta plana.

    WITH proyecto_saldo AS (

        SELECT pr.cliente_documento,

               p.codigo,

               COALESCE(NULLIF(p.costo_final, 0), p.presupuesto, 0)      AS valor,

               COALESCE((SELECT SUM(pg.monto)

                           FROM public.pago pg

                          WHERE pg.proyecto_codigo = p.codigo

                            AND pg.estado = 'PAGADO'), 0)                AS pagado

          FROM public.proyecto  p

          JOIN public.propiedad pr ON pr.id_propiedad = p.id_propiedad

         WHERE p.estado <> 'CANCELADO'

    )

    SELECT c.documento::CHARACTER VARYING,

           (c.nombre || ' ' || c.apellido)::TEXT,

           c.tipo_cliente::CHARACTER VARYING,

           COUNT(psa.codigo)                                             AS proyectos_activos,

           COALESCE(SUM(psa.valor), 0)::NUMERIC                          AS total_contratado,

           COALESCE(SUM(psa.pagado), 0)::NUMERIC                         AS total_pagado,

           COALESCE(SUM(psa.valor - psa.pagado), 0)::NUMERIC             AS saldo_pendiente,

           COALESCE(ROUND(

               (SUM(psa.pagado) / NULLIF(SUM(psa.valor), 0)) * 100, 2

           ), 0)::NUMERIC                                                AS pct_cobrado

      FROM public.cliente c

      JOIN proyecto_saldo psa ON psa.cliente_documento = c.documento

     GROUP BY c.documento, c.nombre, c.apellido, c.tipo_cliente

     ORDER BY 7 DESC;

END;

$$;


ALTER FUNCTION public.fn_reporte_cartera_clientes() OWNER TO postgres;

--
-- Name: fn_reporte_clientes_propiedades(); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.fn_reporte_clientes_propiedades() RETURNS TABLE(documento_cliente character varying, nombre_completo text, tipo_cliente character varying, cantidad_propiedades bigint, valor_total_inmuebles numeric, total_proyectos bigint)
    LANGUAGE plpgsql
    AS $$

BEGIN

    RETURN QUERY

    SELECT 

        c.documento AS documento_cliente,

        (c.nombre || ' ' || c.apellido)::TEXT AS nombre_completo,

        c.tipo_cliente::character varying AS tipo_cliente,

        COUNT(DISTINCT pr.id_propiedad)::bigint AS cantidad_propiedades,

        COALESCE(SUM(DISTINCT pr.valor_estimado), 0)::numeric AS valor_total_inmuebles,

        COUNT(DISTINCT p.codigo)::bigint AS total_proyectos

    FROM cliente c

    LEFT JOIN propiedad pr ON c.documento = pr.cliente_documento

    LEFT JOIN proyecto p ON pr.id_propiedad = p.id_propiedad

    GROUP BY c.documento, c.nombre, c.apellido, c.tipo_cliente;

END;

$$;


ALTER FUNCTION public.fn_reporte_clientes_propiedades() OWNER TO postgres;

--
-- Name: fn_reporte_compras_proveedor(); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.fn_reporte_compras_proveedor() RETURNS TABLE(nit character varying, proveedor character varying, categoria character varying, calificacion smallint, articulos_distintos bigint, unidades_compradas bigint, monto_total numeric, proyectos_atendidos bigint)
    LANGUAGE plpgsql
    AS $$

BEGIN

    RETURN QUERY

    SELECT pv.nit::CHARACTER VARYING,

           pv.nombre::CHARACTER VARYING,

           pv.categoria::CHARACTER VARYING,

           pv.calificacion,

           COUNT(a.id_articulo)                                          AS articulos_distintos,

           COALESCE(SUM(a.cantidad), 0)::BIGINT                          AS unidades_compradas,

           COALESCE(SUM(a.cantidad * a.precio_unitario), 0)::NUMERIC     AS monto_total,

           COUNT(DISTINCT ps.proyecto_codigo)                            AS proyectos_atendidos

      FROM public.proveedor pv

      LEFT JOIN public.articulo a

             ON a.proveedor_nit = pv.nit

            AND a.estado_compra IN ('COMPRADO', 'ALQUILADO')

      LEFT JOIN public.proyecto_servicio ps

             ON ps.id_proyecto_servicio = a.id_proyecto_servicio

     GROUP BY pv.nit, pv.nombre, pv.categoria, pv.calificacion

     ORDER BY COALESCE(SUM(a.cantidad * a.precio_unitario), 0) DESC;

END;

$$;


ALTER FUNCTION public.fn_reporte_compras_proveedor() OWNER TO postgres;

--
-- Name: fn_reporte_control_cambios(integer); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.fn_reporte_control_cambios(p_limite integer DEFAULT 50) RETURNS TABLE(id_cambio integer, usuario character varying, fecha_hora timestamp without time zone, accion character varying, objeto character varying)
    LANGUAGE plpgsql
    AS $$

BEGIN

    RETURN QUERY

    SELECT 

        cc.id_cambio,

        cc.usuario,

        cc.fecha AS fecha_hora,

        cc.accion,

        cc.objeto

    FROM control_cambio cc

    ORDER BY cc.fecha DESC

    LIMIT p_limite;

END;

$$;


ALTER FUNCTION public.fn_reporte_control_cambios(p_limite integer) OWNER TO postgres;

--
-- Name: fn_reporte_ingresos_mensuales(integer); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.fn_reporte_ingresos_mensuales(p_anio integer DEFAULT (EXTRACT(year FROM CURRENT_DATE))::integer) RETURNS TABLE(mes_numero integer, mes_nombre text, total_pagos bigint, monto_recaudado numeric, proyectos_cerrados bigint)
    LANGUAGE plpgsql
    AS $$

BEGIN

    RETURN QUERY

    SELECT m.mes::INTEGER                                               AS mes_numero,

           TRIM(TO_CHAR(TO_DATE(m.mes::TEXT, 'MM'), 'TMMonth'))::TEXT   AS mes_nombre,

           COUNT(pg.numero_factura)                                     AS total_pagos,

           COALESCE(SUM(pg.monto), 0)::NUMERIC                          AS monto_recaudado,

           (SELECT COUNT(*)

              FROM public.proyecto p

             WHERE p.estado = 'FINALIZADO'

               AND EXTRACT(YEAR  FROM p.fecha_fin) = p_anio

               AND EXTRACT(MONTH FROM p.fecha_fin) = m.mes)             AS proyectos_cerrados

      FROM generate_series(1, 12) AS m(mes)

      LEFT JOIN public.pago pg

             ON EXTRACT(MONTH FROM pg.fecha) = m.mes

            AND EXTRACT(YEAR  FROM pg.fecha) = p_anio

            AND pg.estado = 'PAGADO'

     GROUP BY m.mes

     ORDER BY m.mes;

END;

$$;


ALTER FUNCTION public.fn_reporte_ingresos_mensuales(p_anio integer) OWNER TO postgres;

--
-- Name: fn_reporte_inventario_articulos(); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.fn_reporte_inventario_articulos() RETURNS TABLE(categoria character varying, ambiente character varying, total_articulos bigint, stock_unidades bigint, valor_total_inventario numeric, precio_promedio numeric)
    LANGUAGE plpgsql
    AS $$

BEGIN

    RETURN QUERY

    SELECT 

        a.categoria::character varying,

        a.ambiente::character varying,

        COUNT(a.id_articulo)::bigint AS total_articulos,

        SUM(a.cantidad)::BIGINT AS stock_unidades,

        SUM(a.cantidad * a.precio_unitario)::numeric AS valor_total_inventario,

        ROUND(AVG(a.precio_unitario), 2)::numeric AS precio_promedio

    FROM articulo a

    GROUP BY a.categoria, a.ambiente

    ORDER BY valor_total_inventario DESC;

END;

$$;


ALTER FUNCTION public.fn_reporte_inventario_articulos() OWNER TO postgres;

--
-- Name: fn_reporte_proyectos_atrasados(); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.fn_reporte_proyectos_atrasados() RETURNS TABLE(codigo_proyecto character varying, cliente text, propiedad character varying, disenadora text, estado character varying, fecha_fin date, dias_atraso integer, valor_proyecto numeric, saldo_pendiente numeric)
    LANGUAGE plpgsql
    AS $$

BEGIN

    RETURN QUERY

    SELECT p.codigo::CHARACTER VARYING,

           (c.nombre || ' ' || c.apellido)::TEXT,

           pr.direccion::CHARACTER VARYING,

           (d.nombre || ' ' || d.apellido)::TEXT,

           p.estado::CHARACTER VARYING,

           p.fecha_fin,

           (CURRENT_DATE - p.fecha_fin)::INTEGER                       AS dias_atraso,

           COALESCE(NULLIF(p.costo_final, 0), p.presupuesto, 0)::NUMERIC,

           (COALESCE(NULLIF(p.costo_final, 0), p.presupuesto, 0)

            - COALESCE(SUM(pg.monto) FILTER (WHERE pg.estado = 'PAGADO'), 0))::NUMERIC

      FROM public.proyecto p

      JOIN public.propiedad  pr ON pr.id_propiedad = p.id_propiedad

      JOIN public.cliente    c  ON c.documento     = pr.cliente_documento

      JOIN public.disenadora d  ON d.documento     = p.disenadora_documento

      LEFT JOIN public.pago  pg ON pg.proyecto_codigo = p.codigo

     WHERE p.estado IN ('SOLICITADO', 'EN_VISITA', 'EN_EJECUCION')

       AND p.fecha_fin IS NOT NULL

       AND p.fecha_fin < CURRENT_DATE

     GROUP BY p.codigo, c.nombre, c.apellido, pr.direccion,

              d.nombre, d.apellido, p.estado, p.fecha_fin,

              p.costo_final, p.presupuesto

     ORDER BY (CURRENT_DATE - p.fecha_fin) DESC;

END;

$$;


ALTER FUNCTION public.fn_reporte_proyectos_atrasados() OWNER TO postgres;

--
-- Name: fn_reporte_rendimiento_disenadoras(date, date); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.fn_reporte_rendimiento_disenadoras(p_fecha_inicio date DEFAULT '2000-01-01'::date, p_fecha_fin date DEFAULT '2099-12-31'::date) RETURNS TABLE(documento_disenadora character varying, nombre_disenadora text, total_proyectos bigint, proyectos_completados bigint, promedio_dias_ejecucion numeric, monto_total_gestionado numeric)
    LANGUAGE plpgsql
    AS $$

BEGIN

    RETURN QUERY

    SELECT 

        d.documento AS documento_disenadora,

        (d.nombre || ' ' || d.apellido)::TEXT AS nombre_disenadora,

        COUNT(p.codigo)::bigint AS total_proyectos,

        COUNT(CASE WHEN UPPER(p.estado::text) IN ('FINALIZADO', 'COMPLETADO') THEN 1 END)::bigint AS proyectos_completados,

        ROUND(COALESCE(AVG(p.fecha_fin - p.fecha_inicio), 0), 1)::numeric AS promedio_dias_ejecucion,

        COALESCE(SUM(p.costo_final), 0)::numeric AS monto_total_gestionado

    FROM disenadora d

    LEFT JOIN proyecto p ON d.documento = p.disenadora_documento

        AND (p.fecha_solicitud BETWEEN p_fecha_inicio AND p_fecha_fin OR p.fecha_solicitud IS NULL)

    GROUP BY d.documento, d.nombre, d.apellido;

END;

$$;


ALTER FUNCTION public.fn_reporte_rendimiento_disenadoras(p_fecha_inicio date, p_fecha_fin date) OWNER TO postgres;

--
-- Name: fn_reporte_servicios_mas_solicitados(); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.fn_reporte_servicios_mas_solicitados() RETURNS TABLE(servicio character varying, categoria character varying, veces_contratado bigint, ingreso_generado numeric, precio_base numeric, cobro_promedio numeric, variacion_pct numeric)
    LANGUAGE plpgsql
    AS $$

BEGIN

    RETURN QUERY

    SELECT s.nombre::CHARACTER VARYING                                  AS servicio,

           s.categoria::CHARACTER VARYING                               AS categoria,

           COUNT(ps.id_proyecto_servicio)                               AS veces_contratado,

           COALESCE(SUM(ps.costo), 0)::NUMERIC                          AS ingreso_generado,

           s.precio_base::NUMERIC                                       AS precio_base,

           COALESCE(ROUND(AVG(ps.costo), 2), 0)::NUMERIC                AS cobro_promedio,

           COALESCE(ROUND(

               ((AVG(ps.costo) - s.precio_base) / NULLIF(s.precio_base, 0)) * 100, 2

           ), 0)::NUMERIC                                               AS variacion_pct

      FROM public.servicio s

      LEFT JOIN public.proyecto_servicio ps

             ON ps.id_servicio = s.id_servicio

            AND ps.estado IS DISTINCT FROM 'CANCELADO'

     GROUP BY s.id_servicio, s.nombre, s.categoria, s.precio_base

     ORDER BY COUNT(ps.id_proyecto_servicio) DESC, s.nombre;

END;

$$;


ALTER FUNCTION public.fn_reporte_servicios_mas_solicitados() OWNER TO postgres;

--
-- Name: fn_validar_fechas_proyecto(); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.fn_validar_fechas_proyecto() RETURNS trigger
    LANGUAGE plpgsql
    AS $$

BEGIN

    IF NEW.fecha_solicitud IS NULL THEN

        RAISE EXCEPTION 'La fecha de solicitud es obligatoria.' USING ERRCODE = '23514';

    END IF;

    IF (NEW.fecha_visita IS NOT NULL AND NEW.fecha_visita < NEW.fecha_solicitud) OR

       (NEW.fecha_inicio IS NOT NULL AND NEW.fecha_inicio < COALESCE(NEW.fecha_visita, NEW.fecha_solicitud)) OR

       (NEW.fecha_fin IS NOT NULL AND NEW.fecha_fin < COALESCE(NEW.fecha_inicio, NEW.fecha_visita, NEW.fecha_solicitud)) THEN

        RAISE EXCEPTION 'Las fechas deben cumplir: solicitud <= visita <= inicio <= fin.' USING ERRCODE = '23514';

    END IF;

    RETURN NEW;

END;

$$;


ALTER FUNCTION public.fn_validar_fechas_proyecto() OWNER TO postgres;

--
-- Name: fn_validar_pago_proyecto(); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.fn_validar_pago_proyecto() RETURNS trigger
    LANGUAGE plpgsql
    AS $$

DECLARE v_total_proyecto numeric; v_pagado numeric;

BEGIN

    IF NEW.fecha IS NULL OR NEW.fecha > CURRENT_DATE THEN

        RAISE EXCEPTION 'La fecha del pago es obligatoria y no puede estar en el futuro.' USING ERRCODE = '23514';

    END IF;

    IF NEW.monto IS NULL OR NEW.monto <= 0 THEN

        RAISE EXCEPTION 'El monto del pago debe ser mayor que cero.' USING ERRCODE = '23514';

    END IF;

    SELECT GREATEST(COALESCE(presupuesto, 0), COALESCE(costo_final, 0))

      INTO v_total_proyecto

      FROM public.proyecto

     WHERE codigo = NEW.proyecto_codigo;

    IF NOT FOUND THEN

        RAISE EXCEPTION 'El proyecto % no existe.', NEW.proyecto_codigo USING ERRCODE = '23503';

    END IF;

    SELECT COALESCE(SUM(monto), 0) INTO v_pagado FROM public.pago

     WHERE proyecto_codigo = NEW.proyecto_codigo AND numero_factura <> NEW.numero_factura;

    IF v_total_proyecto IS NOT NULL AND v_pagado + NEW.monto > v_total_proyecto THEN

        RAISE EXCEPTION 'Los pagos acumulados no pueden superar el valor final del proyecto.' USING ERRCODE = '23514';

    END IF;

    RETURN NEW;

END;

$$;


ALTER FUNCTION public.fn_validar_pago_proyecto() OWNER TO postgres;

--
-- Name: importar_articulo(text, text, text, text, text, text, text, text, text); Type: PROCEDURE; Schema: public; Owner: postgres
--

CREATE PROCEDURE public.importar_articulo(IN p_id_articulo text, IN p_nombre text, IN p_categoria text, IN p_ambiente text, IN p_cantidad text, IN p_precio_unitario text, IN p_estado_compra text, IN p_id_proyecto_servicio text, IN p_proveedor_nit text)
    LANGUAGE plpgsql
    AS $$
BEGIN
    INSERT INTO public.articulo (id_articulo, nombre, categoria, ambiente, cantidad,
                                 precio_unitario, estado_compra, id_proyecto_servicio,
                                 proveedor_nit)
    VALUES (NULLIF(p_id_articulo,'')::integer, p_nombre,
            NULLIF(p_categoria,'')::public.categoria_articulo_enum,
            NULLIF(p_ambiente,'')::public.ambiente_articulo_enum,
            NULLIF(p_cantidad,'')::integer, NULLIF(p_precio_unitario,'')::numeric,
            NULLIF(p_estado_compra,'')::public.estado_compra_articulo_enum,
            NULLIF(p_id_proyecto_servicio,'')::integer, NULLIF(p_proveedor_nit,''))
    ON CONFLICT (id_articulo) DO UPDATE SET
        nombre = EXCLUDED.nombre, categoria = EXCLUDED.categoria,
        ambiente = EXCLUDED.ambiente, cantidad = EXCLUDED.cantidad,
        precio_unitario = EXCLUDED.precio_unitario,
        estado_compra = EXCLUDED.estado_compra,
        id_proyecto_servicio = EXCLUDED.id_proyecto_servicio,
        proveedor_nit = EXCLUDED.proveedor_nit;
END;
$$;


ALTER PROCEDURE public.importar_articulo(IN p_id_articulo text, IN p_nombre text, IN p_categoria text, IN p_ambiente text, IN p_cantidad text, IN p_precio_unitario text, IN p_estado_compra text, IN p_id_proyecto_servicio text, IN p_proveedor_nit text) OWNER TO postgres;

--
-- Name: importar_cliente(text, text, text, text, text, text, text, text, text, text); Type: PROCEDURE; Schema: public; Owner: postgres
--

CREATE PROCEDURE public.importar_cliente(IN p_documento text, IN p_tipo_documento text, IN p_nombre text, IN p_apellido text, IN p_tipo_cliente text, IN p_telefono text, IN p_email text, IN p_ciudad text, IN p_direccion text, IN p_fecha_registro text)
    LANGUAGE plpgsql
    AS $$
BEGIN
    INSERT INTO public.cliente (documento, tipo_documento, nombre, apellido, tipo_cliente,
                                telefono, email, ciudad, direccion, fecha_registro)
    VALUES (p_documento,
            NULLIF(p_tipo_documento,'')::public.tipo_documento_enum,
            p_nombre, p_apellido,
            NULLIF(p_tipo_cliente,'')::public.tipo_cliente_enum,
            NULLIF(p_telefono,''), NULLIF(p_email,''), NULLIF(p_ciudad,''),
            NULLIF(p_direccion,''), NULLIF(p_fecha_registro,'')::date)
    ON CONFLICT (documento) DO UPDATE SET
        tipo_documento = EXCLUDED.tipo_documento, nombre = EXCLUDED.nombre,
        apellido = EXCLUDED.apellido, tipo_cliente = EXCLUDED.tipo_cliente,
        telefono = EXCLUDED.telefono, email = EXCLUDED.email, ciudad = EXCLUDED.ciudad,
        direccion = EXCLUDED.direccion, fecha_registro = EXCLUDED.fecha_registro;
END;
$$;


ALTER PROCEDURE public.importar_cliente(IN p_documento text, IN p_tipo_documento text, IN p_nombre text, IN p_apellido text, IN p_tipo_cliente text, IN p_telefono text, IN p_email text, IN p_ciudad text, IN p_direccion text, IN p_fecha_registro text) OWNER TO postgres;

--
-- Name: importar_disenadora(text, text, text, text, text, text, text, text); Type: PROCEDURE; Schema: public; Owner: postgres
--

CREATE PROCEDURE public.importar_disenadora(IN p_documento text, IN p_nombre text, IN p_apellido text, IN p_especialidad text, IN p_telefono text, IN p_email text, IN p_fecha_ingreso text, IN p_tarifa_hora text)
    LANGUAGE plpgsql
    AS $$
BEGIN
    INSERT INTO public.disenadora (documento, nombre, apellido, especialidad,
                                   telefono, email, fecha_ingreso, tarifa_hora)
    VALUES (p_documento, p_nombre, p_apellido,
            NULLIF(p_especialidad,'')::public.especialidad_disenadora_enum,
            NULLIF(p_telefono,''), NULLIF(p_email,''),
            NULLIF(p_fecha_ingreso,'')::date, NULLIF(p_tarifa_hora,'')::numeric)
    ON CONFLICT (documento) DO UPDATE SET
        nombre = EXCLUDED.nombre, apellido = EXCLUDED.apellido,
        especialidad = EXCLUDED.especialidad, telefono = EXCLUDED.telefono,
        email = EXCLUDED.email, fecha_ingreso = EXCLUDED.fecha_ingreso,
        tarifa_hora = EXCLUDED.tarifa_hora;
END;
$$;


ALTER PROCEDURE public.importar_disenadora(IN p_documento text, IN p_nombre text, IN p_apellido text, IN p_especialidad text, IN p_telefono text, IN p_email text, IN p_fecha_ingreso text, IN p_tarifa_hora text) OWNER TO postgres;

--
-- Name: importar_fotografo(text, text, text, text, text, text); Type: PROCEDURE; Schema: public; Owner: postgres
--

CREATE PROCEDURE public.importar_fotografo(IN p_documento text, IN p_nombre text, IN p_telefono text, IN p_email text, IN p_tarifa_sesion text, IN p_portafolio_url text)
    LANGUAGE plpgsql
    AS $$
BEGIN
    INSERT INTO public.fotografo (documento, nombre, telefono, email,
                                  tarifa_sesion, portafolio_url)
    VALUES (p_documento, p_nombre, NULLIF(p_telefono,''), NULLIF(p_email,''),
            NULLIF(p_tarifa_sesion,'')::numeric, NULLIF(p_portafolio_url,''))
    ON CONFLICT (documento) DO UPDATE SET
        nombre = EXCLUDED.nombre, telefono = EXCLUDED.telefono, email = EXCLUDED.email,
        tarifa_sesion = EXCLUDED.tarifa_sesion, portafolio_url = EXCLUDED.portafolio_url;
END;
$$;


ALTER PROCEDURE public.importar_fotografo(IN p_documento text, IN p_nombre text, IN p_telefono text, IN p_email text, IN p_tarifa_sesion text, IN p_portafolio_url text) OWNER TO postgres;

--
-- Name: importar_pago(text, text, text, text, text, text, text); Type: PROCEDURE; Schema: public; Owner: postgres
--

CREATE PROCEDURE public.importar_pago(IN p_numero_factura text, IN p_proyecto_codigo text, IN p_monto text, IN p_metodo text, IN p_fecha text, IN p_tipo text, IN p_estado text)
    LANGUAGE plpgsql
    AS $$
BEGIN
    INSERT INTO public.pago (numero_factura, proyecto_codigo, monto, metodo,
                             fecha, tipo, estado)
    VALUES (p_numero_factura, p_proyecto_codigo, NULLIF(p_monto,'')::numeric,
            NULLIF(p_metodo,'')::public.metodo_pago_enum,
            NULLIF(p_fecha,'')::date,
            NULLIF(p_tipo,'')::public.tipo_pago_enum,
            NULLIF(p_estado,'')::public.estado_pago_enum)
    ON CONFLICT (numero_factura) DO UPDATE SET
        proyecto_codigo = EXCLUDED.proyecto_codigo, monto = EXCLUDED.monto,
        metodo = EXCLUDED.metodo, fecha = EXCLUDED.fecha, tipo = EXCLUDED.tipo,
        estado = EXCLUDED.estado;
END;
$$;


ALTER PROCEDURE public.importar_pago(IN p_numero_factura text, IN p_proyecto_codigo text, IN p_monto text, IN p_metodo text, IN p_fecha text, IN p_tipo text, IN p_estado text) OWNER TO postgres;

--
-- Name: importar_propiedad(text, text, text, text, text, text, text, text, text, text, text, text, text, text); Type: PROCEDURE; Schema: public; Owner: postgres
--

CREATE PROCEDURE public.importar_propiedad(IN p_id_propiedad text, IN p_direccion text, IN p_ciudad text, IN p_barrio text, IN p_tipo text, IN p_m2 text, IN p_habitaciones text, IN p_banos text, IN p_estrato text, IN p_estado text, IN p_amoblada text, IN p_objetivo text, IN p_valor_estimado text, IN p_cliente_documento text)
    LANGUAGE plpgsql
    AS $$
BEGIN
    INSERT INTO public.propiedad (id_propiedad, direccion, ciudad, barrio, tipo, m2,
                                  habitaciones, banos, estrato, estado, amoblada,
                                  objetivo, valor_estimado, cliente_documento)
    VALUES (NULLIF(p_id_propiedad,'')::integer, p_direccion, p_ciudad,
            NULLIF(p_barrio,''),
            NULLIF(p_tipo,'')::public.tipo_propiedad_enum,
            NULLIF(p_m2,'')::numeric,
            NULLIF(p_habitaciones,'')::smallint, NULLIF(p_banos,'')::smallint,
            NULLIF(p_estrato,'')::smallint,
            NULLIF(p_estado,'')::public.estado_propiedad_enum,
            NULLIF(p_amoblada,'')::boolean,
            NULLIF(p_objetivo,'')::public.objetivo_propiedad_enum,
            NULLIF(p_valor_estimado,'')::numeric, p_cliente_documento)
    ON CONFLICT (id_propiedad) DO UPDATE SET
        direccion = EXCLUDED.direccion, ciudad = EXCLUDED.ciudad, barrio = EXCLUDED.barrio,
        tipo = EXCLUDED.tipo, m2 = EXCLUDED.m2, habitaciones = EXCLUDED.habitaciones,
        banos = EXCLUDED.banos, estrato = EXCLUDED.estrato, estado = EXCLUDED.estado,
        amoblada = EXCLUDED.amoblada, objetivo = EXCLUDED.objetivo,
        valor_estimado = EXCLUDED.valor_estimado,
        cliente_documento = EXCLUDED.cliente_documento;
END;
$$;


ALTER PROCEDURE public.importar_propiedad(IN p_id_propiedad text, IN p_direccion text, IN p_ciudad text, IN p_barrio text, IN p_tipo text, IN p_m2 text, IN p_habitaciones text, IN p_banos text, IN p_estrato text, IN p_estado text, IN p_amoblada text, IN p_objetivo text, IN p_valor_estimado text, IN p_cliente_documento text) OWNER TO postgres;

--
-- Name: importar_proveedor(text, text, text, text, text, text, text); Type: PROCEDURE; Schema: public; Owner: postgres
--

CREATE PROCEDURE public.importar_proveedor(IN p_nit text, IN p_nombre text, IN p_categoria text, IN p_ciudad text, IN p_telefono text, IN p_email text, IN p_calificacion text)
    LANGUAGE plpgsql
    AS $$
BEGIN
    INSERT INTO public.proveedor (nit, nombre, categoria, ciudad, telefono, email, calificacion)
    VALUES (p_nit, p_nombre,
            NULLIF(p_categoria,'')::public.categoria_proveedor_enum,
            NULLIF(p_ciudad,''), NULLIF(p_telefono,''), NULLIF(p_email,''),
            NULLIF(p_calificacion,'')::smallint)
    ON CONFLICT (nit) DO UPDATE SET
        nombre = EXCLUDED.nombre, categoria = EXCLUDED.categoria, ciudad = EXCLUDED.ciudad,
        telefono = EXCLUDED.telefono, email = EXCLUDED.email,
        calificacion = EXCLUDED.calificacion;
END;
$$;


ALTER PROCEDURE public.importar_proveedor(IN p_nit text, IN p_nombre text, IN p_categoria text, IN p_ciudad text, IN p_telefono text, IN p_email text, IN p_calificacion text) OWNER TO postgres;

--
-- Name: importar_proyecto(text, text, text, text, text, text, text, text, text, text, text, text); Type: PROCEDURE; Schema: public; Owner: postgres
--

CREATE PROCEDURE public.importar_proyecto(IN p_codigo text, IN p_id_propiedad text, IN p_disenadora_documento text, IN p_fecha_solicitud text, IN p_fecha_visita text, IN p_fecha_inicio text, IN p_fecha_fin text, IN p_estado text, IN p_presupuesto text, IN p_costo_final text, IN p_prioridad text, IN p_observaciones text)
    LANGUAGE plpgsql
    AS $$
BEGIN
    INSERT INTO public.proyecto (codigo, id_propiedad, disenadora_documento,
                                 fecha_solicitud, fecha_visita, fecha_inicio, fecha_fin,
                                 estado, presupuesto, costo_final, prioridad, observaciones)
    VALUES (p_codigo, NULLIF(p_id_propiedad,'')::integer, p_disenadora_documento,
            NULLIF(p_fecha_solicitud,'')::date, NULLIF(p_fecha_visita,'')::date,
            NULLIF(p_fecha_inicio,'')::date, NULLIF(p_fecha_fin,'')::date,
            NULLIF(p_estado,'')::public.estado_proyecto_enum,
            NULLIF(p_presupuesto,'')::numeric, NULLIF(p_costo_final,'')::numeric,
            NULLIF(p_prioridad,'')::public.prioridad_proyecto_enum,
            NULLIF(p_observaciones,''))
    ON CONFLICT (codigo) DO UPDATE SET
        id_propiedad = EXCLUDED.id_propiedad,
        disenadora_documento = EXCLUDED.disenadora_documento,
        fecha_solicitud = EXCLUDED.fecha_solicitud, fecha_visita = EXCLUDED.fecha_visita,
        fecha_inicio = EXCLUDED.fecha_inicio, fecha_fin = EXCLUDED.fecha_fin,
        estado = EXCLUDED.estado, presupuesto = EXCLUDED.presupuesto,
        costo_final = EXCLUDED.costo_final, prioridad = EXCLUDED.prioridad,
        observaciones = EXCLUDED.observaciones;
END;
$$;


ALTER PROCEDURE public.importar_proyecto(IN p_codigo text, IN p_id_propiedad text, IN p_disenadora_documento text, IN p_fecha_solicitud text, IN p_fecha_visita text, IN p_fecha_inicio text, IN p_fecha_fin text, IN p_estado text, IN p_presupuesto text, IN p_costo_final text, IN p_prioridad text, IN p_observaciones text) OWNER TO postgres;

--
-- Name: importar_proyecto_servicio(text, text, text, text, text, text, text); Type: PROCEDURE; Schema: public; Owner: postgres
--

CREATE PROCEDURE public.importar_proyecto_servicio(IN p_id_proyecto_servicio text, IN p_proyecto_codigo text, IN p_id_servicio text, IN p_costo text, IN p_fecha_ejecucion text, IN p_estado text, IN p_fotografo_documento text)
    LANGUAGE plpgsql
    AS $$
BEGIN
    INSERT INTO public.proyecto_servicio (id_proyecto_servicio, proyecto_codigo,
                                          id_servicio, costo, fecha_ejecucion, estado,
                                          fotografo_documento)
    VALUES (NULLIF(p_id_proyecto_servicio,'')::integer, p_proyecto_codigo,
            NULLIF(p_id_servicio,'')::integer, NULLIF(p_costo,'')::numeric,
            NULLIF(p_fecha_ejecucion,'')::date,
            NULLIF(p_estado,'')::public.estado_proyecto_servicio_enum,
            NULLIF(p_fotografo_documento,''))
    ON CONFLICT (id_proyecto_servicio) DO UPDATE SET
        proyecto_codigo = EXCLUDED.proyecto_codigo, id_servicio = EXCLUDED.id_servicio,
        costo = EXCLUDED.costo, fecha_ejecucion = EXCLUDED.fecha_ejecucion,
        estado = EXCLUDED.estado, fotografo_documento = EXCLUDED.fotografo_documento;
END;
$$;


ALTER PROCEDURE public.importar_proyecto_servicio(IN p_id_proyecto_servicio text, IN p_proyecto_codigo text, IN p_id_servicio text, IN p_costo text, IN p_fecha_ejecucion text, IN p_estado text, IN p_fotografo_documento text) OWNER TO postgres;

--
-- Name: importar_servicio(text, text, text, text, text); Type: PROCEDURE; Schema: public; Owner: postgres
--

CREATE PROCEDURE public.importar_servicio(IN p_id_servicio text, IN p_nombre text, IN p_categoria text, IN p_precio_base text, IN p_duracion_estimada_dias text)
    LANGUAGE plpgsql
    AS $$
BEGIN
    INSERT INTO public.servicio (id_servicio, nombre, categoria, precio_base,
                                 duracion_estimada_dias)
    VALUES (NULLIF(p_id_servicio,'')::integer, p_nombre,
            NULLIF(p_categoria,'')::public.categoria_servicio_enum,
            NULLIF(p_precio_base,'')::numeric,
            NULLIF(p_duracion_estimada_dias,'')::smallint)
    ON CONFLICT (id_servicio) DO UPDATE SET
        nombre = EXCLUDED.nombre, categoria = EXCLUDED.categoria,
        precio_base = EXCLUDED.precio_base,
        duracion_estimada_dias = EXCLUDED.duracion_estimada_dias;
END;
$$;


ALTER PROCEDURE public.importar_servicio(IN p_id_servicio text, IN p_nombre text, IN p_categoria text, IN p_precio_base text, IN p_duracion_estimada_dias text) OWNER TO postgres;

--
-- Name: insertar_articulo(character varying, character varying, character varying, integer, numeric, character varying, integer, character varying); Type: PROCEDURE; Schema: public; Owner: postgres
--

CREATE PROCEDURE public.insertar_articulo(IN p_nombre character varying, IN p_categoria character varying, IN p_ambiente character varying, IN p_cantidad integer, IN p_precio_unitario numeric, IN p_estado_compra character varying, IN p_id_proyecto_servicio integer, IN p_proveedor_nit character varying)
    LANGUAGE plpgsql
    AS $$

BEGIN

    INSERT INTO articulo (nombre, categoria, ambiente, cantidad, precio_unitario, estado_compra, id_proyecto_servicio, proveedor_nit)

    VALUES (p_nombre, p_categoria::public.categoria_articulo_enum, p_ambiente::public.ambiente_articulo_enum, p_cantidad, p_precio_unitario, p_estado_compra::public.estado_compra_articulo_enum, p_id_proyecto_servicio, p_proveedor_nit);

END;

$$;


ALTER PROCEDURE public.insertar_articulo(IN p_nombre character varying, IN p_categoria character varying, IN p_ambiente character varying, IN p_cantidad integer, IN p_precio_unitario numeric, IN p_estado_compra character varying, IN p_id_proyecto_servicio integer, IN p_proveedor_nit character varying) OWNER TO postgres;

--
-- Name: insertar_cliente(character varying, character varying, character varying, character varying, character varying, character varying, character varying, character varying, character varying, date); Type: PROCEDURE; Schema: public; Owner: postgres
--

CREATE PROCEDURE public.insertar_cliente(IN p_documento character varying, IN p_tipo_documento character varying, IN p_nombre character varying, IN p_apellido character varying, IN p_tipo_cliente character varying, IN p_telefono character varying, IN p_email character varying, IN p_ciudad character varying, IN p_direccion character varying, IN p_fecha_registro date)
    LANGUAGE plpgsql
    AS $$

BEGIN

    INSERT INTO cliente (documento, tipo_documento, nombre, apellido, tipo_cliente, telefono, email, ciudad, direccion, fecha_registro)

    VALUES (p_documento, p_tipo_documento::public.tipo_documento_enum, p_nombre, p_apellido, p_tipo_cliente::public.tipo_cliente_enum, p_telefono, p_email, p_ciudad, p_direccion, p_fecha_registro);

END;

$$;


ALTER PROCEDURE public.insertar_cliente(IN p_documento character varying, IN p_tipo_documento character varying, IN p_nombre character varying, IN p_apellido character varying, IN p_tipo_cliente character varying, IN p_telefono character varying, IN p_email character varying, IN p_ciudad character varying, IN p_direccion character varying, IN p_fecha_registro date) OWNER TO postgres;

--
-- Name: insertar_disenadora(character varying, character varying, character varying, character varying, character varying, character varying, date, numeric); Type: PROCEDURE; Schema: public; Owner: postgres
--

CREATE PROCEDURE public.insertar_disenadora(IN p_documento character varying, IN p_nombre character varying, IN p_apellido character varying, IN p_especialidad character varying, IN p_telefono character varying, IN p_email character varying, IN p_fecha_ingreso date, IN p_tarifa_hora numeric)
    LANGUAGE plpgsql
    AS $$
BEGIN
    INSERT INTO public.disenadora (documento, nombre, apellido, especialidad,
                                   telefono, email, fecha_ingreso, tarifa_hora)
    VALUES (p_documento, p_nombre, p_apellido,
            p_especialidad::public.especialidad_disenadora_enum,
            p_telefono, p_email, p_fecha_ingreso, p_tarifa_hora);
END;
$$;


ALTER PROCEDURE public.insertar_disenadora(IN p_documento character varying, IN p_nombre character varying, IN p_apellido character varying, IN p_especialidad character varying, IN p_telefono character varying, IN p_email character varying, IN p_fecha_ingreso date, IN p_tarifa_hora numeric) OWNER TO postgres;

--
-- Name: insertar_fotografo(character varying, character varying, character varying, character varying, numeric, character varying); Type: PROCEDURE; Schema: public; Owner: postgres
--

CREATE PROCEDURE public.insertar_fotografo(IN p_documento character varying, IN p_nombre character varying, IN p_telefono character varying, IN p_email character varying, IN p_tarifa_sesion numeric, IN p_portafolio_url character varying)
    LANGUAGE plpgsql
    AS $$

BEGIN

    INSERT INTO fotografo (documento, nombre, telefono, email, tarifa_sesion, portafolio_url)

    VALUES (p_documento, p_nombre, p_telefono, p_email, p_tarifa_sesion, p_portafolio_url);

END;

$$;


ALTER PROCEDURE public.insertar_fotografo(IN p_documento character varying, IN p_nombre character varying, IN p_telefono character varying, IN p_email character varying, IN p_tarifa_sesion numeric, IN p_portafolio_url character varying) OWNER TO postgres;

--
-- Name: insertar_pago(character varying, character varying, numeric, character varying, date, character varying, character varying); Type: PROCEDURE; Schema: public; Owner: postgres
--

CREATE PROCEDURE public.insertar_pago(IN p_numero_factura character varying, IN p_proyecto_codigo character varying, IN p_monto numeric, IN p_metodo character varying, IN p_fecha date, IN p_tipo character varying, IN p_estado character varying)
    LANGUAGE plpgsql
    AS $$

BEGIN

    INSERT INTO pago (numero_factura, proyecto_codigo, monto, metodo, fecha, tipo, estado)

    VALUES (p_numero_factura, p_proyecto_codigo, p_monto, p_metodo::public.metodo_pago_enum, p_fecha, p_tipo::public.tipo_pago_enum, p_estado::public.estado_pago_enum);

END;

$$;


ALTER PROCEDURE public.insertar_pago(IN p_numero_factura character varying, IN p_proyecto_codigo character varying, IN p_monto numeric, IN p_metodo character varying, IN p_fecha date, IN p_tipo character varying, IN p_estado character varying) OWNER TO postgres;

--
-- Name: insertar_propiedad(character varying, character varying, character varying, character varying, numeric, integer, integer, integer, character varying, boolean, character varying, bigint, character varying); Type: PROCEDURE; Schema: public; Owner: postgres
--

CREATE PROCEDURE public.insertar_propiedad(IN p_direccion character varying, IN p_ciudad character varying, IN p_barrio character varying, IN p_tipo character varying, IN p_m2 numeric, IN p_habitaciones integer, IN p_banos integer, IN p_estrato integer, IN p_estado character varying, IN p_amoblada boolean, IN p_objetivo character varying, IN p_valor_estimado bigint, IN p_cliente_documento character varying)
    LANGUAGE plpgsql
    AS $$

BEGIN

    INSERT INTO propiedad (direccion, ciudad, barrio, tipo, m2, habitaciones, banos, estrato, estado, amoblada, objetivo, valor_estimado, cliente_documento)

    VALUES (p_direccion, p_ciudad, p_barrio, p_tipo::public.tipo_propiedad_enum, p_m2, p_habitaciones, p_banos, p_estrato, p_estado::public.estado_propiedad_enum, p_amoblada, p_objetivo::public.objetivo_propiedad_enum, p_valor_estimado, p_cliente_documento);

END;

$$;


ALTER PROCEDURE public.insertar_propiedad(IN p_direccion character varying, IN p_ciudad character varying, IN p_barrio character varying, IN p_tipo character varying, IN p_m2 numeric, IN p_habitaciones integer, IN p_banos integer, IN p_estrato integer, IN p_estado character varying, IN p_amoblada boolean, IN p_objetivo character varying, IN p_valor_estimado bigint, IN p_cliente_documento character varying) OWNER TO postgres;

--
-- Name: insertar_proveedor(character varying, character varying, character varying, character varying, character varying, character varying, smallint); Type: PROCEDURE; Schema: public; Owner: postgres
--

CREATE PROCEDURE public.insertar_proveedor(IN p_nit character varying, IN p_nombre character varying, IN p_categoria character varying, IN p_ciudad character varying, IN p_telefono character varying, IN p_email character varying, IN p_calificacion smallint)
    LANGUAGE plpgsql
    AS $$

BEGIN

    INSERT INTO proveedor (nit, nombre, categoria, ciudad, telefono, email, calificacion)

    VALUES (p_nit, p_nombre, p_categoria::public.categoria_proveedor_enum, p_ciudad, p_telefono, p_email, p_calificacion);

END;

$$;


ALTER PROCEDURE public.insertar_proveedor(IN p_nit character varying, IN p_nombre character varying, IN p_categoria character varying, IN p_ciudad character varying, IN p_telefono character varying, IN p_email character varying, IN p_calificacion smallint) OWNER TO postgres;

--
-- Name: insertar_proyecto(character varying, integer, character varying, date, date, date, date, character varying, numeric, numeric, character varying, text); Type: PROCEDURE; Schema: public; Owner: postgres
--

CREATE PROCEDURE public.insertar_proyecto(IN p_codigo character varying, IN p_id_propiedad integer, IN p_disenadora_documento character varying, IN p_fecha_solicitud date, IN p_fecha_visita date, IN p_fecha_inicio date, IN p_fecha_fin date, IN p_estado character varying, IN p_presupuesto numeric, IN p_costo_final numeric, IN p_prioridad character varying, IN p_observaciones text)
    LANGUAGE plpgsql
    AS $$

BEGIN

    INSERT INTO proyecto (codigo, id_propiedad, disenadora_documento, fecha_solicitud, fecha_visita, fecha_inicio, fecha_fin, estado, presupuesto, costo_final, prioridad, observaciones)

    VALUES (p_codigo, p_id_propiedad, p_disenadora_documento, p_fecha_solicitud, p_fecha_visita, p_fecha_inicio, p_fecha_fin, p_estado::public.estado_proyecto_enum, p_presupuesto, p_costo_final, p_prioridad::public.prioridad_proyecto_enum, p_observaciones);

END;

$$;


ALTER PROCEDURE public.insertar_proyecto(IN p_codigo character varying, IN p_id_propiedad integer, IN p_disenadora_documento character varying, IN p_fecha_solicitud date, IN p_fecha_visita date, IN p_fecha_inicio date, IN p_fecha_fin date, IN p_estado character varying, IN p_presupuesto numeric, IN p_costo_final numeric, IN p_prioridad character varying, IN p_observaciones text) OWNER TO postgres;

--
-- Name: insertar_proyecto_servicio(character varying, integer, numeric, date, character varying, character varying); Type: PROCEDURE; Schema: public; Owner: postgres
--

CREATE PROCEDURE public.insertar_proyecto_servicio(IN p_proyecto_codigo character varying, IN p_id_servicio integer, IN p_costo numeric, IN p_fecha_ejecucion date, IN p_estado character varying, IN p_fotografo_documento character varying)
    LANGUAGE plpgsql
    AS $$

BEGIN

    INSERT INTO proyecto_servicio (proyecto_codigo, id_servicio, costo, fecha_ejecucion, estado, fotografo_documento)

    VALUES (p_proyecto_codigo, p_id_servicio, p_costo, p_fecha_ejecucion, p_estado::public.estado_proyecto_servicio_enum, p_fotografo_documento);

END;

$$;


ALTER PROCEDURE public.insertar_proyecto_servicio(IN p_proyecto_codigo character varying, IN p_id_servicio integer, IN p_costo numeric, IN p_fecha_ejecucion date, IN p_estado character varying, IN p_fotografo_documento character varying) OWNER TO postgres;

--
-- Name: insertar_servicio(character varying, character varying, numeric, integer); Type: PROCEDURE; Schema: public; Owner: postgres
--

CREATE PROCEDURE public.insertar_servicio(IN p_nombre character varying, IN p_categoria character varying, IN p_precio_base numeric, IN p_duracion_estimada_dias integer)
    LANGUAGE plpgsql
    AS $$

BEGIN

    INSERT INTO servicio (nombre, categoria, precio_base, duracion_estimada_dias)

    VALUES (p_nombre, p_categoria::public.categoria_servicio_enum, p_precio_base, p_duracion_estimada_dias);

END;

$$;


ALTER PROCEDURE public.insertar_servicio(IN p_nombre character varying, IN p_categoria character varying, IN p_precio_base numeric, IN p_duracion_estimada_dias integer) OWNER TO postgres;

--
-- Name: insertardisenadora(character varying, character varying, character varying, character varying, character varying, character varying, date, numeric); Type: PROCEDURE; Schema: public; Owner: postgres
--

CREATE PROCEDURE public.insertardisenadora(IN p_documento character varying, IN p_nombre character varying, IN p_apellido character varying, IN p_especialidad character varying, IN p_telefono character varying, IN p_email character varying, IN p_fecha_ingreso date, IN p_tarifa_hora numeric)
    LANGUAGE plpgsql
    AS $$

BEGIN

    INSERT INTO disenadora (documento, nombre, apellido, especialidad, telefono, email, fecha_ingreso, tarifa_hora)

    VALUES (p_documento, p_nombre, p_apellido, p_especialidad::public.especialidad_disenadora_enum, p_telefono, p_email, p_fecha_ingreso, p_tarifa_hora);

END;

$$;


ALTER PROCEDURE public.insertardisenadora(IN p_documento character varying, IN p_nombre character varying, IN p_apellido character varying, IN p_especialidad character varying, IN p_telefono character varying, IN p_email character varying, IN p_fecha_ingreso date, IN p_tarifa_hora numeric) OWNER TO postgres;

--
-- Name: listar_articulos(); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.listar_articulos() RETURNS TABLE(id_articulo integer, nombre character varying, categoria character varying, ambiente character varying, cantidad integer, precio_unitario numeric, estado_compra character varying, id_proyecto_servicio integer, proveedor_nit character varying)
    LANGUAGE plpgsql
    AS $$

BEGIN

    RETURN QUERY

    SELECT a.id_articulo, a.nombre, a.categoria::character varying, a.ambiente::character varying,

           a.cantidad::integer, a.precio_unitario::numeric, a.estado_compra::character varying,

           a.id_proyecto_servicio, a.proveedor_nit

    FROM articulo a;

END;

$$;


ALTER FUNCTION public.listar_articulos() OWNER TO postgres;

--
-- Name: listar_clientes(); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.listar_clientes() RETURNS TABLE(documento character varying, tipo_documento character varying, nombre character varying, apellido character varying, tipo_cliente character varying, telefono character varying, email character varying, ciudad character varying, direccion character varying, fecha_registro date)
    LANGUAGE plpgsql
    AS $$

BEGIN

    RETURN QUERY

    SELECT c.documento, c.tipo_documento::character varying, c.nombre, c.apellido,

           c.tipo_cliente::character varying, c.telefono, c.email, c.ciudad, c.direccion, c.fecha_registro

    FROM cliente c;

END;

$$;


ALTER FUNCTION public.listar_clientes() OWNER TO postgres;

--
-- Name: listar_control_cambios(); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.listar_control_cambios() RETURNS TABLE(id_cambio integer, usuario character varying, fecha timestamp without time zone, accion character varying, objeto character varying)
    LANGUAGE plpgsql
    AS $$

BEGIN

    RETURN QUERY SELECT c.id_cambio, c.usuario, c.fecha, c.accion, c.objeto FROM control_cambio c;

END;

$$;


ALTER FUNCTION public.listar_control_cambios() OWNER TO postgres;

--
-- Name: listar_disenadoras(); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.listar_disenadoras() RETURNS TABLE(documento character varying, nombre character varying, apellido character varying, especialidad character varying, telefono character varying, email character varying, fecha_ingreso date, tarifa_hora numeric)
    LANGUAGE plpgsql
    AS $$

BEGIN

    RETURN QUERY

    SELECT d.documento, d.nombre, d.apellido, d.especialidad::character varying,

           d.telefono, d.email, d.fecha_ingreso, d.tarifa_hora::numeric

    FROM disenadora d;

END;

$$;


ALTER FUNCTION public.listar_disenadoras() OWNER TO postgres;

--
-- Name: listar_fotografos(); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.listar_fotografos() RETURNS TABLE(documento character varying, nombre character varying, telefono character varying, email character varying, tarifa_sesion numeric, portafolio_url character varying)
    LANGUAGE plpgsql
    AS $$

BEGIN

    RETURN QUERY SELECT f.documento, f.nombre, f.telefono, f.email, f.tarifa_sesion, f.portafolio_url FROM fotografo f;

END;

$$;


ALTER FUNCTION public.listar_fotografos() OWNER TO postgres;

--
-- Name: listar_pagos(); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.listar_pagos() RETURNS TABLE(numero_factura character varying, proyecto_codigo character varying, monto numeric, metodo character varying, fecha date, tipo character varying, estado character varying)
    LANGUAGE plpgsql
    AS $$

BEGIN

    RETURN QUERY

    SELECT p.numero_factura, p.proyecto_codigo, p.monto::numeric, p.metodo::character varying,

           p.fecha, p.tipo::character varying, p.estado::character varying

    FROM pago p;

END;

$$;


ALTER FUNCTION public.listar_pagos() OWNER TO postgres;

--
-- Name: listar_propiedades(); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.listar_propiedades() RETURNS TABLE(id_propiedad integer, direccion character varying, ciudad character varying, barrio character varying, tipo character varying, m2 numeric, habitaciones integer, banos integer, estrato integer, estado character varying, amoblada boolean, objetivo character varying, valor_estimado bigint, cliente_documento character varying)
    LANGUAGE plpgsql
    AS $$

BEGIN

    RETURN QUERY

    SELECT p.id_propiedad, p.direccion, p.ciudad, p.barrio, p.tipo::character varying,

           p.m2::numeric, p.habitaciones::integer, p.banos::integer, p.estrato::integer, p.estado::character varying,

           p.amoblada, p.objetivo::character varying, p.valor_estimado::bigint, p.cliente_documento

    FROM propiedad p;

END;

$$;


ALTER FUNCTION public.listar_propiedades() OWNER TO postgres;

--
-- Name: listar_proveedores(); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.listar_proveedores() RETURNS TABLE(nit character varying, nombre character varying, categoria character varying, ciudad character varying, telefono character varying, email character varying, calificacion smallint)
    LANGUAGE plpgsql
    AS $$

BEGIN

    RETURN QUERY

    SELECT p.nit, p.nombre, p.categoria::character varying, p.ciudad, p.telefono, p.email, p.calificacion::smallint

    FROM proveedor p;

END;

$$;


ALTER FUNCTION public.listar_proveedores() OWNER TO postgres;

--
-- Name: listar_proyecto_servicios(); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.listar_proyecto_servicios() RETURNS TABLE(id_proyecto_servicio integer, proyecto_codigo character varying, id_servicio integer, costo numeric, fecha_ejecucion date, estado character varying, fotografo_documento character varying)
    LANGUAGE plpgsql
    AS $$

BEGIN

    RETURN QUERY

    SELECT p.id_proyecto_servicio, p.proyecto_codigo, p.id_servicio, p.costo::numeric,

           p.fecha_ejecucion, p.estado::character varying, p.fotografo_documento

    FROM proyecto_servicio p;

END;

$$;


ALTER FUNCTION public.listar_proyecto_servicios() OWNER TO postgres;

--
-- Name: listar_proyectos(); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.listar_proyectos() RETURNS TABLE(codigo character varying, id_propiedad integer, disenadora_documento character varying, fecha_solicitud date, fecha_visita date, fecha_inicio date, fecha_fin date, estado character varying, presupuesto numeric, costo_final numeric, prioridad character varying, observaciones text)
    LANGUAGE plpgsql
    AS $$

BEGIN

    RETURN QUERY

    SELECT p.codigo, p.id_propiedad, p.disenadora_documento, p.fecha_solicitud, p.fecha_visita,

           p.fecha_inicio, p.fecha_fin, p.estado::character varying, p.presupuesto::numeric, p.costo_final::numeric,

           p.prioridad::character varying, p.observaciones

    FROM proyecto p;

END;

$$;


ALTER FUNCTION public.listar_proyectos() OWNER TO postgres;

--
-- Name: listar_servicios(); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.listar_servicios() RETURNS TABLE(id_servicio integer, nombre character varying, categoria character varying, precio_base numeric, duracion_estimada_dias integer)
    LANGUAGE plpgsql
    AS $$

BEGIN

    RETURN QUERY

    SELECT s.id_servicio, s.nombre, s.categoria::character varying, s.precio_base::numeric, s.duracion_estimada_dias::integer

    FROM servicio s;

END;

$$;


ALTER FUNCTION public.listar_servicios() OWNER TO postgres;

--
-- Name: reajustar_secuencias(); Type: PROCEDURE; Schema: public; Owner: postgres
--

CREATE PROCEDURE public.reajustar_secuencias()
    LANGUAGE plpgsql
    AS $$
BEGIN
    PERFORM setval(pg_get_serial_sequence('public.propiedad','id_propiedad'),
                   COALESCE((SELECT MAX(id_propiedad) FROM public.propiedad), 1));
    PERFORM setval(pg_get_serial_sequence('public.servicio','id_servicio'),
                   COALESCE((SELECT MAX(id_servicio) FROM public.servicio), 1));
    PERFORM setval(pg_get_serial_sequence('public.proyecto_servicio','id_proyecto_servicio'),
                   COALESCE((SELECT MAX(id_proyecto_servicio) FROM public.proyecto_servicio), 1));
    PERFORM setval(pg_get_serial_sequence('public.articulo','id_articulo'),
                   COALESCE((SELECT MAX(id_articulo) FROM public.articulo), 1));
END;
$$;


ALTER PROCEDURE public.reajustar_secuencias() OWNER TO postgres;

--
-- Name: registrar_cambio(); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.registrar_cambio() RETURNS trigger
    LANGUAGE plpgsql
    AS $$

BEGIN

    INSERT INTO public.control_cambio (usuario, fecha, accion, objeto)

    VALUES (

        current_user,

        NOW(),

        TG_OP,

        'tabla ' || TG_TABLE_NAME

    );

    RETURN NEW;

END;

$$;


ALTER FUNCTION public.registrar_cambio() OWNER TO postgres;

--
-- Name: vaciar_tablas_negocio(); Type: PROCEDURE; Schema: public; Owner: postgres
--

CREATE PROCEDURE public.vaciar_tablas_negocio()
    LANGUAGE plpgsql
    AS $$
BEGIN
    DELETE FROM public.pago;
    DELETE FROM public.articulo;
    DELETE FROM public.proyecto_servicio;
    DELETE FROM public.proyecto;
    DELETE FROM public.servicio;
    DELETE FROM public.proveedor;
    DELETE FROM public.fotografo;
    DELETE FROM public.disenadora;
    DELETE FROM public.propiedad;
    DELETE FROM public.cliente;
END;
$$;


ALTER PROCEDURE public.vaciar_tablas_negocio() OWNER TO postgres;

--
-- Name: articulo_id_articulo_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.articulo_id_articulo_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.articulo_id_articulo_seq OWNER TO postgres;

--
-- Name: articulo_id_articulo_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.articulo_id_articulo_seq OWNED BY public.articulo.id_articulo;


--
-- Name: control_cambio; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.control_cambio (
    id_cambio integer NOT NULL,
    usuario character varying(60) NOT NULL,
    fecha timestamp without time zone DEFAULT now() NOT NULL,
    accion character varying(80) NOT NULL,
    objeto character varying(80) NOT NULL
);


ALTER TABLE public.control_cambio OWNER TO postgres;

--
-- Name: control_cambio_id_cambio_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.control_cambio_id_cambio_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.control_cambio_id_cambio_seq OWNER TO postgres;

--
-- Name: control_cambio_id_cambio_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.control_cambio_id_cambio_seq OWNED BY public.control_cambio.id_cambio;


--
-- Name: propiedad_id_propiedad_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.propiedad_id_propiedad_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.propiedad_id_propiedad_seq OWNER TO postgres;

--
-- Name: propiedad_id_propiedad_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.propiedad_id_propiedad_seq OWNED BY public.propiedad.id_propiedad;


--
-- Name: proyecto_servicio_id_proyecto_servicio_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.proyecto_servicio_id_proyecto_servicio_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.proyecto_servicio_id_proyecto_servicio_seq OWNER TO postgres;

--
-- Name: proyecto_servicio_id_proyecto_servicio_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.proyecto_servicio_id_proyecto_servicio_seq OWNED BY public.proyecto_servicio.id_proyecto_servicio;


--
-- Name: servicio_id_servicio_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.servicio_id_servicio_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.servicio_id_servicio_seq OWNER TO postgres;

--
-- Name: servicio_id_servicio_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.servicio_id_servicio_seq OWNED BY public.servicio.id_servicio;


--
-- Name: articulo id_articulo; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.articulo ALTER COLUMN id_articulo SET DEFAULT nextval('public.articulo_id_articulo_seq'::regclass);


--
-- Name: control_cambio id_cambio; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.control_cambio ALTER COLUMN id_cambio SET DEFAULT nextval('public.control_cambio_id_cambio_seq'::regclass);


--
-- Name: propiedad id_propiedad; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.propiedad ALTER COLUMN id_propiedad SET DEFAULT nextval('public.propiedad_id_propiedad_seq'::regclass);


--
-- Name: proyecto_servicio id_proyecto_servicio; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.proyecto_servicio ALTER COLUMN id_proyecto_servicio SET DEFAULT nextval('public.proyecto_servicio_id_proyecto_servicio_seq'::regclass);


--
-- Name: servicio id_servicio; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.servicio ALTER COLUMN id_servicio SET DEFAULT nextval('public.servicio_id_servicio_seq'::regclass);


--
-- Name: articulo articulo_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.articulo
    ADD CONSTRAINT articulo_pkey PRIMARY KEY (id_articulo);


--
-- Name: cliente cliente_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.cliente
    ADD CONSTRAINT cliente_pkey PRIMARY KEY (documento);


--
-- Name: control_cambio control_cambio_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.control_cambio
    ADD CONSTRAINT control_cambio_pkey PRIMARY KEY (id_cambio);


--
-- Name: disenadora disenadora_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.disenadora
    ADD CONSTRAINT disenadora_pkey PRIMARY KEY (documento);


--
-- Name: fotografo fotografo_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.fotografo
    ADD CONSTRAINT fotografo_pkey PRIMARY KEY (documento);


--
-- Name: pago pago_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.pago
    ADD CONSTRAINT pago_pkey PRIMARY KEY (numero_factura);


--
-- Name: propiedad propiedad_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.propiedad
    ADD CONSTRAINT propiedad_pkey PRIMARY KEY (id_propiedad);


--
-- Name: proveedor proveedor_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.proveedor
    ADD CONSTRAINT proveedor_pkey PRIMARY KEY (nit);


--
-- Name: proyecto proyecto_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.proyecto
    ADD CONSTRAINT proyecto_pkey PRIMARY KEY (codigo);


--
-- Name: proyecto_servicio proyecto_servicio_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.proyecto_servicio
    ADD CONSTRAINT proyecto_servicio_pkey PRIMARY KEY (id_proyecto_servicio);


--
-- Name: servicio servicio_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.servicio
    ADD CONSTRAINT servicio_pkey PRIMARY KEY (id_servicio);


--
-- Name: articulo trg_articulo; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER trg_articulo AFTER INSERT OR DELETE OR UPDATE ON public.articulo FOR EACH ROW EXECUTE FUNCTION public.registrar_cambio();


--
-- Name: cliente trg_cliente; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER trg_cliente AFTER INSERT OR DELETE OR UPDATE ON public.cliente FOR EACH ROW EXECUTE FUNCTION public.registrar_cambio();


--
-- Name: disenadora trg_disenadora; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER trg_disenadora AFTER INSERT OR DELETE OR UPDATE ON public.disenadora FOR EACH ROW EXECUTE FUNCTION public.registrar_cambio();


--
-- Name: fotografo trg_fotografo; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER trg_fotografo AFTER INSERT OR DELETE OR UPDATE ON public.fotografo FOR EACH ROW EXECUTE FUNCTION public.registrar_cambio();


--
-- Name: pago trg_pago; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER trg_pago AFTER INSERT OR DELETE OR UPDATE ON public.pago FOR EACH ROW EXECUTE FUNCTION public.registrar_cambio();


--
-- Name: propiedad trg_propiedad; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER trg_propiedad AFTER INSERT OR DELETE OR UPDATE ON public.propiedad FOR EACH ROW EXECUTE FUNCTION public.registrar_cambio();


--
-- Name: proveedor trg_proveedor; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER trg_proveedor AFTER INSERT OR DELETE OR UPDATE ON public.proveedor FOR EACH ROW EXECUTE FUNCTION public.registrar_cambio();


--
-- Name: proyecto trg_proyecto; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER trg_proyecto AFTER INSERT OR DELETE OR UPDATE ON public.proyecto FOR EACH ROW EXECUTE FUNCTION public.registrar_cambio();


--
-- Name: proyecto_servicio trg_proyecto_servicio; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER trg_proyecto_servicio AFTER INSERT OR DELETE OR UPDATE ON public.proyecto_servicio FOR EACH ROW EXECUTE FUNCTION public.registrar_cambio();


--
-- Name: proyecto_servicio trg_recalcular_costo_proyecto; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER trg_recalcular_costo_proyecto AFTER INSERT OR DELETE OR UPDATE ON public.proyecto_servicio FOR EACH ROW EXECUTE FUNCTION public.fn_recalcular_costo_proyecto();


--
-- Name: servicio trg_servicio; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER trg_servicio AFTER INSERT OR DELETE OR UPDATE ON public.servicio FOR EACH ROW EXECUTE FUNCTION public.registrar_cambio();


--
-- Name: proyecto trg_validar_fechas_proyecto; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER trg_validar_fechas_proyecto BEFORE INSERT OR UPDATE OF fecha_solicitud, fecha_visita, fecha_inicio, fecha_fin ON public.proyecto FOR EACH ROW EXECUTE FUNCTION public.fn_validar_fechas_proyecto();


--
-- Name: pago trg_validar_pago_proyecto; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER trg_validar_pago_proyecto BEFORE INSERT OR UPDATE OF proyecto_codigo, monto, fecha ON public.pago FOR EACH ROW EXECUTE FUNCTION public.fn_validar_pago_proyecto();


--
-- Name: articulo articulo_id_proyecto_servicio_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.articulo
    ADD CONSTRAINT articulo_id_proyecto_servicio_fkey FOREIGN KEY (id_proyecto_servicio) REFERENCES public.proyecto_servicio(id_proyecto_servicio);


--
-- Name: articulo articulo_proveedor_nit_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.articulo
    ADD CONSTRAINT articulo_proveedor_nit_fkey FOREIGN KEY (proveedor_nit) REFERENCES public.proveedor(nit);


--
-- Name: pago pago_proyecto_codigo_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.pago
    ADD CONSTRAINT pago_proyecto_codigo_fkey FOREIGN KEY (proyecto_codigo) REFERENCES public.proyecto(codigo);


--
-- Name: propiedad propiedad_cliente_documento_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.propiedad
    ADD CONSTRAINT propiedad_cliente_documento_fkey FOREIGN KEY (cliente_documento) REFERENCES public.cliente(documento);


--
-- Name: proyecto proyecto_disenadora_documento_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.proyecto
    ADD CONSTRAINT proyecto_disenadora_documento_fkey FOREIGN KEY (disenadora_documento) REFERENCES public.disenadora(documento);


--
-- Name: proyecto proyecto_id_propiedad_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.proyecto
    ADD CONSTRAINT proyecto_id_propiedad_fkey FOREIGN KEY (id_propiedad) REFERENCES public.propiedad(id_propiedad);


--
-- Name: proyecto_servicio proyecto_servicio_fotografo_documento_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.proyecto_servicio
    ADD CONSTRAINT proyecto_servicio_fotografo_documento_fkey FOREIGN KEY (fotografo_documento) REFERENCES public.fotografo(documento);


--
-- Name: proyecto_servicio proyecto_servicio_id_servicio_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.proyecto_servicio
    ADD CONSTRAINT proyecto_servicio_id_servicio_fkey FOREIGN KEY (id_servicio) REFERENCES public.servicio(id_servicio);


--
-- Name: proyecto_servicio proyecto_servicio_proyecto_codigo_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.proyecto_servicio
    ADD CONSTRAINT proyecto_servicio_proyecto_codigo_fkey FOREIGN KEY (proyecto_codigo) REFERENCES public.proyecto(codigo);


--
-- Name: SCHEMA public; Type: ACL; Schema: -; Owner: postgres
--

REVOKE USAGE ON SCHEMA public FROM PUBLIC;


--
-- PostgreSQL database dump complete
--


