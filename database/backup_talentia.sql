--
-- PostgreSQL database dump
--

\restrict gwgkVv0X2mD5ETtHqRNqvUSwYgEj8UgFcvSMprd2Ci1j1ebJ8MTwUzxoM7y9Yu4

-- Dumped from database version 18.3
-- Dumped by pg_dump version 18.3

-- Started on 2026-07-21 16:29:49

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

DROP DATABASE db_talento_humano;
--
-- TOC entry 6390 (class 1262 OID 41406)
-- Name: db_talento_humano; Type: DATABASE; Schema: -; Owner: -
--

CREATE DATABASE db_talento_humano WITH TEMPLATE = template0 ENCODING = 'UTF8' LOCALE_PROVIDER = libc LOCALE = 'Spanish_Spain.1252';


\unrestrict gwgkVv0X2mD5ETtHqRNqvUSwYgEj8UgFcvSMprd2Ci1j1ebJ8MTwUzxoM7y9Yu4
\connect db_talento_humano
\restrict gwgkVv0X2mD5ETtHqRNqvUSwYgEj8UgFcvSMprd2Ci1j1ebJ8MTwUzxoM7y9Yu4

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
-- TOC entry 6391 (class 0 OID 0)
-- Dependencies: 6390
-- Name: DATABASE db_talento_humano; Type: COMMENT; Schema: -; Owner: -
--

COMMENT ON DATABASE db_talento_humano IS 'base de datos TFM';


SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- TOC entry 219 (class 1259 OID 41407)
-- Name: as_asistencia; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.as_asistencia (
    id_asasi bigint NOT NULL,
    id_sicom integer NOT NULL,
    id_sisuc integer NOT NULL,
    id_gecon integer NOT NULL,
    id_astas integer NOT NULL,
    id_ascph integer,
    fecha_asasi date NOT NULL,
    hora_asasi time without time zone NOT NULL,
    latitud_asasi numeric(12,9),
    longitud_asasi numeric(12,9),
    id_dispositivo character varying(50),
    ip_marca_asasi character varying(45),
    es_procesada_asasi boolean DEFAULT false,
    observacion_asasi character varying(250),
    usu_creacion character varying(255) NOT NULL,
    fecha_creacion timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    usu_modificacion character varying(255),
    fecha_modificacion timestamp without time zone,
    fecha_desde timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    fecha_hasta timestamp without time zone DEFAULT '2999-12-31 23:59:59'::timestamp without time zone NOT NULL
);


--
-- TOC entry 220 (class 1259 OID 41427)
-- Name: as_cab_hora_rota; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.as_cab_hora_rota (
    id_aschr integer NOT NULL,
    id_sicom integer NOT NULL,
    id_sisuc integer NOT NULL,
    observacion_aschr character varying(250),
    fecha_inici_aschr date NOT NULL,
    fecha_final_aschr date NOT NULL,
    estado_aschr character varying(3) DEFAULT 'BOR'::character varying,
    es_plantilla_aschr boolean DEFAULT false,
    usu_creacion character varying(255) NOT NULL,
    fecha_creacion timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    usu_modificacion character varying(255),
    fecha_modificacion timestamp without time zone,
    fecha_desde timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    fecha_hasta timestamp without time zone DEFAULT '2999-12-31 23:59:59'::timestamp without time zone NOT NULL
);


--
-- TOC entry 221 (class 1259 OID 41446)
-- Name: as_cab_perf_hora; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.as_cab_perf_hora (
    id_ascph integer NOT NULL,
    id_sicom integer NOT NULL,
    id_sisuc integer NOT NULL,
    nombre_ascph character varying(100) NOT NULL,
    genera_horas_extra_ascph boolean DEFAULT true,
    paga_nocturnidad_ascph boolean DEFAULT true,
    minutos_minimo_extra_ascph integer DEFAULT 31,
    usu_creacion character varying(255) NOT NULL,
    fecha_creacion timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    usu_modificacion character varying(255),
    fecha_modificacion timestamp without time zone,
    fecha_desde timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    fecha_hasta timestamp without time zone DEFAULT '2999-12-31 23:59:59'::timestamp without time zone NOT NULL
);


--
-- TOC entry 222 (class 1259 OID 41465)
-- Name: as_cab_resu_asis; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.as_cab_resu_asis (
    id_ascra bigint NOT NULL,
    id_sicom integer NOT NULL,
    id_sisuc integer NOT NULL,
    id_notro integer NOT NULL,
    id_aseas integer NOT NULL,
    fecha_inici_ascra date NOT NULL,
    fecha_final_ascra date NOT NULL,
    descripcion_ascra character varying(250),
    total_empleados_ascra integer DEFAULT 0,
    es_calculo_final_ascra boolean DEFAULT false,
    usu_creacion character varying(255) NOT NULL,
    fecha_creacion timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    usu_modificacion character varying(255),
    fecha_modificacion timestamp without time zone,
    fecha_desde timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    fecha_hasta timestamp without time zone DEFAULT '2999-12-31 23:59:59'::timestamp without time zone NOT NULL
);


--
-- TOC entry 223 (class 1259 OID 41486)
-- Name: as_det_empl_rota; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.as_det_empl_rota (
    id_asder bigint NOT NULL,
    id_sicom integer NOT NULL,
    id_sisuc integer NOT NULL,
    id_asdpr bigint NOT NULL,
    id_gecon integer NOT NULL,
    prioridad_asder integer DEFAULT 1,
    estado_asder character varying(3) DEFAULT 'ACT'::character varying,
    observacion_asder character varying(250),
    usu_creacion character varying(255) NOT NULL,
    fecha_creacion timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    usu_modificacion character varying(255),
    fecha_modificacion timestamp without time zone,
    fecha_desde timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    fecha_hasta timestamp without time zone DEFAULT '2999-12-31 23:59:59'::timestamp without time zone NOT NULL
);


--
-- TOC entry 224 (class 1259 OID 41505)
-- Name: as_det_hora_perf; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.as_det_hora_perf (
    id_asdhp bigint NOT NULL,
    id_sicom integer NOT NULL,
    id_sisuc integer NOT NULL,
    id_ascph integer NOT NULL,
    id_astho integer NOT NULL,
    hora_inicia_asdhp time without time zone NOT NULL,
    hora_final_asdhp time without time zone NOT NULL,
    prioridad_asdhp integer DEFAULT 1,
    usu_creacion character varying(255) NOT NULL,
    fecha_creacion timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    usu_modificacion character varying(255),
    fecha_modificacion timestamp without time zone,
    fecha_desde timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    fecha_hasta timestamp without time zone DEFAULT '2999-12-31 23:59:59'::timestamp without time zone NOT NULL
);


--
-- TOC entry 225 (class 1259 OID 41525)
-- Name: as_det_perf_rota; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.as_det_perf_rota (
    id_asdpr bigint NOT NULL,
    id_sicom integer NOT NULL,
    id_sisuc integer NOT NULL,
    id_aschr integer NOT NULL,
    id_rhemp integer NOT NULL,
    orden_aschr integer DEFAULT 1,
    es_lider_grupo boolean DEFAULT false,
    usu_creacion character varying(255) NOT NULL,
    fecha_creacion timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    usu_modificacion character varying(255),
    fecha_modificacion timestamp without time zone,
    fecha_desde timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    fecha_hasta timestamp without time zone DEFAULT '2999-12-31 23:59:59'::timestamp without time zone NOT NULL
);


--
-- TOC entry 226 (class 1259 OID 41544)
-- Name: as_det_resu_asis; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.as_det_resu_asis (
    id_asdra bigint NOT NULL,
    id_sicom integer NOT NULL,
    id_sisuc integer NOT NULL,
    id_ascra bigint NOT NULL,
    id_gecon integer NOT NULL,
    id_ascph integer,
    id_astho integer,
    id_rhcar integer,
    id_aseas integer,
    cantidad_hora_asdra numeric(13,2) DEFAULT 0.00,
    valor_hora_asdra numeric(13,4) DEFAULT 0.00,
    valor_total_asdra numeric(13,2) DEFAULT 0.00,
    es_descuento_asdra boolean DEFAULT false,
    observacion_asdra character varying(250),
    usu_creacion character varying(255) NOT NULL,
    fecha_creacion timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    usu_modificacion character varying(255),
    fecha_modificacion timestamp without time zone,
    fecha_desde timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    fecha_hasta timestamp without time zone DEFAULT '2999-12-31 23:59:59'::timestamp without time zone NOT NULL,
    procesado_asrai boolean DEFAULT false,
    id_nocro_asrai bigint,
    fecha_proceso_nomina timestamp without time zone
);


--
-- TOC entry 227 (class 1259 OID 41565)
-- Name: as_deta_dia_perf; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.as_deta_dia_perf (
    id_asddp integer NOT NULL,
    id_sicom integer NOT NULL,
    id_sisuc integer NOT NULL,
    id_ascph integer NOT NULL,
    id_gedse integer NOT NULL,
    es_dia_laboral_asddp boolean DEFAULT true,
    aplica_recargo_noct_asddp boolean DEFAULT true,
    usu_creacion character varying(255) NOT NULL,
    fecha_creacion timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    usu_modificacion character varying(255),
    fecha_modificacion timestamp without time zone,
    fecha_desde timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    fecha_hasta timestamp without time zone DEFAULT '2999-12-31 23:59:59'::timestamp without time zone NOT NULL
);


--
-- TOC entry 228 (class 1259 OID 41584)
-- Name: as_estado_asisten; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.as_estado_asisten (
    id_aseas integer NOT NULL,
    id_sicom integer NOT NULL,
    id_sisuc integer NOT NULL,
    nombre_aseas character varying(100) NOT NULL,
    genera_alerta_aseas boolean DEFAULT false,
    afecta_puntualidad_aseas boolean DEFAULT false,
    color_hex_aseas character varying(7) DEFAULT '#28a745'::character varying,
    icono_aseas character varying(50),
    usu_creacion character varying(255) NOT NULL,
    fecha_creacion timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    usu_modificacion character varying(255),
    fecha_modificacion timestamp without time zone,
    fecha_desde timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    fecha_hasta timestamp without time zone DEFAULT '2999-12-31 23:59:59'::timestamp without time zone NOT NULL
);


--
-- TOC entry 229 (class 1259 OID 41603)
-- Name: as_tipo_asistenc; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.as_tipo_asistenc (
    id_astas integer NOT NULL,
    id_sicom integer NOT NULL,
    id_sisuc integer NOT NULL,
    nombre_astas character varying(100) NOT NULL,
    sentido_astas integer DEFAULT 1,
    es_tiempo_alimentacion boolean DEFAULT false,
    exige_ubicacion_astas boolean DEFAULT false,
    usu_creacion character varying(255) NOT NULL,
    fecha_creacion timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    usu_modificacion character varying(255),
    fecha_modificacion timestamp without time zone,
    fecha_desde timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    fecha_hasta timestamp without time zone DEFAULT '2999-12-31 23:59:59'::timestamp without time zone NOT NULL,
    CONSTRAINT ck_astas_sentido CHECK ((sentido_astas = ANY (ARRAY[1, '-1'::integer, 0])))
);


--
-- TOC entry 230 (class 1259 OID 41623)
-- Name: as_tipo_hora; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.as_tipo_hora (
    id_astho integer NOT NULL,
    id_sicom integer NOT NULL,
    id_sisuc integer NOT NULL,
    id_norub integer,
    nombre_astho character varying(100) NOT NULL,
    codigo_astho character varying(10),
    recargo_astho numeric(5,2) DEFAULT 0.00,
    es_hora_base_astho boolean DEFAULT false,
    usu_creacion character varying(255) NOT NULL,
    fecha_creacion timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    usu_modificacion character varying(255),
    fecha_modificacion timestamp without time zone,
    fecha_desde timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    fecha_hasta timestamp without time zone DEFAULT '2999-12-31 23:59:59'::timestamp without time zone NOT NULL
);


--
-- TOC entry 364 (class 1259 OID 57527)
-- Name: co_cab_comprobante; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.co_cab_comprobante (
    id_cocom bigint NOT NULL,
    id_sicom integer NOT NULL,
    numero_cocom character varying(30) NOT NULL,
    fecha_cocom date NOT NULL,
    concepto_cocom character varying(500),
    estado_cocom character(1),
    origen_cocom character varying(20),
    id_origen bigint,
    total_debe_cocom numeric(15,2),
    total_haber_cocom numeric(15,2),
    fecha_desde timestamp without time zone NOT NULL,
    fecha_hasta timestamp without time zone NOT NULL,
    id_cocom_reverso bigint,
    es_reverso_cocom boolean DEFAULT false,
    usu_creacion character varying(255) NOT NULL,
    fecha_creacion timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    usu_modificacion character varying(255),
    fecha_modificacion timestamp without time zone
);


--
-- TOC entry 361 (class 1259 OID 57512)
-- Name: co_centro_costo; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.co_centro_costo (
    id_cocco bigint NOT NULL,
    id_sicom integer NOT NULL,
    codigo_cocco character varying(20) NOT NULL,
    nombre_cocco character varying(200) NOT NULL,
    descripcion_cocco character varying(500),
    fecha_desde timestamp without time zone NOT NULL,
    fecha_hasta timestamp without time zone NOT NULL,
    usu_creacion character varying(255) DEFAULT 'admin'::character varying NOT NULL,
    fecha_creacion timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    usu_modificacion character varying(255),
    fecha_modificacion timestamp without time zone
);


--
-- TOC entry 366 (class 1259 OID 57541)
-- Name: co_det_comprobante; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.co_det_comprobante (
    id_codco bigint NOT NULL,
    id_sicom integer NOT NULL,
    id_cocom bigint NOT NULL,
    id_copcu bigint NOT NULL,
    id_cocco bigint,
    debe_codco numeric(15,2) DEFAULT 0,
    haber_codco numeric(15,2) DEFAULT 0,
    referencia_codco character varying(500),
    fecha_desde timestamp without time zone NOT NULL,
    fecha_hasta timestamp without time zone NOT NULL,
    usu_creacion character varying(255) DEFAULT 'admin'::character varying NOT NULL,
    fecha_creacion timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    usu_modificacion character varying(255),
    fecha_modificacion timestamp without time zone
);


--
-- TOC entry 360 (class 1259 OID 57498)
-- Name: co_periodo; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.co_periodo (
    id_coper bigint NOT NULL,
    id_sicom integer NOT NULL,
    anio_coper integer NOT NULL,
    mes_coper integer NOT NULL,
    estado_coper character(1) NOT NULL,
    fecha_inicio_coper date NOT NULL,
    fecha_fin_coper date NOT NULL,
    fecha_desde timestamp without time zone NOT NULL,
    fecha_hasta timestamp without time zone NOT NULL,
    usu_creacion character varying(255) DEFAULT 'admin'::character varying NOT NULL,
    fecha_creacion timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    usu_modificacion character varying(255),
    fecha_modificacion timestamp without time zone
);


--
-- TOC entry 358 (class 1259 OID 57483)
-- Name: co_plan_cuenta; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.co_plan_cuenta (
    id_copcu bigint NOT NULL,
    id_sicom integer NOT NULL,
    codigo_copcu character varying(30) NOT NULL,
    nombre_copcu character varying(200) NOT NULL,
    nivel_copcu integer NOT NULL,
    tipo_copcu character(1) NOT NULL,
    acepta_movimiento_copcu boolean NOT NULL,
    id_padre_copcu bigint,
    usu_creacion character varying(50),
    fecha_creacion timestamp without time zone,
    usu_modificacion character varying(50),
    fecha_modificacion timestamp without time zone,
    fecha_desde timestamp without time zone NOT NULL,
    fecha_hasta timestamp without time zone NOT NULL
);


--
-- TOC entry 368 (class 1259 OID 57557)
-- Name: co_plantilla_contable; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.co_plantilla_contable (
    id_copla bigint NOT NULL,
    id_sicom integer NOT NULL,
    codigo_copla character varying(30),
    nombre_copla character varying(200),
    origen_copla character varying(30),
    activa_copla boolean,
    fecha_desde timestamp without time zone NOT NULL,
    fecha_hasta timestamp without time zone NOT NULL,
    usu_creacion character varying(255) DEFAULT 'admin'::character varying NOT NULL,
    fecha_creacion timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    usu_modificacion character varying(255),
    fecha_modificacion timestamp without time zone
);


--
-- TOC entry 370 (class 1259 OID 57567)
-- Name: co_plantilla_detalle; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.co_plantilla_detalle (
    id_copld bigint NOT NULL,
    id_sicom integer NOT NULL,
    id_copla bigint NOT NULL,
    id_norub integer NOT NULL,
    id_cuenta_debe bigint NOT NULL,
    id_cuenta_haber bigint NOT NULL,
    id_cocco bigint,
    fecha_desde timestamp without time zone NOT NULL,
    fecha_hasta timestamp without time zone NOT NULL,
    usu_creacion character varying(255) DEFAULT 'admin'::character varying NOT NULL,
    fecha_creacion timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    usu_modificacion character varying(255),
    fecha_modificacion timestamp without time zone
);


--
-- TOC entry 231 (class 1259 OID 41641)
-- Name: seq_ge_contacto; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.seq_ge_contacto
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 20;


--
-- TOC entry 232 (class 1259 OID 41642)
-- Name: ge_contacto; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.ge_contacto (
    id_gecon integer DEFAULT nextval('public.seq_ge_contacto'::regclass) NOT NULL,
    id_sicom integer NOT NULL,
    id_sisuc integer NOT NULL,
    identificac_gecon character varying(20) NOT NULL,
    nombre_gecon character varying(100) NOT NULL,
    apellido_gecon character varying(100) NOT NULL,
    nombr_compl_gecon character varying(255) GENERATED ALWAYS AS ((((nombre_gecon)::text || ' '::text) || (apellido_gecon)::text)) STORED,
    fecha_nacim_gecon date,
    id_gegen integer,
    id_geeci integer,
    fecha_ingre_gecon date NOT NULL,
    fecha_salid_gecon date,
    sueldo_gecon numeric(13,2) DEFAULT 0.00,
    id_rheem integer,
    id_rhtco integer,
    id_rhcar integer,
    id_rheor integer,
    id_notro integer,
    id_rhtem integer,
    id_rhseg integer,
    id_gefpg integer,
    id_ascph integer,
    alterno_gecon character varying(50),
    id_rhtit integer,
    id_rhcon integer,
    porce_disca_gecon numeric(5,2) DEFAULT 0.00,
    telefono_gecon character varying(50),
    correo_gecon character varying(100),
    id_gelge integer,
    sector_gecon character varying(100),
    foto_gecon text,
    id_siusu integer,
    id_rhcsa integer,
    fecha_siste_gecon timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    usu_creacion character varying(255) NOT NULL,
    fecha_creacion timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    usu_modificacion character varying(255),
    fecha_modificacion timestamp without time zone,
    fecha_desde timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    fecha_hasta timestamp without time zone DEFAULT '2999-12-31 23:59:59'::timestamp without time zone NOT NULL,
    movil_gecon character varying(50),
    calle_gecon character varying(255)
);


--
-- TOC entry 233 (class 1259 OID 41666)
-- Name: ge_dia_semana; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.ge_dia_semana (
    id_gedse integer NOT NULL,
    id_sicom integer NOT NULL,
    id_sisuc integer NOT NULL,
    nombre_gedse character varying(30) NOT NULL,
    numero_dia_gedse integer NOT NULL,
    es_laboral_gedse boolean DEFAULT true,
    usu_creacion character varying(255) NOT NULL,
    fecha_creacion timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    usu_modificacion character varying(255),
    fecha_modificacion timestamp without time zone,
    fecha_desde timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    fecha_hasta timestamp without time zone DEFAULT '2999-12-31 23:59:59'::timestamp without time zone NOT NULL,
    CONSTRAINT ck_gedse_rango CHECK (((numero_dia_gedse >= 1) AND (numero_dia_gedse <= 7)))
);


--
-- TOC entry 234 (class 1259 OID 41685)
-- Name: ge_estado_civil; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.ge_estado_civil (
    id_geeci integer NOT NULL,
    id_sicom integer NOT NULL,
    id_sisuc integer NOT NULL,
    nombre_geeci character varying(50) NOT NULL,
    codigo_geeci character varying(5),
    activo_geeci boolean DEFAULT true,
    usu_creacion character varying(255) NOT NULL,
    fecha_creacion timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    usu_modificacion character varying(255),
    fecha_modificacion timestamp without time zone,
    fecha_desde timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    fecha_hasta timestamp without time zone DEFAULT '2999-12-31 23:59:59'::timestamp without time zone NOT NULL
);


--
-- TOC entry 235 (class 1259 OID 41702)
-- Name: ge_forma_pago; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.ge_forma_pago (
    id_gefpg integer NOT NULL,
    id_sicom integer NOT NULL,
    id_sisuc integer NOT NULL,
    nombre_gefpg character varying(50) NOT NULL,
    codigo_gefpg character varying(10),
    requiere_banco_gefpg boolean DEFAULT false,
    genera_archivo_gefpg boolean DEFAULT false,
    activo_gefpg boolean DEFAULT true,
    usu_creacion character varying(255) NOT NULL,
    fecha_creacion timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    usu_modificacion character varying(255),
    fecha_modificacion timestamp without time zone,
    fecha_desde timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    fecha_hasta timestamp without time zone DEFAULT '2999-12-31 23:59:59'::timestamp without time zone NOT NULL
);


--
-- TOC entry 236 (class 1259 OID 41721)
-- Name: ge_genero; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.ge_genero (
    id_gegen integer NOT NULL,
    id_sicom integer NOT NULL,
    id_sisuc integer NOT NULL,
    nombre_gegen character varying(50) NOT NULL,
    codigo_gegen character varying(5),
    activo_gegen boolean DEFAULT true,
    usu_creacion character varying(255) NOT NULL,
    fecha_creacion timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    usu_modificacion character varying(255),
    fecha_modificacion timestamp without time zone,
    fecha_desde timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    fecha_hasta timestamp without time zone DEFAULT '2999-12-31 23:59:59'::timestamp without time zone NOT NULL
);


--
-- TOC entry 237 (class 1259 OID 41738)
-- Name: ge_lugar_geograf; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.ge_lugar_geograf (
    id_gelge integer NOT NULL,
    id_sicom integer NOT NULL,
    id_lugar_id_gelge integer,
    nombre_gelge character varying(100) NOT NULL,
    codigo_gelge character varying(20),
    nivel_gelge integer DEFAULT 1,
    usu_creacion character varying(255) NOT NULL,
    fecha_creacion timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    usu_modificacion character varying(255),
    fecha_modificacion timestamp without time zone,
    fecha_desde timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    fecha_hasta timestamp without time zone DEFAULT '2999-12-31 23:59:59'::timestamp without time zone NOT NULL,
    id_sisuc integer
);


--
-- TOC entry 351 (class 1259 OID 57445)
-- Name: no_acumulado_provision; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.no_acumulado_provision (
    id_noacp bigint NOT NULL,
    id_gecon integer NOT NULL,
    id_sicom integer NOT NULL,
    anio_noacp integer NOT NULL,
    decimo_tercero_noacp numeric(15,2),
    decimo_cuarto_noacp numeric(15,2),
    fondo_reserva_noacp numeric(15,2),
    fecha_desde timestamp without time zone NOT NULL,
    fecha_hasta timestamp without time zone NOT NULL,
    usu_creacion character varying(255) DEFAULT 'admin'::character varying NOT NULL,
    fecha_creacion timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    usu_modificacion character varying(255),
    fecha_modificacion timestamp without time zone
);


--
-- TOC entry 334 (class 1259 OID 49315)
-- Name: no_asiento_nomina; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.no_asiento_nomina (
    id_noasi bigint NOT NULL,
    id_sicom integer NOT NULL,
    fecha_hasta timestamp without time zone NOT NULL,
    id_nopro bigint NOT NULL,
    id_cocas bigint,
    estado_noasi character varying(3),
    fecha_generacion timestamp without time zone
);


--
-- TOC entry 325 (class 1259 OID 49162)
-- Name: no_cab_prestamo; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.no_cab_prestamo (
    id_nocpr bigint NOT NULL,
    id_sicom integer NOT NULL,
    id_sisuc integer NOT NULL,
    id_gecon integer NOT NULL,
    id_norub integer NOT NULL,
    fecha_prestamo_nocpr date NOT NULL,
    valor_prestamo_nocpr numeric(13,2) NOT NULL,
    numero_cuotas_nocpr integer NOT NULL,
    valor_cuota_nocpr numeric(13,2) NOT NULL,
    saldo_pendiente_nocpr numeric(13,2) NOT NULL,
    observacion_nocpr character varying(250),
    estado_nocpr character varying(3) DEFAULT 'ACT'::character varying,
    usu_creacion character varying(255) NOT NULL,
    fecha_creacion timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    usu_modificacion character varying(255),
    fecha_modificacion timestamp without time zone,
    fecha_desde timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    fecha_hasta timestamp without time zone DEFAULT '2999-12-31 23:59:59'::timestamp without time zone NOT NULL,
    descontar_en_nomina_nocpr boolean DEFAULT true,
    estado_cobranza_nocpr character varying(3),
    estado_aprobacion_nocpr character varying(3) DEFAULT 'PEN'::character varying,
    usuario_aprobacion_nocpr character varying(50),
    fecha_aprobacion_nocpr timestamp without time zone,
    observacion_aprobacion_nocpr character varying(500)
);


--
-- TOC entry 238 (class 1259 OID 41754)
-- Name: no_cab_rubr_fijo; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.no_cab_rubr_fijo (
    id_nocrf bigint NOT NULL,
    id_sicom integer NOT NULL,
    id_sisuc integer NOT NULL,
    id_gecon integer NOT NULL,
    descripcion_nocrf character varying(250),
    estado_nocrf character varying(3) DEFAULT 'ACT'::character varying,
    fecha_siste_nocrf date DEFAULT CURRENT_DATE,
    usu_creacion character varying(255) NOT NULL,
    fecha_creacion timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    usu_modificacion character varying(255),
    fecha_modificacion timestamp without time zone,
    fecha_desde timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    fecha_hasta timestamp without time zone DEFAULT '2999-12-31 23:59:59'::timestamp without time zone NOT NULL
);


--
-- TOC entry 239 (class 1259 OID 41772)
-- Name: no_cabece_report; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.no_cabece_report (
    id_nocre bigint NOT NULL,
    id_sicom integer NOT NULL,
    id_sisuc integer NOT NULL,
    nombre_nocre character varying(100) NOT NULL,
    descripcion_nocre character varying(250),
    tipo_repor_nocre character varying(10),
    estado_nocre character varying(3) DEFAULT 'ACT'::character varying,
    usu_creacion character varying(255) NOT NULL,
    fecha_creacion timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    usu_modificacion character varying(255),
    fecha_modificacion timestamp without time zone,
    fecha_desde timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    fecha_hasta timestamp without time zone DEFAULT '2999-12-31 23:59:59'::timestamp without time zone NOT NULL
);


--
-- TOC entry 240 (class 1259 OID 41789)
-- Name: no_cabecera_rol; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.no_cabecera_rol (
    id_nocro bigint NOT NULL,
    id_sicom integer NOT NULL,
    id_sisuc integer NOT NULL,
    id_notro integer NOT NULL,
    id_noest integer NOT NULL,
    fecha_inici_nocro date NOT NULL,
    fecha_final_nocro date NOT NULL,
    total_ingresos_nocro numeric(15,2) DEFAULT 0.00,
    total_egresos_nocro numeric(15,2) DEFAULT 0.00,
    total_neto_nocro numeric(15,2) DEFAULT 0.00,
    cantidad_empleados_nocro integer DEFAULT 0,
    observacion_nocro character varying(250),
    usu_creacion character varying(255) NOT NULL,
    fecha_creacion timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    usu_modificacion character varying(255),
    fecha_modificacion timestamp without time zone,
    fecha_desde timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    fecha_hasta timestamp without time zone DEFAULT '2999-12-31 23:59:59'::timestamp without time zone NOT NULL,
    id_noesr integer,
    id_cocom bigint,
    estado_contable_nocro character(1)
);


--
-- TOC entry 326 (class 1259 OID 49207)
-- Name: no_det_prestamo; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.no_det_prestamo (
    id_nodpr bigint NOT NULL,
    id_sicom integer NOT NULL,
    id_sisuc integer NOT NULL,
    id_nocpr bigint NOT NULL,
    numero_cuota_nodpr integer NOT NULL,
    fecha_vencimiento_nodpr date NOT NULL,
    valor_cuota_nodpr numeric(13,2) NOT NULL,
    valor_pagado_nodpr numeric(13,2) DEFAULT 0,
    saldo_nodpr numeric(13,2) DEFAULT 0,
    fecha_pago_nodpr date,
    observacion_nodpr character varying(250),
    estado_nodpr character varying(3) DEFAULT 'PEN'::character varying,
    usu_creacion character varying(255) NOT NULL,
    fecha_creacion timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    usu_modificacion character varying(255),
    fecha_modificacion timestamp without time zone,
    fecha_desde timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    fecha_hasta timestamp without time zone DEFAULT '2999-12-31 23:59:59'::timestamp without time zone NOT NULL,
    id_nodrr bigint,
    id_nocro_proceso bigint
);


--
-- TOC entry 333 (class 1259 OID 49303)
-- Name: no_det_resultado_nomina; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.no_det_resultado_nomina (
    id_nodrn bigint NOT NULL,
    id_sicom integer NOT NULL,
    fecha_hasta timestamp without time zone NOT NULL,
    id_norna bigint NOT NULL,
    id_norub integer NOT NULL,
    valor_ingreso numeric(13,2),
    valor_egreso numeric(13,2),
    formula_aplicada character varying(500),
    origen_nodrn character varying(10)
);


--
-- TOC entry 241 (class 1259 OID 41812)
-- Name: no_det_rubr_fijo; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.no_det_rubr_fijo (
    id_nodrf bigint NOT NULL,
    id_sicom integer NOT NULL,
    id_sisuc integer NOT NULL,
    id_nocrf bigint NOT NULL,
    id_norub integer NOT NULL,
    valor_nodrf numeric(13,2) DEFAULT 0.00 NOT NULL,
    observacion_nodrf character varying(250),
    usu_creacion character varying(255) NOT NULL,
    fecha_creacion timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    usu_modificacion character varying(255),
    fecha_modificacion timestamp without time zone,
    fecha_desde timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    fecha_hasta timestamp without time zone DEFAULT '2999-12-31 23:59:59'::timestamp without time zone NOT NULL
);


--
-- TOC entry 242 (class 1259 OID 41831)
-- Name: no_deta_rol_empl; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.no_deta_rol_empl (
    id_nodre bigint NOT NULL,
    id_sicom integer NOT NULL,
    id_sisuc integer NOT NULL,
    id_nocro bigint NOT NULL,
    id_gecon integer NOT NULL,
    id_rheor integer,
    id_gefpg integer,
    id_rheem integer,
    id_rhseg integer,
    id_rhtem integer,
    id_rhtco integer,
    total_ingresos_nodre numeric(13,2) DEFAULT 0.00,
    total_egresos_nodre numeric(13,2) DEFAULT 0.00,
    total_neto_nodre numeric(13,2) DEFAULT 0.00,
    usu_creacion character varying(255) NOT NULL,
    fecha_creacion timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    usu_modificacion character varying(255),
    fecha_modificacion timestamp without time zone,
    fecha_desde timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    fecha_hasta timestamp without time zone DEFAULT '2999-12-31 23:59:59'::timestamp without time zone NOT NULL,
    base_iess_nodre numeric(13,2) DEFAULT 0,
    aporte_iess_nodre numeric(13,2) DEFAULT 0,
    base_renta_nodre numeric(13,2) DEFAULT 0,
    impuesto_renta_nodre numeric(13,2) DEFAULT 0,
    fondo_reserva_nodre numeric(13,2) DEFAULT 0,
    decimo_tercero_nodre numeric(13,2) DEFAULT 0,
    decimo_cuarto_nodre numeric(13,2) DEFAULT 0,
    total_provisiones_nodre numeric(13,2) DEFAULT 0,
    observacion_calculo_nodre character varying(500),
    dias_laborados_nodre numeric(5,2),
    horas_extra_nodre numeric(8,2),
    horas_atraso_nodre numeric(8,2)
);


--
-- TOC entry 243 (class 1259 OID 41851)
-- Name: no_deta_rol_rubr; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.no_deta_rol_rubr (
    id_nodrr bigint NOT NULL,
    id_sicom integer NOT NULL,
    id_sisuc integer NOT NULL,
    id_nodre bigint NOT NULL,
    id_norub integer NOT NULL,
    cantidad_nodrr numeric(13,2) DEFAULT 1,
    valor_nodrr numeric(13,2) DEFAULT 0 NOT NULL,
    tipo_mov_nodrr character varying(1),
    orden_nodrr integer,
    usu_creacion character varying(255) NOT NULL,
    fecha_creacion timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    usu_modificacion character varying(255),
    fecha_modificacion timestamp without time zone,
    fecha_desde timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    fecha_hasta timestamp without time zone DEFAULT '2999-12-31 23:59:59'::timestamp without time zone NOT NULL,
    valor_unitario_nodrr numeric(13,6) DEFAULT 0,
    observacion_nodrr character varying(1000),
    formula_aplicada_nodrr text,
    variable_resultado_nodrr character varying(50)
);


--
-- TOC entry 244 (class 1259 OID 41871)
-- Name: no_detall_report; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.no_detall_report (
    id_nodre bigint NOT NULL,
    id_sicom integer NOT NULL,
    id_sisuc integer NOT NULL,
    id_nocre bigint NOT NULL,
    id_norub integer NOT NULL,
    orden_nodre integer DEFAULT 0,
    etiqueta_nodre character varying(50),
    mostrar_total_nodre boolean DEFAULT true,
    usu_creacion character varying(255) NOT NULL,
    fecha_creacion timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    usu_modificacion character varying(255),
    fecha_modificacion timestamp without time zone,
    fecha_desde timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    fecha_hasta timestamp without time zone DEFAULT '2999-12-31 23:59:59'::timestamp without time zone NOT NULL
);


--
-- TOC entry 346 (class 1259 OID 57394)
-- Name: no_estado_rol; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.no_estado_rol (
    id_noesr integer NOT NULL,
    id_sicom integer NOT NULL,
    codigo_noesr character varying(30) NOT NULL,
    nombre_noesr character varying(100) NOT NULL,
    usu_creacion character varying(50) NOT NULL,
    fecha_creacion timestamp without time zone NOT NULL,
    usu_modificacion character varying(50),
    fecha_modificacion timestamp without time zone,
    fecha_desde timestamp without time zone NOT NULL,
    fecha_hasta timestamp without time zone NOT NULL
);


--
-- TOC entry 245 (class 1259 OID 41890)
-- Name: no_estado_rubro; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.no_estado_rubro (
    id_noeru integer NOT NULL,
    id_sicom integer NOT NULL,
    id_sisuc integer NOT NULL,
    nombre_noeru character varying(50) NOT NULL,
    permite_calculo_noeru boolean DEFAULT true,
    solo_lectura_noeru boolean DEFAULT false,
    color_hex_noeru character varying(7) DEFAULT '#343a40'::character varying,
    usu_creacion character varying(255) NOT NULL,
    fecha_creacion timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    usu_modificacion character varying(255),
    fecha_modificacion timestamp without time zone,
    fecha_desde timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    fecha_hasta timestamp without time zone DEFAULT '2999-12-31 23:59:59'::timestamp without time zone NOT NULL
);


--
-- TOC entry 246 (class 1259 OID 41909)
-- Name: no_forma_calculo; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.no_forma_calculo (
    id_nofca integer NOT NULL,
    id_sicom integer NOT NULL,
    id_sisuc integer NOT NULL,
    nombre_nofca character varying(100) NOT NULL,
    codigo_tecnico_nofca character varying(20) NOT NULL,
    usu_creacion character varying(255) NOT NULL,
    fecha_creacion timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    usu_modificacion character varying(255),
    fecha_modificacion timestamp without time zone,
    fecha_desde timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    fecha_hasta timestamp without time zone DEFAULT '2999-12-31 23:59:59'::timestamp without time zone NOT NULL,
    codigo_nofca character varying(30)
);


--
-- TOC entry 342 (class 1259 OID 49370)
-- Name: no_log_calculo; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.no_log_calculo (
    id_nolog bigint NOT NULL,
    id_sicom integer NOT NULL,
    fecha_hasta timestamp without time zone NOT NULL,
    id_nopro bigint NOT NULL,
    id_gecon integer,
    nivel_nolog character varying(10),
    mensaje_nolog text,
    usu_creacion character varying(50),
    fecha_creacion timestamp without time zone,
    fecha_desde timestamp without time zone
);


--
-- TOC entry 335 (class 1259 OID 49324)
-- Name: no_novedad_importada; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.no_novedad_importada (
    id_nonov bigint NOT NULL,
    id_sicom integer NOT NULL,
    fecha_hasta timestamp without time zone NOT NULL,
    id_nopro bigint NOT NULL,
    cedula_nonov character varying(20),
    tipo_nonov character varying(20),
    cantidad_nonov numeric(13,2),
    valor_nonov numeric(13,2),
    observacion_nonov character varying(500)
);


--
-- TOC entry 327 (class 1259 OID 49246)
-- Name: no_pago_prestamo; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.no_pago_prestamo (
    id_noppr bigint NOT NULL,
    id_sicom integer NOT NULL,
    id_sisuc integer NOT NULL,
    id_nodpr bigint NOT NULL,
    fecha_pago_noppr date NOT NULL,
    valor_pago_noppr numeric(13,2) NOT NULL,
    observacion_noppr character varying(250),
    usu_creacion character varying(255) NOT NULL,
    fecha_creacion timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    usu_modificacion character varying(255),
    fecha_modificacion timestamp without time zone,
    fecha_desde timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    fecha_hasta timestamp without time zone DEFAULT '2999-12-31 23:59:59'::timestamp without time zone NOT NULL,
    origen_noppr character varying(3) DEFAULT 'MAN'::character varying NOT NULL,
    id_documento_origen bigint
);


--
-- TOC entry 343 (class 1259 OID 49383)
-- Name: no_parametro_nomina; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.no_parametro_nomina (
    id_nopar bigint NOT NULL,
    id_sicom integer NOT NULL,
    fecha_hasta timestamp without time zone NOT NULL,
    codigo_nopar character varying(50) NOT NULL,
    nombre_nopar character varying(200) NOT NULL,
    valor_nopar numeric(15,6),
    descripcion_nopar character varying(500),
    estado_nopar character varying(3) NOT NULL,
    usu_creacion character varying(50),
    fecha_creacion timestamp without time zone,
    usu_modificacion character varying(50),
    fecha_modificacion timestamp without time zone,
    fecha_desde timestamp without time zone
);


--
-- TOC entry 331 (class 1259 OID 49281)
-- Name: no_proceso_nomina; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.no_proceso_nomina (
    id_nopro bigint NOT NULL,
    id_sicom integer NOT NULL,
    fecha_hasta timestamp without time zone NOT NULL,
    periodo_anio integer NOT NULL,
    periodo_mes integer NOT NULL,
    fecha_ejecucion timestamp without time zone NOT NULL,
    estado_nopro character varying(3) NOT NULL,
    total_empleados integer,
    total_ingresos numeric(13,2),
    total_egresos numeric(13,2),
    total_neto numeric(13,2),
    usu_creacion character varying(50),
    fecha_creacion timestamp without time zone,
    usu_modificacion character varying(50),
    fecha_modificacion timestamp without time zone,
    fecha_desde timestamp without time zone
);


--
-- TOC entry 332 (class 1259 OID 49293)
-- Name: no_resultado_nomina; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.no_resultado_nomina (
    id_norna bigint NOT NULL,
    id_sicom integer NOT NULL,
    fecha_hasta timestamp without time zone NOT NULL,
    id_nopro bigint NOT NULL,
    id_gecon integer NOT NULL,
    ingresos_norna numeric(13,2),
    egresos_norna numeric(13,2),
    provisiones_norna numeric(13,2),
    neto_norna numeric(13,2),
    estado_norna character varying(3),
    usu_creacion character varying(50),
    fecha_creacion timestamp without time zone,
    usu_modificacion character varying(50),
    fecha_modificacion timestamp without time zone,
    fecha_desde timestamp without time zone
);


--
-- TOC entry 247 (class 1259 OID 41926)
-- Name: no_rubro; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.no_rubro (
    id_norub integer NOT NULL,
    id_sicom integer NOT NULL,
    id_sisuc integer NOT NULL,
    id_notru integer NOT NULL,
    id_nofca integer NOT NULL,
    id_noeru integer NOT NULL,
    nombre_norub character varying(100) NOT NULL,
    codigo_norub character varying(10) NOT NULL,
    valor_norub numeric(14,4) DEFAULT 0.0000,
    formula_norub text,
    aplica_iess_norub boolean DEFAULT true,
    aplica_renta_norub boolean DEFAULT true,
    es_provision_norub boolean DEFAULT false,
    usu_creacion character varying(255) NOT NULL,
    fecha_creacion timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    usu_modificacion character varying(255),
    fecha_modificacion timestamp without time zone,
    fecha_desde timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    fecha_hasta timestamp without time zone DEFAULT '2999-12-31 23:59:59'::timestamp without time zone NOT NULL,
    orden_calculo_norub integer,
    variable_resultado_norub character varying(50),
    afecta_neto_norub boolean DEFAULT true,
    es_acumulador_norub boolean DEFAULT false,
    mostrar_rol boolean DEFAULT true NOT NULL
);


--
-- TOC entry 248 (class 1259 OID 41950)
-- Name: no_rubro_contrat; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.no_rubro_contrat (
    id_noruc integer NOT NULL,
    id_sicom integer NOT NULL,
    id_sisuc integer NOT NULL,
    id_norub integer NOT NULL,
    id_rhtco integer NOT NULL,
    es_obligatorio_noruc boolean DEFAULT true,
    valor_sugerido_noruc numeric(14,4) DEFAULT 0.0000,
    usu_creacion character varying(255) NOT NULL,
    fecha_creacion timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    usu_modificacion character varying(255),
    fecha_modificacion timestamp without time zone,
    fecha_desde timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    fecha_hasta timestamp without time zone DEFAULT '2999-12-31 23:59:59'::timestamp without time zone NOT NULL
);


--
-- TOC entry 249 (class 1259 OID 41969)
-- Name: no_tipo_rol; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.no_tipo_rol (
    id_notro integer NOT NULL,
    id_sicom integer NOT NULL,
    id_sisuc integer NOT NULL,
    nombre_notro character varying(100) NOT NULL,
    codigo_notro character varying(10),
    es_nomina_normal boolean DEFAULT true,
    aplica_prestamos boolean DEFAULT true,
    meses_calculo_notro integer DEFAULT 1,
    usu_creacion character varying(255) NOT NULL,
    fecha_creacion timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    usu_modificacion character varying(255),
    fecha_modificacion timestamp without time zone,
    fecha_desde timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    fecha_hasta timestamp without time zone DEFAULT '2999-12-31 23:59:59'::timestamp without time zone NOT NULL
);


--
-- TOC entry 250 (class 1259 OID 41988)
-- Name: no_tipo_rubro; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.no_tipo_rubro (
    id_notru integer NOT NULL,
    id_sicom integer NOT NULL,
    id_sisuc integer NOT NULL,
    nombre_notru character varying(100) NOT NULL,
    signo_notru integer DEFAULT 1,
    color_ui_notru character varying(7) DEFAULT '#000000'::character varying,
    orden_visual_notru integer DEFAULT 1,
    usu_creacion character varying(255) NOT NULL,
    fecha_creacion timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    usu_modificacion character varying(255),
    fecha_modificacion timestamp without time zone,
    fecha_desde timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    fecha_hasta timestamp without time zone DEFAULT '2999-12-31 23:59:59'::timestamp without time zone NOT NULL,
    codigo_notru character varying(30),
    tipo_movimiento_notru character varying(1),
    CONSTRAINT ck_notru_signo CHECK ((signo_notru = ANY (ARRAY[1, '-1'::integer, 0])))
);


--
-- TOC entry 345 (class 1259 OID 57378)
-- Name: no_variable_formula; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.no_variable_formula (
    id_novaf integer NOT NULL,
    id_sicom integer NOT NULL,
    codigo_novaf character varying(50) NOT NULL,
    nombre_novaf character varying(150) NOT NULL,
    descripcion_novaf character varying(500),
    activa_novaf boolean DEFAULT true,
    usu_creacion character varying(50) NOT NULL,
    fecha_creacion timestamp without time zone NOT NULL,
    fecha_desde timestamp without time zone NOT NULL,
    fecha_hasta timestamp without time zone NOT NULL,
    categoria_novaf character varying(30)
);


--
-- TOC entry 251 (class 1259 OID 42008)
-- Name: rh_ausentismo; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.rh_ausentismo (
    id_rhaus bigint NOT NULL,
    id_sicom integer NOT NULL,
    id_sisuc integer NOT NULL,
    id_gecon integer NOT NULL,
    id_rhmau integer NOT NULL,
    fecha_inici_rhaus date NOT NULL,
    fecha_final_rhaus date NOT NULL,
    hora_inici_rhaus time without time zone,
    hora_final_rhaus time without time zone,
    observacion_rhaus character varying(250),
    documento_rhaus text,
    estado_rhaus character varying(3) DEFAULT 'PEN'::character varying,
    usu_creacion character varying(255) NOT NULL,
    fecha_creacion timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    usu_modificacion character varying(255),
    fecha_modificacion timestamp without time zone,
    fecha_desde timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    fecha_hasta timestamp without time zone DEFAULT '2999-12-31 23:59:59'::timestamp without time zone NOT NULL,
    es_descontado_rhaus boolean DEFAULT false,
    procesado_rhaus boolean,
    id_nocro_proceso bigint
);


--
-- TOC entry 252 (class 1259 OID 42028)
-- Name: rh_caract_emplea; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.rh_caract_emplea (
    id_rhcem integer NOT NULL,
    id_sicom integer NOT NULL,
    id_sisuc integer NOT NULL,
    nombre_rhcem character varying(100) NOT NULL,
    descripcion_rhcem character varying(255),
    tipo_dato_rhcem integer DEFAULT 1,
    tiene_valor_rhcem boolean DEFAULT true,
    grupo_rhcem character varying(50),
    usu_creacion character varying(255) NOT NULL,
    fecha_creacion timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    usu_modificacion character varying(255),
    fecha_modificacion timestamp without time zone,
    fecha_desde timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    fecha_hasta timestamp without time zone DEFAULT '2999-12-31 23:59:59'::timestamp without time zone NOT NULL,
    tiene_val_rhcem boolean
);


--
-- TOC entry 253 (class 1259 OID 42046)
-- Name: rh_cargo; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.rh_cargo (
    id_rhcar integer NOT NULL,
    id_sicom integer NOT NULL,
    id_sisuc integer NOT NULL,
    nombre_rhcar character varying(100) NOT NULL,
    descripcion_rhcar text,
    sueldo_min_rhcar numeric(12,2) DEFAULT 0.00,
    sueldo_max_rhcar numeric(12,2) DEFAULT 0.00,
    nivel_rhcar integer DEFAULT 1,
    activo_rhcar boolean DEFAULT true,
    usu_creacion character varying(255) NOT NULL,
    fecha_creacion timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    usu_modificacion character varying(255),
    fecha_modificacion timestamp without time zone,
    fecha_desde timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    fecha_hasta timestamp without time zone DEFAULT '2999-12-31 23:59:59'::timestamp without time zone NOT NULL,
    CONSTRAINT ck_rhcar_sueldos CHECK ((sueldo_max_rhcar >= sueldo_min_rhcar))
);


--
-- TOC entry 254 (class 1259 OID 42067)
-- Name: rh_causa_salida; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.rh_causa_salida (
    id_rhcsa integer NOT NULL,
    id_sicom integer NOT NULL,
    id_sisuc integer NOT NULL,
    nombre_rhcsa character varying(100) NOT NULL,
    codigo_legal_rhcsa character varying(10),
    paga_indemnizacion_rhcsa boolean DEFAULT false,
    permite_recontratar_rhcsa boolean DEFAULT true,
    requiere_soporte_rhcsa boolean DEFAULT false,
    usu_creacion character varying(255) NOT NULL,
    fecha_creacion timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    usu_modificacion character varying(255),
    fecha_modificacion timestamp without time zone,
    fecha_desde timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    fecha_hasta timestamp without time zone DEFAULT '2999-12-31 23:59:59'::timestamp without time zone NOT NULL
);


--
-- TOC entry 255 (class 1259 OID 42086)
-- Name: rh_condicion; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.rh_condicion (
    id_rhcon integer NOT NULL,
    id_sicom integer NOT NULL,
    id_sisuc integer NOT NULL,
    nombre_rhcon character varying(100) NOT NULL,
    codigo_rhcon character varying(10),
    aplica_exoneracion_rhcon boolean DEFAULT false,
    porcentaje_bono_rhcon numeric(5,2) DEFAULT 0.00,
    usu_creacion character varying(255) NOT NULL,
    fecha_creacion timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    usu_modificacion character varying(255),
    fecha_modificacion timestamp without time zone,
    fecha_desde timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    fecha_hasta timestamp without time zone DEFAULT '2999-12-31 23:59:59'::timestamp without time zone NOT NULL
);


--
-- TOC entry 256 (class 1259 OID 42104)
-- Name: rh_det_cara_empl; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.rh_det_cara_empl (
    id_rhdce bigint NOT NULL,
    id_sicom integer NOT NULL,
    id_sisuc integer NOT NULL,
    id_gecon integer NOT NULL,
    id_rhcem integer NOT NULL,
    valor_rhdce character varying(250),
    usu_creacion character varying(255) NOT NULL,
    fecha_creacion timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    usu_modificacion character varying(255),
    fecha_modificacion timestamp without time zone,
    fecha_desde timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    fecha_hasta timestamp without time zone DEFAULT '2999-12-31 23:59:59'::timestamp without time zone NOT NULL
);


--
-- TOC entry 257 (class 1259 OID 42121)
-- Name: rh_detall_ausent; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.rh_detall_ausent (
    id_rhdau bigint NOT NULL,
    id_sicom integer NOT NULL,
    id_sisuc integer NOT NULL,
    id_rhaus bigint NOT NULL,
    id_norub integer NOT NULL,
    cantidad_rhdau numeric(13,2) DEFAULT 0.00,
    valor_rhdau numeric(13,2) DEFAULT 0.00,
    es_pagado_rhdau boolean DEFAULT false,
    id_nocrp bigint,
    usu_creacion character varying(255) NOT NULL,
    fecha_creacion timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    usu_modificacion character varying(255),
    fecha_modificacion timestamp without time zone,
    fecha_desde timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    fecha_hasta timestamp without time zone DEFAULT '2999-12-31 23:59:59'::timestamp without time zone NOT NULL
);


--
-- TOC entry 258 (class 1259 OID 42141)
-- Name: rh_estado_emplea; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.rh_estado_emplea (
    id_rheem integer NOT NULL,
    id_sicom integer NOT NULL,
    id_sisuc integer NOT NULL,
    nombre_rheem character varying(50) NOT NULL,
    genera_nomina_rheem boolean DEFAULT true,
    color_hex_rheem character varying(7) DEFAULT '#000000'::character varying,
    usu_creacion character varying(255) NOT NULL,
    fecha_creacion timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    usu_modificacion character varying(255),
    fecha_modificacion timestamp without time zone,
    fecha_desde timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    fecha_hasta timestamp without time zone DEFAULT '2999-12-31 23:59:59'::timestamp without time zone NOT NULL
);


--
-- TOC entry 259 (class 1259 OID 42159)
-- Name: rh_estruc_organi; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.rh_estruc_organi (
    id_rheor integer NOT NULL,
    id_sicom integer NOT NULL,
    id_sisuc integer NOT NULL,
    id_padre_rheor integer,
    nombre_rheor character varying(100) NOT NULL,
    codigo_rheor character varying(20),
    centro_costo_rheor character varying(50),
    usu_creacion character varying(255) NOT NULL,
    fecha_creacion timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    usu_modificacion character varying(255),
    fecha_modificacion timestamp without time zone,
    fecha_desde timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    fecha_hasta timestamp without time zone DEFAULT '2999-12-31 23:59:59'::timestamp without time zone NOT NULL
);


--
-- TOC entry 355 (class 1259 OID 57469)
-- Name: rh_indicador_mensual; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.rh_indicador_mensual (
    id_rhind bigint NOT NULL,
    id_sicom integer NOT NULL,
    anio_rhind integer NOT NULL,
    mes_rhind integer NOT NULL,
    empleados_rhind integer,
    ingresos_rhind numeric(15,2),
    egresos_rhind numeric(15,2),
    horas_extra_rhind numeric(15,2),
    ausentismos_rhind numeric(15,2),
    fecha_desde timestamp without time zone NOT NULL,
    fecha_hasta timestamp without time zone NOT NULL,
    usu_creacion character varying(255) DEFAULT 'admin'::character varying NOT NULL,
    fecha_creacion timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    usu_modificacion character varying(255),
    fecha_modificacion timestamp without time zone,
    horas_atraso_rhind numeric(14,2),
    provisiones_rhind numeric(14,2),
    neto_rhind numeric(14,2)
);


--
-- TOC entry 260 (class 1259 OID 42175)
-- Name: rh_motivo_ausent; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.rh_motivo_ausent (
    id_rhmau integer NOT NULL,
    id_sicom integer NOT NULL,
    id_sisuc integer NOT NULL,
    id_norub integer,
    nombre_rhmau character varying(100) NOT NULL,
    tipo_unidad_rhmau character varying(2) DEFAULT 'DI'::character varying,
    es_justificado_rhmau boolean DEFAULT true,
    con_goce_sueldo_rhmau boolean DEFAULT true,
    requiere_adjunto_rhmau boolean DEFAULT false,
    usu_creacion character varying(255) NOT NULL,
    fecha_creacion timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    usu_modificacion character varying(255),
    fecha_modificacion timestamp without time zone,
    fecha_desde timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    fecha_hasta timestamp without time zone DEFAULT '2999-12-31 23:59:59'::timestamp without time zone NOT NULL
);


--
-- TOC entry 347 (class 1259 OID 57407)
-- Name: rh_porcentaje_iess; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.rh_porcentaje_iess (
    id_rhpoi integer NOT NULL,
    id_sicom integer NOT NULL,
    codigo_rhpoi character varying(30) NOT NULL,
    porcentaje_rhpoi numeric(10,6) NOT NULL,
    fecha_desde timestamp without time zone NOT NULL,
    fecha_hasta timestamp without time zone NOT NULL
);


--
-- TOC entry 353 (class 1259 OID 57457)
-- Name: rh_renta_acumulada; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.rh_renta_acumulada (
    id_rhrac bigint NOT NULL,
    id_gecon integer NOT NULL,
    id_sicom integer NOT NULL,
    anio_rhrac integer NOT NULL,
    ingreso_gravado_rhrac numeric(15,2),
    aporte_iess_rhrac numeric(15,2),
    base_renta_rhrac numeric(15,2),
    impuesto_retenido_rhrac numeric(15,2),
    fecha_desde timestamp without time zone NOT NULL,
    fecha_hasta timestamp without time zone NOT NULL,
    usu_creacion character varying(255) DEFAULT 'admin'::character varying NOT NULL,
    fecha_creacion timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    usu_modificacion character varying(255),
    fecha_modificacion timestamp without time zone
);


--
-- TOC entry 349 (class 1259 OID 57431)
-- Name: rh_saldo_vacacion; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.rh_saldo_vacacion (
    id_rhsav bigint NOT NULL,
    id_gecon integer NOT NULL,
    id_sicom integer NOT NULL,
    dias_generados_rhsav numeric(10,2) NOT NULL,
    dias_tomados_rhsav numeric(10,2) NOT NULL,
    saldo_dias_rhsav numeric(10,2) NOT NULL,
    fecha_desde timestamp without time zone NOT NULL,
    fecha_hasta timestamp without time zone NOT NULL,
    usu_creacion character varying(50),
    fecha_creacion timestamp without time zone,
    usu_modificacion character varying(50),
    fecha_modificacion timestamp without time zone
);


--
-- TOC entry 261 (class 1259 OID 42195)
-- Name: rh_seguro; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.rh_seguro (
    id_rhseg integer NOT NULL,
    id_sicom integer NOT NULL,
    id_sisuc integer NOT NULL,
    nombre_rhseg character varying(100) NOT NULL,
    codigo_rhseg character varying(10),
    porcentaje_empleado_rhseg numeric(5,2) DEFAULT 0.00,
    porcentaje_patronal_rhseg numeric(5,2) DEFAULT 0.00,
    es_seguro_publico_rhseg boolean DEFAULT true,
    activo_rhseg boolean DEFAULT true,
    usu_creacion character varying(255) NOT NULL,
    fecha_creacion timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    usu_modificacion character varying(255),
    fecha_modificacion timestamp without time zone,
    fecha_desde timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    fecha_hasta timestamp without time zone DEFAULT '2999-12-31 23:59:59'::timestamp without time zone NOT NULL
);


--
-- TOC entry 348 (class 1259 OID 57418)
-- Name: rh_tabla_renta; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.rh_tabla_renta (
    id_rhitr integer NOT NULL,
    id_sicom integer NOT NULL,
    fraccion_basica_rhitr numeric(15,2) NOT NULL,
    exceso_hasta_rhitr numeric(15,2) NOT NULL,
    impuesto_fraccion_rhitr numeric(15,2) NOT NULL,
    porcentaje_excedente_rhitr numeric(8,4) NOT NULL,
    fecha_desde timestamp without time zone NOT NULL,
    fecha_hasta timestamp without time zone NOT NULL
);


--
-- TOC entry 262 (class 1259 OID 42215)
-- Name: rh_tipo_contrato; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.rh_tipo_contrato (
    id_rhtco integer NOT NULL,
    id_sicom integer NOT NULL,
    id_sisuc integer NOT NULL,
    nombre_rhtco character varying(100) NOT NULL,
    codigo_iess_rhtco character varying(10),
    tiene_fin_rhtco boolean DEFAULT false,
    aplica_prueba_rhtco boolean DEFAULT true,
    paga_decimos_rhtco boolean DEFAULT true,
    paga_fondo_reserva_rhtco boolean DEFAULT true,
    usu_creacion character varying(255) NOT NULL,
    fecha_creacion timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    usu_modificacion character varying(255),
    fecha_modificacion timestamp without time zone,
    fecha_desde timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    fecha_hasta timestamp without time zone DEFAULT '2999-12-31 23:59:59'::timestamp without time zone NOT NULL
);


--
-- TOC entry 263 (class 1259 OID 42235)
-- Name: rh_tipo_empleado; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.rh_tipo_empleado (
    id_rhtem integer NOT NULL,
    id_sicom integer NOT NULL,
    id_sisuc integer NOT NULL,
    nombre_rhtem character varying(100) NOT NULL,
    codigo_rhtem character varying(10),
    frecuencia_pago_rhtem integer DEFAULT 1,
    usu_creacion character varying(255) NOT NULL,
    fecha_creacion timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    usu_modificacion character varying(255),
    fecha_modificacion timestamp without time zone,
    fecha_desde timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    fecha_hasta timestamp without time zone DEFAULT '2999-12-31 23:59:59'::timestamp without time zone NOT NULL
);


--
-- TOC entry 264 (class 1259 OID 42252)
-- Name: rh_titulo; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.rh_titulo (
    id_rhtit integer NOT NULL,
    id_sicom integer NOT NULL,
    id_sisuc integer NOT NULL,
    nombre_rhtit character varying(150) NOT NULL,
    abreviatura_rhtit character varying(15),
    nivel_instruccion_rhtit integer DEFAULT 3,
    usu_creacion character varying(255) NOT NULL,
    fecha_creacion timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    usu_modificacion character varying(255),
    fecha_modificacion timestamp without time zone,
    fecha_desde timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    fecha_hasta timestamp without time zone DEFAULT '2999-12-31 23:59:59'::timestamp without time zone NOT NULL
);


--
-- TOC entry 265 (class 1259 OID 42269)
-- Name: seq_as_asistencia; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.seq_as_asistencia
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 100;


--
-- TOC entry 6393 (class 0 OID 0)
-- Dependencies: 265
-- Name: seq_as_asistencia; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.seq_as_asistencia OWNED BY public.as_asistencia.id_asasi;


--
-- TOC entry 266 (class 1259 OID 42270)
-- Name: seq_as_cab_hora_rota; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.seq_as_cab_hora_rota
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- TOC entry 6394 (class 0 OID 0)
-- Dependencies: 266
-- Name: seq_as_cab_hora_rota; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.seq_as_cab_hora_rota OWNED BY public.as_cab_hora_rota.id_aschr;


--
-- TOC entry 267 (class 1259 OID 42271)
-- Name: seq_as_cab_perf_hora; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.seq_as_cab_perf_hora
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- TOC entry 6395 (class 0 OID 0)
-- Dependencies: 267
-- Name: seq_as_cab_perf_hora; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.seq_as_cab_perf_hora OWNED BY public.as_cab_perf_hora.id_ascph;


--
-- TOC entry 268 (class 1259 OID 42272)
-- Name: seq_as_cab_resu_asis; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.seq_as_cab_resu_asis
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 10;


--
-- TOC entry 6396 (class 0 OID 0)
-- Dependencies: 268
-- Name: seq_as_cab_resu_asis; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.seq_as_cab_resu_asis OWNED BY public.as_cab_resu_asis.id_ascra;


--
-- TOC entry 269 (class 1259 OID 42273)
-- Name: seq_as_det_empl_rota; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.seq_as_det_empl_rota
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 50;


--
-- TOC entry 6397 (class 0 OID 0)
-- Dependencies: 269
-- Name: seq_as_det_empl_rota; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.seq_as_det_empl_rota OWNED BY public.as_det_empl_rota.id_asder;


--
-- TOC entry 270 (class 1259 OID 42274)
-- Name: seq_as_det_hora_perf; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.seq_as_det_hora_perf
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- TOC entry 6398 (class 0 OID 0)
-- Dependencies: 270
-- Name: seq_as_det_hora_perf; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.seq_as_det_hora_perf OWNED BY public.as_det_hora_perf.id_asdhp;


--
-- TOC entry 271 (class 1259 OID 42275)
-- Name: seq_as_det_perf_rota; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.seq_as_det_perf_rota
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- TOC entry 6399 (class 0 OID 0)
-- Dependencies: 271
-- Name: seq_as_det_perf_rota; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.seq_as_det_perf_rota OWNED BY public.as_det_perf_rota.id_asdpr;


--
-- TOC entry 272 (class 1259 OID 42276)
-- Name: seq_as_det_resu_asis; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.seq_as_det_resu_asis
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 100;


--
-- TOC entry 6400 (class 0 OID 0)
-- Dependencies: 272
-- Name: seq_as_det_resu_asis; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.seq_as_det_resu_asis OWNED BY public.as_det_resu_asis.id_asdra;


--
-- TOC entry 273 (class 1259 OID 42277)
-- Name: seq_as_deta_dia_perf; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.seq_as_deta_dia_perf
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- TOC entry 6401 (class 0 OID 0)
-- Dependencies: 273
-- Name: seq_as_deta_dia_perf; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.seq_as_deta_dia_perf OWNED BY public.as_deta_dia_perf.id_asddp;


--
-- TOC entry 274 (class 1259 OID 42278)
-- Name: seq_as_estado_asisten; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.seq_as_estado_asisten
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- TOC entry 6402 (class 0 OID 0)
-- Dependencies: 274
-- Name: seq_as_estado_asisten; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.seq_as_estado_asisten OWNED BY public.as_estado_asisten.id_aseas;


--
-- TOC entry 275 (class 1259 OID 42279)
-- Name: seq_as_tipo_asistenc; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.seq_as_tipo_asistenc
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- TOC entry 6403 (class 0 OID 0)
-- Dependencies: 275
-- Name: seq_as_tipo_asistenc; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.seq_as_tipo_asistenc OWNED BY public.as_tipo_asistenc.id_astas;


--
-- TOC entry 276 (class 1259 OID 42280)
-- Name: seq_as_tipo_hora; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.seq_as_tipo_hora
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- TOC entry 6404 (class 0 OID 0)
-- Dependencies: 276
-- Name: seq_as_tipo_hora; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.seq_as_tipo_hora OWNED BY public.as_tipo_hora.id_astho;


--
-- TOC entry 363 (class 1259 OID 57526)
-- Name: seq_co_cab_comprobante; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.seq_co_cab_comprobante
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- TOC entry 362 (class 1259 OID 57525)
-- Name: seq_co_centro_costo; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.seq_co_centro_costo
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- TOC entry 365 (class 1259 OID 57540)
-- Name: seq_co_det_comprobante; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.seq_co_det_comprobante
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- TOC entry 359 (class 1259 OID 57497)
-- Name: seq_co_periodo; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.seq_co_periodo
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- TOC entry 357 (class 1259 OID 57482)
-- Name: seq_co_plan_cuenta; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.seq_co_plan_cuenta
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- TOC entry 367 (class 1259 OID 57556)
-- Name: seq_co_plantilla_contable; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.seq_co_plantilla_contable
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- TOC entry 369 (class 1259 OID 57566)
-- Name: seq_co_plantilla_detalle; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.seq_co_plantilla_detalle
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- TOC entry 277 (class 1259 OID 42281)
-- Name: seq_ge_dia_semana; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.seq_ge_dia_semana
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- TOC entry 6405 (class 0 OID 0)
-- Dependencies: 277
-- Name: seq_ge_dia_semana; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.seq_ge_dia_semana OWNED BY public.ge_dia_semana.id_gedse;


--
-- TOC entry 278 (class 1259 OID 42282)
-- Name: seq_ge_estado_civil; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.seq_ge_estado_civil
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- TOC entry 6406 (class 0 OID 0)
-- Dependencies: 278
-- Name: seq_ge_estado_civil; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.seq_ge_estado_civil OWNED BY public.ge_estado_civil.id_geeci;


--
-- TOC entry 279 (class 1259 OID 42283)
-- Name: seq_ge_forma_pago; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.seq_ge_forma_pago
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- TOC entry 6407 (class 0 OID 0)
-- Dependencies: 279
-- Name: seq_ge_forma_pago; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.seq_ge_forma_pago OWNED BY public.ge_forma_pago.id_gefpg;


--
-- TOC entry 280 (class 1259 OID 42284)
-- Name: seq_ge_genero; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.seq_ge_genero
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- TOC entry 6408 (class 0 OID 0)
-- Dependencies: 280
-- Name: seq_ge_genero; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.seq_ge_genero OWNED BY public.ge_genero.id_gegen;


--
-- TOC entry 281 (class 1259 OID 42285)
-- Name: seq_ge_lugar_geograf; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.seq_ge_lugar_geograf
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- TOC entry 6409 (class 0 OID 0)
-- Dependencies: 281
-- Name: seq_ge_lugar_geograf; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.seq_ge_lugar_geograf OWNED BY public.ge_lugar_geograf.id_gelge;


--
-- TOC entry 352 (class 1259 OID 57456)
-- Name: seq_no_acumulado_provision; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.seq_no_acumulado_provision
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- TOC entry 339 (class 1259 OID 49353)
-- Name: seq_no_asiento_nomina; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.seq_no_asiento_nomina
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- TOC entry 328 (class 1259 OID 49274)
-- Name: seq_no_cab_prestamo; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.seq_no_cab_prestamo
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 50;


--
-- TOC entry 282 (class 1259 OID 42286)
-- Name: seq_no_cab_rubr_fijo; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.seq_no_cab_rubr_fijo
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 20;


--
-- TOC entry 6410 (class 0 OID 0)
-- Dependencies: 282
-- Name: seq_no_cab_rubr_fijo; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.seq_no_cab_rubr_fijo OWNED BY public.no_cab_rubr_fijo.id_nocrf;


--
-- TOC entry 283 (class 1259 OID 42287)
-- Name: seq_no_cabece_report; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.seq_no_cabece_report
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- TOC entry 6411 (class 0 OID 0)
-- Dependencies: 283
-- Name: seq_no_cabece_report; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.seq_no_cabece_report OWNED BY public.no_cabece_report.id_nocre;


--
-- TOC entry 284 (class 1259 OID 42288)
-- Name: seq_no_cabecera_rol; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.seq_no_cabecera_rol
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 5;


--
-- TOC entry 6412 (class 0 OID 0)
-- Dependencies: 284
-- Name: seq_no_cabecera_rol; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.seq_no_cabecera_rol OWNED BY public.no_cabecera_rol.id_nocro;


--
-- TOC entry 329 (class 1259 OID 49275)
-- Name: seq_no_det_prestamo; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.seq_no_det_prestamo
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 100;


--
-- TOC entry 338 (class 1259 OID 49352)
-- Name: seq_no_det_resultado_nomina; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.seq_no_det_resultado_nomina
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- TOC entry 285 (class 1259 OID 42289)
-- Name: seq_no_det_rubr_fijo; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.seq_no_det_rubr_fijo
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 50;


--
-- TOC entry 6413 (class 0 OID 0)
-- Dependencies: 285
-- Name: seq_no_det_rubr_fijo; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.seq_no_det_rubr_fijo OWNED BY public.no_det_rubr_fijo.id_nodrf;


--
-- TOC entry 286 (class 1259 OID 42290)
-- Name: seq_no_deta_rol_empl; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.seq_no_deta_rol_empl
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 100;


--
-- TOC entry 6414 (class 0 OID 0)
-- Dependencies: 286
-- Name: seq_no_deta_rol_empl; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.seq_no_deta_rol_empl OWNED BY public.no_deta_rol_empl.id_nodre;


--
-- TOC entry 287 (class 1259 OID 42291)
-- Name: seq_no_deta_rol_rubr; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.seq_no_deta_rol_rubr
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 200;


--
-- TOC entry 6415 (class 0 OID 0)
-- Dependencies: 287
-- Name: seq_no_deta_rol_rubr; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.seq_no_deta_rol_rubr OWNED BY public.no_deta_rol_rubr.id_nodrr;


--
-- TOC entry 288 (class 1259 OID 42292)
-- Name: seq_no_detall_report; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.seq_no_detall_report
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 50;


--
-- TOC entry 6416 (class 0 OID 0)
-- Dependencies: 288
-- Name: seq_no_detall_report; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.seq_no_detall_report OWNED BY public.no_detall_report.id_nodre;


--
-- TOC entry 289 (class 1259 OID 42293)
-- Name: seq_no_estado_rubro; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.seq_no_estado_rubro
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- TOC entry 6417 (class 0 OID 0)
-- Dependencies: 289
-- Name: seq_no_estado_rubro; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.seq_no_estado_rubro OWNED BY public.no_estado_rubro.id_noeru;


--
-- TOC entry 290 (class 1259 OID 42294)
-- Name: seq_no_forma_calculo; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.seq_no_forma_calculo
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- TOC entry 6418 (class 0 OID 0)
-- Dependencies: 290
-- Name: seq_no_forma_calculo; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.seq_no_forma_calculo OWNED BY public.no_forma_calculo.id_nofca;


--
-- TOC entry 341 (class 1259 OID 49355)
-- Name: seq_no_log_calculo; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.seq_no_log_calculo
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- TOC entry 340 (class 1259 OID 49354)
-- Name: seq_no_novedad_importada; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.seq_no_novedad_importada
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- TOC entry 330 (class 1259 OID 49276)
-- Name: seq_no_pago_prestamo; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.seq_no_pago_prestamo
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 100;


--
-- TOC entry 344 (class 1259 OID 49396)
-- Name: seq_no_parametro_nomina; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.seq_no_parametro_nomina
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- TOC entry 336 (class 1259 OID 49350)
-- Name: seq_no_proceso_nomina; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.seq_no_proceso_nomina
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- TOC entry 337 (class 1259 OID 49351)
-- Name: seq_no_resultado_nomina; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.seq_no_resultado_nomina
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- TOC entry 291 (class 1259 OID 42295)
-- Name: seq_no_rubro; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.seq_no_rubro
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- TOC entry 6419 (class 0 OID 0)
-- Dependencies: 291
-- Name: seq_no_rubro; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.seq_no_rubro OWNED BY public.no_rubro.id_norub;


--
-- TOC entry 292 (class 1259 OID 42296)
-- Name: seq_no_rubro_contrat; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.seq_no_rubro_contrat
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 20;


--
-- TOC entry 6420 (class 0 OID 0)
-- Dependencies: 292
-- Name: seq_no_rubro_contrat; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.seq_no_rubro_contrat OWNED BY public.no_rubro_contrat.id_noruc;


--
-- TOC entry 293 (class 1259 OID 42297)
-- Name: seq_no_tipo_rol; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.seq_no_tipo_rol
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- TOC entry 6421 (class 0 OID 0)
-- Dependencies: 293
-- Name: seq_no_tipo_rol; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.seq_no_tipo_rol OWNED BY public.no_tipo_rol.id_notro;


--
-- TOC entry 294 (class 1259 OID 42298)
-- Name: seq_no_tipo_rubro; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.seq_no_tipo_rubro
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- TOC entry 6422 (class 0 OID 0)
-- Dependencies: 294
-- Name: seq_no_tipo_rubro; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.seq_no_tipo_rubro OWNED BY public.no_tipo_rubro.id_notru;


--
-- TOC entry 295 (class 1259 OID 42299)
-- Name: seq_rh_ausentismo; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.seq_rh_ausentismo
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 20;


--
-- TOC entry 6423 (class 0 OID 0)
-- Dependencies: 295
-- Name: seq_rh_ausentismo; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.seq_rh_ausentismo OWNED BY public.rh_ausentismo.id_rhaus;


--
-- TOC entry 296 (class 1259 OID 42300)
-- Name: seq_rh_caract_emplea; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.seq_rh_caract_emplea
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- TOC entry 6424 (class 0 OID 0)
-- Dependencies: 296
-- Name: seq_rh_caract_emplea; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.seq_rh_caract_emplea OWNED BY public.rh_caract_emplea.id_rhcem;


--
-- TOC entry 297 (class 1259 OID 42301)
-- Name: seq_rh_cargo; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.seq_rh_cargo
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- TOC entry 6425 (class 0 OID 0)
-- Dependencies: 297
-- Name: seq_rh_cargo; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.seq_rh_cargo OWNED BY public.rh_cargo.id_rhcar;


--
-- TOC entry 298 (class 1259 OID 42302)
-- Name: seq_rh_causa_salida; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.seq_rh_causa_salida
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- TOC entry 6426 (class 0 OID 0)
-- Dependencies: 298
-- Name: seq_rh_causa_salida; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.seq_rh_causa_salida OWNED BY public.rh_causa_salida.id_rhcsa;


--
-- TOC entry 299 (class 1259 OID 42303)
-- Name: seq_rh_condicion; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.seq_rh_condicion
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- TOC entry 6427 (class 0 OID 0)
-- Dependencies: 299
-- Name: seq_rh_condicion; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.seq_rh_condicion OWNED BY public.rh_condicion.id_rhcon;


--
-- TOC entry 300 (class 1259 OID 42304)
-- Name: seq_rh_det_cara_empl; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.seq_rh_det_cara_empl
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 20;


--
-- TOC entry 6428 (class 0 OID 0)
-- Dependencies: 300
-- Name: seq_rh_det_cara_empl; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.seq_rh_det_cara_empl OWNED BY public.rh_det_cara_empl.id_rhdce;


--
-- TOC entry 301 (class 1259 OID 42305)
-- Name: seq_rh_detall_ausent; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.seq_rh_detall_ausent
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 50;


--
-- TOC entry 6429 (class 0 OID 0)
-- Dependencies: 301
-- Name: seq_rh_detall_ausent; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.seq_rh_detall_ausent OWNED BY public.rh_detall_ausent.id_rhdau;


--
-- TOC entry 302 (class 1259 OID 42306)
-- Name: seq_rh_estado_emplea; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.seq_rh_estado_emplea
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- TOC entry 6430 (class 0 OID 0)
-- Dependencies: 302
-- Name: seq_rh_estado_emplea; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.seq_rh_estado_emplea OWNED BY public.rh_estado_emplea.id_rheem;


--
-- TOC entry 303 (class 1259 OID 42307)
-- Name: seq_rh_estruc_organi; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.seq_rh_estruc_organi
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- TOC entry 6431 (class 0 OID 0)
-- Dependencies: 303
-- Name: seq_rh_estruc_organi; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.seq_rh_estruc_organi OWNED BY public.rh_estruc_organi.id_rheor;


--
-- TOC entry 356 (class 1259 OID 57480)
-- Name: seq_rh_indicador_mensual; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.seq_rh_indicador_mensual
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- TOC entry 304 (class 1259 OID 42308)
-- Name: seq_rh_motivo_ausent; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.seq_rh_motivo_ausent
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- TOC entry 6432 (class 0 OID 0)
-- Dependencies: 304
-- Name: seq_rh_motivo_ausent; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.seq_rh_motivo_ausent OWNED BY public.rh_motivo_ausent.id_rhmau;


--
-- TOC entry 354 (class 1259 OID 57468)
-- Name: seq_rh_renta_acumulada; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.seq_rh_renta_acumulada
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- TOC entry 350 (class 1259 OID 57444)
-- Name: seq_rh_saldo_vacacion; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.seq_rh_saldo_vacacion
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- TOC entry 305 (class 1259 OID 42309)
-- Name: seq_rh_seguro; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.seq_rh_seguro
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- TOC entry 6433 (class 0 OID 0)
-- Dependencies: 305
-- Name: seq_rh_seguro; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.seq_rh_seguro OWNED BY public.rh_seguro.id_rhseg;


--
-- TOC entry 306 (class 1259 OID 42310)
-- Name: seq_rh_tipo_contrato; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.seq_rh_tipo_contrato
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- TOC entry 6434 (class 0 OID 0)
-- Dependencies: 306
-- Name: seq_rh_tipo_contrato; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.seq_rh_tipo_contrato OWNED BY public.rh_tipo_contrato.id_rhtco;


--
-- TOC entry 307 (class 1259 OID 42311)
-- Name: seq_rh_tipo_empleado; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.seq_rh_tipo_empleado
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- TOC entry 6435 (class 0 OID 0)
-- Dependencies: 307
-- Name: seq_rh_tipo_empleado; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.seq_rh_tipo_empleado OWNED BY public.rh_tipo_empleado.id_rhtem;


--
-- TOC entry 308 (class 1259 OID 42312)
-- Name: seq_rh_titulo; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.seq_rh_titulo
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- TOC entry 6436 (class 0 OID 0)
-- Dependencies: 308
-- Name: seq_rh_titulo; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.seq_rh_titulo OWNED BY public.rh_titulo.id_rhtit;


--
-- TOC entry 309 (class 1259 OID 42313)
-- Name: si_campo; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.si_campo (
    id_sicam integer NOT NULL,
    id_sicom integer NOT NULL,
    id_sisuc integer NOT NULL,
    id_sidop integer NOT NULL,
    nombre_sicam character varying(100) NOT NULL,
    descripcion_sicam character varying(150),
    visible_sicam boolean DEFAULT true,
    lectura_solo_sicam boolean DEFAULT false,
    obligatorio_sicam boolean DEFAULT false,
    usu_creacion character varying(255) NOT NULL,
    fecha_creacion timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    usu_modificacion character varying(255),
    fecha_modificacion timestamp without time zone,
    fecha_desde timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    fecha_hasta timestamp without time zone DEFAULT '2999-12-31 23:59:59'::timestamp without time zone NOT NULL
);


--
-- TOC entry 310 (class 1259 OID 42333)
-- Name: seq_si_campo; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.seq_si_campo
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 10;


--
-- TOC entry 6437 (class 0 OID 0)
-- Dependencies: 310
-- Name: seq_si_campo; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.seq_si_campo OWNED BY public.si_campo.id_sicam;


--
-- TOC entry 311 (class 1259 OID 42334)
-- Name: si_compania; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.si_compania (
    id_sicom integer NOT NULL,
    nombre_sicom character varying(150) NOT NULL,
    nombre_comercial_sicom character varying(150),
    ruc_sicom character varying(15) NOT NULL,
    direccion_sicom character varying(255),
    telefono_sicom character varying(20),
    correo_sicom character varying(100),
    web_sicom character varying(100),
    representante_legal_sicom character varying(150),
    path_logo_sicom character varying(255),
    activo_sicom boolean DEFAULT true,
    usu_creacion character varying(50) NOT NULL,
    fecha_creacion timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    usu_modificacion character varying(50),
    fecha_modificacion timestamp without time zone,
    fecha_desde timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    fecha_hasta timestamp without time zone DEFAULT '2999-12-31 23:59:59'::timestamp without time zone NOT NULL,
    CONSTRAINT ck_sicom_ruc_length CHECK ((length((ruc_sicom)::text) >= 13))
);


--
-- TOC entry 312 (class 1259 OID 42351)
-- Name: seq_si_compania; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.seq_si_compania
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- TOC entry 6438 (class 0 OID 0)
-- Dependencies: 312
-- Name: seq_si_compania; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.seq_si_compania OWNED BY public.si_compania.id_sicom;


--
-- TOC entry 313 (class 1259 OID 42352)
-- Name: si_detall_opcion; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.si_detall_opcion (
    id_sidop integer NOT NULL,
    id_sicom integer NOT NULL,
    id_sisuc integer NOT NULL,
    id_siper integer NOT NULL,
    id_siopc integer NOT NULL,
    puede_leer_sidop boolean DEFAULT true,
    puede_crear_sidop boolean DEFAULT false,
    puede_modif_sidop boolean DEFAULT false,
    puede_elimin_sidop boolean DEFAULT false,
    puede_report_sidop boolean DEFAULT false,
    usu_creacion character varying(255) NOT NULL,
    fecha_creacion timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    usu_modificacion character varying(255),
    fecha_modificacion timestamp without time zone,
    fecha_desde timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    fecha_hasta timestamp without time zone DEFAULT '2999-12-31 23:59:59'::timestamp without time zone NOT NULL
);


--
-- TOC entry 314 (class 1259 OID 42374)
-- Name: seq_si_detall_opcion; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.seq_si_detall_opcion
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 10;


--
-- TOC entry 6439 (class 0 OID 0)
-- Dependencies: 314
-- Name: seq_si_detall_opcion; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.seq_si_detall_opcion OWNED BY public.si_detall_opcion.id_sidop;


--
-- TOC entry 315 (class 1259 OID 42375)
-- Name: si_opcion; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.si_opcion (
    id_siopc integer NOT NULL,
    id_sicom integer NOT NULL,
    id_sisuc integer NOT NULL,
    nombre_siopc character varying(100) NOT NULL,
    url_siopc character varying(150),
    icono_siopc character varying(50),
    id_padre_siopc integer,
    orden_siopc integer DEFAULT 1,
    ventana_siopc character varying(100),
    estado_siopc boolean DEFAULT true,
    usu_creacion character varying(255) NOT NULL,
    fecha_creacion timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    usu_modificacion character varying(255),
    fecha_modificacion timestamp without time zone,
    fecha_desde timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    fecha_hasta timestamp without time zone DEFAULT '2999-12-31 23:59:59'::timestamp without time zone NOT NULL
);


--
-- TOC entry 316 (class 1259 OID 42393)
-- Name: seq_si_opcion; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.seq_si_opcion
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 10;


--
-- TOC entry 6440 (class 0 OID 0)
-- Dependencies: 316
-- Name: seq_si_opcion; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.seq_si_opcion OWNED BY public.si_opcion.id_siopc;


--
-- TOC entry 317 (class 1259 OID 42394)
-- Name: si_perfil; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.si_perfil (
    id_siper integer NOT NULL,
    id_sicom integer NOT NULL,
    id_sisuc integer NOT NULL,
    nombre_siper character varying(50) NOT NULL,
    descripcion_siper character varying(255),
    es_admin_siper boolean DEFAULT false,
    activo_siper boolean DEFAULT true,
    usu_creacion character varying(255) NOT NULL,
    fecha_creacion timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    usu_modificacion character varying(255),
    fecha_modificacion timestamp without time zone,
    fecha_desde timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    fecha_hasta timestamp without time zone DEFAULT '2999-12-31 23:59:59'::timestamp without time zone NOT NULL
);


--
-- TOC entry 318 (class 1259 OID 42412)
-- Name: seq_si_perfil; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.seq_si_perfil
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 5;


--
-- TOC entry 6441 (class 0 OID 0)
-- Dependencies: 318
-- Name: seq_si_perfil; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.seq_si_perfil OWNED BY public.si_perfil.id_siper;


--
-- TOC entry 319 (class 1259 OID 42413)
-- Name: si_perfil_proces; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.si_perfil_proces (
    id_sipro integer NOT NULL,
    id_sicom integer NOT NULL,
    id_sisuc integer NOT NULL,
    id_siper integer,
    id_siusu integer,
    nombre_sipro character varying(100) NOT NULL,
    descripcion_sipro character varying(255),
    puede_ejecutar_sipro boolean DEFAULT true,
    notificar_ejecucion_sipro boolean DEFAULT false,
    usu_creacion character varying(255) NOT NULL,
    fecha_creacion timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    usu_modificacion character varying(255),
    fecha_modificacion timestamp without time zone,
    fecha_desde timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    fecha_hasta timestamp without time zone DEFAULT '2999-12-31 23:59:59'::timestamp without time zone NOT NULL,
    CONSTRAINT ck_sipro_target CHECK (((id_siper IS NOT NULL) OR (id_siusu IS NOT NULL)))
);


--
-- TOC entry 320 (class 1259 OID 42432)
-- Name: seq_si_perfil_proces; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.seq_si_perfil_proces
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 10;


--
-- TOC entry 6442 (class 0 OID 0)
-- Dependencies: 320
-- Name: seq_si_perfil_proces; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.seq_si_perfil_proces OWNED BY public.si_perfil_proces.id_sipro;


--
-- TOC entry 321 (class 1259 OID 42433)
-- Name: si_sucursal; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.si_sucursal (
    id_sisuc integer NOT NULL,
    id_sicom integer NOT NULL,
    id_gelge integer NOT NULL,
    nombre_sisuc character varying(150) NOT NULL,
    codigo_establecimiento_sisuc character varying(5),
    direccion_sisuc character varying(255),
    telefono_sisuc character varying(20),
    correo_sisuc character varying(100),
    es_matriz_sisuc boolean DEFAULT false,
    activo_sisuc boolean DEFAULT true,
    usu_creacion character varying(255) NOT NULL,
    fecha_creacion timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    usu_modificacion character varying(255),
    fecha_modificacion timestamp without time zone,
    fecha_desde timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    fecha_hasta timestamp without time zone DEFAULT '2999-12-31 23:59:59'::timestamp without time zone NOT NULL
);


--
-- TOC entry 322 (class 1259 OID 42451)
-- Name: seq_si_sucursal; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.seq_si_sucursal
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- TOC entry 6443 (class 0 OID 0)
-- Dependencies: 322
-- Name: seq_si_sucursal; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.seq_si_sucursal OWNED BY public.si_sucursal.id_sisuc;


--
-- TOC entry 323 (class 1259 OID 42452)
-- Name: si_usuario; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.si_usuario (
    id_siusu integer NOT NULL,
    id_sicom integer NOT NULL,
    id_sisuc integer NOT NULL,
    id_siper integer NOT NULL,
    username_siusu character varying(255) NOT NULL,
    password_siusu character varying(255) NOT NULL,
    email_siusu character varying(100) NOT NULL,
    nombr_compl_siusu character varying(255) NOT NULL,
    estado_siusu integer DEFAULT 1,
    requiere_cambio_siusu boolean DEFAULT true,
    intentos_fallidos_siusu integer DEFAULT 0,
    ultimo_login_siusu timestamp without time zone,
    token_recupera_siusu character varying(255),
    fecha_expira_token_siusu timestamp without time zone,
    usu_creacion character varying(255) NOT NULL,
    fecha_creacion timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    usu_modificacion character varying(255),
    fecha_modificacion timestamp without time zone,
    fecha_desde timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    fecha_hasta timestamp without time zone DEFAULT '2999-12-31 23:59:59'::timestamp without time zone NOT NULL,
    fecha_token_siusu timestamp(6) without time zone
);


--
-- TOC entry 324 (class 1259 OID 42475)
-- Name: seq_si_usuario; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.seq_si_usuario
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 5;


--
-- TOC entry 6444 (class 0 OID 0)
-- Dependencies: 324
-- Name: seq_si_usuario; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.seq_si_usuario OWNED BY public.si_usuario.id_siusu;


--
-- TOC entry 5237 (class 2604 OID 42476)
-- Name: as_asistencia id_asasi; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.as_asistencia ALTER COLUMN id_asasi SET DEFAULT nextval('public.seq_as_asistencia'::regclass);


--
-- TOC entry 5242 (class 2604 OID 42477)
-- Name: as_cab_hora_rota id_aschr; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.as_cab_hora_rota ALTER COLUMN id_aschr SET DEFAULT nextval('public.seq_as_cab_hora_rota'::regclass);


--
-- TOC entry 5248 (class 2604 OID 42478)
-- Name: as_cab_perf_hora id_ascph; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.as_cab_perf_hora ALTER COLUMN id_ascph SET DEFAULT nextval('public.seq_as_cab_perf_hora'::regclass);


--
-- TOC entry 5255 (class 2604 OID 42479)
-- Name: as_cab_resu_asis id_ascra; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.as_cab_resu_asis ALTER COLUMN id_ascra SET DEFAULT nextval('public.seq_as_cab_resu_asis'::regclass);


--
-- TOC entry 5261 (class 2604 OID 42480)
-- Name: as_det_empl_rota id_asder; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.as_det_empl_rota ALTER COLUMN id_asder SET DEFAULT nextval('public.seq_as_det_empl_rota'::regclass);


--
-- TOC entry 5267 (class 2604 OID 42481)
-- Name: as_det_hora_perf id_asdhp; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.as_det_hora_perf ALTER COLUMN id_asdhp SET DEFAULT nextval('public.seq_as_det_hora_perf'::regclass);


--
-- TOC entry 5272 (class 2604 OID 42482)
-- Name: as_det_perf_rota id_asdpr; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.as_det_perf_rota ALTER COLUMN id_asdpr SET DEFAULT nextval('public.seq_as_det_perf_rota'::regclass);


--
-- TOC entry 5278 (class 2604 OID 42483)
-- Name: as_det_resu_asis id_asdra; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.as_det_resu_asis ALTER COLUMN id_asdra SET DEFAULT nextval('public.seq_as_det_resu_asis'::regclass);


--
-- TOC entry 5287 (class 2604 OID 42484)
-- Name: as_deta_dia_perf id_asddp; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.as_deta_dia_perf ALTER COLUMN id_asddp SET DEFAULT nextval('public.seq_as_deta_dia_perf'::regclass);


--
-- TOC entry 5293 (class 2604 OID 42485)
-- Name: as_estado_asisten id_aseas; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.as_estado_asisten ALTER COLUMN id_aseas SET DEFAULT nextval('public.seq_as_estado_asisten'::regclass);


--
-- TOC entry 5300 (class 2604 OID 42486)
-- Name: as_tipo_asistenc id_astas; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.as_tipo_asistenc ALTER COLUMN id_astas SET DEFAULT nextval('public.seq_as_tipo_asistenc'::regclass);


--
-- TOC entry 5307 (class 2604 OID 42487)
-- Name: as_tipo_hora id_astho; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.as_tipo_hora ALTER COLUMN id_astho SET DEFAULT nextval('public.seq_as_tipo_hora'::regclass);


--
-- TOC entry 5321 (class 2604 OID 42488)
-- Name: ge_dia_semana id_gedse; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.ge_dia_semana ALTER COLUMN id_gedse SET DEFAULT nextval('public.seq_ge_dia_semana'::regclass);


--
-- TOC entry 5326 (class 2604 OID 42489)
-- Name: ge_estado_civil id_geeci; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.ge_estado_civil ALTER COLUMN id_geeci SET DEFAULT nextval('public.seq_ge_estado_civil'::regclass);


--
-- TOC entry 5331 (class 2604 OID 42490)
-- Name: ge_forma_pago id_gefpg; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.ge_forma_pago ALTER COLUMN id_gefpg SET DEFAULT nextval('public.seq_ge_forma_pago'::regclass);


--
-- TOC entry 5338 (class 2604 OID 42491)
-- Name: ge_genero id_gegen; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.ge_genero ALTER COLUMN id_gegen SET DEFAULT nextval('public.seq_ge_genero'::regclass);


--
-- TOC entry 5343 (class 2604 OID 42492)
-- Name: ge_lugar_geograf id_gelge; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.ge_lugar_geograf ALTER COLUMN id_gelge SET DEFAULT nextval('public.seq_ge_lugar_geograf'::regclass);


--
-- TOC entry 5348 (class 2604 OID 42493)
-- Name: no_cab_rubr_fijo id_nocrf; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.no_cab_rubr_fijo ALTER COLUMN id_nocrf SET DEFAULT nextval('public.seq_no_cab_rubr_fijo'::regclass);


--
-- TOC entry 5354 (class 2604 OID 42494)
-- Name: no_cabece_report id_nocre; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.no_cabece_report ALTER COLUMN id_nocre SET DEFAULT nextval('public.seq_no_cabece_report'::regclass);


--
-- TOC entry 5359 (class 2604 OID 42495)
-- Name: no_cabecera_rol id_nocro; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.no_cabecera_rol ALTER COLUMN id_nocro SET DEFAULT nextval('public.seq_no_cabecera_rol'::regclass);


--
-- TOC entry 5367 (class 2604 OID 42496)
-- Name: no_det_rubr_fijo id_nodrf; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.no_det_rubr_fijo ALTER COLUMN id_nodrf SET DEFAULT nextval('public.seq_no_det_rubr_fijo'::regclass);


--
-- TOC entry 5372 (class 2604 OID 42497)
-- Name: no_deta_rol_empl id_nodre; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.no_deta_rol_empl ALTER COLUMN id_nodre SET DEFAULT nextval('public.seq_no_deta_rol_empl'::regclass);


--
-- TOC entry 5387 (class 2604 OID 42498)
-- Name: no_deta_rol_rubr id_nodrr; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.no_deta_rol_rubr ALTER COLUMN id_nodrr SET DEFAULT nextval('public.seq_no_deta_rol_rubr'::regclass);


--
-- TOC entry 5394 (class 2604 OID 42499)
-- Name: no_detall_report id_nodre; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.no_detall_report ALTER COLUMN id_nodre SET DEFAULT nextval('public.seq_no_detall_report'::regclass);


--
-- TOC entry 5400 (class 2604 OID 42500)
-- Name: no_estado_rubro id_noeru; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.no_estado_rubro ALTER COLUMN id_noeru SET DEFAULT nextval('public.seq_no_estado_rubro'::regclass);


--
-- TOC entry 5407 (class 2604 OID 42501)
-- Name: no_forma_calculo id_nofca; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.no_forma_calculo ALTER COLUMN id_nofca SET DEFAULT nextval('public.seq_no_forma_calculo'::regclass);


--
-- TOC entry 5411 (class 2604 OID 42502)
-- Name: no_rubro id_norub; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.no_rubro ALTER COLUMN id_norub SET DEFAULT nextval('public.seq_no_rubro'::regclass);


--
-- TOC entry 5422 (class 2604 OID 42503)
-- Name: no_rubro_contrat id_noruc; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.no_rubro_contrat ALTER COLUMN id_noruc SET DEFAULT nextval('public.seq_no_rubro_contrat'::regclass);


--
-- TOC entry 5428 (class 2604 OID 42504)
-- Name: no_tipo_rol id_notro; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.no_tipo_rol ALTER COLUMN id_notro SET DEFAULT nextval('public.seq_no_tipo_rol'::regclass);


--
-- TOC entry 5435 (class 2604 OID 42505)
-- Name: no_tipo_rubro id_notru; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.no_tipo_rubro ALTER COLUMN id_notru SET DEFAULT nextval('public.seq_no_tipo_rubro'::regclass);


--
-- TOC entry 5442 (class 2604 OID 42506)
-- Name: rh_ausentismo id_rhaus; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.rh_ausentismo ALTER COLUMN id_rhaus SET DEFAULT nextval('public.seq_rh_ausentismo'::regclass);


--
-- TOC entry 5448 (class 2604 OID 42507)
-- Name: rh_caract_emplea id_rhcem; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.rh_caract_emplea ALTER COLUMN id_rhcem SET DEFAULT nextval('public.seq_rh_caract_emplea'::regclass);


--
-- TOC entry 5454 (class 2604 OID 42508)
-- Name: rh_cargo id_rhcar; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.rh_cargo ALTER COLUMN id_rhcar SET DEFAULT nextval('public.seq_rh_cargo'::regclass);


--
-- TOC entry 5462 (class 2604 OID 42509)
-- Name: rh_causa_salida id_rhcsa; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.rh_causa_salida ALTER COLUMN id_rhcsa SET DEFAULT nextval('public.seq_rh_causa_salida'::regclass);


--
-- TOC entry 5469 (class 2604 OID 42510)
-- Name: rh_condicion id_rhcon; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.rh_condicion ALTER COLUMN id_rhcon SET DEFAULT nextval('public.seq_rh_condicion'::regclass);


--
-- TOC entry 5475 (class 2604 OID 42511)
-- Name: rh_det_cara_empl id_rhdce; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.rh_det_cara_empl ALTER COLUMN id_rhdce SET DEFAULT nextval('public.seq_rh_det_cara_empl'::regclass);


--
-- TOC entry 5479 (class 2604 OID 42512)
-- Name: rh_detall_ausent id_rhdau; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.rh_detall_ausent ALTER COLUMN id_rhdau SET DEFAULT nextval('public.seq_rh_detall_ausent'::regclass);


--
-- TOC entry 5486 (class 2604 OID 42513)
-- Name: rh_estado_emplea id_rheem; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.rh_estado_emplea ALTER COLUMN id_rheem SET DEFAULT nextval('public.seq_rh_estado_emplea'::regclass);


--
-- TOC entry 5492 (class 2604 OID 42514)
-- Name: rh_estruc_organi id_rheor; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.rh_estruc_organi ALTER COLUMN id_rheor SET DEFAULT nextval('public.seq_rh_estruc_organi'::regclass);


--
-- TOC entry 5496 (class 2604 OID 42515)
-- Name: rh_motivo_ausent id_rhmau; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.rh_motivo_ausent ALTER COLUMN id_rhmau SET DEFAULT nextval('public.seq_rh_motivo_ausent'::regclass);


--
-- TOC entry 5504 (class 2604 OID 42516)
-- Name: rh_seguro id_rhseg; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.rh_seguro ALTER COLUMN id_rhseg SET DEFAULT nextval('public.seq_rh_seguro'::regclass);


--
-- TOC entry 5512 (class 2604 OID 42517)
-- Name: rh_tipo_contrato id_rhtco; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.rh_tipo_contrato ALTER COLUMN id_rhtco SET DEFAULT nextval('public.seq_rh_tipo_contrato'::regclass);


--
-- TOC entry 5520 (class 2604 OID 42518)
-- Name: rh_tipo_empleado id_rhtem; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.rh_tipo_empleado ALTER COLUMN id_rhtem SET DEFAULT nextval('public.seq_rh_tipo_empleado'::regclass);


--
-- TOC entry 5525 (class 2604 OID 42519)
-- Name: rh_titulo id_rhtit; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.rh_titulo ALTER COLUMN id_rhtit SET DEFAULT nextval('public.seq_rh_titulo'::regclass);


--
-- TOC entry 5530 (class 2604 OID 42520)
-- Name: si_campo id_sicam; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.si_campo ALTER COLUMN id_sicam SET DEFAULT nextval('public.seq_si_campo'::regclass);


--
-- TOC entry 5537 (class 2604 OID 42521)
-- Name: si_compania id_sicom; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.si_compania ALTER COLUMN id_sicom SET DEFAULT nextval('public.seq_si_compania'::regclass);


--
-- TOC entry 5542 (class 2604 OID 42522)
-- Name: si_detall_opcion id_sidop; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.si_detall_opcion ALTER COLUMN id_sidop SET DEFAULT nextval('public.seq_si_detall_opcion'::regclass);


--
-- TOC entry 5551 (class 2604 OID 42523)
-- Name: si_opcion id_siopc; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.si_opcion ALTER COLUMN id_siopc SET DEFAULT nextval('public.seq_si_opcion'::regclass);


--
-- TOC entry 5557 (class 2604 OID 42524)
-- Name: si_perfil id_siper; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.si_perfil ALTER COLUMN id_siper SET DEFAULT nextval('public.seq_si_perfil'::regclass);


--
-- TOC entry 5563 (class 2604 OID 42525)
-- Name: si_perfil_proces id_sipro; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.si_perfil_proces ALTER COLUMN id_sipro SET DEFAULT nextval('public.seq_si_perfil_proces'::regclass);


--
-- TOC entry 5569 (class 2604 OID 42526)
-- Name: si_sucursal id_sisuc; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.si_sucursal ALTER COLUMN id_sisuc SET DEFAULT nextval('public.seq_si_sucursal'::regclass);


--
-- TOC entry 5575 (class 2604 OID 42527)
-- Name: si_usuario id_siusu; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.si_usuario ALTER COLUMN id_siusu SET DEFAULT nextval('public.seq_si_usuario'::regclass);


--
-- TOC entry 6233 (class 0 OID 41407)
-- Dependencies: 219
-- Data for Name: as_asistencia; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.as_asistencia (id_asasi, id_sicom, id_sisuc, id_gecon, id_astas, id_ascph, fecha_asasi, hora_asasi, latitud_asasi, longitud_asasi, id_dispositivo, ip_marca_asasi, es_procesada_asasi, observacion_asasi, usu_creacion, fecha_creacion, usu_modificacion, fecha_modificacion, fecha_desde, fecha_hasta) FROM stdin;
2502	1	1	506	1	1	2026-06-06	08:00:00	-2.143200000	-79.916100000	WEB-BROWSER	192.168.1.50	f	Marcación inicial de prueba1	christians	2026-06-07 13:57:56.435667	christians	2026-06-07 14:00:40.523	2026-06-07 13:57:56.437	2026-06-07 14:00:40.523
2701	1	1	1	4	1	2026-06-07	14:45:47	-2.158993082	-79.924490564	WEB-BROWSER	157.100.168.10	f	Procesado vía: Edición manual	christians	2026-06-07 14:46:07.263132	christians	2026-06-07 17:44:13.981	2026-06-07 16:35:26.62	2026-06-07 17:44:13.981
201	1	1	505	2	\N	2026-05-29	08:15:00	-2.143200000	-79.916100000	WEB-BROWSER	192.168.1.50	f	Marcación inicial de prueba	christians	2026-05-30 20:48:58.602273	christians	2026-05-30 20:49:20.815	2026-05-30 20:48:58.72	2026-05-30 20:49:20.815
2701	1	1	1	2	1	2026-06-07	14:45:47	-2.158993082	-79.924490564	WEB-BROWSER	157.100.168.10	f	Edición manual	christians	2026-06-07 14:46:07.263132	christians	2026-06-07 20:44:26.742	2026-06-07 17:45:37.519	2026-06-07 20:44:26.742
101	1	1	1	1	0	2026-05-29	08:15:00	-2.158998335	-79.924513029	WEB-BROWSER	Desconocida	f	Marcación realizada vía web	christians	2026-05-30 20:17:34.742567	christians	2026-06-04 21:56:15.428	2026-06-04 21:54:59.385	2026-06-04 21:56:15.428
3801	1	1	611	1	16	2026-07-21	08:46:41	-2.191654094	-79.880479940	WEB-BROWSER	190.63.238.199	f	Nueva marcación manual	christians	2026-07-21 08:47:09.371709	christians	2026-07-21 08:48:16.428	2026-07-21 08:47:09.56	2026-07-21 08:48:16.428
601	1	1	2	2	0	2026-06-04	21:37:49	-2.158971828	-79.924527521	WEB-BROWSER	Desconocida	f	Marcación realizada vía web	christians	2026-06-04 21:38:14.808106	christians	2026-06-05 13:54:06.997	2026-06-04 21:38:14.811	2026-06-05 13:54:06.997
2803	1	1	1	2	16	2026-06-06	15:00:00	-2.158993082	-79.924490564	WEB-BROWSER	157.100.168.10	f	Procesado vía: Importación Excel	christians	2026-06-07 14:49:28.957132	\N	\N	2026-06-07 14:49:28.957	2999-12-31 23:59:59
601	1	1	1	2	0	2026-06-04	21:37:49	-2.191686622	-79.880372831	WEB-BROWSER	Desconocida	f	Marcación realizada vía web	christians	2026-06-04 21:38:14.808106	christians	2026-06-05 13:56:36.836	2026-06-05 13:54:07.087	2026-06-05 13:56:36.836
2804	1	1	1	1	16	2026-06-06	08:00:00	-2.158993082	-79.924490564	WEB-BROWSER	157.100.168.10	f	Procesado vía: Importación Excel	christians	2026-06-07 14:49:47.384157	\N	\N	2026-06-07 14:49:47.391	2999-12-31 23:59:59
3016	1	1	1	3	17	2026-06-07	16:34:52	-2.158993082	-79.924490564	WEB-BROWSER	157.100.168.10	f	Procesado vía: Importación Excel	christians	2026-06-07 16:34:58.854465	\N	\N	2026-06-07 16:34:58.854	2999-12-31 23:59:59
502	1	1	1	1	0	2026-06-04	21:25:55	-2.158995582	-79.924505658	WEB-BROWSER	Desconocida	f	Marcación realizada vía web	christians	2026-06-04 21:27:17.27184	christians	2026-06-05 14:04:47.771	2026-06-04 21:27:17.277	2026-06-05 14:04:47.771
3701	1	1	511	1	19	2026-07-13	08:29:29	-2.158998316	-79.924521233	WEB-BROWSER	157.100.168.30	f	Nueva marcación manual	pabloz	2026-07-13 10:30:47.276356	pabloz	2026-07-13 10:41:45.973	2026-07-13 10:30:47.362	2026-07-13 10:41:45.973
601	1	1	141	2	0	2026-06-04	21:37:49	-2.191686622	-79.880372831	WEB-BROWSER	Desconocida	f	Marcación realizada vía web	christians	2026-06-04 21:38:14.808106	christians	2026-06-05 15:08:11.25	2026-06-05 13:58:35.433	2026-06-05 15:08:11.25
3701	1	1	511	1	16	2026-07-13	08:29:30	-2.158998316	-79.924521233	WEB-BROWSER	157.100.168.30	f	Edición manual	pabloz	2026-07-13 10:30:47.276356	pabloz	2026-07-13 10:41:45.960274	2026-07-13 10:41:46.005	2999-12-31 23:59:59
701	1	1	2	3	0	2026-06-05	15:08:32	-2.191693142	-79.880377617	WEB-BROWSER	Desconocida	f	Marcación realizada vía web	christians	2026-06-05 15:08:50.754502	christians	2026-06-05 21:39:35.4	2026-06-05 15:08:50.9	2026-06-05 21:39:35.4
601	1	1	2	4	0	2026-06-04	21:37:49	-2.191693142	-79.880377617	WEB-BROWSER	Desconocida	f	Marcación realizada vía web	christians	2026-06-04 21:38:14.808106	christians	2026-06-06 14:55:04.565	2026-06-05 15:09:22.66	2026-06-06 14:55:04.565
2701	1	1	1	2	1	2026-06-07	14:45:47	-2.158993082	-79.924490564	WEB-BROWSER	157.100.168.10	f	Procesado vía: Edición manual	christians	2026-06-07 14:46:07.263132	christians	2026-06-07 16:35:07.418	2026-06-07 14:48:39.574	2026-06-07 16:35:07.418
3801	1	1	611	1	16	2026-07-21	08:47:41	-2.191654094	-79.880479940	WEB-BROWSER	190.63.238.199	f	Edición manual	christians	2026-07-21 08:47:09.371709	christians	2026-07-21 08:48:16.383184	2026-07-21 08:48:16.48	2999-12-31 23:59:59
3802	1	1	611	3	16	2026-07-21	08:48:47	-2.191654094	-79.880479940	WEB-BROWSER	190.63.238.199	f	Nueva marcación manual	christians	2026-07-21 08:49:16.622029	\N	\N	2026-07-21 08:49:16.638	2999-12-31 23:59:59
601	1	1	441	2	0	2026-06-04	21:37:49	-2.159004620	-79.924486154	WEB-BROWSER	Desconocida	f	Marcación realizada vía web	christians	2026-06-04 21:38:14.808106	christians	2026-06-06 14:56:22.276	2026-06-06 14:55:58.047	2026-06-06 14:56:22.276
3803	1	1	611	4	16	2026-07-21	08:49:38	-2.191654094	-79.880479940	WEB-BROWSER	190.63.238.199	f	Nueva marcación manual	christians	2026-07-21 08:50:02.949006	\N	\N	2026-07-21 08:50:02.95	2999-12-31 23:59:59
3804	1	1	611	2	16	2026-07-21	08:50:40	-2.191654094	-79.880479940	WEB-BROWSER	190.63.238.199	f	Nueva marcación manual	christians	2026-07-21 08:50:53.18303	\N	\N	2026-07-21 08:50:53.187	2999-12-31 23:59:59
2701	1	1	1	2	1	2026-06-07	14:45:47	-2.158993082	-79.924490564	WEB-BROWSER	157.100.168.10	f	Procesado vía: Edición manual	christians	2026-06-07 14:46:07.263132	christians	2026-06-07 16:35:26.617	2026-06-07 16:35:07.422	2026-06-07 16:35:26.617
501	1	1	141	3	0	2026-06-04	21:25:55	-2.158964414	-79.924560506	WEB-BROWSER	Desconocida	f	Marcación realizada vía web	christians	2026-06-04 21:26:10.178075	christians	2026-06-06 17:22:19.942	2026-06-06 15:13:00.47	2026-06-06 17:22:19.942
3809	1	1	611	1	16	2026-07-22	08:51:45	-2.191654094	-79.880479940	WEB-BROWSER	190.63.238.199	f	Nueva marcación manual	christians	2026-07-21 08:52:54.924741	\N	\N	2026-07-21 08:52:54.924	2999-12-31 23:59:59
801	1	1	141	3	0	2026-06-06	17:23:54	-2.158999432	-79.924490814	WEB-BROWSER	Desconocida	f	Marcación realizada vía web	christians	2026-06-06 17:24:05.966449	christians	2026-06-06 17:24:27.331	2026-06-06 17:24:05.993	2026-06-06 17:24:27.331
3811	1	1	506	1	17	2026-07-21	08:53:20	-2.191654094	-79.880479940	WEB-BROWSER	190.63.238.199	f	Nueva marcación manual	christians	2026-07-21 08:53:38.362592	\N	\N	2026-07-21 08:53:38.362	2999-12-31 23:59:59
901	1	1	141	2	0	2026-06-06	17:41:21	-2.158975937	-79.924524905	WEB-BROWSER	157.100.168.29	f	Marcación realizada vía web	christians	2026-06-06 17:41:33.609859	christians	2026-06-06 17:41:46.998	2026-06-06 17:41:33.609	2026-06-06 17:41:46.998
1001	1	1	441	1	1	2026-06-06	18:00:59	-2.158975937	-79.924524905	WEB-BROWSER	157.100.168.29	f	Marcación realizada vía web	christians	2026-06-06 18:01:19.312683	christians	2026-06-06 20:34:27.968	2026-06-06 18:01:19.314	2026-06-06 20:34:27.968
501	1	1	1	3	1	2026-06-04	21:25:55	-2.158975937	-79.924524905	WEB-BROWSER	157.100.168.29	f	Marcación realizada vía web	christians	2026-06-04 21:26:10.178075	christians	2026-06-06 20:35:00.802	2026-06-06 20:34:48.569	2026-06-06 20:35:00.802
2701	1	1	1	4	1	2026-06-07	14:45:47	-2.158993082	-79.924490564	WEB-BROWSER	157.100.168.10	f	Edición manual	christians	2026-06-07 14:46:07.263132	christians	2026-06-07 17:45:37.519	2026-06-07 17:44:13.983	2026-06-07 17:45:37.519
2504	1	1	1	1	1	2026-06-07	08:00:00	-2.143200000	-79.916100000	WEB-BROWSER	192.168.1.50	f	Marcación inicial de prueba1	christians	2026-06-07 14:18:01.7932	christians	2026-06-07 14:20:14.745	2026-06-07 14:18:01.795	2026-06-07 14:20:14.745
3102	1	1	1	1	17	2026-06-07	17:43:32	-2.158993082	-79.924490564	WEB-BROWSER	157.100.168.10	f	Nueva marcación manual	christians	2026-06-07 17:43:57.27934	\N	\N	2026-06-07 17:43:57.279	2999-12-31 23:59:59
3201	1	1	1	1	17	2026-06-05	08:00:00	-2.158993082	-79.924490564	WEB-BROWSER	157.100.168.10	f	Importación masiva Excel	christians	2026-06-07 17:46:43.717813	\N	\N	2026-06-07 17:46:43.719	2999-12-31 23:59:59
3202	1	1	1	3	19	2026-06-05	12:00:00	-2.158993082	-79.924490564	WEB-BROWSER	157.100.168.10	f	Importación masiva Excel	christians	2026-06-07 17:46:44.368657	\N	\N	2026-06-07 17:46:44.37	2999-12-31 23:59:59
3203	1	1	1	4	19	2026-06-05	13:00:00	-2.158993082	-79.924490564	WEB-BROWSER	157.100.168.10	f	Importación masiva Excel	christians	2026-06-07 17:46:45.060686	\N	\N	2026-06-07 17:46:45.062	2999-12-31 23:59:59
3204	1	1	1	2	19	2026-06-05	15:00:00	-2.158993082	-79.924490564	WEB-BROWSER	157.100.168.10	f	Importación masiva Excel	christians	2026-06-07 17:46:45.666738	\N	\N	2026-06-07 17:46:45.666	2999-12-31 23:59:59
3017	1	1	141	1	17	2026-06-07	16:40:07	-2.158993082	-79.924490564	WEB-BROWSER	157.100.168.10	f	Procesado vía: Importación Excel	christians	2026-06-07 16:40:14.427459	\N	\N	2026-06-07 16:40:14.427	2999-12-31 23:59:59
2801	1	1	1	3	1	2026-06-06	12:00:00	-2.158993082	-79.924490564	WEB-BROWSER	157.100.168.10	f	Procesado vía: Importación Excel	christians	2026-06-07 14:49:26.953074	christians	2026-06-07 20:39:34.781	2026-06-07 14:49:26.953	2026-06-07 20:39:34.781
2802	1	1	1	4	1	2026-06-06	13:00:00	-2.158993082	-79.924490564	WEB-BROWSER	157.100.168.10	f	Procesado vía: Importación Excel	christians	2026-06-07 14:49:27.987262	christians	2026-06-07 20:43:43.202	2026-06-07 14:49:27.993	2026-06-07 20:43:43.202
2701	1	1	1	4	16	2026-06-07	14:45:47	-2.158973745	-79.924527590	WEB-BROWSER	157.100.168.10	f	Edición manual	christians	2026-06-07 14:46:07.263132	christians	2026-06-20 09:02:47.761	2026-06-07 20:44:26.745	2026-06-20 09:02:47.761
2003	1	1	1	4	1	2026-06-05	13:00:00	-2.158993082	-79.924490564	WEB-BROWSER	157.100.168.10	f	Procesado vía: Importación Excel	christians	2026-06-07 09:05:32.361364	christians	2026-06-07 09:08:09.844	2026-06-07 09:05:32.362	2026-06-07 09:08:09.844
\.


--
-- TOC entry 6234 (class 0 OID 41427)
-- Dependencies: 220
-- Data for Name: as_cab_hora_rota; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.as_cab_hora_rota (id_aschr, id_sicom, id_sisuc, observacion_aschr, fecha_inici_aschr, fecha_final_aschr, estado_aschr, es_plantilla_aschr, usu_creacion, fecha_creacion, usu_modificacion, fecha_modificacion, fecha_desde, fecha_hasta) FROM stdin;
1	1	1	PLANIFICACION ROTATIVA - MAYO 2026	2026-05-01	2026-05-31	ACT	f	sergio.dev	2026-05-31 08:05:14.717603	\N	\N	2026-05-31 08:05:14.717603	2999-12-31 23:59:59
2	1	1	PLANIFICACION ROTATIVA - JUNIO 2026 (PRE-PRODUCCION)	2026-06-01	2026-06-30	BOR	f	sergio.dev	2026-05-31 08:05:14.717603	\N	\N	2026-05-31 08:05:14.717603	2999-12-31 23:59:59
3	1	1	PLANTILLA BASE - TURNOS 24/7 OPERACIONES	2026-01-01	2026-12-31	ACT	t	admin.tthh	2026-05-31 08:05:14.717603	\N	\N	2026-05-31 08:05:14.717603	2999-12-31 23:59:59
\.


--
-- TOC entry 6235 (class 0 OID 41446)
-- Dependencies: 221
-- Data for Name: as_cab_perf_hora; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.as_cab_perf_hora (id_ascph, id_sicom, id_sisuc, nombre_ascph, genera_horas_extra_ascph, paga_nocturnidad_ascph, minutos_minimo_extra_ascph, usu_creacion, fecha_creacion, usu_modificacion, fecha_modificacion, fecha_desde, fecha_hasta) FROM stdin;
16	1	1	Jornada Administrativa	t	f	30	christians	2026-06-13 12:20:20.506	christians	2026-06-13 12:32:31.245	2026-06-13 12:20:20.519	2026-06-13 12:32:31.245
16	1	1	Jornada Administrativa	t	f	40	christians	2026-06-13 12:32:31.237	christians	2026-06-13 12:33:55.751	2026-06-13 12:32:31.299	2026-06-13 12:33:55.751
16	1	1	Jornada Administrativa	t	f	50	christians	2026-06-13 12:33:55.743	christians	2026-06-13 13:36:39.849	2026-06-13 12:33:55.834	2026-06-13 13:36:39.849
16	1	1	Jornada Administrativa	t	f	50	christians	2026-06-13 13:36:39.71	\N	\N	2026-06-13 13:36:39.981	2999-12-31 23:59:59
17	1	1	Administrativa	t	f	30	christians	2026-06-13 13:42:46.37	\N	\N	2026-06-13 13:42:46.468	2999-12-31 23:59:59
18	1	1	OPERATIVO NOCTURNO	t	t	15	christians	2026-06-13 14:32:52.625	christians	2026-06-13 14:34:44.71	2026-06-13 14:32:52.876	2026-06-13 14:34:44.71
20	1	1	Operativo Nocturno	t	t	15	christians	2026-06-13 14:44:34.329	christians	2026-06-13 14:44:59.404	2026-06-13 14:44:34.345	2026-06-13 14:44:59.404
19	1	1	OPERATIVO NOCTURNO	t	t	15	christians	2026-06-13 14:35:27.576	christians	2026-06-13 14:53:15.882	2026-06-13 14:35:27.601	2026-06-13 14:53:15.882
22	1	1	Operativo Nocturno 1	t	t	15	christians	2026-06-14 09:09:34.094	christians	2026-06-14 09:20:38.784	2026-06-14 09:09:34.288	2026-06-14 09:20:38.784
23	1	1	Operativo Nocturno Uno	t	f	0	christians	2026-06-15 12:16:42.742	christians	2026-06-15 12:18:03.798	2026-06-15 12:16:42.769	2026-06-15 12:18:03.798
24	1	1	prueba	t	f	0	christians	2026-06-15 16:00:13.865	christians	2026-06-15 16:02:10.482	2026-06-15 16:00:14.045	2026-06-15 16:02:10.482
25	1	1	prueba	t	f	0	christians	2026-06-20 09:05:36.159	christians	2026-06-20 09:06:49.059	2026-06-20 09:05:36.19	2026-06-20 09:06:49.059
25	1	1	prueba	t	f	0	christians	2026-06-20 09:06:48.955	christians	2026-06-20 09:08:10.845	2026-06-20 09:06:49.074	2026-06-20 09:08:10.845
19	1	1	Operativo Nocturno	t	t	15	christians	2026-06-13 14:53:15.882	christians	2026-06-20 10:51:51.35	2026-06-13 14:53:15.903	2026-06-20 10:51:51.35
19	1	1	Operativo Nocturno	t	t	15	christians	2026-06-20 10:51:43.152	christians	2026-06-20 11:50:49.581	2026-06-20 10:51:53.022	2026-06-20 11:50:49.581
19	1	1	Operativo Nocturno	t	t	15	christians	2026-06-20 11:50:43.311	christians	2026-06-20 11:51:56.966	2026-06-20 11:50:51.353	2026-06-20 11:51:56.966
19	1	1	Operativo Nocturno	t	t	15	christians	2026-06-20 11:51:49.848	christians	2026-06-20 11:53:57.747	2026-06-20 11:52:43.219	2026-06-20 11:53:57.747
19	1	1	Operativo Nocturno	t	t	15	christians	2026-06-20 11:53:30.236	\N	\N	2026-06-20 11:54:51.338	2999-12-31 23:59:59
26	1	1	Jornada Ordinaria Suplementarias	t	f	0	pabloz	2026-07-13 11:07:16.423	\N	\N	2026-07-13 11:07:16.443	2999-12-31 23:59:59
\.


--
-- TOC entry 6236 (class 0 OID 41465)
-- Dependencies: 222
-- Data for Name: as_cab_resu_asis; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.as_cab_resu_asis (id_ascra, id_sicom, id_sisuc, id_notro, id_aseas, fecha_inici_ascra, fecha_final_ascra, descripcion_ascra, total_empleados_ascra, es_calculo_final_ascra, usu_creacion, fecha_creacion, usu_modificacion, fecha_modificacion, fecha_desde, fecha_hasta) FROM stdin;
1	1	1	4	3	2026-04-01	2026-04-30	CIERRE DE ASISTENCIA MENSUAL - ABRIL 2026	150	t	admin.tthh	2026-05-31 08:13:57.11793	\N	\N	2026-05-31 08:13:57.11793	2999-12-31 23:59:59
2	1	1	5	2	2026-05-01	2026-05-31	PROCESAMIENTO PRELIMINAR DE ASISTENCIA - MAYO 2026	155	f	sergio.dev	2026-05-31 08:13:57.11793	\N	\N	2026-05-31 08:13:57.11793	2999-12-31 23:59:59
3	1	1	6	1	2026-06-01	2026-06-30	PERIODO DE ASISTENCIA GENERADO - JUNIO 2026	0	f	sergio.dev	2026-05-31 08:13:57.11793	\N	\N	2026-05-31 08:13:57.11793	2999-12-31 23:59:59
\.


--
-- TOC entry 6237 (class 0 OID 41486)
-- Dependencies: 223
-- Data for Name: as_det_empl_rota; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.as_det_empl_rota (id_asder, id_sicom, id_sisuc, id_asdpr, id_gecon, prioridad_asder, estado_asder, observacion_asder, usu_creacion, fecha_creacion, usu_modificacion, fecha_modificacion, fecha_desde, fecha_hasta) FROM stdin;
1	1	1	10	1	1	ACT	Asignación a turno matutino rotativo	sergio.dev	2026-05-31 08:40:57.444797	\N	\N	2026-05-31 08:40:57.444797	2999-12-31 23:59:59
2	1	1	11	2	1	ACT	Asignación a turno matutino rotativo	sergio.dev	2026-05-31 08:40:57.444797	\N	\N	2026-05-31 08:40:57.444797	2999-12-31 23:59:59
3	1	1	12	141	2	ACT	Turno de contingencia asignado	admin.tthh	2026-05-31 08:40:57.444797	\N	\N	2026-05-31 08:40:57.444797	2999-12-31 23:59:59
\.


--
-- TOC entry 6238 (class 0 OID 41505)
-- Dependencies: 224
-- Data for Name: as_det_hora_perf; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.as_det_hora_perf (id_asdhp, id_sicom, id_sisuc, id_ascph, id_astho, hora_inicia_asdhp, hora_final_asdhp, prioridad_asdhp, usu_creacion, fecha_creacion, usu_modificacion, fecha_modificacion, fecha_desde, fecha_hasta) FROM stdin;
27	1	1	16	1	08:00:00	14:00:00	1	christians	2026-06-13 12:20:20.506	christians	2026-06-13 13:36:39.712	2026-06-13 12:33:55.743	2026-06-13 13:36:39.712
28	1	1	16	1	15:00:00	18:00:00	2	christians	2026-06-13 12:20:20.506	christians	2026-06-13 13:36:39.712	2026-06-13 12:33:55.743	2026-06-13 13:36:39.712
27	1	1	16	1	08:00:00	14:00:00	1	christians	2026-06-13 13:36:39.71	\N	\N	2026-06-13 13:36:39.71	2999-12-31 23:59:59
28	1	1	16	1	15:00:00	18:00:00	2	christians	2026-06-13 13:36:39.71	\N	\N	2026-06-13 13:36:39.71	2999-12-31 23:59:59
31	1	1	17	1	08:00:00	17:00:00	1	christians	2026-06-13 13:42:46.37	\N	\N	2026-06-13 13:42:46.37	2999-12-31 23:59:59
32	1	1	18	2	22:00:00	06:00:00	1	christians	2026-06-13 14:32:52.625	christians	2026-06-13 14:34:44.593	2026-06-13 14:32:52.625	2026-06-13 14:34:44.593
33	1	1	19	2	22:00:00	06:00:00	1	christians	2026-06-13 14:35:27.576	christians	2026-06-13 14:43:31.16	2026-06-13 14:35:27.576	2026-06-13 14:43:31.16
34	1	1	20	2	22:00:00	06:00:00	1	christians	2026-06-13 14:44:34.329	christians	2026-06-13 14:44:59.399	2026-06-13 14:44:34.329	2026-06-13 14:44:59.399
36	1	1	22	2	22:00:00	06:00:00	1	christians	2026-06-14 09:09:34.094	christians	2026-06-14 09:20:38.644	2026-06-14 09:09:34.094	2026-06-14 09:20:38.644
37	1	1	24	1	08:30:00	17:30:00	0	christians	2026-06-15 16:00:13.865	christians	2026-06-15 16:02:00.669	2026-06-15 16:00:13.865	2026-06-15 16:02:00.669
38	1	1	24	1	08:00:00	12:00:00	0	christians	2026-06-15 16:00:13.865	christians	2026-06-15 16:02:10.476	2026-06-15 16:00:13.865	2026-06-15 16:02:10.476
39	1	1	25	1	08:30:00	17:30:00	0	christians	2026-06-20 09:05:36.159	christians	2026-06-20 09:06:48.957	2026-06-20 09:05:36.159	2026-06-20 09:06:48.957
40	1	1	25	2	08:00:00	17:30:00	0	christians	2026-06-20 09:05:36.159	christians	2026-06-20 09:06:48.957	2026-06-20 09:05:36.159	2026-06-20 09:06:48.957
41	1	1	25	1	08:30:00	18:00:00	0	christians	2026-06-20 09:06:48.955	christians	2026-06-20 09:08:10.843	2026-06-20 09:06:48.955	2026-06-20 09:08:10.843
42	1	1	25	2	08:00:00	17:30:00	0	christians	2026-06-20 09:06:48.955	christians	2026-06-20 09:08:10.843	2026-06-20 09:06:48.955	2026-06-20 09:08:10.843
35	1	1	19	2	22:00:00	06:00:00	1	christians	2026-06-13 14:53:15.882	christians	2026-06-20 10:51:43.152	2026-06-13 14:53:15.882	2026-06-20 10:51:43.152
43	1	1	19	2	22:00:00	06:00:00	1	christians	2026-06-20 10:51:43.152	christians	2026-06-20 11:50:43.311	2026-06-20 10:51:43.152	2026-06-20 11:50:43.311
44	1	1	19	2	22:30:00	06:00:00	1	christians	2026-06-20 11:50:43.311	christians	2026-06-20 11:51:49.848	2026-06-20 11:50:43.311	2026-06-20 11:51:49.848
45	1	1	19	2	22:50:00	06:00:00	1	christians	2026-06-20 11:51:49.848	christians	2026-06-20 11:53:30.236	2026-06-20 11:51:49.848	2026-06-20 11:53:30.236
46	1	1	19	2	22:50:00	06:00:00	1	christians	2026-06-20 11:53:30.236	\N	\N	2026-06-20 11:53:30.236	2999-12-31 23:59:59
47	1	1	26	2	17:30:00	00:30:00	0	pabloz	2026-07-13 11:07:16.423	\N	\N	2026-07-13 11:07:16.423	2999-12-31 23:59:59
\.


--
-- TOC entry 6239 (class 0 OID 41525)
-- Dependencies: 225
-- Data for Name: as_det_perf_rota; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.as_det_perf_rota (id_asdpr, id_sicom, id_sisuc, id_aschr, id_rhemp, orden_aschr, es_lider_grupo, usu_creacion, fecha_creacion, usu_modificacion, fecha_modificacion, fecha_desde, fecha_hasta) FROM stdin;
10	1	1	1	1001	1	t	sergio.dev	2026-05-31 08:25:21.367145	\N	\N	2026-05-31 08:25:21.367145	2999-12-31 23:59:59
11	1	1	1	1002	2	f	sergio.dev	2026-05-31 08:25:21.367145	\N	\N	2026-05-31 08:25:21.367145	2999-12-31 23:59:59
12	1	1	2	1001	1	t	admin.tthh	2026-05-31 08:25:21.367145	\N	\N	2026-05-31 08:25:21.367145	2999-12-31 23:59:59
\.


--
-- TOC entry 6240 (class 0 OID 41544)
-- Dependencies: 226
-- Data for Name: as_det_resu_asis; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.as_det_resu_asis (id_asdra, id_sicom, id_sisuc, id_ascra, id_gecon, id_ascph, id_astho, id_rhcar, id_aseas, cantidad_hora_asdra, valor_hora_asdra, valor_total_asdra, es_descuento_asdra, observacion_asdra, usu_creacion, fecha_creacion, usu_modificacion, fecha_modificacion, fecha_desde, fecha_hasta, procesado_asrai, id_nocro_asrai, fecha_proceso_nomina) FROM stdin;
1	1	1	2	505	1	1	10	2	160.00	5.0000	800.00	f	Total de horas normales del periodo de asistencia	sergio.dev	2026-05-31 08:26:53.284066	\N	\N	2026-05-31 08:26:53.284066	2999-12-31 23:59:59	t	2	2026-07-12 16:38:58.212954
2	1	1	2	505	1	3	10	2	12.50	7.5000	93.75	f	Horas suplementarias calculadas automáticamente por el sistema	sergio.dev	2026-05-31 08:26:53.284066	\N	\N	2026-05-31 08:26:53.284066	2999-12-31 23:59:59	t	2	2026-07-12 16:38:58.212954
3	1	1	2	505	1	4	10	2	2.15	5.0000	10.75	t	Descuento acumulado por retrasos injustificados en la entrada	admin.tthh	2026-05-31 08:26:53.284066	\N	\N	2026-05-31 08:26:53.284066	2999-12-31 23:59:59	t	2	2026-07-12 16:38:58.212954
\.


--
-- TOC entry 6241 (class 0 OID 41565)
-- Dependencies: 227
-- Data for Name: as_deta_dia_perf; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.as_deta_dia_perf (id_asddp, id_sicom, id_sisuc, id_ascph, id_gedse, es_dia_laboral_asddp, aplica_recargo_noct_asddp, usu_creacion, fecha_creacion, usu_modificacion, fecha_modificacion, fecha_desde, fecha_hasta) FROM stdin;
52	1	1	24	5	t	f	christians	2026-06-15 16:00:13.865	christians	2026-06-15 16:01:41.766	2026-06-15 16:00:13.865	2026-06-15 16:01:41.766
51	1	1	24	1	t	t	christians	2026-06-15 16:00:13.865	christians	2026-06-15 16:02:10.476	2026-06-15 16:00:13.865	2026-06-15 16:02:10.476
27	1	1	16	1	t	t	christians	2026-06-13 12:20:20.506	christians	2026-06-13 13:36:39.843	2026-06-13 12:33:55.743	2026-06-13 13:36:39.843
28	1	1	16	2	t	t	christians	2026-06-13 12:20:20.506	christians	2026-06-13 13:36:39.843	2026-06-13 12:33:55.743	2026-06-13 13:36:39.843
27	1	1	16	1	t	t	christians	2026-06-13 13:36:39.71	\N	\N	2026-06-13 13:36:39.71	2999-12-31 23:59:59
28	1	1	16	2	t	t	christians	2026-06-13 13:36:39.71	\N	\N	2026-06-13 13:36:39.71	2999-12-31 23:59:59
31	1	1	17	1	t	f	christians	2026-06-13 13:42:46.37	\N	\N	2026-06-13 13:42:46.37	2999-12-31 23:59:59
32	1	1	17	2	t	f	christians	2026-06-13 13:42:46.37	\N	\N	2026-06-13 13:42:46.37	2999-12-31 23:59:59
33	1	1	17	3	t	f	christians	2026-06-13 13:42:46.37	\N	\N	2026-06-13 13:42:46.37	2999-12-31 23:59:59
34	1	1	17	4	t	f	christians	2026-06-13 13:42:46.37	\N	\N	2026-06-13 13:42:46.37	2999-12-31 23:59:59
35	1	1	17	5	t	f	christians	2026-06-13 13:42:46.37	\N	\N	2026-06-13 13:42:46.37	2999-12-31 23:59:59
36	1	1	18	6	t	t	christians	2026-06-13 14:32:52.625	christians	2026-06-13 14:34:44.71	2026-06-13 14:32:52.625	2026-06-13 14:34:44.71
37	1	1	18	7	t	t	christians	2026-06-13 14:32:52.625	christians	2026-06-13 14:34:44.71	2026-06-13 14:32:52.625	2026-06-13 14:34:44.71
38	1	1	18	1	t	t	christians	2026-06-13 14:32:52.625	christians	2026-06-13 14:34:44.71	2026-06-13 14:32:52.625	2026-06-13 14:34:44.71
42	1	1	20	6	t	t	christians	2026-06-13 14:44:34.329	christians	2026-06-13 14:44:59.402	2026-06-13 14:44:34.329	2026-06-13 14:44:59.402
43	1	1	20	7	t	t	christians	2026-06-13 14:44:34.329	christians	2026-06-13 14:44:59.402	2026-06-13 14:44:34.329	2026-06-13 14:44:59.402
44	1	1	20	1	t	t	christians	2026-06-13 14:44:34.329	christians	2026-06-13 14:44:59.402	2026-06-13 14:44:34.329	2026-06-13 14:44:59.402
39	1	1	19	6	t	t	christians	2026-06-13 14:35:27.576	christians	2026-06-13 14:53:15.882	2026-06-13 14:35:27.576	2026-06-13 14:53:15.882
40	1	1	19	7	t	t	christians	2026-06-13 14:35:27.576	christians	2026-06-13 14:53:15.882	2026-06-13 14:35:27.576	2026-06-13 14:53:15.882
41	1	1	19	1	t	t	christians	2026-06-13 14:35:27.576	christians	2026-06-13 14:53:15.882	2026-06-13 14:35:27.576	2026-06-13 14:53:15.882
48	1	1	22	6	t	t	christians	2026-06-14 09:09:34.094	christians	2026-06-14 09:20:38.783	2026-06-14 09:09:34.094	2026-06-14 09:20:38.783
49	1	1	22	7	t	t	christians	2026-06-14 09:09:34.094	christians	2026-06-14 09:20:38.783	2026-06-14 09:09:34.094	2026-06-14 09:20:38.783
50	1	1	22	1	t	t	christians	2026-06-14 09:09:34.094	christians	2026-06-14 09:20:38.783	2026-06-14 09:09:34.094	2026-06-14 09:20:38.783
53	1	1	25	1	t	f	christians	2026-06-20 09:05:36.159	christians	2026-06-20 09:06:49.054	2026-06-20 09:05:36.159	2026-06-20 09:06:49.054
54	1	1	25	2	t	f	christians	2026-06-20 09:05:36.159	christians	2026-06-20 09:06:49.054	2026-06-20 09:05:36.159	2026-06-20 09:06:49.054
55	1	1	25	3	t	f	christians	2026-06-20 09:05:36.159	christians	2026-06-20 09:06:49.054	2026-06-20 09:05:36.159	2026-06-20 09:06:49.054
53	1	1	25	1	t	f	christians	2026-06-20 09:06:48.955	christians	2026-06-20 09:08:10.845	2026-06-20 09:06:48.955	2026-06-20 09:08:10.845
54	1	1	25	2	t	f	christians	2026-06-20 09:06:48.955	christians	2026-06-20 09:08:10.845	2026-06-20 09:06:48.955	2026-06-20 09:08:10.845
55	1	1	25	3	t	f	christians	2026-06-20 09:06:48.955	christians	2026-06-20 09:08:10.845	2026-06-20 09:06:48.955	2026-06-20 09:08:10.845
45	1	1	19	6	t	t	christians	2026-06-13 14:53:15.882	christians	2026-06-20 10:51:50.073	2026-06-13 14:53:15.882	2026-06-20 10:51:50.073
46	1	1	19	7	t	t	christians	2026-06-13 14:53:15.882	christians	2026-06-20 10:51:50.073	2026-06-13 14:53:15.882	2026-06-20 10:51:50.073
47	1	1	19	1	t	t	christians	2026-06-13 14:53:15.882	christians	2026-06-20 10:51:50.073	2026-06-13 14:53:15.882	2026-06-20 10:51:50.073
45	1	1	19	6	t	f	christians	2026-06-20 10:51:43.152	christians	2026-06-20 11:50:47.753	2026-06-20 10:51:43.152	2026-06-20 11:50:47.753
46	1	1	19	7	t	t	christians	2026-06-20 10:51:43.152	christians	2026-06-20 11:50:47.753	2026-06-20 10:51:43.152	2026-06-20 11:50:47.753
47	1	1	19	1	t	t	christians	2026-06-20 10:51:43.152	christians	2026-06-20 11:50:47.753	2026-06-20 10:51:43.152	2026-06-20 11:50:47.753
45	1	1	19	6	t	f	christians	2026-06-20 11:50:43.311	christians	2026-06-20 11:51:55.282	2026-06-20 11:50:43.311	2026-06-20 11:51:55.282
46	1	1	19	7	t	t	christians	2026-06-20 11:50:43.311	christians	2026-06-20 11:51:55.282	2026-06-20 11:50:43.311	2026-06-20 11:51:55.282
47	1	1	19	1	t	t	christians	2026-06-20 11:50:43.311	christians	2026-06-20 11:51:55.282	2026-06-20 11:50:43.311	2026-06-20 11:51:55.282
45	1	1	19	6	t	f	christians	2026-06-20 11:51:49.848	christians	2026-06-20 11:53:54.879	2026-06-20 11:51:49.848	2026-06-20 11:53:54.879
46	1	1	19	7	t	t	christians	2026-06-20 11:51:49.848	christians	2026-06-20 11:53:54.879	2026-06-20 11:51:49.848	2026-06-20 11:53:54.879
47	1	1	19	1	t	t	christians	2026-06-20 11:51:49.848	christians	2026-06-20 11:53:54.879	2026-06-20 11:51:49.848	2026-06-20 11:53:54.879
45	1	1	19	2	t	f	christians	2026-06-20 11:53:30.236	\N	\N	2026-06-20 11:53:30.236	2999-12-31 23:59:59
46	1	1	19	7	t	t	christians	2026-06-20 11:53:30.236	\N	\N	2026-06-20 11:53:30.236	2999-12-31 23:59:59
47	1	1	19	1	t	t	christians	2026-06-20 11:53:30.236	\N	\N	2026-06-20 11:53:30.236	2999-12-31 23:59:59
56	1	1	26	1	f	t	pabloz	2026-07-13 11:07:16.423	\N	\N	2026-07-13 11:07:16.423	2999-12-31 23:59:59
\.


--
-- TOC entry 6242 (class 0 OID 41584)
-- Dependencies: 228
-- Data for Name: as_estado_asisten; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.as_estado_asisten (id_aseas, id_sicom, id_sisuc, nombre_aseas, genera_alerta_aseas, afecta_puntualidad_aseas, color_hex_aseas, icono_aseas, usu_creacion, fecha_creacion, usu_modificacion, fecha_modificacion, fecha_desde, fecha_hasta) FROM stdin;
1	1	1	PUNTUAL	f	f	#28A745	bi-check-circle-fill	sergio.dev	2026-05-31 08:30:51.299843	\N	\N	2026-05-31 08:30:51.299843	2999-12-31 23:59:59
2	1	1	ATRASO	t	t	#FFC107	bi-exclamation-triangle-fill	sergio.dev	2026-05-31 08:30:51.299843	\N	\N	2026-05-31 08:30:51.299843	2999-12-31 23:59:59
3	1	1	FALTA INJUSTIFICADA	t	t	#DC3545	bi-x-circle-fill	admin.tthh	2026-05-31 08:30:51.299843	\N	\N	2026-05-31 08:30:51.299843	2999-12-31 23:59:59
4	1	1	PERMISO JUSTIFICADO	f	f	#007BFF	bi-file-earmark-text-fill	admin.tthh	2026-05-31 08:30:51.299843	\N	\N	2026-05-31 08:30:51.299843	2999-12-31 23:59:59
5	1	1	VACACIONES	f	f	#17A2B8	bi-airplane-fill	admin.tthh	2026-05-31 08:30:51.299843	\N	\N	2026-05-31 08:30:51.299843	2999-12-31 23:59:59
\.


--
-- TOC entry 6243 (class 0 OID 41603)
-- Dependencies: 229
-- Data for Name: as_tipo_asistenc; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.as_tipo_asistenc (id_astas, id_sicom, id_sisuc, nombre_astas, sentido_astas, es_tiempo_alimentacion, exige_ubicacion_astas, usu_creacion, fecha_creacion, usu_modificacion, fecha_modificacion, fecha_desde, fecha_hasta) FROM stdin;
1	1	1	ENTRADA JORNADA	1	f	t	sergio.dev	2026-05-31 08:33:26.387134	\N	\N	2026-05-31 08:33:26.387134	2999-12-31 23:59:59
2	1	1	SALIDA JORNADA	-1	f	f	sergio.dev	2026-05-31 08:33:26.387134	\N	\N	2026-05-31 08:33:26.387134	2999-12-31 23:59:59
3	1	1	SALIDA A ALMUERZO	-1	t	f	admin.tthh	2026-05-31 08:33:26.387134	\N	\N	2026-05-31 08:33:26.387134	2999-12-31 23:59:59
4	1	1	RETORNO DE ALMUERZO	1	t	f	admin.tthh	2026-05-31 08:33:26.387134	\N	\N	2026-05-31 08:33:26.387134	2999-12-31 23:59:59
\.


--
-- TOC entry 6244 (class 0 OID 41623)
-- Dependencies: 230
-- Data for Name: as_tipo_hora; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.as_tipo_hora (id_astho, id_sicom, id_sisuc, id_norub, nombre_astho, codigo_astho, recargo_astho, es_hora_base_astho, usu_creacion, fecha_creacion, usu_modificacion, fecha_modificacion, fecha_desde, fecha_hasta) FROM stdin;
1	1	1	101	HORAS NORMALES ORDINARIAS	HN	0.00	t	sergio.dev	2026-05-31 08:37:38.00931	\N	\N	2026-05-31 08:37:38.00931	2999-12-31 23:59:59
2	1	1	102	HORAS SUPLEMENTARIAS 50%	HS50	0.50	f	sergio.dev	2026-05-31 08:37:38.00931	\N	\N	2026-05-31 08:37:38.00931	2999-12-31 23:59:59
3	1	1	103	HORAS EXTRAORDINARIAS 100%	HE100	1.00	f	admin.tthh	2026-05-31 08:37:38.00931	\N	\N	2026-05-31 08:37:38.00931	2999-12-31 23:59:59
4	1	1	201	DESCUENTO POR ATRASO / FALTA	DESC_ATR	0.00	f	admin.tthh	2026-05-31 08:37:38.00931	\N	\N	2026-05-31 08:37:38.00931	2999-12-31 23:59:59
\.


--
-- TOC entry 6378 (class 0 OID 57527)
-- Dependencies: 364
-- Data for Name: co_cab_comprobante; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.co_cab_comprobante (id_cocom, id_sicom, numero_cocom, fecha_cocom, concepto_cocom, estado_cocom, origen_cocom, id_origen, total_debe_cocom, total_haber_cocom, fecha_desde, fecha_hasta, id_cocom_reverso, es_reverso_cocom, usu_creacion, fecha_creacion, usu_modificacion, fecha_modificacion) FROM stdin;
17	1	NOM-81	2026-07-31	ROL 81	C	NOMINA	81	30049.75	30049.75	2026-07-21 16:27:39.667	2999-12-31 23:59:59	\N	\N	christians	2026-07-21 16:27:39.667	\N	\N
\.


--
-- TOC entry 6375 (class 0 OID 57512)
-- Dependencies: 361
-- Data for Name: co_centro_costo; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.co_centro_costo (id_cocco, id_sicom, codigo_cocco, nombre_cocco, descripcion_cocco, fecha_desde, fecha_hasta, usu_creacion, fecha_creacion, usu_modificacion, fecha_modificacion) FROM stdin;
1	1	ADM	ADMINISTRACION	Area Administrativa	2026-07-07 17:35:25.105848	2999-12-31 23:59:59	admin	2026-07-08 21:51:53.172899	\N	\N
2	1	TH	TALENTO HUMANO	Recursos Humanos	2026-07-07 17:35:25.105848	2999-12-31 23:59:59	admin	2026-07-08 21:51:53.172899	\N	\N
3	1	VEN	VENTAS	Area Comercial	2026-07-07 17:35:25.105848	2999-12-31 23:59:59	admin	2026-07-08 21:51:53.172899	\N	\N
4	1	OPE	OPERACIONES	Operaciones	2026-07-07 17:35:25.105848	2999-12-31 23:59:59	admin	2026-07-08 21:51:53.172899	\N	\N
\.


--
-- TOC entry 6380 (class 0 OID 57541)
-- Dependencies: 366
-- Data for Name: co_det_comprobante; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.co_det_comprobante (id_codco, id_sicom, id_cocom, id_copcu, id_cocco, debe_codco, haber_codco, referencia_codco, fecha_desde, fecha_hasta, usu_creacion, fecha_creacion, usu_modificacion, fecha_modificacion) FROM stdin;
73	1	17	25	\N	470.04	0.00	\N	2026-07-21 16:27:39.667	2999-12-31 23:59:59	christians	2026-07-21 16:27:39.667	\N	\N
74	1	17	24	\N	1870.91	0.00	\N	2026-07-21 16:27:39.667	2999-12-31 23:59:59	christians	2026-07-21 16:27:39.667	\N	\N
75	1	17	22	\N	0.00	546.00	\N	2026-07-21 16:27:39.667	2999-12-31 23:59:59	christians	2026-07-21 16:27:39.667	\N	\N
76	1	17	14	\N	2667.62	0.00	\N	2026-07-21 16:27:39.667	2999-12-31 23:59:59	christians	2026-07-21 16:27:39.667	\N	\N
77	1	17	26	\N	1870.18	0.00	\N	2026-07-21 16:27:39.667	2999-12-31 23:59:59	christians	2026-07-21 16:27:39.667	\N	\N
78	1	17	22	\N	23171.00	0.00	\N	2026-07-21 16:27:39.667	2999-12-31 23:59:59	christians	2026-07-21 16:27:39.667	\N	\N
79	1	17	13	\N	0.00	2121.62	\N	2026-07-21 16:27:39.667	2999-12-31 23:59:59	christians	2026-07-21 16:27:39.667	\N	\N
80	1	17	14	\N	0.00	27382.13	\N	2026-07-21 16:27:39.667	2999-12-31 23:59:59	christians	2026-07-21 16:27:39.667	\N	\N
\.


--
-- TOC entry 6374 (class 0 OID 57498)
-- Dependencies: 360
-- Data for Name: co_periodo; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.co_periodo (id_coper, id_sicom, anio_coper, mes_coper, estado_coper, fecha_inicio_coper, fecha_fin_coper, fecha_desde, fecha_hasta, usu_creacion, fecha_creacion, usu_modificacion, fecha_modificacion) FROM stdin;
1	1	2026	1	A	2026-01-01	2026-01-31	2026-07-07 17:34:31.600885	2999-12-31 23:59:59	admin	2026-07-08 21:48:04.743113	\N	\N
2	1	2026	2	A	2026-02-01	2026-02-28	2026-07-07 17:34:31.600885	2999-12-31 23:59:59	admin	2026-07-08 21:48:04.743113	\N	\N
3	1	2026	3	A	2026-03-01	2026-03-31	2026-07-07 17:34:31.600885	2999-12-31 23:59:59	admin	2026-07-08 21:48:04.743113	\N	\N
4	1	2026	4	A	2026-04-01	2026-04-30	2026-07-12 16:16:23.463095	2999-12-31 23:59:59	admin	2026-07-12 16:16:23.463095	\N	\N
5	1	2026	5	A	2026-05-01	2026-05-31	2026-07-12 16:16:23.463095	2999-12-31 23:59:59	admin	2026-07-12 16:16:23.463095	\N	\N
6	1	2026	6	A	2026-06-01	2026-06-30	2026-07-12 16:16:23.463095	2999-12-31 23:59:59	admin	2026-07-12 16:16:23.463095	\N	\N
7	1	2026	7	A	2026-07-01	2026-07-31	2026-07-12 16:16:23.463095	2999-12-31 23:59:59	admin	2026-07-12 16:16:23.463095	\N	\N
8	1	2026	8	A	2026-08-01	2026-08-31	2026-07-12 16:16:23.463095	2999-12-31 23:59:59	admin	2026-07-12 16:16:23.463095	\N	\N
9	1	2026	9	A	2026-09-01	2026-09-30	2026-07-12 16:16:23.463095	2999-12-31 23:59:59	admin	2026-07-12 16:16:23.463095	\N	\N
10	1	2026	10	A	2026-10-01	2026-10-31	2026-07-12 16:16:23.463095	2999-12-31 23:59:59	admin	2026-07-12 16:16:23.463095	\N	\N
11	1	2026	11	A	2026-11-01	2026-11-30	2026-07-12 16:16:23.463095	2999-12-31 23:59:59	admin	2026-07-12 16:16:23.463095	\N	\N
12	1	2026	12	A	2026-12-01	2026-12-31	2026-07-12 16:16:23.463095	2999-12-31 23:59:59	admin	2026-07-12 16:16:23.463095	\N	\N
\.


--
-- TOC entry 6372 (class 0 OID 57483)
-- Dependencies: 358
-- Data for Name: co_plan_cuenta; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.co_plan_cuenta (id_copcu, id_sicom, codigo_copcu, nombre_copcu, nivel_copcu, tipo_copcu, acepta_movimiento_copcu, id_padre_copcu, usu_creacion, fecha_creacion, usu_modificacion, fecha_modificacion, fecha_desde, fecha_hasta) FROM stdin;
1	1	1	ACTIVO	1	A	f	\N	ADMIN	2026-07-07 17:32:18.523565	\N	\N	2026-07-07 17:32:18.523565	2999-12-31 23:59:59
2	1	1.1	ACTIVO CORRIENTE	2	A	f	1	ADMIN	2026-07-07 17:32:18.523565	\N	\N	2026-07-07 17:32:18.523565	2999-12-31 23:59:59
3	1	1.1.01	CAJA	3	A	t	2	ADMIN	2026-07-07 17:32:18.523565	\N	\N	2026-07-07 17:32:18.523565	2999-12-31 23:59:59
4	1	1.1.02	BANCOS	3	A	t	2	ADMIN	2026-07-07 17:32:18.523565	\N	\N	2026-07-07 17:32:18.523565	2999-12-31 23:59:59
10	1	2	PASIVO	1	P	f	\N	ADMIN	2026-07-07 17:32:37.983476	\N	\N	2026-07-07 17:32:37.983476	2999-12-31 23:59:59
11	1	2.1	PASIVO CORRIENTE	2	P	f	10	ADMIN	2026-07-07 17:32:37.983476	\N	\N	2026-07-07 17:32:37.983476	2999-12-31 23:59:59
12	1	2.1.01	PROVEEDORES	3	P	t	11	ADMIN	2026-07-07 17:32:37.983476	\N	\N	2026-07-07 17:32:37.983476	2999-12-31 23:59:59
13	1	2.1.02	IESS POR PAGAR	3	P	t	11	ADMIN	2026-07-07 17:32:37.983476	\N	\N	2026-07-07 17:32:37.983476	2999-12-31 23:59:59
14	1	2.1.03	SUELDOS POR PAGAR	3	P	t	11	ADMIN	2026-07-07 17:32:37.983476	\N	\N	2026-07-07 17:32:37.983476	2999-12-31 23:59:59
20	1	5	GASTOS	1	G	f	\N	ADMIN	2026-07-07 17:33:20.960441	\N	\N	2026-07-07 17:33:20.960441	2999-12-31 23:59:59
21	1	5.1	GASTOS PERSONAL	2	G	f	20	ADMIN	2026-07-07 17:33:20.960441	\N	\N	2026-07-07 17:33:20.960441	2999-12-31 23:59:59
22	1	5.1.01	SUELDOS	3	G	t	21	ADMIN	2026-07-07 17:33:20.960441	\N	\N	2026-07-07 17:33:20.960441	2999-12-31 23:59:59
23	1	5.1.02	HORAS EXTRA	3	G	t	21	ADMIN	2026-07-07 17:33:20.960441	\N	\N	2026-07-07 17:33:20.960441	2999-12-31 23:59:59
24	1	5.1.03	DECIMO TERCERO	3	G	t	21	ADMIN	2026-07-07 17:33:20.960441	\N	\N	2026-07-07 17:33:20.960441	2999-12-31 23:59:59
25	1	5.1.04	DECIMO CUARTO	3	G	t	21	ADMIN	2026-07-07 17:33:20.960441	\N	\N	2026-07-07 17:33:20.960441	2999-12-31 23:59:59
26	1	5.1.05	FONDO RESERVA	3	G	t	21	ADMIN	2026-07-07 17:33:20.960441	\N	\N	2026-07-07 17:33:20.960441	2999-12-31 23:59:59
\.


--
-- TOC entry 6382 (class 0 OID 57557)
-- Dependencies: 368
-- Data for Name: co_plantilla_contable; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.co_plantilla_contable (id_copla, id_sicom, codigo_copla, nombre_copla, origen_copla, activa_copla, fecha_desde, fecha_hasta, usu_creacion, fecha_creacion, usu_modificacion, fecha_modificacion) FROM stdin;
1	1	NOMINA	PLANTILLA NOMINA	NOMINA	t	2026-07-07 17:55:39.313855	2999-12-31 23:59:59	admin	2026-07-08 21:59:10.83169	\N	\N
\.


--
-- TOC entry 6384 (class 0 OID 57567)
-- Dependencies: 370
-- Data for Name: co_plantilla_detalle; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.co_plantilla_detalle (id_copld, id_sicom, id_copla, id_norub, id_cuenta_debe, id_cuenta_haber, id_cocco, fecha_desde, fecha_hasta, usu_creacion, fecha_creacion, usu_modificacion, fecha_modificacion) FROM stdin;
1	1	1	1	22	14	\N	2026-07-07 17:55:58.8758	2999-12-31 23:59:59	admin	2026-07-08 22:00:39.735358	\N	\N
12	1	1	105	22	14	\N	2026-07-12 16:49:15.709142	2999-12-31 23:59:59	admin	2026-07-12 16:49:15.709142	\N	\N
20	1	1	201	14	22	\N	2026-07-12 16:49:15.709142	2999-12-31 23:59:59	admin	2026-07-12 16:49:15.709142	\N	\N
21	1	1	205	14	22	\N	2026-07-12 16:49:15.709142	2999-12-31 23:59:59	admin	2026-07-12 16:49:15.709142	\N	\N
31	1	1	304	14	22	\N	2026-07-12 16:49:15.709142	2999-12-31 23:59:59	admin	2026-07-12 16:49:15.709142	\N	\N
50	1	1	501	22	14	\N	2026-07-12 16:49:15.709142	2999-12-31 23:59:59	admin	2026-07-12 16:49:15.709142	\N	\N
51	1	1	502	14	22	\N	2026-07-12 16:49:15.709142	2999-12-31 23:59:59	admin	2026-07-12 16:49:15.709142	\N	\N
10	1	1	101	22	14	\N	2026-07-12 16:49:15.709142	2999-12-31 23:59:59	admin	2026-07-12 16:49:15.709142	\N	\N
11	1	1	102	23	14	\N	2026-07-12 16:49:15.709142	2999-12-31 23:59:59	admin	2026-07-12 16:49:15.709142	\N	\N
41	1	1	402	24	14	\N	2026-07-12 16:49:15.709142	2999-12-31 23:59:59	admin	2026-07-12 16:49:15.709142	\N	\N
42	1	1	403	25	14	\N	2026-07-12 16:49:15.709142	2999-12-31 23:59:59	admin	2026-07-12 16:49:15.709142	\N	\N
40	1	1	401	26	14	\N	2026-07-12 16:49:15.709142	2999-12-31 23:59:59	admin	2026-07-12 16:49:15.709142	\N	\N
30	1	1	302	14	13	\N	2026-07-12 16:49:15.709142	2999-12-31 23:59:59	admin	2026-07-12 16:49:15.709142	\N	\N
\.


--
-- TOC entry 6246 (class 0 OID 41642)
-- Dependencies: 232
-- Data for Name: ge_contacto; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.ge_contacto (id_gecon, id_sicom, id_sisuc, identificac_gecon, nombre_gecon, apellido_gecon, fecha_nacim_gecon, id_gegen, id_geeci, fecha_ingre_gecon, fecha_salid_gecon, sueldo_gecon, id_rheem, id_rhtco, id_rhcar, id_rheor, id_notro, id_rhtem, id_rhseg, id_gefpg, id_ascph, alterno_gecon, id_rhtit, id_rhcon, porce_disca_gecon, telefono_gecon, correo_gecon, id_gelge, sector_gecon, foto_gecon, id_siusu, id_rhcsa, fecha_siste_gecon, usu_creacion, fecha_creacion, usu_modificacion, fecha_modificacion, fecha_desde, fecha_hasta, movil_gecon, calle_gecon) FROM stdin;
141	1	1	1725544335	Javier12	Prueba12	1990-05-09	1	1	2026-07-19	\N	1800.00	1	1	1	1	1	1	1	1	16	BIO001	1	1	0.00	042345678	christian.suarez@empresa.com	1	ALBORADA	data:image/png;base64,iVBORw0KGgoAAAANSUhEUgAA...	\N	\N	2026-07-21 09:03:55.183464	christians	2026-04-12 20:36:34.875	christians	2026-07-21 09:09:38.785	2026-07-21 09:03:55.183	2026-07-21 09:09:38.785	0991234567	AV. GUILLERMO PAREJA
141	1	1	1725544335	Javier12	Prueba12	1990-05-09	1	1	2026-07-19	\N	1800.00	1	1	1	1	1	1	1	1	19	BIO001	1	1	0.00	042345678	christian.suarez@empresa.com	1	ALBORADA	data:image/jpeg;base64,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	\N	\N	2026-07-21 09:09:39.109833	christians	2026-04-12 20:36:34.875	christians	2026-07-21 09:09:39.033	2026-07-21 09:09:39.109	2999-12-31 23:59:59	0991234567	AV. GUILLERMO PAREJA
141	1	1	1725544331	Javier	Prueba	1995-05-18	1	1	2026-04-10	\N	1250.50	1	\N	4	1	\N	\N	\N	\N	\N	\N	1	\N	\N	\N	\N	1	\N	\N	\N	\N	2026-04-18 08:17:01.277523	christians	2026-04-12 20:36:34.875	christians	2026-04-18 08:45:04.516	2026-04-18 08:17:01.27	2026-04-18 08:45:04.516	\N	\N
141	1	1	1725544332	Christian	Prueba	1995-05-18	1	1	2026-04-10	\N	1250.50	1	\N	1	1	\N	\N	\N	\N	\N	\N	2	\N	\N	\N	\N	1	\N	\N	\N	\N	2026-04-12 20:36:35.016649	christians	2026-04-12 20:36:34.875	christians	2026-04-13 22:20:40.665	2026-04-12 20:36:34.981	2026-04-13 22:20:40.665	\N	\N
141	1	1	1725544332	Christian	Prueba	1995-05-18	1	1	2026-04-10	\N	1250.50	1	\N	4	1	\N	\N	\N	\N	\N	\N	1	\N	\N	\N	\N	1	\N	\N	\N	\N	2026-04-13 22:20:40.929721	christians	2026-04-12 20:36:34.875	christians	2026-04-18 08:17:00.974	2026-04-13 22:20:40.922	2026-04-18 08:17:00.974	\N	\N
141	1	1	1725544334	Javier1	Prueba1	1995-05-18	1	1	2026-04-10	\N	1250.50	1	\N	4	1	\N	\N	\N	\N	\N	\N	1	\N	\N	\N	\N	1	\N	\N	\N	\N	2026-04-18 08:45:04.71965	christians	2026-04-12 20:36:34.875	christians	2026-04-18 08:45:20.146	2026-04-18 08:45:04.718	2026-04-18 08:45:20.146	\N	\N
141	1	1	1725544334	Javier1	Prueba1	1995-05-18	1	1	2026-04-10	\N	1250.50	1	\N	4	1	\N	\N	\N	\N	\N	\N	1	\N	\N	\N	\N	1	\N	\N	\N	\N	2026-04-18 08:45:20.199907	christians	2026-04-12 20:36:34.875	christians	2026-04-18 08:45:22.01	2026-04-18 08:45:20.195	2026-04-18 08:45:22.01	\N	\N
141	1	1	1725544334	Javier1	Prueba1	1995-05-18	1	1	2026-04-10	\N	1250.50	1	\N	4	1	\N	\N	\N	\N	\N	\N	1	\N	\N	\N	\N	1	\N	\N	\N	\N	2026-04-18 08:45:22.057259	christians	2026-04-12 20:36:34.875	christians	2026-04-18 08:45:23.09	2026-04-18 08:45:22.05	2026-04-18 08:45:23.09	\N	\N
141	1	1	1725544334	Javier1	Prueba1	1995-05-18	1	1	2026-04-10	\N	1250.50	1	\N	4	1	\N	\N	\N	\N	\N	\N	1	\N	\N	\N	\N	1	\N	\N	\N	\N	2026-04-18 08:45:23.140559	christians	2026-04-12 20:36:34.875	christians	2026-04-18 08:45:52.536	2026-04-18 08:45:23.136	2026-04-18 08:45:52.536	\N	\N
141	1	1	1725544334	Javier1	Prueba1	1995-05-18	1	1	2026-04-10	\N	1250.50	1	\N	4	1	\N	\N	\N	\N	\N	\N	1	\N	\N	\N	\N	1	\N	\N	\N	\N	2026-04-18 08:45:52.584405	christians	2026-04-12 20:36:34.875	christians	2026-04-18 08:53:12.701	2026-04-18 08:45:52.577	2026-04-18 08:53:12.701	\N	\N
141	1	1	1725544334	Javier1	Prueba1	1995-05-18	1	1	2026-04-10	\N	1250.50	1	\N	4	1	\N	\N	\N	\N	\N	\N	1	\N	\N	\N	\N	1	\N	\N	\N	\N	2026-04-18 08:53:12.898345	christians	2026-04-12 20:36:34.875	christians	2026-04-18 08:53:38.632	2026-04-18 08:53:12.898	2026-04-18 08:53:38.632	\N	\N
421	1	1	1725544337	Javier127	Prueba127	1995-05-18	1	1	2026-04-10	\N	1250.50	1	\N	4	1	\N	\N	\N	\N	\N	\N	1	\N	\N	\N	\N	1	\N	\N	\N	\N	2026-04-18 08:54:40.769732	christians	2026-04-18 08:54:40.734	christians	2026-04-18 08:57:27.278	2026-04-18 08:54:40.763	2026-04-18 08:57:27.278	\N	\N
421	1	1	1725544337	Javier1274	Prueba1274	1995-05-18	1	1	2026-04-10	\N	1250.50	1	\N	4	1	\N	\N	\N	\N	\N	\N	1	\N	\N	\N	\N	1	\N	\N	\N	\N	2026-04-18 08:57:27.329433	christians	2026-04-18 08:54:40.734	christians	2026-04-18 09:20:30.92	2026-04-18 08:57:27.328	2026-04-18 09:20:30.92	\N	\N
421	1	1	1725544337	Javier1274	Prueba1274	1995-05-18	1	1	2026-04-10	\N	1250.50	1	\N	4	1	\N	\N	\N	\N	\N	\N	1	\N	\N	\N	\N	1	\N	\N	\N	\N	2026-04-18 09:20:30.956166	christians	2026-04-18 08:54:40.734	christians	2026-04-18 21:50:59.642	2026-04-18 09:20:30.955	2026-04-18 21:50:59.642	\N	\N
421	1	1	1725544337	Javier1274	Prueba1274	1995-05-18	1	1	2026-04-10	\N	1250.50	1	\N	4	1	\N	\N	\N	\N	\N	\N	1	\N	\N	\N	\N	1	\N	\N	\N	\N	2026-04-18 21:50:59.849507	christians	2026-04-18 08:54:40.734	christians	2026-04-26 18:06:22.506	2026-04-18 21:50:59.845	2026-04-26 18:06:22.506	\N	\N
421	1	1	1725544337	Javier1274	Prueba1274	1995-05-18	1	1	2026-04-10	\N	1250.50	1	\N	4	1	\N	\N	\N	\N	\N	\N	1	\N	\N	\N	\N	1	\N	\N	\N	\N	2026-04-26 18:06:22.813624	christians	2026-04-18 08:54:40.734	christians	2026-04-28 23:20:26.759	2026-04-26 18:06:22.811	2026-04-28 23:20:26.759	\N	\N
505	1	1	1723456789	Sergio	Dev	1998-06-15	1	1	2024-01-15	\N	1200.00	1	1	3	1	5	1	1	1	16	\N	1	1	0.00	+593999999999	sergio.dev@plataformawebtthh.com	1	\N	\N	61	\N	2026-05-31 08:47:15.499801	admin.tthh	2026-05-31 08:47:15.499801	christians	2026-07-01 10:12:38.794	2026-05-31 08:47:15.499801	2026-07-01 10:12:38.794	\N	\N
511	1	1	09911222124	Pablo	Zambrano	1980-05-18	1	1	2026-02-10	\N	1500.00	1	\N	4	1	\N	\N	\N	\N	\N	\N	1	\N	\N	\N	\N	1	\N	\N	\N	\N	2026-07-13 10:08:28.39671	maiteg	2026-07-13 10:08:28.051	maiteg	2026-07-13 10:13:18.61	2026-07-13 10:08:28.321	2026-07-13 10:13:18.61	\N	\N
571	1	1	1723456754	Danilo Javier	Viteri Tubay	1990-05-09	1	1	2026-07-19	\N	1800.00	1	1	1	1	1	1	1	1	1	BIO001	1	1	0.00	042345678	christian.suarez@empresa.com	1	ALBORADA	data:image/png;base64,iVBORw0KGgoAAAANSUhEUgAA...	\N	\N	2026-07-20 21:31:23.65876	christians	2026-07-20 21:31:23.417	christians	2026-07-20 21:33:16.331	2026-07-20 21:31:23.616	2026-07-20 21:33:16.331	0991234567	AV. GUILLERMO PAREJA
506	1	1	1723456780	Christian	Operativo	1995-03-22	1	2	2023-08-01	\N	650.00	1	1	2	1	5	1	1	1	17	\N	1	1	0.00	+593988888888	christian.op@plataformawebtthh.com	1	\N	data:image/png;base64,iVBORw0KGgoAAAANSUhEUgAA	77	\N	2026-05-31 08:47:15.499801	admin.tthh	2026-05-31 08:47:15.499801	christians	2026-07-20 22:43:32.587	2026-07-01 12:10:33.897	2026-07-20 22:43:32.587	\N	\N
506	1	1	1723456780	Christian	Operativo	1995-03-22	1	2	2023-08-01	\N	650.00	1	1	2	1	5	2	1	1	17		4	1	0.00	+593988888888	christian.op@plataformawebtthh.com	1		data:image/jpeg;base64,/9j/4AAQSkZJRgABAQAAAQABAAD/2wCEAAkGBxMTEhUSEhIVFRUWFRYXFxcVFRUVFRUVFxUWFhUVFRUYHSggGBolGxUVITEhJSkrLi4uFx8zODMtNygtLisBCgoKDg0OFxAQFS0dFx0rKysrKystLS0rLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tKy0tLS0tNy0rLS0tNy0tK//AABEIAoAB3wMBIgACEQEDEQH/xAAcAAACAwEBAQEAAAAAAAAAAAADBAIFBgEABwj/xABKEAACAAMFBQUGAwYEBQMDBQABAgADEQQSITFBBVFhcYETIjKRoQZCUnKxwSNi0RQzgpLh8AdDovFTY3OywiSD0hU0kxZEVLPD/8QAGQEAAwEBAQAAAAAAAAAAAAAAAQIDAAQF/8QAJREBAQACAwEBAAICAwEBAAAAAAECEQMhMRJBBFEiMhNCYXEj/9oADAMBAAIRAxEAPwD5CHOAGA3D6neYPIkM9bqFqbruHOpEcmyQBUdYe2Ih77NglB3jgAa7+UPjN3SOWWpuGLJWUgVpc04k1CKQK6C6xMFXaEqpF41CliGUqQBpjrBJTs+MvuL/AMQjvN/0k+5is2xbFoZKD3qzHbvO7DQucSAdIrlfmJyfV7navtM8zHMx/LcBkBAS1TeOQwA+0eYxytabhl+sc9u3RJp4HfHjHiY4YzPR0RyOiML0dEej1aRgdpHqQf8AYpl2+UKqcmaig/KDi3SD2KbcYGWnazai7Ufho2hofGw44c4bRbRLUGRnVyC4NCQbwrQaxCzpMdrkoVN2lQQKLrUnBRDi7CnsbzslWJJJapqcSTQZxbWGxiQt0AMGIvuK366YfAP6w847b2hlnJ+9qefsNpct5jzFqoFFWrVJIGJwpnFahjaWmz30ZK0vCgOgOYrwqIpC7hgoB7S9dC6h90Hkw1egwz3A/ZiaqtOvMVqq0F1iGIYk4gYEcd8X1r/dTK+Hus5/5cvvXf4phlCGggUKi5KKEj32zdydatX0iv8AaC1BJAStO0mCvyyxepyvMp/hEU+fnBPcyz2obHYZk69coWFCwJu+KuIJwzEWrypllszqTLft3CzFoWRUCkrjhR72RGVIY9m7KVR5jCnaEXQc7i173Ik4cotWlKwoyhlOYYVB6QMePcHPk1lr8ZX2ds0l51J/aXLte5nWoFWbRRWsHl+zs8sQSiKGIDO3iAJobq1OOEW52PLU35NZbjLvFkI1VlNcCOMWFI04v7DLl/pgrVJeWzS3F1hp9CDqDvjY2G2JOW+hNQFDqfErUoa7waVBgm0dnS56gTKgr4XWl5RuxwK8DC2zNirJcv2rPVStLgQZ5nvGsHHC43/wMs8csf8A1YiO0jwEGlWV2yBiyBd5qoC7mirid/ADeScIyEyYXJds2JJ4V06ZdIvPa6qTEkHAqomMPzNW4DyXH+KKSUtTHNy57unTx46m09k2ctaJKrmZqU3YMCa8KAxprJRHeUK3VN+WK/5MxjRf4XvLyIjv+H+xGtFodhlJlE8L8yqJ6Xz0jcH2CczEcOguCYpFTUq4GGWjKD5wMLJ7Qz3etPlvtPLJn13otONKhvWFdn2ppLXlxBwddGH2YaGPp/tN7Czf2aa15WaWpmKBiSUFSBUarUR8uXEAjURsrN7g4y67P7bkr2izVN5JyBlP5l7rgjQ4DDjFe4jQey2xv21Z1mRgs6WBPk18LA9ybLY6A9wg6GKq32CbIfs50sy3oDdalaHI4cjCX0dAFIb2JPEt3Y5FVTljeJ9BELNYp03CTJmTTWn4aMwruLAUHUxczvZedKW6RVhi3zHMA60y6Q2E7DLxRbZX/wBTNxBF4UINQVurdp0hJ5e7A6EZgjIg74ft9kZCt9SpOGOu4jfAGSNl6MrU2G0drKSac2He+dTdbzIr1hiM/szaLJKVAoorzK11LFW6ZxZy9qJTEEHzjowvTnyxuztI4RCf/wBVl/m8oYkz1cdxhXQHA15GG3A1Sdil/jTiPCSo/jC94/SHaRGw2MykCEknEsd7E1JhDatuZTcSldTnTgOMYfactEkMpU5EUjMWqxtLN1uh3iGhapoNe0bqcPKDW/aHaqFKAEGt6vnQQmXamEuKouxErDBWIMIRXYBEeUkVoSK50OcEIiBEAyy2Fb2VxKY1VsBXEqdKHcY0bLGIyxEaTZO1+07kzx6HIP8A1h8ajyYfsWFIgRBSIgYdDYZERIibRAxhQIiDCCGImMLFTnwujEnT9YuLNZMF7Q3yvhX/AC13UX3jxMVKLlzEWO2Ld2YuKfxDn+QfrEMdTuu3Ld1IBtXazq5RMKYFiO9XUD4YpY5XfHojllcqthjJHo7WOR6FM9HI7HozPCJCOUiQGgxJyAxJ5CC1dlSmdgiKWZjRVAqSTkAItLVZTZnu9wvRTfor3W95VBqAQwpWlcIlZdj2le8rCUSCPHRgCMQbuIqIMuwUSWXmTGqMWEtQajKilqY11OEUmF14jlyT+1ZPmlmLOSzHNmJJPUxb+z9kT9680XhW7LIYFfzthjhkBCM+7UFE7MLSgqWaoNb7Mc25UHCNEloFql9tibRKIWcAbrTEY0SapGTA4daQMb2TK9Ija0itO11pW69POkOqQQCCCDkQag9Yzu3zWYCQK4gzVF0TqZF0yWaMmpnSsd2DayswJmsw0I3N7rDj9otjy7uqllxTW40YESCi9furfIoWp3qbq6R6kdi2kJdPARIylNLyKxGV5Qacq5RyJiDoJUiax2OCO1jaa16OiLXZXs9Pn4qtF+I4CNlsr2OlS6GZ3245QmWeOPrY43LxhLHs6ZMNEQnpGj2f7Eu2MxqcI3UmQqiigDlBbsc+X8m/i2PB/aisXstZkzW+eOXlFxKsqKKJLUUGAoACdBBgserSI3kyv6tOPGfj4xav8OdqWh5k+d2ImOxYgzaljoq3RQACgFTpCln/AMPtonuiz3TveZLVc6Zgmu/CPuJmRwzBvgfVN0ovY72YSwybgN6Y5DTX+JqUAUaKMh56xfiBmaN8R/aF3wLut0MVrgcQcCN4OYj5Btv/AAwtUuY/7J2c2SSSiM4lzJYON3HBgMhjH15XiVYEujevmn+G3snbLNaTNtEiWiNKYXr6tMVqiiUU4A5nkIuP8RvYxrasuZIIE6WbpqboeUT3hXRlxI6iNpWPVg/QaAsNkSTLSVLUKiKFUDKgH1grywcCAeYBiRjgMD6o6jPe03sfJtchpagS5niluBgswZEgaHI8DHxja+yptmmmTPS44AOdVZTkyNqM4/QtttySJTzphupLUux3BRUx8ftItO3barrLMqzoLjPn2cupZheyaacqDAfV5lS3CKjZHs/Mm2U2hASDOdRQEiiqgJ/mrjwhCfIZGusKHjH6C2dYpciUkmSoSXLW6q8OO8kkkneYV2psGz2gETZSnjShHEEYxbHlk6qWWF30+CXY8Ujd+0n+H7yVMyzEzVGJQ+MD8vxfWMTdi+Nl8JevUO1cYX28zAisHKxOXZmbwqTyH3ghuFLsRKxbS9kTDoF5n9IXtlgeXiww3jEf0gaaZxXFYGywyViDLC6PsqyxErDDLA2WAaAERAiDERArAM0+yLSZkoM3iBKnjTXyhoxnNkbQ7JrreBiP4TkDyjSNFcbuOXkx+aG0DMFaBmGpEDETEzETGFhZlop4c9+7lCrGuJxPHOOx4xw2vUk0iI7Ho5WFM8Y9Ho9SMz0SAjwgkqWWIVRUn+8eEGTYWjWGwtNa6uGpJyUcf0jSbP2bLlYirN8R0+UaQSxWUSkCDmx+JtTB46+Pjk99cXJy23U8Sjzy7ysu9SOtMPWPCJCK6R2q5WxCysTMAmUBRadwnVWc5EjLSsS2bZGky7TNfuubO6BcMAzLVm47hFmI68sMrIcmUqeoziX/ABSeKTlv6ysp6bmGqtirDcf1zjR2DZshCJssP3lBW+Qbl4YgUGJ0qYo52z5koi+MDgrjFCd1dDwMaOw17KXeW6bgGdQQMA3CtITjn+XZuTLroekSERESjoc+3RHY4BjQYncI1/s57GNMpMtFVXMJqfm3DhAyymM3WnfUZ3ZezJtoa7LUkat7o6xv9h+x8uVRpnffjkOQjQ2WyJLUKihQNAKQeOTP+Rb1HRhw69RVABQCkSEeJgbTQI572tNQWOXoWa0iFps4xpi1zixLwu5JwrCasYKoh/nRfrYVoVlNGqPoeRiCSXYVUExcWV7wusK88jHpkppeMpAw1S9d6qTrwMb6g/8AHtUSZROF66x8N7wMdwOh4RAPQ0cXcacjuMXSdnOU4a0ZTgysN40YaGOWixBgMasBSp94fm4wPuD/AMQMld2NNP6wZKnClDSo3QCypgVyKnyB8Jg9ntQLXGwbGnGniHMfQwlqkxQqRgYIIbmSgRxhcrSBtrjpGO0jymJ0glI7W2bLtMmZZ5oJlzBdYKbpIqDSumUHsdmSUiy5SKiKKKqigAg9I9SNsQnEDqYORHLsErivFVtb2ZstoxeWA/xr3T1pnFrdiSiGmVngXGX1872l7HPZ6vLRZqDetXHMRSNMOvllH2ERQ7d9l5c+ry6S5n+luY+8dXF/InmTl5eC+4vnUeIhm32KZJcpMUqfQ8QdYXjq3vxydzoo9iln/LXoKfSELTscZo1ODYjz0i4IiJECyGmdn6y1ssEyWAXWgbwkEEHqNYTYRrrVIDqUOX0OhEZa0SirFTmD/ZiWWOnVx5/RUiIGCsIgwhKtAmEarZ1oEyWCMwAGG4iMu0Ss1paW15DjqNCNxjY3ReTD6jWMIgRC1g2ks3DwsM1P1G8Q0YtO3LZZ6GYiYm0QjC+dVjxMRj0cD1no7HI7AZ6JKI4ImsZkgu7PIcTGusdmEpbi5+8dWbXpuEVmzdmspDtQN7ozu8TxiwrM/KepEdXFhruuTmz31DFY9egAZ9Qo6kwWWlMczFnOYl0pHgIgILLmUFIJa5EhEYkIwJjFXlnwzFKtzzVhxBxghP0A8hSBiJCBpnYYsdleawVBUmCbJ2W9ocKoNNT9hxj6p7P+z8uzLkC+/dC58kxjYY3KkPZr2USQA8wBpnHTlGlEcaYIUtNqplHFllc668cZhDTTQITmbRFaDGEmmk5wxZ7NrGmM/QudvjzWpjpEQGMOdmBHCwEboNUGXIg6SY8rbgTDMqW2ohbVMcQhYxphBJdkpB1w1ETrC3KqTGOJLpArXaRLozYJkzfBXJj+XQnTCJzJ4UVOUQ/aAy92jA5qaYjUY5winQG0JZVhNTx5cHH/AA256HQ84LY7ekzAH3Q4rgSpw8wQQYppdrWQ4s8w/wDp5lRKcnGS/wDwZlchqrdNBFXNtLSZrpTvSy0xAPeX/PlDmO+OIhtNtspy0IfkG+UnPoYqNtSmBBXBq4H84/dt1xQw7s+2pNS7WoYYH4lYVBHT6RX7amnsASe/RpfN1OB81B6xtMudm2wTZazBhUYjcdRE7XIvgY0x0jP7At6iYVyExUemgcijeojRyhnuqaf3zhG9hQWQDInzggMHnKaYQB1hoSx0NHawG7ExGBIiPCOiO0jDpykejsDmTAM4JU47AROEEV4zAbR2fLnpcmLUaHUHeDHzrb2wplmbHvIT3X+x3GPqAMRnSFdSjqGU5gxfi5rh/wDEeXhmf/18dpESI0HtL7OtZyXSrSjrqnBuHGKCO/GzKbjz8sbjdUMiKL2hld5G3gjyP9Y0BEUPtDevLXwe7wOoJ35QM/FOK/5KRhA2EHYQNhEHbATAzBWEDaFMgGIIINCMQRpF5ZNuK1BNF0/EPCee6KJog0GZWBlhMvWyzFQag5EYg8jEaRkrNbJks9xqcDip6RcWbb6HCYpU7x3l/URSckrny4bPGMjwj1I7SOJ6b0dEcMPWbZk16ELQHVsB5ZmDJaW2T0nFjsO72oqK4G7wbeYel7LRBWl86lhh0EPSzU1oMqYADDdhF8OLV3UM+WWag8eMcjsdDkroiYiAicEHREhEREhGBIRMRARMQQqQix2Lst7TMuIDQeI7h+sLbNsLz5iypYxbyA1Jj67sTZSWaUEQY6nUnUmJ8mfzP/WxxuVE2PstLOgVQK0hifaKRx3rljCNoYDxOq8MzHFbbe3XqYzUFE0mF6FjBJKXvDebkKDzMWEmzNkCEH5RVv5j+kHwJjcikmzUxI6ROZaBXFwOAxPpD6WRdReO9jWJiXTQDkKQtyUnGrFYnKp6U8yYPLkTD8C87zn7CGZlrVc6eY/WE7btpJfiDiutwkeYMJu0/wAyGf2M6zXPykIP9Ir6wnankSx3gW4F3b6tFFb/AGrqKJU8SLg+pJjO2raUxz3mMPMbQucjQW7bFnyWSD0A9YpJ+02BrJaYv5bxp0FaRWmOqg3keois45EryU0m32B8RVuZFeYOEMStuupquB9PKKyfZw4o4B3H+8oq5omSD8ScdOsH5b7ai37dachWYoxFCRqNzb4rn2m5CktV5VLrHEkDFK76YjiDCsicswVXAjMQCehU3hlrwgfAzJdbM2/2bdzBQbyruBNSg4A16GLLa/tEs0kLl2l/HcUAr51jBTnKsacxyMeNpNekTuKkra2K3XWVtyHHkaxuNn7QCS51ceyYk76MBMoP5o+S2C1VKg5EgHgCcY1o2qKTTXuzGdhyXuJhxAhLiaZPo8qYGAYZEAjkRUR50hPYBP7NJrn2afSH4krorMEQg9oGsBENE7HRE4iBE4zOGA2hKiD0iLCMWxnbfaSBRTQwnZtoOjVqSNQdYLtFaMecINHXjjNODPKzJo5e3petR0r9ItbPPVxeUgjhGFhvZtuaU1Rkcxv/AKwuXFNdKYfyLv8Ay8bKbLDAqwBBFCDkRHzr2o9nDIPaSwTKPmnA8OMfQ5E4OoZTUGJOgIIIBBFCDkRCcXLcKty8U5I+MxCYoIoQCNxxEaD2p2CbO95B+Ex7v5T8J+0URj0scplNx5txuN1SNp2dKfNaHeuB/SKW3bIdMV768PEOY16RpWEQgZYyqY8mWLEEQJ1jWW/ZaTMfC3xDX5hrFFaNmTVPgvDeuPpnEMsLHThyyqthECIPMT+znAWETWgTRAwRhEDAMrlWGbJYmmMFUcycgN5jsqWaYmg3DXnFlsfCZ/CfqITHHdPnnqdHbPs2XLoVFSPebEnkMhDJhoIt3PGF6R2SacVyt9RIgMs0N3y4iGQI48sHPodRGbaNYmIikqmNSecTglroiQjgESAgg8IkI4ImBGB4QRVJoAKk4ADMmIiNp7AbEvN+0zB3VwSup1aBlfmbLrbRex2wRZpV5h+K9Cx3DRRF3Mmb4482F3tA0GO/M9I4srcruunCamk5is4wvAbx3R5nExOw7NQd7A9D9TnE2UCnatTcgqWbmBieUHmTZp8Emg3zWEtafKAW9BE7V8cP2mFGlfIQKdbpa4VvN8K4nqch1iotttmgYzpC/JKeZXgCWFT0ijtlpYCrPQH4rkuvKWtSesCY2nuUjRWnaCnCZNuD4JR738T59BTnFJbJ9iGSzWPBnHmzNFFPt35vIYwk9prox54Dyis40ryLCdtClezBQbr7MephSdNcDtJ04Sk3uxLN8q5mEtp7SFnlh2ALvjKl7xl2j/k3DXlGHt20HnOXmOWbjoNyjQcINsjY43Jsp3tBZFy7eZxoqA+ZrC//AOp5H/Amf/kWv0jIS0LZfWgHMmJGWozmoOV5z/pFIH0P/HG4kbYss2gWY0pjkJoF3+dSR5waeGQ0bXEbmG9TrHz68g95j/7eH1i12Ttoyx2b/iSj7taFT8SE+BvSGmQXj/pp0torStOBhtZykUIqDmM4pZ8sMnaI3aSvipRkPwzV908cjALNaipoTUQ8yJ8GrZYjKPaycVGa7hqBvH0h2ROExQw1GMQSduyheWplvUeAnEbq6wWKbWlXQfy5cjFbNfvkbqfSNJtez3pZPLyqIy07xMd5MTyPisLNOxi6kTKinCMtKm4xa2K0YgQpn272etRaSlR7oyyAAoqjoItUngmlcaVpw3xg9i7aKWcKFvGtEG8/m346RttmWa4tTi7ULscyfsBkBHPnO1sbs061EV3a40izivt1nOLKpLbgQOuMCNnEkmQZTCCyynjIBOmZibXSMYfSWz1I9SF5U5RhDCsIGjSyqnbGzS3eQVOo3xm2XfG8rFftHZaTRXwt8Q+41iuHJrqufl4fruMgRHhDVrsLyzRl5EYg8jC5WOjcrjuNnrRezKES2JObGg3YCLmKHYM0hSNxi47WOXk/2rv4r/hHLXZ1mo0txVWFD+o4x8t21s1rPNMtss1PxLoY+oh4r/aTZItEogeNcVP/AI9YrwcnzdXxLn4/qbnr5cREDBXUgkEUINCNxEDaO9whmIxOImMJPaNhWaO9g2jDMc94jJ22yvKNHFNzDwtyP2jbQOZLDCjAEbjiInnhKtx8lxYVhAmEXG1rHLWYVTu0AqAaip4GK15LDjy/SOezTtxylhekMbOe7MFdcIE4gZgTrtr300xMV1s2mFNFF4xXm1vS7eNIc2VYRQOcSYr9W+JfEx7q1Q1APCJUjoEdiqSNI7SPRIRgcpHRHREgIwOARMR4CPUghTux9ntPmrLXU48F1j63LlrKRZSYBQBGc9i9miRJ7Zx35lCBqB7ijic+sX6SWJBai10OLn+ERzc2e+j8WP69MaHLNLWWLznv+ZUfQGOrJC768MW6boT2jtAShUAIdGY3m6DfHNbvp144yd01MtRQVFyUpzd6l25LmeZii2jtYHVph/Oe70QYecUVu2nUk1JJ1Y1b+nKKuZPJxJPIZ9YbHAMs1tareWOJx04ct0ITZozYwk801oMCcgMTAZ1oCeHFviOPlFp0nd06ZyjJesclTl7zv+7lqXfiBgEHFmIXrFJOtbHEknrA9u2grIWTXvMRNmDUCn4Ms9CXI/MsC5aaY7qi2xtF581pr+JjkMlAwVVGigYCFVXl1gcdvRH11a0Lgc2J5CggstAciRzAP3hZWGtT5wylrYYS1/iC/wDk2UPC0ZkUZ4elYG8gHw1BpWhpiN4IzPCJSps0ml4sToSHr5w6LK12rKiHK9WgU8fzcBjBDZbZO0nkveRqGlDqGG5lODDgYujKWcL8gUceKTXA73kVzG9MxpURRWySgeqMSp1Ipzw3VglhnFWzoR6RpWs20FgvZUPllDwWuce2ftO8O8aneYfJVtBDxChTJf4LLuHoIzc6y1zjVWigSlcTnFQ8oHKNZscbpQWqxMneGK793OOWWdQiLsXl/vCFp2y1fGVRH+A4I3yn3T6Quj/TVeytqyfMy/CKVoxwDEcMY3uyNtSsQ0x2Y6sGY1+VRRRHx/2d2iZMwqykHJlOBqI+rbE2mwUdlcZTjcY9m9TubENE88dnxy008u0Kcq9UcfUQQmASraDmrKdxFfUVEFc1BoesQ0qo7XVZlGqfzGmMEY4R20yg2d+o1CmnlCzzLooSPv5RbHtyZ3VDNoxhqRbNIp5kzGCS5vnFLgjOTtorPPrDdYobPa/OH5Vu3xK4OjDklPmErds5JmYo3xDPrvg8m0BoKYTdilkyivs9jEpaAk8TELRMIyixZawrOkwd79JcdToCXMh6U0VKoQ9IsbOdINDFj/bvY91v2hBg2D00bRusY8iPslqsyzEaWw7rAg9Y+SbRsbSZjSmzU05jQ+Udv8fk+pquPn4/m7/smYgYIREGEdCKBiIjrRyAMZnag/GfnX0EJmNBtKwX+8vi+sUc2UQaEUMQymnZhlLCM5YAYubfZlVARnFO0TqsqMXuyD+GOv1ijArhGkssm6oG4Q+HpeTwWO0joj0V2hpykdAiM17oJOQics1AIyMBtJKImBERExDA9SLL2e2b289UI7o7z8hkOpoIW2fs+bPcS5KF24ZAb2OQEfTPZb2fWyyzeYPNbxFfCKZKtc+cJnnMY0wuR9QbwC5r71MEr8I1anlDCqsvve8cCzYseCj7CJtOVRoIz+19vhCVl0aZqdFHHXpHDbcq68MJjDG3NqMi0HdJ0rRubnQcBGLtNpZmqWLsdT9twjlqnVq8xia6nMncBFdO2gckF2upz/pFccdBllsxOYLixA+vQawmbUzELKSrMaCuZP2ELNMxwBZjhU4kk6KIbmv2IMtaGc/7xhkg/wCGp+phyOzKS+6GvucGf6qm5eOZhJ8csYMsvTzOpg7Swo3RhJ2eWoa8/hUF23XUBYjrSnWM6bU04O7YszF25scukXdvmfhTxr2L/avpGP2dbOzcE+E4Ny39ITJTCGDCM2dRoudpSLpBGR8oobSmMJIpsU2sj9amPfth1vHmxI8jCcdhwaDZ+2gi+C8x4BFG6pHePLCPWrajTSCxyFFAFFX5VGAiiRoYltGbR+dONAIPINTeYkKKAnVjTJeMIOw1OA4xa7CktNa+BgmF4jBR8MtcgeJgD+LuwqcCRQaDXhjFnLtNMuvCKt54rdQ1PDE+e+Iz54wRDeFcae8+4cBDxGxaTbX3Sf7qco7Y2rFRtObdm9mD3ZfdNNXzcnfjh0huyzYaeky8aFZIYYwhbbEVxAqPpHJFtpFlZ7YDFNSo7sUjuk2gmGjDwTR4l3BviX6Q/YrYwHZP41491xoVO/jB7XshJnelkI273T+kUVqSZKISapUjwHMcgwwI4QlxVme30X2c9rSpEucSVyDnxLuDfEOOcbtGriI+C2S2VNa03x9T9ittypktZN9g6jBXp3h+Rh4gN2Yjn5OP9i+Gf5Vpt68FBWueNNN1Yz5MX23QaYBuatSh3EaiM+x3w/FOnL/Iv+ThMcrHjHItpzCK8OyZ1YrhBJbUMLYaZaWkubTERZWe3A4NnFLKasQtYiVw2vjyWNSswR2MpKtDrkxhuRtk+8PKEvHfxSc8vq7eVrEUELytpK2sMS2ByhLLPVZlL4OsY/8AxB2dVVnqMR3X5Hwnz+sa8GA2+yibLeW2TKR+hh+LL5y2Xmw+sXx0wNoZtEgozI2akg8wYCyx6ceaERECIKREaQBDuxB7As3utzBGYg92JyjQgwLDY3TFKpdiDiFEVsxaGkWuyCe/xMJ2yTRqxyu6B2GnaKWyrFlbdohe6nebhkIr5tsci7UBdwAEM7GRTUYV9aQ2LZLOxsxQFxQ6wwI4oiE56AmKo1NkBBByMRkSropuhKbtKlKZwey2u9E7TTEtLtD9qQSaVy4Rq9ibIE1e2msUkg0qBWZNb4JS68WyEVNisZmzQqgb3c4LLWtLzH0AGJOAj6tZJFmR2kGp7GWL5BIlyZeUuWXz7RsWIGNWNdIW56NMNkfZzvXpcpOylKaGXLNWJHvWif8AF+URe2ieFFBpuwA5kwpMtapLAlosiSMEWl1m3kIMfOMxtK2FziSRoGwp0ERu6edG9qbRDVF845rKNK/NNOP8sUE+eF7oUfKuXNjmYhPtFMBFeZlSRWgAqx3Q8mgtenzM2Y1O/QcBC9KCpzOPIaVjklw5vkdxT3QfeO88I8ZmN5sccB8R/SGA1JPZC/nNYdz/AJan3vnOm4RGRIuipxY+g3RxFJbveLNuHDnE5sygr5QwD2ZczuhXaE6gwz0hwG7KXeRXqcYpbfN9IFbH0o0wA0Y4MCrfKwKk+tekZa1ySpKnMEg8xhFxtGZjTgPUQnOmK47xowFKnJgMrx0IyruiVXxhnZtpE2V2THvoMN5UZU5QnbbPheivmKyNUVBGII+oOsW9mtXaIaijDxDfXURoKljkM22UEoBuqT9oWgi6IIhNcMeETFkbOkTlSDkcIzGrJZ5d7vgzG+BWuovzzBnyXzi4tO0nuhAAqjwpLF1ByUfU1MJ2NAo3RcbOsBfED9IBbdKyzdowIUFQfE58RHwjdGg2FYrjBmHhF5q5AAFgBxoIbtMmXZkvzO83uoM2Y5KBqSaCKnbG1OzBs6kNMulZrDIO2M1QeGCdDDE3sjZGLG8c2N48yan6xZEEZRXWPSLWW2+GhalLcw1KnwCkdEPE7FpItZhwWosLrKHU5qwqDFNKMW2z51OcFOxSbS2QUN+QrU1ltiRxRj4hwz5wKwW8jeKHLEMpHqDGqs+3ELXJqi6TQHTrANubNlZsCB7sxPHL4MP8xOeMLYeZf2v9me1AnSxKtLUIIuTqYVypNA+sWUyzEFV1bdiOYOoj57LnGSQk0DHwuuKTBvB0PAxpNje0Zl93xy/gJxX5D7p4ZQNaDKfV7XkxKnDIfaBUiyupNlCbLJMttwo1cirbiDCT7qUG7+saVHLHQVI7SJARPsTujbLpBWIgs2fWmEdlyCdIC4pAHt1pkBrEjEYIGbIcYvLI8UNmOMXVlMS5HRw1Zq0TgCGDKYg7GA9u7BcnCYBhMGPzDP0pGZKx9K9srJ2lmY6oQw5ZH0MfOqR6XBl9YR5fNj850ArESsHKxEiKp7AOGcNbNCX7z0oAaA5V3wvJ2/Js8ykxGfu+6tSDwrhFTt/bxtFVSX2aEg40vmmVaYKOETyyWww/Wds6XbxrTXnEJ5ZlvRYybMKY4wX9mFCKaRCR17Zto4pINRgYbtFnI0hZlhfD+nE2q4FMCd5hadbJjZseQwj0mzs2Qg9kChrrDGD9UPmFEQ7osNlyneYJaUBNSSfCqqKs7blABMPNIqMBF57K+zzTmKkG6bpmhfE8tTVZAOl9gKnRVgVpdtP7B2QkGYqN2ShuzVhRpjArSaT7zucBogwGsXpmJZ0CuVd7xdgMQ85jVnPxGpIA0AENzg8iSqYGbMa6iSgAqjPs5W5QM3PExTW5RJJAo00+N8wv5ErkBE/afLwltG2MxLPmdN0Ulonkmmv0gtrtEVVvnXQRWlRVjuGixSJlbfbfdTEnDmYhaVpds6mpGMw/E50ruUQOypj2rYKuKg67jDFjAFXOGFabgf8AyMZk55VAqDQZb+JjlgQljMbEjBRxgcwGtT42xP5F0HOHpKUQf3T+sPArwwHqTFfNn3iToFeg5A4wTaVoCrjl9eEVdmmlyzHAXXHmhAEDbaaK0vgg3SwfQRQ7RfTjFvMepX/ooPMAxTWsd8D8w9IGQ4xVW96nzHkaRXsIac1qeJPmYXIia0Ts4qpX4cf4TD8kCmWIw6RVSiQwK5/XhDqzekZi+1ZBHeGI+kBscoZmHXtQyOMEsezpjYgXRoWzPSM3giEUjyWcse6K8d3OLex7FGF4lj5CLqxWNQt+gEsGijK+wzY/lENolyUlj2VlUVZsFHHfyEambNl2SSXc4KPM7gNSTA7GlCZrZkCg+FD4BzbOMX7Y7QadO7IHuSjjuMzXyy84PhP9r2XtO3JkyZ2grfxusTXs64VQZX6e9ppELLZ8olZLNSLKzy4EUvQlnkGHZUs5GOycNIbRxrD6StSs8gnCHE2cYHZJ6gwza9prLUmG6Tu7Xv2MLmYijgHAiMlbNvM7Yk8AP0hiVamWl4opzuM6rMI33T94H3B/46t9p0VjSlGF7qcx5xdWGd2kkBjjSnSMltICYFcHKuI+kGsG1SuBgba49LFJi4yZmKE0NdDow3EQgS0psybuDDUDQneDowj1smVa8NYnMcuoNaMMA27gd6ndGaRtPYza4lzAjn8KeQvBZpwRuFfCekaa22cK1CfSPleyDfWZJ8Jukgao6i8Lp1GFRH1LZtq/abNZ7Sc5kpb3zjBvUGF8bLGWJSZFcos0SsAs6w+giedbjxCmSwMoqLfJoaiNB2VY89lUjGFxy0fPj+oyUcpFjtCw3cRl9Ir4vLtx5Y3G6EkjGLexNpFVIEP2dqQmavF0uUEFWF5T1EHRo53bHp0sMpU5MCPMR8otEm6zKc1YjyNI+tCPnntbZ7tpf8wDeefqI6/4uXdjj/mY9TJRERECCMIiRHa4YW27bpa3UFS1Kmg7o3CsZOZGwtVgWalKgOMq6jdGem7Jmg4AHrEcsbt18ec0WDXczpAJ1qY0uLWupyhLtb5QHSLNkqtB0iMrp0Ttcp7tWYchALVZ1EsMM9YnLlliQxNRpB2seGcLZaO5ENkTVYFdRB32eC1Yr7NLuvUTZQ3hmZfqtI12ydlPODOHldmgF6Z20u4CcgWBN0mCKFgsndvEhEBo0wiuNK3Ja/5kymmQzNI32xLHeuy5Y7KzygGehq0yewvBXf3yoIJAwqeEZ6RsSW86WZtuluooEkWaW7i7XwA40r7zEY5x9CQiUuQAFWJGAXXz0hc6OM0rrdPVXmTDWqgSJYGdAA81q6VZgCfyRjdqWypplDm1drE4DexJ4sST9Yzs2ZmSYGMbKul8anIYmKthe77Ct491fiO88BDDGqZ0vtnuUZwNce+cBSiDcv6mHKHNBOGYB/mb/wCIidonCWBXvMT3Rqzb6RGbNCC82YGA4QmKjvt+9cYf8tOHGkYfTdklkmrGrHFtw3KIdtE2gJJoBiTAbElEG9sehyip29bCxEpMaGh/M505CDvQa3S8xzPmblHoN54w0KYKuWnADNjHZNmuoEGp7x1J1p9IUt1px7NMyQGI9EHDfCj6uFaqoRlcWh5Cn2hC2eMdT6Q7Z5V2UB188TThCFrbvKeB+kHJsVGBh6mOzEpLvb8uUds63sB15wbbOC3RpdHpWJqq6y+MUxi8sbypopdN7UUiu2HLNSwFWPdUcTrGwsGzRLUS1xObtxOcNJsmWWidj2SgN66K/SLHsgIacKi1JoAK1O7eYzy2iZbHKyqrJBoWyMzhwWG1om7ez1lJnzeylmiDGZM0CjNQfqYubTPQSzPYUkotJa/EB4cPzHGA2CwqV7FDdlDGdMyv09xfy7zFVt3aQnTVUd2VLyGl0Yl28vpG8D17bW2DKRVzmnvtu7Vxh0RaYcoykiXTidTvOpg1pmGZMLnU4cBpHgKQu9qSahuUnGLGStISkinODtNoMTBhacWfE+26wgk0c+eUGDwS6Mi1EZRl9rbWmMxVgR9aRpJC1NTlHrWsu8GZQaZ1GmsCmxsn4zuzba11zZ7OpKLeeZMa84XI3RUBemPGJNtq09l2imVLW/dupKl1JIrUlgScsyYurTssSCLRJNEYUvULy7pzSegzQ/EMortuKzylSVYigvX2eU5ny2woLtBUDgTA0f634j7NWy9MaSxH4lWXQX8yANKjThFpabAymtMIxiMyMDirqQRUEFSMsDH07YO2Zdql40EwDvrx+Jfyn0gxPk67illMaUMP2NAdYsLVs1TiIrZlkdDUQ0iX1s09lZWWah7yGvMcd4j6D7L2iz9nIAV1ZkmBDVjLv32aZKoMFcE1FRiMq0MYSwW7Rs40uwdpfs7FgL0tsZiDE4ZTEHxj1EbKbjTPV1W0MESdEu66q8shlYAqRqDA1lxz1SLGRMqIKYWkrSGQYSqwtOSKmfs2pquHCNAywvMlQZlYXPjlZ5JRU0MHlxZPKWoJhOcveNMqxT62h8aHs83GkPSzFbLGMWEqJ5OjAyIx3t5J78t94K+RqPqY2KxnPbmVWSjbn+oMU/j3WcT/AJM3x1hyIgYKwgZEem8qIGIEQQxEiBTPmtnqe8BWkXdlnXlypELDcud0jCIieAaRxY9PTyMdkK1pjEiI4GgiJUFiwRBmxqcfhVRizcBFU1ZMsDzJhWWl40qxwCqurMxwUcTH0lPZ2dNSTZ1pKs8pQ0yYTUTJzCpMsZzCooKmgGMK+yXs8k5Jc6YjmS0wXEZbomsMnZfeUUOJwwwjfWqaFNBQUwxp5KKxDLLtbGBbLsEqzJSWNO87GrtxJ05DCM97Q7RLdxWwzP8AWGtr208uGZ/pGW2jPqbupxPAcYWQbSc2Ze5fWK+2TdBkM4PPnaDIYQoAK1bwirN8oxMORKclSsrRVBfkcbvWJT2pj5DdxMSkL3SzZsb7cK+Fei0EIWidU/SCIbd5yW8KC+/GmQ6mISgZj0bNgGf8svNUHFteEdn92Uo96YxYjeq4DpWCWSXdABPfmGp5DEnlpAMNbbSfd8R7q8/ebkB9YRsNm7xbd3V4n3m+0MlbxLdF4KPuTjHbTMEtMcKDH9IJYV2nartETxH/AErqYQsFmq17EKDdB1dzmqbzvOkdRKgzZlat4UGd3QE6Qzs9S0+WW0NABkooTQDTKAbyLm1gKLoFAF8qRQ22ZRWbcKDmYt9qzaBz06Rn5zXm7PRaV4t/SDkGAuzJFAPzGFNrtWp3uwH8OEWsgUK9fTGKaaa3BrRj/MxMKpPWg9mLKFQTCMlw5mNHJIRDMmczvJ0UQns2z3UVToKnnANp2lnZZcsVPuDSusxuAinkc97qv2gZlqmdgDRRRpxGSjSWOX1i+stmUKEQUQYYZtw5RCw2NZa9mm+rtq7akwPae0Lgur4v+0frANbvqJba2jcTskzOBpkPyxmZ4ot0Y18R38Bwic2ceZjsizkmpxO6Et2eTRUSo6Eg9pmAHs1NW96mSDid/CFZ03Gg6RhMI/kM4iWrAr9e6MhrvOphhJcNCo3omk06xy7A5lem/wDSMx5bQYYBDikU1+CyJ5BgbHS12btB7KStL8o5rqOK/pF7Ymsb9+WFVjnSqN1ApWKORORx3o4ktQ1UJHPIw8RyWPtBsGTaDfJIelL4xrTK8NfrGHazTbPMo1UYHuuuXMHUcI3Fnn4Y4fSJT1DCjAEccYNmwxzs6IbK9oWJCzQATgGHgfkdDwi8NpBjN2uwgEFaUOa0wP8AXjDNlmEC6a8K503GNGsl8WxVTDFnm3TgYq0mQ1LMHZbi3/sTbwS0muDVZV+F/epwbOm8HfGuEgR8fss8qQQSCMQRgQd4j6B7N+1AmkSp1BMOCtkr8ODfWIcmH7FePKeVfTDSAG1Uhm0JFNaKgxGTamV0upE6sEnJUUyinsU+kWE60d2ojWaGZbgb2aikVqYSUQWXamviuVINa1AAIygl9BlLjD0sQvZlh1Vhcj4RJRFP7YJWzNwZT60+8XIis9qB/wCmmch/3CG4b/nC80//ADr500QIgrCBmPWeQGYiYm0RMBo+b7OFXoNYatdjYHGIbGk94Nui72naVdVpnrHA9WkrCgyYkKoLMRndGg4kkAcTFrsWwG1z0lt3UoWenhlSFxYA6VyrmSaxWy5RMtgoLM86XLCqCSaK8wgAcQvlG92NsoSLOqXDOnWmcEZEbuAIK9nMmitEXEtTM4RTfRZO2q2VaS8wMqMJapdlJQKqpQUmNuLZKN2MAnIsi87m/OepJ0QHJE3Ab8zFnOmCQl0XTMbGii6tdTTOnOMdtW14mrXjwyiPtV3onarTeap5+UUU+fmdWNeQ0EMWif4uVPOKidMq1POHIlHAtSF+IivyjvH6CJKIJIopZjoPUwQD2lOpRBmx/wBzCZSmAxY0HmaAR2WxNZhzbLggj0g98HRQz9QKL6kRhBtTAu7nFVpLQbwuHqa+cSsRLzHYnwKE/ibFvIUELTJgALHJBhzpUk9YsdhyCslSfE1XPNsfpSNOxy8MogFScl+sUtobtplD4E7zcTosWW2LRcUIuZ/uphASbiBNT3nO8mDQgM5qm8ekObHld+Wx1vkcTTTkPrCRW8c7q5k/CgzMWGw2MyY80igCiVLX4FJqet0YnjCwb4V2zOq6y+N5v/EekVuzFvPXfUwR5t6az6NMKryGAjuwBV6blb6iBvdHWoYtb3ZkpdCSp/jFB6mKvZcktOVTneoeAXP6Qf2jqHUjdUcwcIa2AoNoLgYMpccC3i9awf0fJtpbW9KLlXPkI7YZN0GZTvvgPyr7qj6mBol+Ydyi6OZxMPA5nQYD7xRArbrSJMuuuQ/MxjNzJhNWJqTnE9o2vtZzfDLN1eJ94+eHSBuaDich9zwieVVxmnlKqL7mg03nkIVm2uZMwX8NOHjPXTpCs+cXbDIa/pDhPZ4DGZT+Tn+bhpC7UQZAgEpB33IHEA6njAJqUmMNxIHSHNj2a9OBONKknjlX1iW2gFmHqerHAeQHnBD9LyBDIheUaQwpgwtjxePTWLZ5CI6x1jG20LzIiGiU4QKFOas74xYoxinVqQ1KnmGxqeeK3lTYZ7XCK+zzKw0mOA84pKjp0vjTjSOTcBXUR2zSbzV0GMR2i5FadIFGCyWrFmFoIzezppXxEDHLfFy1vUjOnONByhuW2MWMimsUfbag15QWVbYZO4vrns3tTtUuOauoz+IDXnHtorjHznZ+0mQhlYgjIiNzsnbaWnuPRZum5993jwiOWGu4pM9zVGkw4hqsR7CkGssvAxK00he7DtixBU40gZkmuUMWSVSpOsLaeQZZYGUEEcjwhNqyJRW+0v8A9tM5D6iLKKz2l/8AtpnIfUQ/F/vE+b/SvnjCIERNoAs6hj1N6eTJsQyTnQwJkO6HTtEboGdoDICEuZ8eN8okTykPWadeIFc9d3GEjJMWWzZgd1l9hJmO2AuyrswscvAwUmupEcr0at9k3rTNNjlAhZlOzpgQ6EVmzGGJUreqMshH2iyWYSZaopoFFL1ACTqaDKpil9jfZVbAgMyjWmaO9dxuKMezTgNTqYLtq3MSZcsi9Q3mr3UAzx3wMrvocZrtX+0G1EWqS6VPiOZPCsY602qsEt03E414xUz5mNB/fEwZAvbs+f3WPIdTC8laRwiq8LwPMDX1hmzS4YHahVLHAQmZhMrjMc/p9BAdpWm+10eEQWWtFSuSqT1aMzs0Cn5RlxpAJc38OdMOt1F5VqaekRtT6t/KM6aDgIVtcwmSigYvMY0H5QAAPOAMDkSjMuSj7xvvwStadaRqZR7t7TPoIpbNZyour4phCs/1VN9BmYttptdQIubEIOA19IbEMu1XevMZrY0OHFvdUcBmeMLzDUnHmYYtZFQi5KKD7mK+02gIpgDEvEbgyFGfkPAnU4nlFhYJ1yzPMrmXunefCW5DIcoq3rKkn427zb7zeEeUWG2paypcuzk4JLW+eAF5vNiYw6Zy0PQIozpe5VNRFtscgWh6ZFSR5isU1nBctNbMnDhwEO7On3ZkttA11uTYV/vdCT02Xj3tI34qj/lj1Jh72SXvM2ipTzP9IQ9pUpOHyD6mLH2bX8M72anSGnpb/q0dkBuV1cmnXWO2ybdUAch0BJPpBJr3VZtww8oQtpxu/DZprfxEAfrD1Kes9YVwB31Y8yawrtOfU3Bmc+C7osrOlFH5UBPlWKiySy7FtWOETq8HlfhpepU5IOO88oNZ7OabycSTv1MRmLem3RkgoOepi1s1mLEINczwjSBaJstVlI89/CBdHE/7xmrXaTMe8dTXnxi02laO3mCUhpKlhrv52UYsftFbaJWCOMmX1BIgZDj/AGIrQZXhRTB5RjSjYOPWOrvjymJssEoTQB1gxMRcVhTQNFgwEQVIeslkrDSFyqdklkiLCyyLxI90YschXdXdA1xFFNF1bU8F/WPWm0YBcEQafc7zFPEb2bnW1QKIK7uMVk3aSA94E76b+Ag8mzvM3om8+I8hpDcqyypWIUXt5xPnG2MkL3Zcxa0IrvFDAls4XNsNxoYJaLVUwlaplcIGxNypknJWKnj4YncIP6RR7YQrKDJh3hXkcvWI7O20ALsw0priR6QdtcbrprLI0W0mZTXjhgQdCDoYw832lphKUH8z19FH3MEsvtNN95Eca3aq1OFaiD9Ql48n3T2W2x+0KUc/ioMfzpkHpvrgf6xoJax8N2V7YSpDpPW+zKf3YUhmDd1k3Y1GuYEfdwI5uWavSvHLrty7HREhEYislHgI8I6IwuRT+1sylmbiVHrX7Rcxm/bmZSSi73+gP6xXhn+cR57rCsdWAzZUReukD7Ux35PNxiLLSIERMtHKRK10YsFfFI+hf4ZbJCkWmYoGTIutCbqTZh3nEInNt0YCyyAxAatCVBpuLAH0rH1SQ/48ixksJhkzLVOK07hmDs5K1/KhuqNKCIuqNRKt99XnIDWYxSWSc5amhcblJqRvzig20bqXQQK5nUjRUXReOsX88MAsmSoBugVPgkylFKnjoBrGF29aVvsFYsBgXbNzqeAhZDZeKO2PFazVN0ZZnjw5RO1z45ZpdBU5nGKJiARy3TriUGZ+sFTeYrLTMvvXQZfcwWDs8mufXiYctLgcgBHEoilmyhCdNLqrZVLYbqHD0jMXtE4k4Z5KN5MP2eQBSY5NyWvZrTN3OLBOZOJ3CA2GzXiXJIVRiwzA+FfztkPOLWXLydhSguy0GUtd3zbzAka1ywSze7Rh3qXVAyRfhWI2qd3mf4e4nzHxt0ygkyddDUzFFHzNmYr9oNdIQZKKdcyfOGCelZr0rCkhb8wV8Kd48SMh1MenPBJfcl1ObN50y+8IpDdnk9taJMvfMDtyXvHpQGK7blt7abMZcpj0XhLB7vnnFhIfspU6dWjuqyZe8CZUzG/lUjrFXYpeJbRcBzgtJ2jaBcUKNMOZgc5bqjeM+cMS0qxc5DLid8J7QJZlQamp5Qhju05omok0ZqLrjduPIxbezi4LwBPUnCM/KmUJHukEEcP7oY0fs0O51IhsfS59RZbUm0ULvDMeQGHrALW/4iHRqIfldKD1ha3zqzHO66g8qn1MCtE38BG1VrhO67ivpD2pyFJrkWec58TzBLH1byAiGy5VBe3DCC7aWgkytaNPcbnnGqjogHnBJQoh5Qqn4DsiTUs28184ttoN2Uq6vjmAjknvH7R3YVmogJwqCxO4DXyhW0HtWLHAMR0ljwqOJ+8HRfaWsUinYmmcynRgRAJ0itnffJnMP4TFsy96SP8AnSx5tSBbKUNPt0g/ExHmVPkbsLYO2aUwZDAGUgkHMGh5iJIYnvS2jqTP6QYtCStB0aDKXQol1giSuEclPB1eHhKJJsozaDPNXLIa8YUmzoTeaTBuWgmO1u1sGSw1YrMp7zCp44xVbPlVNTF5WggzsuU05abVTAZxXTZxMCtO0Uv3Ae9uG+FZtvAcJWrnQac4zSDTEJ0iIkHU0gE3aRD9mQb2HrAplue9dCMeNMIw/K0WSCpVsVIoeUZnaWz2ktQ4qfC2h4HcYtZFucPRkNN8WTsHWhFVOYIgtNyscId2ctXAju07B2RqvhOVdDujliJySl9+6K5KvvOTp/QwtUl2+mf4V+zv7Rae3ZQZNnINTiHn5qo4L4jxux9sMVns1saXY7NLs0rwouJ1djizniTUxZkxz53YoxyOkxGJikIlEREoIvRjvbmbV5ablJ8zT7RsTHzv2otF+0vuWi+Qx9Y6f403lty/y8tY6VRiBWO0JIABJOQGJMabYtlsiIf2oqs2lWWcbtB+QHPmI68rI4cMblemWKQGbOVfEQIR2nbwXcSiezvNc0N2uFekU8xonZtfGac2MrdtIRQvfnS1BIr7wLf6QY+g7HV5u0v2gKLtqs0pywNQgkuyzEHM9n5xjrNMREKKCZrkISBUygwoRLGsxsuAJj6B7EySVN4Lek3kUKahRMus6mmAN9K00rEPx1RYbankKwXBK408UxtxOiiPme1bRiRWsb72nm0lPMPgQ3F07Sa2HVVFecfK7faMd9T58eUCGqMkXnxyGJ+wh4mFdnL3bx1NfsIYJ9YpCUK2zKKFGbeghaTLq1BpSv6RK0tVidchwAiM1riUHiavRdW6xmL26b2jhF8K5nef0j0mUXoi7zich8THgBAT3VoNfQRb7Ps11KHxNS9wXNU65npG9G9DyZagCmCrioOp1mN+Y+ggFttN1b7cpa6sd8MWiaFUu+Q01Y6KIoJs5pj3z4jgo0XQACDbosm1nZwbsu9iWcsef9IqLZPqzHiYsrROC4DKVLJ/iyHqYo5Y9IFpsYJKSpxwGZO4amJJ+JMFcFUV+WWPufvHJhCqS2WbcvdUcSY92bXBL/zZ7Le/KCaKvQQp07bOvJLwxa/NpuDG5KH8qnzjwlUQIOp46mJvRpjsPCCJafLLF0fQnrBZooPpygtso4AFBkIrbMbxeb/Cv3+0M7Vm3Eu6tieAiIl3ZaLrdqebY/pCGhaNPsFqS0GrM3kDGXmtSNDshqNKX4ZNerGphsPSZ+J2lql/nJiWz5YZZiN4AyzG5LmBxOUBnjvv5waU91lk6ti/zMO6nQU6mCCrmTzMmNMbN2ryGg5AUHSLOYndujUhfOKqzDvqOMXktCzKBmSAPmbAfWsaNl0bt/dkogOM00/9pMz1NBC6Cr0GSU/mI+wjlstAe0EjwSwJacVTAt1NTBbGuPHM8zl6QSuEfiyvyuHP8JwgMmT2W13X3Zwcj+Nb/wD3KYesKXiT8WA4KDCW2rSP26Qy5y3lyz54/wCmZGafqs9obEQe1A3q/AjI+VIqUMby2SRecEVBOPIikYa22YyZjSzlmp3qcv0ifJNdq8WW+klMGQwuhgyRNUwjQUPCwMEEPKSxKY0CRYL2J1ovzED0z9ILLkj4iflWnq1IOth4esRoIMJkmYazJgoDQJeAFfiamJ5QtLZfCqNMO69UdQufWCTbAhPeSWrDcBUeWEUiNFWz2VTeBQHhi0DlSJAa+AKnWhrFfP2Otb3a1OgoAOprjC87ZM1jUza8qgDkBAGa/tczWl3q1FeWMDe0yxmyjqIqG2QcmmMeAJ9YYlbESlMcI3Y9f2ca2Sh76x6VaQ3hBI30oPWIJs2UmLUruOvSGw4OQwgwls/Cu05F+U41ukjmMftC3sdsszDeIr2jJIT/ANx1V26CsWFsaktz+U05kUHqRGk/w9sYFqs0oZS6t1SWxJ84GR8L0+21iJMcBjxMctvakej0cjogUUhEoiI7GEO1zgiM5yVSfIR8udizEnNiT5mNv7ZWu7IuDNzToMTGQsdnvsFOQGJju/jY6x287+Vl9Zyf0vNlzrLY07SfMUTGGHvNTcqipjG+2O3Ftc1SqkJLBC3qXjXMndllFZbwO0ehJF40JNTSuGMKOYfXe2nmkHMAYxNzAmgmhzZVmYsRfMt7t6bM96zyWyVB/wDyJg/lXdWPqPsNZillBu3O1YuqCn4cugWWhOrXRUnexj5nbNoy5KMZSAs9WAetZjHKfOBxEsHwS9czpH0j2c2iVIMw/hps+TNPzEsXau9qRzulnP8AEbaIM0SF8EhaU0MxhUnoKDqY+eTQXcLXPM7gMzyAiz2vammTHmOe87FjzY1/pCtkkUcofFg0z8o9yVz95uggSNs+owFMqYco4WpUxOafM/SFrQcKQ5C8lQSS2QBZvlH65dYBPmFiWOuJ4DRRBpjUlj85vH5VwUdTjC2uOfoBvP6QDCWWXVgxFTWijQtpX8ozMXlwKDU4LizHU6nnCtgk3QHPiIog3LqeZhfaloyUZDPid8NOi3sltC1GY24DwjcP1jsgXVL7sF4sdekAlpXPAZk7gMzBLbNyGijLicf0hTwvOfun8zgdEFT/AKiIjISppHJopQfCvqcW9fpEg5WUWUd9yEQcTr0hTRGWBMmGv7qTifzzNB0iaTu9MnHEy0Lfxv3UHSpPSJGWJUsIMaGnzOfEYCP3SrrOnVPySx+pgxqasEigVfhFTzgsxgLzt4VH+w6wdFoBvbE8BpFLti1V/DXIGpO8/wBI16CTdVwJnTgD77jou7yEWVsNWPOAez8us0sfdRj9vvBpu+Fh77pWT8XVfPlF7sx/xwf+W3pQCKSyi87v0EW2zf3p4S6f6oM9Ln4spy0mFjkq3uZyA86RWlyHVtb4JP8AFUxY25u7zYDoMYq7VnBoYi2ZPx3Hwu31MWzTbilx4sVTgxFGfopPVhFZstC01t7GvmYlabQHYkeEd1flGvU1MaeNZ2LZBiKcos5eCk6sbo+58or7AKkcMYdmviF3CpgwtO2NgB1p0jLGfftDt/zVcfwsAfT6RezZ1Flj4plP9J+9Iz2y0/GroFYny/WkC3scZ63NsFSp+JD6H+sZb2os1VD0xXP5Tr0P1jUE1kSjqoFeRGMIbQk3l9PPLpD5TcJhdVhpTwws0QtOS6SKUoaU3HdHEaOauuLKW3CDgnfTlhCMhosJSw2JcunFljj0zifdHug8XYn0EMiRTFyEGlfEeSDExNQPcl1O+YL3kgw84rIjsn28wrgwRNSAJcvq2bchWAK0lcRemscyxMuWOQ8TdaQe3WZmNZs3HcBfYDcBgqwiVRT3VUnfNrOfpLWij1gWmkOyjPfGVQLvAVJY4XjnEXn2oYXVbjUfaFZ1tme+xrp2jAHpLXKIi3t/eHkIGx+TCzLSdFXlSp5mGUlTj45pHAUHrCP7Y5wrTlBJZJzJMaULiflKoyxO84+sNyoqZ9rSUO8atoo8XXcIrLRbJk3Am6nwjLqdYbZJx2rO2bUV5iS0xQOCzfEQcAOFY+l/4YWa9a2f/hySesxgo9FePlMiwlHF4UNA1DuIqD5R95/w02UZVmM5xRp5DAHMS1FE88W/iieVU+dNgDHaxyOiI0XY7HI7AF0RIxGFdq2wSpTOdBhz0g4zd0GWWptkfaW09pPIHhTAc9Yz9q2qJatLAJdvIA6kw/Z8bztrU/qYy1snX3Z95w5DAR6WvmaeZP8AK20u5hdzBXMLuYCgbmBsYkxgLmBaeI2gEsQalmqWJzY0wJJ4R9EtdsK7JkllKTJsqXLYnMyZRY14BsPOKHYliVxZ3VDNmzD2dnSZ3ZRVD357p4jLU1pU9410g3t7tHtZgS+SgPZ13qvjYDSpwHARFf8AWTtdru9/NmxTcPzkcNOMF2KtFLZ3mOeZCjEk8SYrbRNvtWhJOAGQGNAoGtMBF1Z0uuZYx7NQldC5NXPmadI0a+CjEmu+F563sNK48hnBZJxY8SByGFeprEbW11T/AHUw1hSU+ZVy2QQDkDoOggdmW8RhgTQbyTmzRC0DEJnQ1Y/FMOfllDliwJY5IMPmOA+8Kc7a51MvlHIZxTzm1PIAZk6AQy9WNOkBVhUzNF7ssbzq0GljjpSks5nvPwRcQnUwtNbGupP+5gkkGju2ZIHIaCATDiT0HLUwuzwvaG0GZNBxJix7Pv0H+UOzX5yKzX6ZQjYMZgbMJVgN7Dw+v0hq0d1FRTVmBx4Eks/UwBK2ibeLMPBLBC8Tq0N2aRWaq6S5SjkW7zfWE50sUWWMiyg+eMXNkSgZzm7EngowHoIMC9A7TtVxSfebAcozcw/rDdvtHaPXTIchCM1qkwmVPjNLXYSdyc2+6v1J+0A2vOuoAMzlD2zBds1fjc+QAH6xUTxfn00SG/A9o1nkXEC60qeZzhzZPjY/l+4gM/6wzstaOOKn9Y0bLwzbjpuAbzwhG0faDWl6zm3XAPSAzjSnKNQxHsUy4k2ZrdEtfmfM9FB84CmAPCPA/hKN8xm8gq/cx4DCm8wB0ttnrRannEEmVY+Z+wiVqm3JfE4CA2daKBqxFYYj233IEkDMVfrUU+kCs6UmPua8f4AL31iftEfxgvwqB94FZ8cd4Cj6t6UHWF32bXTW2A1koOAhVGBLSzqtRxpn1GEF2XM/CHI/Uwja6+JfEpvLzGa8iKiK7RZz2jsxVw9MGFDzEVclGbwgnfuHMnARuNpSFnSqgAhheUHeND6iMTOLVuscBkMlHIDCI5zTp47uaMyginvPe4S8f9ZwHQGLayTyR3QEXeMW/nP/AIgRRIKcfp1ixsE/G6xzy3A/YQky0fLDZmbaApwz1ZsSYXO0BqfX7QS3SCVO+M5MqDjnFJkl8L0WkHLGItMwpkOGEUd6JLaGGsFpFmJI0EFk2c505bucVRtr7/SBvOmPmzHrhCmi5mTJcvxMK7hiYr5+1GxCd0b/AHvPSASbGTFtYdmKMSMeMNIFsisstjmviq0/M394wydlOMS1TuFY0siXpBP2XGDYX7r6D7Gf4fymEm2WiYJ1ZUkpLHg7stR3z75qDuEfS6Rjv8Mywsl0+ETGujcMCQOFSY2AiOVGXbtI9Ho7CGej0ej0BnRGP9rbdfcSgcFz5xo9sW4SpZbU4Dnvj5vbrYFq7YknAakx1fx8P+1cf8jP/rEdrz7sq6Di2HTWM4xg1ons5LMcfQDcIVdo6aljNQN2gLmJO0BZoWnkRYwF2iTtAXaFp5Gz2BP7lqtq90IFsVl3IoHeIG8IK82MZTbE3vADICgG4Rqdr0s8iTYhSslKzKa2iZ35vlUL5xi7bNBY4xNb9E2TKHaoTkpLngEBYn0hvZD0lvObeznpkPOFbIaJNbUoVHykgE9coYCHspEoe+TMf5Fbu+Z+kGBTdlQhRXPM8zjAbW3piPm08obZqQhNUkwxZScpad7y56mGVNEA3kt5d1fvEJq4hF+UczBJmLUGQoq9MK/UwhtotWlB4mN0dfE3lCtrmAYDwqKLx49TDLPmw+VOXvNC9nS8xJ8Ker6DpnGaJmXQBToKt8x/SKq0TbxoOQ5b4c2jPwujXPjCtllrUs9Qii89M7u4cWNAOcLVJDdllABVyMwXm3pIXM82phHi15i5FK5D4VGQHSOWdmIeY2DTSBQZKgyUcMvKOWh6YCMCNll35yjRan+I69BDW2rRdQS197P5Rn5mI7Fl3ZbTTm5KrwVfE3nh0irtE28xfTJeQg71G1ulpzUHp0gCrWJTGqYZs6gEV0xPTGJqrmaLsqWuirjzzMUOysSznUxZ7Sm0kLXMoPMwjstKKOMPU8fB5vjpuWHtnj8ReR+lITTGY3l5Qyj3WruVf+8Ro18AtB7znj9IlaxiOUc2gt2Y67nP1iU44r8ogUYg5wQbg3mWP9IYssu8yrx8hqfKFFxA5n1hyztQM2tLo65+lfOA1StUztJlfdXLkNesPbPW86cx5RVS86Rc7MNGvHIV9AYaEvUVO2JtZrNvr9TSJWcUCjcvqcf0gVqWrdB+sMyFJPEmE/T/AIvbA1JPQ/WATGj1mcXDTI3gP4cD61gSmLIPbNtNGeUd99OR8VOv1il29Y7ky8PC+I+4hm3VDBlNGXEcjvhy1Un2csB3lNabiPEITPuK4dVmgsGliJrKwh2wWapqchiSchzjktd2MM2dCUocx5kcYrLTs8HSLBtrhWAlCpBBvkfRd3OLQbaViQ9ks7ECtQHlltcbppWBOTQf8e2ObZW4kROXsbexjXSDJmgN+zIldBMmmnmYsJOyZTL4AM60LVrpiTgIec8JlxWTbDDZyDSvOCpZxujYr7ItMYLLahJoA+R7tfENcDpELR7FWpSQJYahfwkZJSp61wi8ylc9lZiXKAhmSaQVrE4FSpHMQKWpqcMhU8BqTDfRbDSPD1ill2CgVJIA6wiss1pSPo3+HmwhcM91717ucBkTSBci/LZ7AsPYyUl7hjxJxJizEcRYlEaePR6PR6FF2OE0xj1Yyvtp7QiSnZofxGH8o1Y/aHww+romefzFP7XbcDTCoNQuFIx1onljU/7DcIg7VxJrAnaO+TU04tbu3naF3aOu0BZoxo8zQFjHWaBkwtPI5iTQCpi02fsYnvP5boa2XYboqfEfSHnm0hW2p9pzSbzsakliSdSSSfUxm2XGL+0NWVXjFFNNDC1bE1Z1JFwZuyJ5mLZALzzBkaJLG6WndXzxPWK3YwqzNoi3v4j3VHrFks2lNwoo4tTIcBGjZOTt3nzgYwBO4QZlha1nC7vxPKGKFZ8Lzn3V/wBTYD0rA5FSOJwHCuFfKCW0FQsvUm83M5L0H1jlmODNu7o+8KIFsfRRU4Kg3nIesSm0lpcByzPxN7x845ZxVmmfD3E+YjvN0B8zC1rnAd7QYKN538oFNCVqehqc6YD9YjaNJW435nFqYL/CPUmA2ZqsXONMRxfToM4b2fIq4BP53O5F7xrxJhFL4dmG6oBzoPMxWzqnAZnAczgIYtM+8Sd8F2VRWacRUShVQcjNOEsdMW6Rg8gu2HChbMh8KhCfV/WsUtqmaDIYQxNcirE1ZvpqesVsxsYGVHCC2dKmCzjRW5Uhjs7i0944n9IQvXmA3sB6wIan/aPC5L3KtfKO2MUuiIbee9aH/K13+XD7ROxnvQxfxOxirMd5P1iVrP7wfkA9RHbCMTwBMCdsG+T7iMA+1mrMvfGiP/Mor6gxG04FRuUfSJzEvpIIzC3DyvGn3gVqerseNOgwgUYgkHZqKvUwECOzj4YBh7OMSYsma7LfgtD8z4D6wlZRruiVvekoDV3r0X+sNE76DMz8vpB+0uLeHiaqrwHvN9usCC18oFbifJaCFNVxs/CVKH/KmN/qiN7KCSBRlT4bPd6nGAk/hhuA/SKSpWdldoEVHKn99YNsNu+yHKYp/mA+8IT5lacvqTBNnzaMG1VgfWFtUk6HSz40idvlESTTKovctOlYtJkj8RudRyOI+sQ2it1L4yyaoqCp3jUVpHHl67cPGRQ94Rbo1GVorXlgNhvyz8jqItFWtInkrisLCt1mXStRybERoNnHGm+KWyySwR1xu1RuWan6xd2Je8KkDHIsAfUwuMu25LNNjsmRelk1oQwIbVSPC3Q09Y01kYOLxW647rrualcN4OBB3GKf2fkMoIZTQjA6HhWLuwDClDgKA/EugPEZR14+ODIiNlJUMVBolwCmhNW+0JDYEtXvIiglRmMA6grjwdDdPIRpLkRKRQjJN7LSqghACpwP5fgb4hu3Rodl2QS0VFFAooBuhq7E0WBthBHY5SOwrPR6seir25thLPLLueQ1Y7hBxxtpcspIX9p9vLZpe9z4V3njwj5RarS0xi7mrE1Jg21NovPmGY5xOQ0UaAQg7R24YfMctyuVed4C7xx3gLNDM6zQNjHiYGxgbNI8xi59n9kXx2rfwj6mKVTDC2twLoYgboDVo1nLUqDlA50ZtZxGRi1sdtBwOcHouldfwZPiGHNcfpWKednB7VaSKUwINfKB26mDDJheHCuY86xGumC7NJYOqnFrksc3bE9ACYdWb2lpur+7khrvQXbx4kwj7PtSaOAL9cvQEw97PyqSnmnOa5UcVXE/6j6QYGSyOArCkkVcsck7x6eEdTSHLRlTcIVbuy6au1TyGXqYakhC0uSSxz+5ic03JSgYschvY5QMSy7BRqf9zB5kwFy48MsUXix7q/c9IQ8Cm0QBAcEFK72OLt1NYo7fOvHgMIdt86goP7MVsqXU8BnzhapjBJYurjzhyyi5KLnxTjhwlqfu3/bChQzHWWubMF88z0GPSGtozRU3fCoCr8q4D9esZi9CSABUk0AGpOQEWFsoirKzCVLEe9MPi6DBRyO+IWKWU7x8dMB8CnIncxGW4QlbpuggeRr3dFLVOqYLsqzZzWyGCje36CFrPIMxwo6ncNTF7OQKoUYACgH3gSb7NlddKq2TMYhsdKzZW7tVr5g/aB2p6mC7KakxfmXzBqIG+za6BeZemud7sfNjDtiPfEVy+M/MfqYfsZ74glpyzeGYeFPWF5vgJ33R61+0Gs57j84HNFUYbirdMj9YNA1YH/DB+EzB5qGHrCZhnZ5/DmDgW9IXMLRiZGEcmZrE3HdjlKkcoBjkvKIW/FkXRUFebG8fqIJLFSBALdMq78X9BgB6Qd9E127LapO4UHUx6clSvEgRCz6DU1c9cF9BB204GsAasJLfi133vpHLMl6yMfhYjyNY5L8QPA+sF9nBeSbKP+aWRf8AqKpYDrlDyks7UTZx6VgY4kFKxLa+msAq3OWh9IlbZFZbDSh8o5K8fJUX0ix7KqkcCI5872th4w2z9kzZ05ZEpbzk0G6mZYnRaY1jaytmWez90gWmYMGZiVkg6hEGL03sekG9kpYkWS0Wgm7MmOLMjahFF6YR5+ghKdMDUCi6o/mbif0imHHvtPl5ddRG3W6UJcy4gSYALt0G4TXdvih2bYZjzVd1recEl/gQXphod9UUc4vVljdB5swLQa68ATgPIVjox45HNly2k5DzpLMJM2ZKAOSOwXHEd3w+kN2T2x2hIJJn9opwpNRGAOmKhT6wMTKvM+Yf9oj06UrKykVDKQRzEP8AMJ91vdif4gJMQdtLo/vBCKg/KxH1Maew7VkTlZpb1uirChDKN5XOnGPg8u0T5ZCYT190m6JoXQGuD884sdm7RnSnExEmy2XIsFApqpBbEHdA+B+n26RNlv8Au3V/lYGnOkEAj4k20WM2/LoorVbhKzZbHEhJgNHWvuNSN97L+1ha7KtRWpwScMFY6LMX3W45coTLjGZxsI9HWik2xt5JQIXvN6DnC44XK6gZ5zGbo23dsJZ5ZZs9BqTuj5Rtfabz3LueQ0UbhDW37e817zmv0HKKV2jsw45hHLln9vO0AZo87wF2h2kcYwMmPMYhWFtPI8WiGZoIlQkgAVJIAAzJOAEbayeyj2eWJsy6xNLwGaV46wNBctM7YNkMcXw4RZDYy0ixmECBmYYKf1apbVswaRUTEKmNTMMIz7IGzjVTGspOWOstZQPwsR0bvD1rHbTujtlFQy7xXquI+8RdJSxMe0wzYFRxLCgHmY2BkrLdZC4rIQLzc4sfMmKH2fkhZ3bv4ZQaZTguXUuVUc4sNhOzmY7+JzePWsGEzNWgVNIUtbVamiin6w6T3mO4fTL1hG7WtevIZmGpYCndWurA9F1PWAT2uoq6t3zyyX0gs43iFyvGnJBifSErXPqzOchl8owEJTxW2h6uRu+sSeirHLNLNKnMmvnALU9WoMaephFT+yQVWZPOguJ8zZny+sckEKGnMKrLNEU5PNOOPAZnpDO0UKLKsyirgAsP+bM06CggdplgzJchfDLIUn4nJrMb7dIIJGqoL5q7VmOd5MU1oeprDu1LReZqb/TQRHZlmvNeOS+raCBe6M6mz+zLH2aY+JsW4bhC217XdFPeOQ3DeYsNoWoSkvNnoOMZeY5ZrzYs2PIaQcrqaJhPq7eUanOCysq8YFOwwg00UAHCJR0AzGqSd5h2yeMecVpMP2c/icgPoIaFsWEjwNziDNRSenQiJL4OZgM4/hHi9PIRrQkF2UcSu9WHpAzlELDNukNuMMT0peG4wNjpMeERGX+selnucjHpfiEATll8Q5iE3W9MI0vMTyGJhuVg/WFp4oJjas1wcs2P0EDYadszVJbflyGAEN2vuS2HvUxPwgkYczAbItxQ5zNBLHH4zw3QS3rSU3QV3muJgsckjwn8n2hKZMKgIpoUcuSMxNfEU+UBetYtLKtEruWvkKxn7MSyGuJPe5m9jGuWgk3Tm0RV1milJovkDITAaTV6NjyYQSyyr0wbgankIHZGqDLORN5T8MwCgPIjunodIsbDKoCSMSacqRPa2lvs9KkneQYuZcvAnAACprgABmSYT2PJwMJe0k6YZsizDCUwabN/OEPdQn4a6awnz9XQ71HjMLBEFQiXio3tMa87kbyaU3ACDS5VcKiu6or5Rndv2klezVrrPqMwNaRWWPZKKQZpdhvVRXneJrHVjNTTly/y7bK0i4DWKoTSSDvYn9Il+1NcVGmdqpwlzD46jOVN3mmIOogAwBO4eph05BbLaO+x31PlhDonxS2dsuR+phlZkGVrCVptRUsO0mhbxwQga74WS3Wdf/25dt82ZmeQiW0fEx/NQ8K4jzhBkriMeWY4EQLTTFdp7QvS6sqSi5UC1r1BrDFl9oFDmVMIUtqfC1d9cQdMcIptmbQKGl67yVVPU5xczrZJtC3ZwEwaVNCvytmIaUtxfRfZf2lmTUNlZqzUBMu9nMVR35TfmAxB1EJW3MnGnHMbwYwRtIs0yVOs81mKEG6xBZSmKgsMwVquOMfR5u0EtsqcygLNkhJlRlNs81byPwIyPyw2F+ajy4fUZO2zKsYRdoNaKgkGFXMVt2njNIsYCxiTNAmMKpEWMRrHGMRrAMtfZzC0y2PuG91Aw9Y3e1dsvNXs6BV1piWplU7owuwBiTGll0pBiPJOwnMBZoJPgDCBsJEGaIFo4Y5WBtRlLQMYLZFoy/3nEbVmOUdDUAPCJx0Ue1qVTswMZjXm+RcJS8ib7dBFpsdAFY6AD0ha2yfxCeA/7QABDtlWksjXL+kNCVBz3Qfix6DGFZ2AC6mhPngPvDc7xcAPpFfaHIq2oqB8xzPQRqEAmN43H/TX6sYrZqXiE34t8oyEP2tbt1NEWrfMcT9oTY3QT775cFhKpC9pm505ddwiewpALma47koXzxb3R5wnOON1cl13sczFwbORLl2ZcGf8WaxyRfdvHljCw9uohZZxAmWp/FUrL4zGzPJR6kQnZGuq80+6t1eLvh6Cpgm1rSpKomEuWLqDfvc8ScfKBWjBZcvgZr8zgg/lH+qCEJhfMxfSSsmSJj8kUZux0A15xW7KsvaTO8aIovzG3KNOZyER25tMtNJUUYC6g0kpoF/OcydKxp1NtZ9XRPaE9i16ZjM0T3ZQ0vb24ecCsyZs2NMSd5gUiVU0ENWuigIOZidu1pNAyVvOBvNYlaplSYJYEojzjl4F4k4kjkITJgC6gxEOWLNm4wmkO2YUVRvx9aD6QYFPs2HIQvafAg5t5mCWnIga0EAtzd6nw0XyEatHrOMCIfmYqDvUeeUJWTPpDkvwU3H6wouWc4EcI4MCDxEcs5xaJusC0dGT+86iAzwC+OIXJd7E1JPCDk98ncK+kAsyknmawNtoxMBvSq4kvU9BBLZLvUTjePIRAGs5fyKT1i0sVmLGlMSRePHMIOQzhoFEAxC/kx61AjMWFqXB+anSNJZZ1+ZNceG8FX5UB/rGb2ctSnzEwmdNhj2sLJJxMXkmXW7/AHjCdjk4nnB9sNNl2d5knxLQk6hK94gRPG7VyjR2easpaEM7fCgy+Zj3ViunTzMa81CQKALiqDWhzY8fKM/sf2h7cFJriW4FQ2SNwbcYfsAYOwYaDLEcCI6cMZtycmWXin21es8ztSnaq5pUG6yndkRSAJ7Qy3BTvKTowxrwZcD1AjUWyyS5guzBeG6pH0jlgsNnlYqiqd+Z8zjFrEplNdxnLCJubIQCRjTA0OB4RbNK/D5u/oaRZ2m0y94xMKWEVV0OcudMUjgWvKfIwNB9VSyjRmXcPuYYDYkcj0P9YXtqGXaccmw8xVT5giDzjdKNp4TyPhPnh1jGJW40cmlQVFRvGX1ismS6nu15f1i+nSL2FK5kDUj30HEeIdYTsyC+ADUUrXfSNrYy6VMxpowIPCor6xwzpgwaqj5aHzjR2lRSpGVPKFJ8mYP3cyg+FxeUcjmI2hl2Z2LKsjpSZNny3rW8lwqT1FfOL32KtZlbRlSRM7RHBsxJW52ktlZlqmhBoOkYqZMnriVQH4gor5xa+ze2DZZ0ueUDMrVAIBJrgSCcjQnGNsPlbTCcmzHdOmK4H6QBjGn/AMQJIW2TKAitCRSgrTTfx4xlmi0vTms1Q2MCYxNjA2jCGxjkeaIkwpoutiii13xcSXxiu2elFHKGKwKSmJz0IiSzK6QWxWUNizY7oFaJ5Q3QoP0HOBuhovaJgphCol1xJ6QyVNatnBLO6V72HHSDs0jJ2oRFcU5ECD2gRHZ6Xg6/KetaQFav7YKMvKvUDCPSFpLXjj/WPWxKzHGihV88T1ic/MAaACHTAOZPKEXALY5CrNyGPqaCHXIxOgw6jxH7QhOPc4uQT8o8I88YWmhJzexbUlm5borrRNJJOpy4D/aHrY4AP914RWspJu+8cW/Ku6J2q4ibGsd91GYrU8QMT0h3aFrpeINbxz+Nt/yKMAIOoEmR+aaOoQadYpJlXYD/AGAjeB7dvSFrV2yB/mbQct8cnzMGY5nOJzXGnhUUH3J4mJbLkdqRXLtV6qCA31EA96h1iLPICEd9gJ03y/CTpWvWMyCTViakmpO8mLXa1q7R57b2IHJWoPQQtYJNTU+FfU6CBkOEHs8m4MfEcTwGghNJLTpolpizHPQDVjuAGMMW2fgdSYsbHZxZpTM475HfPqskdaFvKFkNaS27NRSkiX4JS0r8THFnPMxVx0EsS7Zk1PWOxrTRwRZyV/FpooA8gB9YQsq1Yc6nkMYs9mrUO51P9T9YAURz3hXIVY9IrGapqdTWGZ86tSNcOghWNRPWLxdDDkn3oU2d4hyP0hiyn1rCijY9eMHcQKxDOGXGHlC00dtOvECJWUZncI5aR3iOkFZKKEGbfSE2OndmISWcDvMwVOmvKLbaM4SJfZoe+VNTuB8THicaQOyXZSmbpLF1B8Ttl9z0irVTMYlic6udanQcTFN6hJN07Zfw7MWyvXrvILSsV+xpGAPCHdrt3QowqAgG4a+kFs0u6IjldrYw/YZMWFst0qzoGmU7xuqn/EJwIO5ccScoHYRQU4VPXKM97drLmTJKdoVmKhJ7pKKjGq3qY1JGmkHj9DKgr7HDSbdckk3RelgE4KuRNN+sWyWJbPLCKS2rM2bN9huEZux7QtVmF15ZmytGTvAcmGnA0i4a3iYoIOY1zjsmnJlMv0O028xXzbeY5aBCMxDCZZU+OMEmWwmLaw7TuzFnt4ZoWVO/LNUUlzDwZR6GM+yxKz2koSCLysLrocnXOnAg4g5gwJkbLCWNntiwCcmHiXLjrT+98VlkbtEaW2dKHr4W845sXad2i1LLkpPiIHuPumL/AKhDG2LPQifKyOOGXHprFN7Q1Z1VfZLQSCpNHQ6mmIyx0xyMMsivWdLwdT+NLyIJwLgbjrFTtN6OJq4Bs+DDxKeBzHOCSbWaiYhpMXydNVbeaeYg7N8rGYQQRvEBs02q48j945McEB18J0+E6r+kLypve+b6j+kbZdHpRDBlbiDyOsVVillLQiMt4drLBX4gXXAcwfWGu0uvXQ5xZWSf2M+VaAATKdHoaGqg8eFYBp03X+JUxZk8MikFKy3YsoWoOApewpvpjWMROoMAb3GlAeVcacTH0j2wRHmVdaK3dV5bFHIIDEFq3XJVqhDQmmFYwtus1nUsFecSAGWplFZssioeW2FcPdOOB3GLY1z5TtVPAjDLmWci43XlUjzU19IWeGDQZj0sVIG8iOGCWT94vOAP40UsYQRExrBUkYCJlaQ/y5/oCdRjgMohWkMFKQuRA+RmTt8x0MI5SOUhfk30ztq+sG9m0q7V3j6xG2L3QYP7OSiXKr4moBwrmeghZ6vl4uJOAvHxTHabyWtE9BAZhoCddInMmAzGK4gG6N11cIhMbOGTAtK0VUHAHmcSYRtLVY8MuQFIdc5tuFBxY/0isnnDnC5HxV9rme9uwQbzvMMWGxd4IcyL0w7hndgMhL0y8clyG+kN2mZclke/MJvHco0hD3+iO1rZ2jlvdGC8hCxF1ae82f5V3czE5a++cgaKN7foM/KF5x38yYWngUwFistc29BqTwpD+z7SqWiQFIAvqorlQmgLcycYVli5LM1vFNFF3iWDiepw6RUuxLV/vhCm1uH5i95xShqwK/Camo84Y8K3d31hu2Uek8Zuo7QbnAoTyNK+cRsFiE03nr2SnvUzdsxLXidToIOm29smy4i0Plj2QOpGBmEbhpvPKFdtWi9dWuZwHAa9TFrbZ1dw0AGAVRkBuAEZ+V+I7TNPCvIQtNj32hMWgAiLCJHFzwwjk6AZ2QaBjwpFla37OSkr3iL7cL2IHlSFLBLU4v4EF9+IBwUcWNB1MDnTmmOXbNjU7hXQcBlGBI5CIx1jHGhTH9m+LofpE5TUI5wKzG6L24jyrjHpxulhuNPIwDHbCuL/ADGG1He5YwGwjBm3t9oKmXFsegha09dlJU16wzJWpLHkIhJWGr4UXt2XE6QhqBtGbUrKHu948XbLyH1iOzlq4UZLUni2pMJWM1mEnHFiT5xY2JLsr8000G8ID3m6nCDsdIT+9NG4DD9YdBAFTkPXhCkjGYx6DlD4AzOS0NPic+FfvEzLKxSyAFPiY1bmdOmUUPtLYUn2oujXAiiWzDG+6VBKjcMq8I0VgBLge9T/AFEGnrHz6TbJgFCMRgQcww8QPGtYrx+p5bWyyezBus2OeOfQQk0wgwI7QO6AvaeEX+oj8032lYg8J/tERa0GFtPJR5oEJTDEnnEwFzCnEkTCDh/dMRGm2dbL6mWfC9aV9yZTFeRwIjJynowNK0IwORxyPCLOwzCScAKkZZVr3acsRyMPjSZRG0v4kbLX8pGTDljXgTCctiMDmMD+o4Q5tdqsHHvrXrkfURWI2m7LlujBpZ2CfiV0Of2PSI2okVIzVlPrClnfGvCHnW8SPilnzGMNKWwzNauMWVlaqg0rTukHVTjQ+sVErFRxHrFlsl8bpNK67scD0MHYafSbLab1ks80NW8gkm8afuWIVicRfCEEV1UYxl9o2NygEwN2ima4pRSKsGmUpgcSJq0rgXEXGxJJFmmSyBQN2oBZlW647Oat5ccGUGuVGEB2RawFmLOatmvIQHB/DExmQ9m1K3gDXDDAxSI5RkJ5WvdaooK90pdf3hdOlcRzgTZVi0nTKNdCgOKrWaqPfKMVIV2ButUZHPhFZPmMxJYknW9WvLhyh4nQmMSsjfiJziDRKy/vE+YQWvj6BZx3RHHTGPSW7ojhmxZxV6ZKqIr2lw61phNmgGiJWIMIITETGMzz4y4svZtAkm02hvcQIvzP/Y84rkH4dNTjFhaZdzZ8sf8AFtDseIRQB6xCOqobNwlg8/rBJ7YE/wB4xCx/ulO8n6wSYO+i7zU8lFYYoNsNKL8IqecVdq0HUw3aplanVmp6wtPWsxq5Ln9hCU+LkkXQAvjfBfyg4XoUtjXmou+4nIYE/eDNNxZtbvkW7q+QrAAKY60ury95vtCmgM5hkPCooOO89TAbPZO0bvYIO854DSvHKGpcgsQiipOX3J4CF9rWoBewlmq1q7fG36QtPCG0bV2jFtMgNABgAOAELSJRZgBqYnMGEPbHknFwKsTcQfmOZ/vfCzuqW6h2RZ773AaKo7zaBR9SdBFhNdQAFF1FFFXdvJ3k6mIXFlr2amtDV2+J9wO4ZQtOmeWsNldJ49q3a880oPE+A4LHCgly+Q9dPWPWRO1mtMI7q4DnoPvAtsTasJQ0xb5tB0+8TWgVkl4fWBzTiYfky6DpFfLPeHOvljGYxaWuosvf3n+andXoD5kwOWMCY5MxxOZxMSHhPMQGdpHQtSBxjy5QaxrWYOFfpAGGbSvcMDnksVoMWVcBmWpdPqINbsAMuuUesU+iqsoVmVK3zmA2JuD3de9nyhTrLsaKJdchWYfhAzHPSOK9atlXADcNIFMICBVNRWrHRjoB+UQeWuIG4YwtrSG5CwK0TAWUaLiYja59wXR4jnwX9YDOHgA94BidyjfCHc2fJxxwHeJO4anyh3tL0wnIBQFHwroP73wpaJt1MPew5Lr5mHKY13gfSB+Cns9fEeMOSsXpomHNj4m+0DsgoleJMNWOXSn94mFarHZ477HcR9Ifm+zMi1MzsCj6zJdAzH8ykFWPGlYW2ZL7xHxXh1WNZ7KSqyr29lHrQxTCJZVjdq/4Y2hBel9laF0oewm8qElWPURirfsrsmuTZcyU/wAExbp6HJhxFRH6L2vhJruda8iaV9RA32dKtUgSrVLWYCKEHQjCqtmpwzEWuJJyd9vzc1jX4vSBPZOIjVe3fss1gnBQS8qYCZTnPDNG/MKjHURk3mwi24DNlgQs0GmNWIqsELQlEWlnS7cH8Z50N0eX1hKVKvOqj3iB+sWc00Iamb+gP6RTFPOq20NWWBqCfI5+sIiLTaMm6SN2R4Zg+UVox0pyyPSCGxZAh9Xo0ttxoeRzhULQQdlqkYKbaXdJG4+hg1ifvAHCvhO48d4MDkPfQNrS6eYgT9013RgfUPYm21/CZb1b1zeGA/EkGuYZRUDhFTt7ZDS7zJ2hXspiKyv3VVqdnRdDjSlfdMA2FOIbtJeOKMB8WF9BUZEMrgHjxjZe0bSvwLSsu8GYYATKuCO1oEQgM2dUbPGmUPjknnixftOqmfNuANcY3q377UAE1xU3XUMDW7iM8ooJpiznTQ1JysC3aX2KMxR2vd91Dd6U3fxQ4EHDURWOM9MT0isRoRguzkrOQcawJonYp9yYr6DPkYaehfG2rhAWg0tgwBERIizjBpHKRKY0AM2MaCExEmOIu+OzIAqSTlyEOe0ZKJZpRzSTfO69MYmnkISsb4ZVJwA3k4Qz7WG9aynw9mnkow9Yi6f153urLT4VqeZ09YIW/EHIj0rC1oP4nGuX3MRkTcRzPrhGYrLN6Yo/MB64wKc2LcWJPngIYkd0PM1qUT5m8TdF+ohFsBC00clLUEnK9U8lH6mJuupzOQHoBBJUipRBkMWPLEnzMTnzggL65JwGrDjxgGlKbQniShQeNvGR7o+AH6xQLqYNapl41iBXCm+JW7WxmojPXEAbh5nGNBZ07KUKeIggH4QfGw4nKK6xWa/NujDVjoqqMT5CLQkMbxFEXIcB4R94bGamyZXfQTYADqYrbdOJ7q5k0Ub+MM2mdmY7syzUrMbMg55KkLkfF1yLPJ0JGA/M5zP97oobDLLPU4kmp4mC7StfavX3FwUffnD2xZNA0z+FeJgGqVvFxD5ecVUvMRY7ZOKpuFTzMVpMAR7uEcTwnpBR9fvAlFARxgVhgMBDmyZVSW6CE2OEXNiFyXeOQUnz/sQtNFZtR6vdGmHWOWSZdqoPiwY/YcIBqSczHVgGi3s47g4RY2YXVvHXHnCdiW8APipDVpmYsNFU/SJ0yudix4sangIatTgsMaKEUnfdGQ5n7xXoaKSTSue+7qBxMHt7d4ilKXRTdQCg6QKaCsS4JOvoNBD9iN5FO7A9IVswwhnZ4ozDfT/eFarNU7hG8/1h9E79OIjlhkB1ddy1hkqRairChVVB8hQ+ohvlO5LMybiCaMlmi9/GMD5inWNX7JJRZyD3ZqsPlc1+xhXYNiWes+zvk8unIg4EcQcYJ7DMweZLmfvEXs3G9pbYN1DRTGJZVp7bZxMR5RydaeucK2S0Vk3rpW7VaHMFGuHzpXrHtpTSs+SakC7NB0U1uUq2hrl1gftKxFma4brMZaV3X5iqTzoYvIltWf4pbOWfYJi4dpLHbS/i/DxcDmhYdY/O08R9/wDayeVtKOalQBLoRgVzm8wVanSPh+3LCZM6ZJP+W7JzAPdPVaHrC8mHzqq8XJMtz+lUBBrsclpBCIRTbuzB/wColji3ncakWcxKrXQVr1pQ+cUDzSjq65qQw5g1jQLaApDqKyplWX8pPjlnka4RTFLkDt8kvKqPEnmVGa9MxwrFHLXGsapEp3lNV0O78rcfrFTb7Dca+g7jHL4G+E8NR/SHsJMle+XUQeScab4C4wMdltjC08Hsky6xByJx4GGrTLwhW0DENvz5w1IbChhbTSNX/h3OV6S3pRgZZJ33gUbzNOoj6HJsrTNnhKd4p2eNa9rKvdm2GNfwyteIj517IWSikjO8WH8v6qI+x7MT8AkYVe+OZYP9SYTHLseTHp8UtCXr743sQd7qSFQvhjNTBSaYhlJxEI9g1K3acyo9CaxpfaaRKs72iVKrRnYA0PddiJkyWX0IWl0agg6RkrvCOzFx1BoG0EeBmCDT+zk+sunw4RasIy/s7agsy4fey5jSNVFse45eSaoJlxwS4MRESIYm0LsQZILHKQBZ/YK1myxvZfrC21p961TG3zyOgen2hz2QFZ6cKnyiltzUmOdRNY/6yYg7P1YWlqM++8fKA2diSFGdP61PKCbXFJjjea+eMIJPGAHvG6x/JuHPWBWkPWhgezAyCkjiWOLdaDpCkzTnWDT2yO5RTkcoLIlAzFGg7x86KPOAIol3VNc6C9TOmijiTFHtKeWNOlBkOAi32nPoDvJIX7t9oomWFzNhP0sViKtQ3t2XODOIf2DYlZzMf93K7xr7ze6vn9InIraYstk7OWEPjm0Z/wAqZqnM5npAdoWkDDQZDed5gtstub+8xNOep5CK+ySL7Ek4DFj+nGGpJ/b0izlsX8NerHcP1iG2bXh2S/xU3aL+sOWu1XFvYXiKINFXf/eZihfjnCVTEOWhJCgYk0HMxp5MkKFQZIPNtT5xV7Dk94ufdFRzOAi1XKnnz0EYbVJtJqux3mg6QjM1hu1/vafD/uYDIlXmVfianrGEw60oNwH0gTw1PNZvOsKzoDGVSpA30iw2rNuossZtiflGQ6n6QLZkm/MljeBU7gBifSFLZaO0ms+laLwUYL+vWEp4GRHFiZiKQpmg2SKJe3d0czAZzXZTMc3a6OQxMM2QUEtPhXtG5tkPKnnCe3MBLX5jTmcIUxSURevNktDzPur5+gMTNTicziecAZvd0BqeLanplDUoVELTRY2RcOkNS0o0s/F3eukDRaKBq30H9Ydud1D8MxTAgZVqfYqRenphUUYkbwKA/WH/AGp2Z2c6RPPhLmyzTwP7lz0KiJexCBLUa5IXQ8BMK3T5r6xr/aLZomyZ0s5Mhx3MveR+YIEWk6c9van9lHImiudCrfMMD+sXbWK5bhOXwzpZD/8AUSlD1X/tjOezE03gzYE3Wb5x3X+0bScNf7pr6Q2MJlVZ7UTA0mYgIrdBpdJK94UmLTxXTiQIat1iMyVLUmt15Tscq9mQ2A4kDCFjZmYgG60gBGkmWSJikUzauNfIiCe0c/8ACaWkwrMoH7oLNcVgWwGNDlF4lb1WK2jPdmLTb3eJJBqANKAHIRgvbySO3WYP82UjH50rKfrVAesfTrZbCX7RLXSXMQEIScCMDcBXKMf7e2dXkS5gcu0uayMSCO7NW8oGGPelnzinNjvBH+Nlrk1/b53LWPPBVWIhKxyx6FIzJdYZ2ZazLJRhfltiy8R7y7jDa2aF5qXWVtzA9K4wZ0W9reStKPJYOje6SBeHwg5EjcaGGpV1+NRQq2FR8J47jGblTHs8xlFCpOKNirDSo0PHMRdSiJnfs574Hekse9h8B16RWIWaVe1bCZRrmhOB3cG4whWNXZ7Uk5CrciDodzCMvtCzGU5XT3eW7mIGUUxo6G8hGoxHTODWNqiE7LMoQYc2eneK8afpEclsX0j2RkXpUsjMkjnhQfWPqVklXZAHT/VQR89/w8lVUD4QD/MAPsY+lzhQKg59F/rSJ4Dyvl/+IOzmSfMmrPREmhQ6OhmKSi+8gBLaEEUINcYw82VKAqJxbgshwPOZMEfR/wDEWxsx7RDgFuuKoozqpBbCoqdRHzy2WByL9yhA713sjX8xVGNDywPCOzC9OPKK54GREzEYqRAg1UjMMKecb2VlGFGY5j6xu5eUU43PzfjzRCCERAiHRcMcjscpGaKD2JFJpOZudBiPWKfaP7yYPzt/3GLP2DpeapxKVA3AEVJ84S2qn48wfmJjm/Hd/wBq7tBqpLf4pYB5r3T9BFVeh29ekkao9R8j4H/UB5xXCBTTxb2hqk0/KKdBhD1jWsyg0BJ5gUryFTFdZ3rdIxxJJ4jICHWfsrK7+/Na4u+nvH6xgV1snX2Zh4R3V5DM9TWFSuEG7O6nLAcWOkDnind3Z89YTI+JVx1+50i5tg7NEsyHvVq5HxnxdFGEK7HUXzNOUoVHFzgvln0gE600Rp5zclZf/k/LSNBocwGZMuJpgNwA1MOT2WWtPdGmrt+kQs0vsJVW/ezMSNVXQdc4ryxdrx0yhbdGk2HaHJq7Zn+wBwhZlxAPM/pDEzFgOME2fI7SYBoTU8oSKVYyF7OSPic1/SDt3EqdBU84ivfmk+6mAhfbs6iU3mHqc9USGt5v7qx/3ix2LL7945IjN1pQfWELuCjf3j9F9PrFxZVu2eY/xFZY/wC5vQesKpSCGsxOR+8Rti0aJ2QVnLwB9BBNrLQjlArH9hjuzJnwSio5tgPvFNKEXWzTSyiv+ZaQnRUr9WinUUw4mEPBY5JH1jsvOJSR3gPzj6wp15Z270w8fRRdH0gG3BSYDqJajqRX7wxKl1qNXcKOrYwpt+bWa5GrkDkvdH0hRitQRbbNs95gOpO4DM+UVshaxfovZyvzPhyXd1hKdOW196jLIDcoyi1lyqqB+aELDKwB3xc2eWbopiSKAbycAPOGkRyrbeylmAV5pGE2YxG8y0ohPRiT0jVbYmXbPMribhQb2Z+4nUkiFpOzhJl2aX8CGUebJeP+pYatvemSZe78ZxwTBB/OwP8ADF4iy1nl9jNdTmoVv5QFf7GNXbrSJUp5h91SeZpgOppFFtNALSoON4C9TcWugdYv5pBBvDuipNaUN3GGkSuRTZNZdnlrMCo9AGVfCHbEoOppGc2rtub2rIABdNACSSpGINRrArbtmY7Bg10AkgKcBu5njCM+0s5qxqd9BXqdY7ePi/a4OXm31Dc3aLlFNEBxDXVAxzDDdUV6iKja0ozbLaUOJ7EzB80lhMX6EQ5LWoO6mZwApvPWASNqWdWIeaCCrqbgZ8GQqfCKaw2cnzonDcvuV8wmS6BPzgt/DeKj6GGbNZ4aXZzErUgBUSWM60QUrTianrD8qSiDwzGOpvIK8gRh5xwzGvWyzhA2eELZZ6gxed0ml64dBNAQHgJgJSvMiIWqykEqykEaEU5HiOMN8kmagtsntJaTBnd9VwZeeFYq5U0qQQaEYgjAg76xo0UISrYI5rX4H+LlFJtKz3WIO/Hd8w4HOAednhbDMapos8aigWcNzDK/uOsF2hdnyq0ow8wwGXUA+UUqGouMflO47q/CfSHrLaK1rgw8XGhwbmD9YGx0rpEXNjX8RTvp5iK95YDmmR7w4VzHnFhZPEIlmri+sf4fYT2XTs181Nf/ACj6LdxZjrQclAw9STHyz2HtHerqBLJ+Uko/2j6ewvKVJOIpUZiFw8Dk9fPfaqdNaYVutcreS6pwYqQQGGFcqq4IaMLOQIotEpAveKMl0UkzqVIustQpXvKDkajQRuPbjZjS5naEFgwojEkJhiUbGofdvGWIjMzpbPKCMWa9LnmpN4mVJlq6szZm7NwUnEAsI6cHPlGWcxCsdaIxdESSl50Xew+tY3UtcIx2xh+MnX6RtBFcHPzeuUiLCJxBjDVFCJLHIixgGkZL2DejTjuQerf0j21l/EY/EIl7IS6S5zbyi9RU/eO7U0O40jnnjtv+1VdjbEjQgqev9aQjMwMNNgx5wtaWxJgVSLLZeKhRnUgdaQ/t2geXKGUpf9RzgPs4l2rHx5AfCdSeIESehmsxylip6ZDzjfhP0KYtGppLGPGY0V1qNO7rm3XGkWNKAXs/3j8WbwiKsAu3M09cYTI+JsSvw5ckGnaHtJh+FB/T6wNFWZMM1h+FKostNCRkPuYYnVN8jNqIvBRgPX6QptOaEQIuS4DifebmTGGd0ra7QZjlidcTEjRVrppxMQskqucQtkyvIZRKqwvJOJY7j6xbbOFxGbWkV1nSuHnFrLW9RdPEeQg4tlTVil0QVzOJio2sQzID4Tec/KD/AE9YtLZPuoW3iijcIqNpCl1dbiqeFMSPM+kNS4lpdW72rHLcN0Wu1TdlypYz7zHmaAeghaxyu+OAie1HrNY6S0A60oPUwpwdlL+Kx3LSC7YXFeRiOxFxY8oLtgeHrAZyY3/pZCjV579byKD/AKYWtA714ZOL3InBx/MD5iDWrCXZx/ymb+aa5+wgMrFSuq1ZeR8Y9AehhKeOJDKy6MH/ADCg3tugCGHphoitqpqOekJaeLiwMA7TDlKVn5sBdX/UfSM/bTiBuHqYu5S3bLMOrPLTnmx+kUU41c+UKaLDZNmrjxw4mHppvvwGA47zHk/DlcaYczBLBKxA3CF/Rqzs6Z8F+sab2WsgadLvZKyN1Br9opdmyLwmHct7oCP1jYeysmhdqe9LI+WpimKGbabQ/wAv/rJ9GrHrGQXeaad9giHfLStPNi58o9tOUWF0GhIKg7i1AG6AmCJLAPdFKKEA0FytPrFYlWXYGrsniW9i2NHvFhQailTwi02vN/8ASzDXxBVrWmLUrFfeAYjIX27M41LPXFetQREvaCd2cmVJoCzd968NeZP0i+E3Y5c7qWswRSB2q0pKQzJmQoABmzHJRx+0MlAcqjhmOhjLe19orNSVpLS8fnf9FA847OTL5xcXFx/eQNptrzjWYe7ogwRenvHiYmriKg2ikAmW3jHJc3oTDTQh1iV0GMyLaYPLtx3wPo3zV60oEEYEHMHEHmIXoZYAoXlD/Lr3pf5pBP8A2HA6UhRbdExbI2w0jaZQYAqQysKqwyYcK5HAgjQgxS2uVVbuqjun8ozQ8sxwrFn2lGKAErMaqgGgSdnkclennTfCVof3hnn/AH9IWnx6Z+nu66fpBUmYhtR6g4EGJbRWneXf/UfpAWOPPGEq0NTclI0JHQ4iLCzZgxXysVI3EGHLO2XkYWmj6B7KNdCTBoSjDeGxFeoPnH1KyWioBGunCPjvs3P7tKkDJqZg5q44g4+cbz2c2ifC51IpStDrQ7tRwMLj0GRqySZrvMkTS06zOWUmbQXBmCrHEkYeVYzHtBZZUlZ0tJqOzSFkyEvopWVm7uzEd52LmgzjWbckP2czsWcPMVlDKhZUU0v0C5NTKu+MX7aez7zGlFa3UkSkq4oahSCXJIW/S6KRbGpWMFPlspusCDuP94iBQ/aJAWXcYqJiPQIGdmAIN68SoUVIBAHGK+Lyo2aObKP4ydfpG3UYRhLC9JiH8wj6DKlkgUiuF6cvN6CRAmhl8M4XeHSgZMDYxNog0A0UGy6S7NJGsxnc+d0eiwvtI4N8wgu0HCLKAwuS0+xMR2quDcwfOIfjs/VJaxRuYBha8QajPfu4jjDlpFVB3YH7QhMaEqkXns+1b50BAHICvmTBhL7hr/mTKsfyriYW2B+6beXI8lEMbTmXZeGlE6+9DEvoFsmVS9q7FunhUeUJyFpThjDduHgUaKPPWAlYSmibvSnAV6kRTTmvNwGAh+1vgeMKWdavwUVP2ELapjB2WgC66/pCMzOG7S9PmOJ4CEjE6pDNlXD5jToM4tbOmm/E8h4R94QsiZcBTzxMOzplBdrSoqx+FBmeZyENCUC2z6m8clNFGjMP/FfrFcKtWpqa3v8A5fr0j0+beNaUFKKPhUZCIyzQgiBaaLTZyVPMiELc1S35nJPIGgH1MXFgQAimVYo3NSx4n6wBh3ZAjm28lpma04nQQTZYwgtqIEyWxFQl6aeSCo/1XRCiX2sRfKLlKVZQO8ooDf670IKSCCINY1LK1cTmTvJxJgajMQKeGFAOIy1G7+kOEVQc4SkZjyi42dLU0LeFe83IadThE6eGdqfhyUl6ovaPweZgi87oiksEqrivM/WH9tTDRQ3imsZz8K4S16Cp6iFLNgrNqe6PuYWmxWVra8VGmf6RYWRadYrwveHIfSLizJiIWdtk0Xs1JrfU+8hUbqnIHnSkaL2bHdBOFVeo3XcgeUUns2veI3j10Ma2fKuM5GF6WZi82Uqw/m+sWxc2VaVBUKeA+kD2jjLelSSpoBnlpDKCgA3AfSFLNNqzoc0bD5WFR94pjCXxT7JBUs066KTKS8KYhKuy8MCehjPW+3LPmtMIZDkD40Kgm7UDvKacxF1bJ4dphYMGRWltLI70sMSBPl6MpBxMZtrIAadqgpobyn6EesdvDJvbz+e3WhVsxzBVhvVgR11EYD2mmVtc/hMu/wAoC/aPoUlheAWhqy3mpQGhwUakbzHzHbD1nTW3zZh/1mDz3qN/FndV06bCpeJzoBHLXfBVeCo8LiJiFOclzIOjwijQdHhi2GZ6FlKg0OYO5hip8wIDaGLKsylBMF6la0YG7MUneGB8xBkeFSKdqulVnLux7kzHT3TBCK62iqnmIVXPoIs1l3q8oQVMTCVSJI9H6Q7JNDTfiIrHf8SLCV3lwzGI+4hRaXYU8hgdMmpmONI3likstJsvvAjEZh10puIxj5psm0gMG01ppxEfTtkTiKFKGuaZKx3ofdbXcYxasNrS3mIGlTGlzgO7RmTtMPCSvv0yrWuUZL2gtQnos2aqzSgKsxuh6ZEByLpYHNJq14xrbcode6CyvXLxKRjSh+mBBGBjL2qypN7Us9zu0mTXoZU0eGk8oTScBky1vaisUhGdMgsArm8gVzJmXMUuC+8llY1U3cQpJAwKmmEU9pxa9duh+8AdxyMX9rtsuzIZEms51p+JOQXVZagdlJOoqe8/lGcmTCxLMSzHMk1JiuKWTwNCDuIPrH1vYygyweEfIWOEfTdh2g9ihHwj6RbBzc08NbSkVOAitmyiM4vRaVpU5xT2udeaKOcqVgLiGXWFmjGjIbam98jcKeUNVEySG/LdPMRXbWP4jc4Nsm0CplnJhh82kc23dYQU0NDkcDCU6VdJEP21KNC081JriYWni29nf3fBXYnyEA2u9eyTViXP8TR3Y7UkTug/mwMD2xjaEAyCr5Cpg/hZ6Ym4uTwgTawWRiKnU+kCnHxcMIAwjNNY5ZFojOdWoONP94kcohPNAqblHm3eP1ETqkAmmuJ1gNIO4gaDWEUWUohQWOSivM6CE7ZNPhOZoz8/dXkB6mG39xTli7caYgRWsSak5k1PWDSyIGCShlziFILZhj1hTruUbqk7gT6RQIMIu7WaSWPADzIipuxq0WGzVwER20aIeJCdPGR1IXyg2zVwEKbVa8Jg1ExSOqkfpCiFsv3uNIBk54GG7KKOwGgUdQMfWsAnr+I/T6QKeCS8xFzZJdSEOQ78zkMh/e+KmyCrDnFvZPCWObksflB7o86mEpiG0ZheYzHM+m4dBE1XwLuWp5mI2lO+eIgw8THgB6QlUhyyitIvLClTFNYR9I0mw5N51XeR5a+kbAnIt9iijjiI3lqQMbOficIeX7z/APz9YxYkdnNK1yYhSMqHFT1xjZ7Mm32limEqWHPzzAVUdFDH+IRaOfJdFxUjiPXKMz7ZKVVWDMhLipQlSboN0VHExZbTnFJyUIo6m8PeNwghl30riN0B9qrMZkhWVbzKwYY0pUUJO8CsX4/Yhy943Sgsm36uVnLeMs3UcGkwGneDHIgkcoHbTJJDXwisa4ypikE40ZlqsU5wJqO9rDEia1Qi4lsBjQDieEdvxJ28+Z3L/G9i2ifLlS2nM5IQ0VQKCZMIqqqxAqNThkI+WWk5k4nEnmc40u3doia1UNZSVlyfzazp/wDEaAcKRmbWY5ss/p3Yccw6V00wEmJzWhcmJ1aDKYIsLKYOhhTDLBlgKwQGCFGVo6jgTJZY0Vr0pt1JgwB4XgIgDA7bXs2IzWjDmpqPpBLB9nJg1cwwU9K1hC3SrrnnD4m/izKClSk278y96nnWI7ZSqq45H7QbOml7UDjvHnDtlekLuO9zxg8tYja6JNrOVgajIx9E9lLUGRamoHdYcPdYbiDHzezN7pyPoY1HsnbCkzszk+XzDTqPpAlLli+kWyQLpDHBhiSwSpyusT/ZjJ7btxDygip2Upu811Wu43W0pLwxAArGmtA7aTcOtGWu9fdMZaZaRRu1aWbg7SrMWmKRVVLqEoyYilTWLYo1jLZayzNS7QkkUvGorn3jrChi0tMyWVylqxHjlyWRCL1O8pJKHA4gYxWuhGfmCCDyIi0RqJyjdbAtf4CfKIwoEaH2atndMs5riORimCXLNxoZs4nWBho9SPBakDfFXK8zkxNLOTjFrL2ctIZlyQBA2z5HtQ/iNzMVxcg1BoRiOcWG0vG3OKuZHK9NcbQIYLMGTKD11HnFTexiwsLXpBB9x/RxX6g+cVrNQxrSxaWWZ+HaOAl08yMIHbHvMjDNpSjrWlIXs009nOWuaKf5XBP1jiz6Kp1S8B/F4fvGbXa0slC1BiEFK7295oBMyb5qQTYuEt2OgA64k/aITRQAHM1Y8zl6QK0JuMDyiE8d8/3pBiMeAFTA6YkwlUlCmiFx4gN2fOGp2ArClnzJhTrK05n/AKX1MV5EWNo9z8wuxX0xpxjVoGYPY/FAmzg1j8UKZY7RP4J4sv3P2ivlrj0EO7T8CDexPkP6wtIGvQQtGLOwrlFbZ3rO4d5jzWpX1Aizs5oOQJ8hFKrXJYbV2/0g1MZqJssd48q+seta/iNyENWCRR354cs4Ha171fy19TC00Qsox6H6RbV7qjeQvRRUxW2EekPyRXsz/wBQwlUQtI745RJF8UetYxXlBbItesJTwxYftGr9nWuzpTbnQ+ojK2VaGkaXZ5oUO4r9RDYJ8ra7V2eKzSDRSLy0zUA1NOWfnFt7Or4zjWY7sf4CstQOF1QesF2LLvgM2gOH8RH0iOxZJls0o/5U1gvGXMAdPIG7/DFnOD7XTLsuS4wKz6A7iVcfYQYWhHlC8aEAv3TiMwxUajPCC+1Ni7SStGChJqzGLZXQCDX+avSMXbbTUt2dQFVUUjO6uo3amOjiw+o5ebP4p7aWwSGHZXCCKha3W4lQcCIy/tNaGkp2C/vpwukay5ZNKHcz5cq740lp2sRZTOYKJgaku9k83IuFGNAMSMqiMPNtRZ0mOxaYl43jSrsa4txB8hFsssrjpPDHGZfSntMxb7IpqsoCWDvYYzGHNqj+EQhajAdmFgWVwQ6+IHO8TiY7ajEL06p3VfNMBgkwwKEtVkdEHlGACDSoAmAY8z0jiwla5/eoNIOw0sZcyDKaxVSJsOJNjbLYhKcgy2/IZfVGIoelIspTB0KnI/6T/vFLOfA0zWaSOoB+0NyZhBDDJhWnHJhzBh5QsKz5RGeanH7weUtYZtoDAOOTfaAWbdEOSadHFdjyli+2bY3mm7L/AHl3tJfzy+8R1APpFLLGMbX2BAE+WxyWXNcncEKknyrE5VM501OxrUHSQ57vagUGYqwxXgb1KRm9szpbhpckvMcteILy5c3Bibiy5g7y1GV6uEMtJZbBZXbAKo7veBYzDeUCmVKBukUu3rL+0qJgYM1QswrdK9qRUNifDMAvDcwYR0YuPJQWhKsVXusBjLcGXMGJJF04HE6GFSpBoRQ8cDFybLaQl2YnaSwMDMKN2fFGvX1puBpwipmnHgMsKDprTnHREKhBtmz7k1TvND1gDQFjruhoFj6LIbCHLBLvPXdA9iWVZspWOoB9IvbNZQmQiu3FZ24VMDtBoIbYQltAd2F22nya3+M84qLUaGLW3nvmA2exA1d8hjEHo7Q2MD+InxSiRzQhvpWFpwg1mtF2ejaXgDybun0MdtMijFDoxB6GAP6WlPQ8GBU8j/WkRknMHUeoy9YlaVxFNThwEO7NlKHea+Ky+9T4n9xfPE8o0ZZCTcVJOqjtJnph9BCc56uBqceQiVhJ7N5rmpmvifyJj6t9IXsxvOzHQfU0Agljk3BTx+mkE7P1pEZi1ujefSGpopSF0bartfi5QKSnqYNOGJPGOyFzboPvE1Inb27inc32gLDvMevmIJbD+E3MfWI+6PlEajCyiGLEO8OcDkrhBrD4q8YUxjaZqkv5nH0iEsYgbhE7RiANzk9DEZHiJhaMOLk/y084p7TiwXRQB+vrFvZz4/7yik38TGHS5sA7t7Vqn7CBbRXvuPhVV9AT9YesMvGWvAfrCltFXnnc49YWmgVnHdb5Ydsp7vJWPmIUkjxcodsa1Uj8tISnQtea/IPXGDWHMQvPN5ifLkBQQzYxlzidPDxTGsXtmXLpFWUw5Csauy2CshTQhrpevAGoimER5K+gez/7v++f3gtoSk8MPflkHnLYFfR28o9syXdA3FRE7RjMl8BMJ4Cij7xVB3as8LKJK360F3O8DgVx4VjB2qxhOEm6XE6lVWUMw3/MHhC6mkbXa0ksFAyJKkHKpFVbmCPWPmntRNCD9ilnBGvzqE0aaQCq8lFCeJ4R0cV6c3NN1U7UtxmtUd1FF1ErW4nHexzJ38oqJzxyeCpqKjiMf94XmTK50B3jwnmNIqQOa2pzpSutBkCdYrLS0PTThFfPiObpwhKZAoM8CMSWdWCy4EILLjMMXoCToKxUDHE5nGHre9FC7z6D+tITAjMIjQZJkAAiaiCyM16huL/QRYbNa+l3WuHBwPow9YrSMF5V8zX6UgtgbvEbx6jEfeDKFi0DYGvJhw38wYHLBB5eu4x2c+R3iPSscPL9ITM/H0blnGNVsCQxKy1NDNlshO5HILnnRadYyspcudI+gezEgGZjolwddQdDWIydq53pp7ZZlnWRVlsRcpTugsjJgVukYEDrrHzwTzJmMk9u1kuCHW8rXpTmtVYeKh7wYZEc4+gy5jSp6ljRZpVJmHhm5Spw5+FukYr2oWZLmFAqywrOLpaUyuSxLi4VwGNRlnHVi48mb2rsn9mmDEFT3pU4CizBmDXR6Zr9oVm5nCn96Q/L2rNlAy2KEUutJeWjSyBjQy1OGeDDoY9Nn2WYpYSpsmmfZMJ0scSkwq6jkTFsalVY0BMMTinuuW5pc88TC5hgfSfYK03pCjcKeRIjUkxhP8OX7rDcx+xjbM0P+OTP113gTkGBT3gcoxoV8ptcqs5F+K6PMw5tMBbyjf8ATSAyDWfIbQkekS2ufxGHEmJ/juvqgnDGLVZZMvtTjkObZGKmc2MaiTZfw5KHdfbrjAwm2zulJapVGA3DGOle4FOCk1O9zoq8N5hu1gVLUvY5acKwiuZd8aZ/+KjdX6QbGlMW+fQKowwyGij9Y5Y1/Dqc3av8IwH3hJr0xuLGnLlFrPoMBkooOkKKNkSszkDE5xxMesQox+X7xydrAb9Vs2CEUCjcB5nH9IExz50g88d6nH7QioFoFQE1YjyjiuDeA0NByjk1823UpyrA5A7zCEpoNJHd84lZMFB4xxsFPIxJBRFgGTmHvkflPnWsSs4wgTvRq/3iKQeyDIc4WjB7Frxiqu404xaWDxEQvZpX4hJyUk/pApourCvfP5UA6mK6cO9auDJ/2gxabOXFjvxhJ5eNp4zB6SwYDFZYx5iGpBojHf3R9/SF0ylHeo88RDMxKKq8yYSqQJVhuwLWAylxEP2BKEjc1POJfqlvSzWUWIQZsQP1je7MF+RO3SwyKPlTE9TGQ2NLrMZ9EBA56mNX7MtSz2wHQs380v8ApHRhNOTk7bawGstDvRfoIjMmhVaacqAchX9TENnA9mBoFAHlA9oyy8t5IN2/JIRq+/jT1Cw5C+1tpiTLMx6MEQuQDSrHCUBXe2EfFLVMe+zzCauxZnByZjU1jae2u1WNjsyeGZMas0MMaSO6RT/qEHpGHafN+If/AIwfvHRxxDkCnlhiDeG/I+YwMITJtTx4ihENvPnjw3B/7X9YWafMJ792g3JdMUtTxgU9oRmGGZ7QlNaObJ14QCZA4k5iMKo6BBZYgYglaAmMxO1vVzuGA6Z+sQWOdi2fi3kY+YjitGbY8sQW0L+GaZmgHUwKUYYDAsoOQN88lGHrSDABtQ7xG7DyFIhZzQg8Y9MP6+ceAoF5n7QDaPTjgg+b6xOTAmxCncYZkLjC00iyKd1W/N9o3Xs1jfGFSq0rwJ10jGpLvIyjMLUc0x+lY2/safA3xIDzI8QhcfWz8XG1bTelrJdD2jgiUym8SyiuNBhzywjN+2DLOcTFulil1mZSyGZKF1yxTvIQCCGGBFaxd7etihiUCS2PdvlT3iP8t3/yweFKxi9m2ou82SAe/WZLGV2cgJCqRoyX0/ljojmqvs0iWe5MuzMDUSJiT3oMapLajr0bDdCU5pJBNnWapXxCY6uShwqt0DLUGucStVqYsCzkkUukfD7jA78sYULENe1rUjSvvDkcYpCUOscMTmpQ0GWBHI4iBtDEXPsxtn9nmUPhY+R3xv32iGWqx8jaNjsC0FpY5Q+KPJj+tFZrbeGOcPWeaDFJMQKt4ZwTZtuB5w2kbGEs57ikZy2U+Zhrbi0DPq5oOAAx9YT2a34b80HmYc9ovAnzOPpEvx23/ZQWaTfmqm9h5a+kau2TCS10cOkU/s5Zu8ZhGlF65mLS2ZUMHCdFzu6rLSnHH0hGZoo0xJ+JtT9obtLbjCstYFNDmzpVAZm7BfmOvQR2ZgCd0OzZdxVXUDLcTiYrbdN7vCtBxha0M2PxvwRP1gVqPdrBLOaLMfgg6nCAWhqpSBRnpJsFJ/NDM7x1/KYVmDuHmDDEw1uneghFS01e70jtmXXhBSuAjlnWghKeOTMmHCCz8CF+EAekBzYDeQPWOzX/ABH4sYFFGeMAYbsxxXmIEFqCIZ2dKJZV1qB6wojyEpOpxMLnAn8zE9AcIcluO1muMlDUO84AQmV73QQuRsV3s0f9sLWnBXb4mY/RR9Ib2cMCeFIUt6XmlyR7xqx3L/dY34H6TSXXsEyqCx4LUmp6CG55rRhrWnLSFZk2+zMMAxujhLXIDnQQ/JWoUnJbxPSJ1WBAd8gaADrTGLCyqe0IGJJWnOkJWJKmp1qYu9k2YlJ04YFZbFTuoMTCSdjlemj2RYqSmpj+HMc/9q+ZB8ottgS6ftC/FLljzWGdh2YGyFwPHJAHyqp+5MT2LLozcRK//rEdEc1amyLRTwrFcJ/aS5b+8hKsBoSPocCDxi1RQQQcjn1EZ6w2yWjTJEx6NKJUlhS9LADoynW6COUUnhGD/wAULVetl26WWXKRcNGart6FIxvbLpLI/wDdI+gjQ+285htC0LUit10I1ARVI44CsUL2t9bh5qPqIfDMmeOwntm5G/8AzN/8YE00kVIp1Lepjs20t/w06VEDnNgOUPci44k57QnNMHnNCkxojXRAyY6IjElgGTWJPoKgc8o8oiBUkkw0hbXjh4pZB3qY48tH96jb6U/mGR+sFkz6d1600Oq8CNRBHlDPAjQjI9YppL60QnSmSl4YHJhip5H7RNBRanNvRR+p+kMq12tMjmDiDzEQeSCBjQgcxy4QtxPjlsoxg85aKh3k/aFmqDQxZWqVWUCPdYV5MKV8wPOJq7SlLVIasY1gchO7DezsD6ecTyp8T+xp12YK7/rgfrGs9mCUJke8jm5XAVzC9RURkVs9GqMo0llnA3J1aUpKm8D/AJUw9QPWExy7HOdNHtKzCapYVByIpUm7iEZTmw9YykmzSl/GSYsvsyr0uPRSHqM1qgrhwjWsO0x8LeFq5HcGGtDSh3GMptyYSJhrcYC66MLwLA5rxIqKGOrFy1T7dlqs6astPC7nGpZMSSqjIgVz9IpENcFxJ0GJjR+1GFsnUdRihulrrKxlJVuBrxiitM2YMGc444Ngw31GYisToU3QblAw3gYwFolWBkwxHCY0PspOzWuR+sZ2Gdm2rs5gbTI8oMvYZTcb+fIFMTAtnS1zg9kkCcoJJ5CIWixdkaqcNRFXMwWxxeaVLHvPfb5Vxi52rI7RZa6X3ZuROAiFgsgkSQSPxZygmuaSvdXgWzPCkTEzAROTp0ZXsWzSwqmg5cBFdaXziwmvRDyiltBJwA5ncINLiWIJONOkWmzbEAO1fwrkPjbQct8DsdmCr2jmijU5k7lESa0mbie7LUUUbzCHQtUwsSSeLHdwHGKq0zangMoZtlorgMAMv1PGFJEsEktgi4tx3IOLHD10hapjD1rmUlKuppMbgtKKPWvWBI95YUe0Evef3q3qZANhQchTyiMlyhPqOUJaeYjzhQ8CKRNTVBvU/wCk/wBfrEjdcYH9RAiSq8j6GEMYAwERphE0yjhGECjAkGIPw4+X9YGorQwV/CRxHlEZOELTwzIszN4VJ9B1JwEPpdlA98GYRSq4iWNaHIsfIQgWJzJPM4eUQmmBsdD9rhRRQEgAa0GOJ3k/SDzZfhPSFpIyiyCdzlCWm8WGz17vWKp59Zk6Zosohf4iEB9SYsS92QTqTdHM5+lYrXWkp/zTJa9FDOfWkChj6DZ0y4RYIPwjxN3zhWzrFki0uD81TzpE6qjKSgoM2N0dY1WyLJeJs4ymSnlDmym6f5h6xUbEsvaTT+RTT5mqAY0Wwz/6izEasvmBQ+ohsYnlWn9kGvWJFOaqyEbipKkedYcs8m6yfwjnQ0HpC2xBcnWqV7otDMv8ahmHmfWLoyO8G3GvpFtI0zLYEkYGmYriAd4jKbbsspZhnEvL7VSjzFo6KcESYynw1FBfGG+Kuw7dK7QLG6wmTlS8tRdRu4oPxY3fWLa0W1Fks81KiXMZKHPvO0tqEZqRiVP6ReY1K5RgfbSzfjlr1aFCswEEH8NFDVGBBK484z1ola0oNR8JOnI6GNVtBpU3uy1u3QVErDLfLI8Q4ZjjGfmoBgSKUoC3hI1lvuFcjpE7Lje1ZZlOlTMXSF7S0N2iSFOBYD4WIanytqIrrQ8HZddlJzQs5gk1oATAUerBFgYgssQGSdqDnEEnrqcOERmvU8onLnMMqfyj9IpiTJ1pko/5pHMV+kQltdxR1I1BrQ9DDAtb/F5Bf0jhtD/G3p+kMREzw2F0g1xGa04GOzHiIYt71ecGlKa0UYk84XKmxnZB84ttnPVSCKilCN4OcVjYsx4mLTZKVIG8geeEc/06fjoZJBTunEZqd6/rDlll1PPDluPnHJiUBlkg0JKMPUV1B0glhIw4+o1gZXYYtdsDZgtEsjJ1qo3hlzU/URX2hDJPaUrLeqTANCMxTePEOoi99n5ZksJgxvUSYPzBb0mcN95MD8sWO0rCJk5iiBpcxPxF0Zi+FDo47xDcCDCSHtVlltXcD1rQKrEe8h7obmDToYLtawIXl20msordmqBjMcMBKVd144E6Uiu2GtztVOIkljzuE4Ec6RHb1pK2Fb7kh519CCM+yZnuU3MRyMdXHenLn1WZ2taEmT3fsxMmu7E3nZlBrjVaAADLHQRV2ideOdd7fEcsBooGAG4Q/b5xvzKAKjGlAPEKCl5/e3xUEReI2ukwMxIxAxgRrHqx4xyMLV+yu3rhuMf6xotp2xWXumsfMYfs22GQY4/3rDzNLLj34sNtWvvEluH2EekN3VpFXtWdVyNxMO2JqqDAxvZsp0ctLYQCqgAMONBmeZ0ic0UFcYr7Q9Td35w1LInaJ5mm82CLgFGXIfrA507uj+8NAIjMnDJcTw8IiE4ZcBieMTqkhYgk03+Q4mB2iZUBR4QfM6seP0EFmGi8/pCzQlVxRMGrXH+6iAwVIlarI9KwrB2xBHCAiJyzpu9RC7HRizv3VOlMYMw3YiASRQFf4l5aiOyWpB2GkmHrAhDLiBTFpdHWFNBgIG+cGEBYQtNBrOIuEXunlFVYhjFwuXSFahWo9yWvzN9hC0zGWvzuf9KCD23MDcgHmSTAwPw+T/Uf0gWjjErIkWYTLgCx5AUEK2OXFrLsxMppm+YsscgpYwuhtWPsol03viu3uRw9KiLvY1muz5K08LuOoBx+sJ+zcihYEZS7w6AV+q+UaXZNjPbg/AjN/EwVf/lFJErVnKl0ZW1d5p/04egizmYITUiinEZjDMcYSZhWn/DZOdGWmPnHPaEr+yzQxKhkKXlBJW/3b2GNBWsXxnaVvT5alplicjAlz2ykAAoWN4FSVYVTH3eGEaL26a6FWWapNmGcaHVxTyqGPWMa0rsnONZmrg1JJFCyHQaA5w9a7UTLsyaLZwvlNmBfQCOuY9xx3Lqkgn98YYEntJbMQSysFLFaB6io4EjWBiLOXPpZX3SGM0mviJRu7wpQfzQP5GM+dj/Gyv1phtosLzAZA08s/WKme0OOcMc9eesITzHI7YVmGBmJPEYB3RBRgCYggiUzHCDAqAETSYoPeFRwNCOUR7KGBYt5PIRSRLKxy7LPhmdGU1HlgYiGUHO90pDMvZp1oo44mGFsyj3/AEUQ8xpLlCapLNDTmMjBXS6pZGYaUrvwziUyRLqCCARiaHSCJZWCOc0oDjnUnugRHmvzF+CfVV8iVFhOlFFI1A9aV+8F2ZZbzqDlUV5Vh/alnpbLRKpk9VH5SoOHnHHt3aWFts4eppQKksAD4AoBpx1ivlWdlmGS3iwZCMmqKqy7wwix2cxKLXQXDzU0+kE2vYzO/ZpcofjS5cwk1p+HfrLBO+taQ2N2lZpfbGtd+QGGDy6qw3BTeHVTiOBIjTWFllyKsaLLDEnQqpLV63hGD2RtDOf4TUJaUp4HxCzgvwk1DDQxt7OiuVSoEsATnqai4iiik7rwr/DDQmShstkbs5naESmtVSScOySYwqx40YADViIyntXNUzzKoUk2cGRIlqReCp4mYnAFmqSYu/bbaJmS3mmqi8BKGpmDGWx4hQzcL41ih9qbpnTZ4BuzBKmZZdtKV6cTW9HVxzUc2d2q9oAByB4dBuFAKc4UMOW41eYPhII5EAH7GEmiyKJiJjpjhgM8IkqRCsTWZAENoHepjnE2MQgCNteomsOMO7Omd0A9YDt6T3kffgYLZloYOPoZeG7W2W6kV80w9aJkV81iTwh7SYxxI9MBOGZ+kevxwDeYU6E5cBCjQ5NOg0hZlieSmIQgoiIWJqInVo8Y8zYiOsIhM8I8oQxuU39I7ljApTZQUHG7rTDiIzaMpiIHM8XICO2bdERnzMCtBnOXOIOI6+YjxhbTQ1YUxEWawpYky5Q2IAUC2eLoI9LXCm8j0ic5KmsGs8qphR/BpK4Rd2JayE4WrHqmEJybIbzruS+OgBi82LZr1nmrqJl4cCFDD6QYWrPYsoh0JFAspwfkN0gnzI6Rr9lyaIZpHemd4jcvuL5fWKbYtm7SV890NwRWLEHnlGoBzHSK4p5VjLFOYW+ZLJrfS6x33KvKanAEqekM/wCIdodbNKCCt6aLwqVJUIxIUjEHlEtoMtnabakW/NmFlGqy0lrWYeBNPOkL/wCI0oTLLKINHVhOQZMVVe/TeQrVpwjox9iNv+NYG03T74qaENdYEg4i+ACK7yNY5MGC4g3VC4V0JOo4x40zjojsjhriwT2knXLJLlg07ahujMqrlnmNzYS1HBDEbUySsJhq9P3SnvD/AKjZSxwxbhFBtO2tMa85xoFAGSqvhVRoB9zEebKWaX4MbLtVzzFdOMO2iZCE1o5K7YA0cAjpMeWAcRRHDHYjWGieToMSSewwDERxWHw+sNyp50lIYpEqCkm/mxPWDf8A0sHRusF7djnJl+dPvECX0ovDtcIbonbkix3Wwu/xD6RaFwZRUEFmmAsK1IujDpCEm/XvEEYYhgSIsrJKl1LAAMMt7AnHyzjn/kY7m3V/Gy1l2d2ZZcaDO4x66Q17ZSGDWfaEseNFV9wmJgAeBxHSG9lWQs1VpUDWozzoRkYvLNZhMWbZZq4Ot4qcGB1dNCK0NRkd0cMrttZq0OisJi4Sp6dqPykYOvMEUjQexuzFmhpjCk2Z4Sa0CKASjAZDwmuYwpGOaQ1nY2ecO0lCaGRssa0Zfy31wI3gGNnsq2y5DVZybNOF5SAe8wwCkDJxgpU7gYfG9kz8VHtEwstqSc6UL1WeniWbKOHaBhhepmN6g6xb2Nyv/pSbwWaELavZlUz5bV+HKvOEva8NOAQJftNpMvskXHs0Uk0B0ShoTqbxyAhizlZKme/4g7MWVCv+a0mVWayH4CwC11CGLYztHK9KT2ls02cVKBQnevM7BVlzXoXM3dWgKkYEUpCXtU6N2YDEJcVAbpLTFkr2V+77oJDUrpArRfvtNZizOD2ilQRMBwVV0YVpdIFQQIjtiZLvrJLMpky1lFiBNUutWcEgg4MxFcco68Y5cqq7RMUksLxJ1NFAFAMACa5awsTBJ4ocGVuKggeTAEQExRNwxAmJGINAGOGPUjoj0KZyPR6ORmWVqUvZr1cVNeNIlLPhPARHZNDLZNWU5aYYViFjeqDeMIYlFtEIzGh+1nCKxmEajikDBAYADBrwAoMTqfsIXZnGiBETAjwELTQG7EgIlSPUieUUlcaAzPD1gzQNxgfOJqOWdsKQzOFVDDNfpCMk484sLPMGRyIoYwjSGrQ7/rEdOsDkgqSp5j7EQa0ZV3/WBWdMTURBYNKGIEJTRYyBQCGJa1MASLuyWLFRTNST0FY0LSy2Xuk7qeRqINYpGMXGyLEZjMoyZP0ofOkBsMn8QqRjUCnGlPrB0Xa6sthBtKgZfsiV4lyV+0MbBs939olnTsz0aXT7Q5YJd21PQVAly5ZOgKCtOdW9INsuVS3zUOTSJb9VmMB9YbRdrr2es3Zy2QijKxDccAR6EQ5N7qua0zIO7CBq4Wdd/wCIl7mZZAb0ZfKF59tCTpMt8ppmoDpepfVTzUN5RSQlYPb+05c3t5JFF8V4swVZqEhwwHumtLwwrSoh2325ZllsRngymHaKCtJiDs+4SwrUqy+8Mqxl5wPauaC8juL1MAATUFd5yJ1EG2pakVJKTKpKkS7ktUxmTmPemGSrZJU07RsBTWOjHpC7pZbKakK8tlQVZw4CKvxOTS6OeO6sI2na93u2ckHIziKMRqJKn92v5j3jwiv2htNplFoElqarKTwg/ExOMx/zN0pFVaLZBy5Bx4obnTwo/vPfzistFu3QpOnEwAmIXJ0Y4pvOJgZaOGImENp2JrAxDdlkXg5+FcOLaD6xoz0yURSse7HXcwB6wzO7yAjIj/eJWdAaV95afxLlFpELULPZgWaWwF73TjiCMI7ZZQZCAovpU0+MDNeY+0FtK+BtR3Tv4GJzKhhNXA1F+mj+6/JvrXfDyEtQkzF7oN2jCqNQCtM1bcw9aw0QRApslSShwlzR2ks/8N8QfJqgjcRC0m0PLNyYK0NCDpxU7ocutnqxxQDnplEkowqpqPUc4kFhM8dwcMrjWr9i55YtKOLAXgdSnHiPvGjbacguqC9OmIahZCGaykb3HdTd3mEfO7JMCsGKhwDihydfeQ7wRH1X2anJMl3UoAtSoACgynUlDQYVBwPKPPyw1XoTPcZj2g2fNZmmrKSWDj2bP2jsDmGoLgr8NTzinlWlZclzQ9k2DyicUmAUSZKJ10I3V3R9Ftsm9LVqZgfSMPabGjzVB/dqrsafAgMye3NjdQHSsRnqm+lrsTZzMlwN+NNRTa7Qv+TKIFyyWf4WK0rTIcxBPbSzgyZUqU0uWslgVqQJSIq3LpY5sASSBBtk239l2eGmg9o15iqCrsZjEoq72u0FdAIyW39pmYxLsZaeHs0lq1EuKTKSY2b3jViaAHPKO/CdOPPLsGWLktpsqYk2cAWRJZqZYyM4oR3nUVuqBhWugjPTXUG6RfUag97HUNqeBgrTagqihdQoJLYGpPaHFpmum4CATLZep2iiZTJiSr9WXxfxVi+KNoM9QDgwYEAgjCoO8aHhAiY67EmpziFYYrsQaO1jjQDIgx2sRMegC8THI8Y5GF//2Q==	\N	\N	2026-07-20 22:43:33.880021	admin.tthh	2026-05-31 08:47:15.499801	christians	2026-07-20 22:44:30.618	2026-07-20 22:43:33.877	2026-07-20 22:44:30.618		
441	1	1	1725544338	Javier1274	Prueba1274	1996-05-18	1	1	2026-04-10	\N	1250.50	1	1	4	1	5	1	1	1	19	BIO003	1	1	0.00	+593999999999	christian.op@plataformawebtthh.com	1	\N	data:image/png;base64,iVBORw0KGgoAAAANSUhEUgAA	\N	\N	2026-04-28 23:23:04.154753	christians	2026-04-28 23:23:04.111	\N	\N	2026-04-28 23:23:04.151	2999-12-31 23:59:59	\N	\N
505	1	1	1723456789	Sergio	Dev	1998-06-15	1	1	2024-01-15	\N	1200.00	1	1	3	1	5	1	1	1	16	BIO004	1	1	0.00	+593999999999	sergio.dev@plataformawebtthh.com	1	\N	data:image/png;base64,iVBORw0KGgoAAAANSUhEUgAA	61	\N	2026-05-31 08:47:15.499801	admin.tthh	2026-05-31 08:47:15.499801	christians	2026-07-01 10:12:38.794	2026-07-01 10:12:47.649	2999-12-31 23:59:59	\N	\N
507	1	1	1723456781	Ricardo	Manager	1989-11-05	1	2	2020-05-01	\N	2500.00	1	1	3	1	5	1	1	1	16	BIO005	1	1	0.00	+593977777777	ricardo.mgr@plataformawebtthh.com	1	\N	data:image/png;base64,iVBORw0KGgoAAAANSUhEUgAA	\N	\N	2026-05-31 08:47:15.499801	admin.tthh	2026-05-31 08:47:15.499801	\N	\N	2026-05-31 08:47:15.499801	2999-12-31 23:59:59	\N	\N
2	1	1	0888888888	MAITE	GARCIA	1980-10-20	2	2	2025-06-01	\N	5500.00	1	1	1	1	1	1	1	1	16	BIO007	5	1	0.00	0911111111	maite.gerencia@ejemplo.com	1	\N	data:image/png;base64,iVBORw0KGgoAAAANSUhEUgAA	76	\N	2026-04-06 20:30:30.291069	ADMIN_SISTEMA	2026-04-06 20:30:30.291069	christians	2026-07-01 12:06:19.046	2026-07-01 12:06:19.048	2999-12-31 23:59:59	\N	\N
506	1	1	1723456780	Christian	Operativo	1995-03-22	1	2	2023-08-01	\N	650.00	1	1	2	1	5	2	1	1	17		4	1	0.00	+593988888888	christian.op@plataformawebtthh.com	1			\N	\N	2026-07-20 22:44:30.921703	admin.tthh	2026-05-31 08:47:15.499801	christians	2026-07-20 23:01:17.831	2026-07-20 22:44:30.918	2026-07-20 23:01:17.831		
506	1	1	1723456780	Christian	Operativo	1995-03-22	1	2	2023-08-01	\N	650.00	1	1	2	1	5	2	1	1	17	BIO008	4	1	0.00	+593988888888	christian.op@plataformawebtthh.com	1		data:image/jpeg;base64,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	\N	\N	2026-07-20 23:27:56.421802	admin.tthh	2026-05-31 08:47:15.499801	christians	2026-07-20 23:27:56.234	2026-07-20 23:27:56.418	2999-12-31 23:59:59		
506	1	1	1723456780	Christian	Operativo	1995-03-22	1	2	2023-08-01	\N	650.00	1	1	2	1	5	2	1	1	17		4	1	0.00	+593988888888	christian.op@plataformawebtthh.com	1		data:image/jpeg;base64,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	\N	\N	2026-07-20 23:01:18.331148	admin.tthh	2026-05-31 08:47:15.499801	christians	2026-07-20 23:27:55.58	2026-07-20 23:01:18.33	2026-07-20 23:27:55.58		
1	1	1	0999999999	CHRISTIAN	SUAREZ	1995-05-15	1	1	2026-01-01	\N	2500.00	1	1	2	4	1	1	1	1	19	BIO006	4	1	0.00	0987654321	christian.tfm@ejemplo.com	1	Sauces	data:image/jpeg;base64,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	16	\N	2026-04-06 20:30:30.291069	ADMIN_SISTEMA	2026-04-06 20:30:30.291069	christians	2026-07-21 11:32:26.537	2026-07-21 11:32:26.686	2999-12-31 23:59:59		Sauces 5
421	1	1	1725544337	Javier1274	Prueba1274	1995-05-18	1	1	2026-04-10	\N	1250.50	1	1	4	1	5	1	1	1	17	BIO002	1	1	0.00	+593999999999	christian.op@plataformawebtthh.com	1	\N	data:image/png;base64,iVBORw0KGgoAAAANSUhEUgAA	\N	\N	2026-04-28 23:20:26.98739	christians	2026-04-18 08:54:40.734	christians	2026-07-21 11:33:04.599	2026-04-28 23:20:26.983	2026-07-21 11:33:04.599	\N	\N
511	1	1	09911222124	Pablo	Zambrano	1980-05-18	1	1	2026-02-10	\N	1600.00	1	1	4	1	5	1	1	1	16	BIO009	1	1	0.00	0965657723	pablo.zambrano@tthh.com	1	\N	data:image/png;base64,iVBORw0KGgoAAAANSUhEUgAA	81	\N	2026-07-13 10:13:18.714108	maiteg	2026-07-13 10:08:28.051	christians	2026-07-13 10:15:17.289	2026-07-13 10:15:17.296	2999-12-31 23:59:59	\N	\N
551	1	1	09911222125	Jessica	Vasquez	1980-05-18	1	1	2026-02-10	\N	1100.00	1	1	4	1	1	1	1	1	16	BIO010	1	1	0.00	\N	\N	1	\N	data:image/png;base64,iVBORw0KGgoAAAANSUhEUgAA	86	\N	2026-07-19 23:34:04.135738	maiteg	2026-07-19 23:34:03.787	christians	2026-07-19 23:35:09.725	2026-07-19 23:35:09.725	2999-12-31 23:59:59	\N	\N
611	1	1	4455667788	Elizabeth Diana	Zambrano Lopez	2005-08-20	1	1	2026-07-20	\N	1500.00	1	1	2	2	1	1	1	1	16	BIO111	3	1	\N	123456789	elizatbe@gmail.com	2	Mpasingue	data:image/jpeg;base64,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	\N	\N	2026-07-20 23:38:56.494866	christians	2026-07-20 23:38:56.379	christians	2026-07-20 23:40:56.316	2026-07-20 23:38:56.479	2026-07-20 23:40:56.316	123456789	Mappasingue
421	1	1	1725544337	Javier1274	Prueba1274	1995-05-18	1	1	2026-04-10	\N	1250.50	1	1	4	1	5	1	1	1	17	BIO002	1	1	0.00	+593999999999	christian.op@plataformawebtthh.com	1		data:image/jpeg;base64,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	\N	\N	2026-07-21 11:33:05.140309	christians	2026-04-18 08:54:40.734	christians	2026-07-21 11:33:05.035	2026-07-21 11:33:05.14	2999-12-31 23:59:59		
611	1	1	4455667788	Elizabeth Diana	Zambrano Lopez	2005-08-20	1	1	2026-07-20	\N	1500.00	1	1	2	2	1	1	1	1	16	BIO011	3	1	\N	123456789	elizabeth@gmail.com	2	Mpasingue	data:image/jpeg;base64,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	91	\N	2026-07-20 23:40:56.416523	christians	2026-07-20 23:38:56.379	christians	2026-07-21 00:27:58.431	2026-07-21 00:27:58.432	2999-12-31 23:59:59	123456789	Mappasingue
632	1	1	7788990011	Ricardo Freddy	Navas Mendieta	1991-06-11	1	2	2020-11-19	\N	1600.00	1	1	4	6	1	1	1	1	16	BIO012	5	1	\N	0912345670	ricardo@hotmail.com	3	Praderas	data:image/jpeg;base64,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	\N	\N	2026-07-21 11:37:53.984854	christians	2026-07-21 11:37:53.927	christians	2026-07-21 11:38:47.036	2026-07-21 11:37:53.982	2026-07-21 11:38:47.036	0912345670	Praderas
632	1	1	7788990011	Ricardo Freddy	Navas Mendieta	1991-06-11	1	2	2020-11-19	\N	1600.00	1	1	4	6	1	1	1	1	16	BIO012	5	1	\N	0912345670	ricardo@hotmail.com	2	Praderas	data:image/jpeg;base64,/9j/4AAQSkZJRgABAQAAAQABAAD/4gHYSUNDX1BST0ZJTEUAAQEAAAHIAAAAAAQwAABtbnRyUkdCIFhZWiAH4AABAAEAAAAAAABhY3NwAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAQAA9tYAAQAAAADTLQAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAlkZXNjAAAA8AAAACRyWFlaAAABFAAAABRnWFlaAAABKAAAABRiWFlaAAABPAAAABR3dHB0AAABUAAAABRyVFJDAAABZAAAAChnVFJDAAABZAAAAChiVFJDAAABZAAAAChjcHJ0AAABjAAAADxtbHVjAAAAAAAAAAEAAAAMZW5VUwAAAAgAAAAcAHMAUgBHAEJYWVogAAAAAAAAb6IAADj1AAADkFhZWiAAAAAAAABimQAAt4UAABjaWFlaIAAAAAAAACSgAAAPhAAAts9YWVogAAAAAAAA9tYAAQAAAADTLXBhcmEAAAAAAAQAAAACZmYAAPKnAAANWQAAE9AAAApbAAAAAAAAAABtbHVjAAAAAAAAAAEAAAAMZW5VUwAAACAAAAAcAEcAbwBvAGcAbABlACAASQBuAGMALgAgADIAMAAxADb/2wBDAAMCAgICAgMCAgIDAwMDBAYEBAQEBAgGBgUGCQgKCgkICQkKDA8MCgsOCwkJDRENDg8QEBEQCgwSExIQEw8QEBD/2wBDAQMDAwQDBAgEBAgQCwkLEBAQEBAQEBAQEBAQEBAQEBAQEBAQEBAQEBAQEBAQEBAQEBAQEBAQEBAQEBAQEBAQEBD/wAARCAHDAh4DASIAAhEBAxEB/8QAHgABAAICAwEBAQAAAAAAAAAAAAcIBgkDBAUCAQr/xABmEAABAwMCAgIJChAKBggEBwABAAIDBAUGBxEIEhMhCRQZIjFRV7TSFRg4QVVWkZKW1BYXIzI3UmFxdXaTlJWk0dM5QlNUdIGFo6W1JTOhoqbBJCk0Q1hZZGUmcoLVNURFYmiXsv/EABwBAQABBQEBAAAAAAAAAAAAAAABAgMEBQcGCP/EADwRAQABAgMCCwUGBgMBAAAAAAABAhEDBAUhMQYSFjVBUVNhkaHRE3FyorIUIjJzgdIjUmLB8PEzgrFC/9oADAMBAAIRAxEAPwDamiIgIiICIiAiIgIiICIiAiIgIiICIiAiIgIiICIiAiIgIiICIiAiIgIiICIiAiIgIiICIiAiIgIiICIiAiIgIiICIiAiIgKM9e+IzSbhsxFuX6q5GKGKpeYaChgZ01bcZRtvHTwg7vI5m7nqa3mHM5u4XX4leIXEeGfS2t1GymKatndKygs9qphvUXS4yA9DTRj7vKXOPXsxriASA0144d+GXK79lTeJ/ixnbkWql1cKu22uZxfb8RgJLo6elhcS1kjAW7u74scNw5zy+R4deXVXj84j6qK46SYxaNBcKLvqVxyulZXX2sjPglbRvjcyPq/iPDfCSJHdS5vWMZVk/JU6r8ZmuWR1RLXzR26/C10T3gjflpg2RsbT4mu3+6rWogq3FwIxWERzYBxUa849UwHeH/4tNTTtHK4bGF0YDhu7fYnx7bb9X4699kG0DlNxqLhjXEDikD3Gam7UbZ8hZCD1dH0Q6GR2x8BD3HYbbb7q0qIMO0G4rNH+IdlVQYXeJ6HJLXzNu2M3eHtW6257SGvbLCSdw1x5S5hc3fq3Uwqq3EbwxQ6pz0ep2mN8OEavYxvU2DJ6RgDpHtaQKarGxEsDx3h5g7lB8Dm80b8x4S+JKp16xe62PNrJHjupeD1DbXmNjYe9p6rvg2aIEk9DLyOc3rdt1t5nbcxCeEREBERAREQEREBERAREQEREBERAREQEREBERAREQEREBERAREQEREBERAREQEREBERAREQEREBERAREQEREBERAREQEREBERARF0L/eKXHbFccgrt+1rZSTVk2wJPJGwvdtt9wFBSinb66bjsyO+3ergqsF4cHw2ux0bAXRVeRVDOapqHkjbnp3xOj5d92uihcNjzb22VWexq2Wen4V7Vml0qpKq857ertk93qJBsZquWqfCX7dQ75lPGeoAbk7K0yAiIgIijLXziF074dcSiybOqyeWpr5u1LPZ6GPpq+61XVtDBEPCetu7js1vM3c7uaCEmqmPFPlGLcNvEZp5xQWLJrbbp6mvixXUK1w1cTZ7haJ2gRVMkG4e90HKHcx69mQjcNb189u0n4t+KaNt/111DuWjWFV0D3UuGYZVGK7vhkHUK6sc07O5T30fKQdyHRxncLO8Q7Hrwh4fSRQxaPW+8VDDzSVd6qJq6Wd523c8SPLOvbwNaG+Hq6zuFg8b130PzKojpMQ1lwa+TynaOK25FR1L3ncDYCOQk9ZA/rCzlVRyfgJ4Qssiljr9C8fpHStLee2CWgcwkeFvQPYAR97ZYJJw5cSfDk4X7hL1nueS2qlLnvwDPK51XRSx7dcdLUd6YXfaglg363PKC9KKCOGni2w7iEZXYvW2esw3UXH2kZBh9172ro3tdyOfESG9PDzbfVABtzN5g0kbzugIiICIiAiIgIiICIiAiIgIiICIiAiIgIiICIiAiIgIiICIiAiIgIiICIiAiIgIiICIiAiIgIiICIiAiIgIiICIiAiL5e9kbHSSODWtBLnE7ADxlBF/ERxFaf8NWCHNM4lqamernbRWez0LBJXXasd9ZBBH7Z9suPU0fdIBrE3QjiJ4t98o4sc7ueEYdXhr6PTDFK10DBT77htzqNt5nu2Bcwb7b7gxHdjfvQahi4sNfcq4t8vPqli2K3OpxbS+glBfSRU9O4Ca7Rg7AyTPB5Xbbt75u5McZbbxB4OCYPjGmmH2nAsLtvqfY7HTNpKGm6V8vRxN8AL3kucesncknrXvIiAiIgLxbvhWIX+/wBlyq+YzbK+8Y4Z3WiuqaZkk9AZmtbKYXuG8Ze1jQS3YkABe0iAiIgIiIK6cWOg+Q5VHa9eNE5Y7Vq9p3z19lqY6Zj/AFVhDfqtBONt5GvZzhg36nOI6g8kThw5a42DiL0ex/ViwU/aYu0JbWUJk530NZGS2ancdhuWvB2JA3aWnYbr21WPhQp2aR8Xmu2gtFFHDZMgZR6j2WCOMMbCajaGtaADsG9KY2tAHUGfeCC5iIiAiIgIiICIiAiIgIiICIiAiIgIiICIiAiIgIiICIiAiIgIiICIiAiIgIiICIiAiIgIiICIiAiIgIiICIiAiIgKI+LnLKzB+F/VPJ7dKIqyjxS4tppCGno5pIHRsds7qOzng7EEHbbY+BS4ov4osNrdQeHDUzDLZTy1FddcVuUNHDEN3y1Ap3uiYBuNyXho8PtoMD4R8UpcK4YdL8fpYmx8mLW+qma0ADp6iFs8x6vDvJK87+3vupcULcF+bUmoHCrphkFLMZDFjtLbJ3O8Jno29qyk/ffC4/1hTSgIiICIiAiIgIiICIiAqqVUN3q+yWzMw6KFtfFokO3ZS9zAQb43ZriNu+2DNuvrH3latVg4ODDq/wATmvPErBM2ps9JV02neNVEMgdFLT0bWyVjwQO/a+Xtd7XA7bPcOvq2C56IiAiIgIiICIiAiIgIiICIiAiIgIiICIiAiIgIiICIiAiIgIiICIiAiL8LmtIBcAXHYbnwnw/8kH6iIgIiICIvPuWQWGzAuu97oKEDrJqalkX/APohB6CLA7rr7oVYw5161owSgDOt3bORUce3xpAvG9dPw+Sf9h1Us9y8XqYZK7f73QNfv/UglVFFJ4l9NpyGWi1Z9d3Hwep+A3yZvx+1OT/eX79Puaf/APCtD9Va7fwf6AjpN/zqaLb+vZBKqKKRqzqpW7m18MWZxtJ711zvVkpt/u7R1srh8CHNOI2rBFv0IximJ8BumdGPb74goZv9hQSsiirtjimq/wD9I0qte/8A7jca/b+4g3/2L8+h7ifrj/0nVTTi1x7fW0eFVlQ/48lyDf8AcQSsiir6W+t9V/27iQrKffw+pmK2+Hb73Ttn/wBu6/BojlNSN7zxIao1zid3COW1Ubf6hTUMZA/rQSsiik8OmM1Q2vGoWqVxafrmvzy6UzXffFNNEF++te0Sk/7fi1fc/H6p3+412/3+nnfv/Wg9XXbVqPRDTK8aly4xW5DHZGxVFTb6GeKOoNL0rRUTM6QgO6KIvk5f43JtuNy4YjoJxncOvEi2Ck01z+mde5Yy91iuLTSXFnK3meBE/ql5W9bnRF7QPCeorp6mcGmi+Xad5FiOE6fYNil8vlC+ghyF+K09dUUTZO9kkj5ix/ScheGuEjSxxa7r5djzcNnBjoVwuWpkWn2MMqb69m1XkVyDZ7jOSNnBshG0LD/JxhrTsObmPWgr9gMp4IuIq9aIZQx1HpRqpeHXjAbm7pO1rZcptumtT3HdrN3cojG46mhx65Dy3FXU1q0S034gsBrdNtUrAy62ercJmbPMc1LUNBDKiGQdccjeZ2x8BBc1wc1zmmpjZeMfg3i9R71iVbr7pZRbMo7vaXk5PbacAAMqKc79sBoHUWg9XW6RvU0Bb5FV60dkn4SqyXtLIM2u2KXFocZaC+2CsgmhIO2zyyN7Afucx+HqXr90M4NPLna/zCt/coLFIq690M4NPLna/wAwrf3Kd0M4NPLna/zCt/coLFIq690M4NPLna/zCt/cp3Qzg08udr/MK39ygsUirr3Qzg08udr/ADCt/cp3Qzg08udr/MK39ygsUiq3euyYcHls2hteo9dkFa88kNFarDXSSzPJ2axhfExhc49QHN7YXnyai8Z/E271F0S0rrdFMUnaRU5fndLyXR8TiQO1KAb8r+Ub8zuZp3Gz2dTiHqcVmtmTXi60nCbw9VMNdqrnUbqarqo5nCLFrW4bT11S9jXGN3ISGAbPHMHgE9G2SymhejmK6A6UY5pLhzCbdj9IITO9oElXO4l01Q/b+PJI57yPAObYdQAWM8NvC7p3wz43U2/FzV3fIby8VGQ5PdH9LcbvUbkl8sh6wwOc7lYDsNySXOLnumJBob4hOITig4seKC+adadZVkQpheq62Y1jVsupoIBBSmTZ7hzsY6VzInyOfI4nclrSGhrRw+s57JN7280+WVN87Tg5/hJrP+M+Q+bVq2ra18Q1o0ahpYaqkludzrg59PRRPbHsxp2L3vIPK3fqHUSSD1dR2ycpk8bPYsYGXp41U7oY+azWDk8KcbHqtTHS1U+s57JN7280+WVN87T1nPZJve3mnyypvnavmePqt9rTP/GR83T1/Vb5NB+mR83W95H612PzU/uablVpPa/LV6KGes57JN7280+WVN87T1nPZJve3mnyypvnavn6/qt8mg/TI+bp6/qt8mg/TI+bpyP1rsfmp/ccqtJ7X5avRQz1nPZJve3mnyypvnaes57JN7280+WVN87V8/X9Vvk0H6ZHzdPX9Vvk0H6ZHzdOR+tdj81H7jlVpPa/LV6KGes57JN7280+WVN87T1nPZJve3mnyypvnavn6/qt8mf+Mj5unr+q3yZ/4yPm6cjta7H5qf3HKrSe1+Wr0UM9Zz2Sb3t5p8sqb52nrOeyTe9vNPllTfO1fT1/dZ5Mh+mR83T1/dZ5Mh+mR83TkdrPY/NT+45VaT2vy1eihfrOeyTe9vNPllTfO09Zz2Sb3t5p8sqb52r6ev7rPJkP0yPm6ev7rPJkP0yPm6cjtZ7H5qf3HKrSe1+Wr0UL9Zz2Sb3t5p8sqb52nrOeyTe9vNPllTfO1fT1/dZ5Mh+mR83T1/dZ5Mh+mR83TkfrXY/NR+45VaT2vy1eihfrOeyTe9vNPllTfO09Zz2Sb3t5p8sqb52r6ev7rPJkP0yPm6zbRjizrNXdSrPp59BYtPqt2x/0z1RE/RdFTyTf6voW82/R8v1w23369tlbxuCmrZfCqxsXCtTTEzM8andG2elcweEmmY+JThYeJeqqYiPu1b52R0NavrOeyTe9vNPllTfO09Zz2Sb3t5p8sqb52t5P0MVnuz+rD9q/foYrPdkfm4/avPWby7Rr6znsk3vbzT5ZU3ztPWc9km97eafLKm+dreV9DFX7sD83HpJ9DFX7sD83HpJbvLtGvrOeyTe9vNPllTfO09Zz2Sb3t5p8sqb52t5X0MVfuwPzcekn0MVfuwPzcekli7Rr6znsk3vbzT5ZU3ztPWc9km97eafLKm+dreV9DFX7sD83HpJ9DFX7sD83HpJYu0a+s57JN7280+WVN87T1nPZJve3mnyypvna3lfQxV+7A/Nx6SfQxV+7A/Nx6SWLtGvrOeyTe9vNPllTfO09Zz2Sb3t5p8sqb52t5X0MVfuwPzcftT6GKv3Y/Vx+1LF2jX1nPZJve3mnyypvnaes57JN7280+WVN87W8r6Gav3XH5uP2p9DNX7rj83H7Ut3l2jX1nPZJve3mnyypvnawq+8PXHFbc8sWI5BiufR5BXTPhs0090cYXTGJz3sirOl6AO6Nj9wJAdhsfEt//wBDNV7rj83H7V8VGO3CKIvgr2zPA35DEG7/AHjuUsXaFtQdC+PfRbE6zUnOzmtgstodD09wGXxvMLpZWxM2bFUueSXyNHeg7b7nqBK2A9jf1S184otIbs/LeITJrdWYjcI7SJqW2WyonqacwtdG+SaqppXPk+vBc7mcdgSSSSct7JlI6Xgnzlzzue2LSP8AEqZRn2EL7Fmpf4wUnmxUTsSuqNC7xOP9LcQWqlcT9d/pGhpN/wA1pItv6l+HhuwmpIN5y/Uu6gfxanUC8sYfvshqWNPwKVkQRV61zQiT/t+Bsufj9U7jV12/3+nlfv8A1rvWzhu4erO7ntmhmA08hO5kbjlH0hPjLjHzH4VI6IPFtmFYbZdvUbErLQcvg7VoIotvitC9pEQEREBERAREQEREBERAREQEREHn3bHrBfo+ivtjt9xYW8nLV0zJhy+LZwPUvE+lNpX5NMU/Q1N6CiDi21Autvfjem2KZHlVovN0bWXySoxmy3G6VccVHH/0dskVvikmbBJWSUweXAMeyOVjjs7lOAZXqDXau6p6eXK3Y1qnkNlvmnU95msGFZjJj8tLXCthje+o3uNAHOiJkhLXPc5rtwW9RICz30ptK/Jpin6GpvQT6U2lfk0xT9DU3oKHNEnaoWLVHHcN1FvV1dMzAq6ufbqu6vrTADd2ilbUS8zmz1MVM6OF8/M8uc1x5378zureqW8apZ1qrPe6rUa5R4JX0djsWLYXlUthqOWajgnkrnPbV0bJ3vdOdunmMbWU5DG8zn84Qv2ULLcV0w0ij0x0p09tIzjL45auSSz2eLtu2WWlIfVVe8cZdECeWPnOw5TMQ4FnVLfBTfdPNdtDLXc8t0sx2izfG3GwZXQ1dhgiqYbjA0AySRujDmmVhZJ4AN3uaPrSov1+15yS68LHaNvyikq6q7aY3Spuk1ywuvuV6q2hroHmZlskdSWmN7o3E1U08kRe3qZyxuKyn6fGqWCXTUW8vudLdDkmeWSzWOmjxy5XT1GbUWamqZJDS0s756trIW7dDA2IukD5C5rX8rAtD9KbSvyaYp+hqb0E+lNpX5NMU/Q1N6CrxScUOtbMfmju+D0NDfLhSVlHj0lxx26WqG5XKC5QUzJjS1bmVMcE0NZTyiIjmaY5h0rwAR6914m8ou1k9XsSu+N263Xa/wAVpslRLjN3yCtqI47cypqnQ263O6arc2ZzoyQ+FsLY3l5c4BhCxdox6wY/F0FhsdvtsR/iUlMyFvgA8DQPaA+AL0FVbGOKrUO54VZLvdbJYGXbMbDEMaibR1UDKi+Nuht87JIpX9I2EGakm6IlsjGGZrnOLdxahvMGgPILtusgbAn7yD9REQaFeDn+Ems/4z5D5tWq4HGw7m1Vtv3LFF5zUKn/AAc/wk1n/GfIfNq1W940zvqpbvwHF5xUL2HAfnWPhl5bhhzbPvhAKIi7K5QIiICIiAiIgIiICIiAiIgKa+DL2SmH/wBoeYVChRTXwZeyUw/+0PMKha3Wubcx+XX9MthpPOGB8dP1Q2gIiL58dwEREBERAREQEREBERAREQEREFHuyWu5uCfPD/6u1/5lTKNuwhfYs1L/ABgpPNipG7JSd+CXPP6Za/8AMqZRz2EL7Fmpf4wUnmxUzvRG5sqREUJEREBERAREQEREBERAREQEREBERAREQeJBheNU2ZVmoEVt/wBP19vhtU9Y6aR29JFI+RkTWFxYwc8r3EtaC4kcxPK3bwsS0U0ywXIXZTiuNuobk5ldEJe3qmVrGVlV23UtZG+RzGNfP3+zWgNJIbsCQs4RB45xLH3ZczOzb/8ATkdtdaW1XSv6qR0olMfJvyfXtaebl5urbfbqWM5xoXprqFeHZDfrbdqW6y0ooamuseQXCy1FZTAkthqZKCeF1RG0udyslL2t538oHM7fPkQVo4rdANJKbh0z292rEzZp8W06vNBbYrNX1Vupm0sdLLLHBLT00jIaiNsm72smY9rXEkAEneT6vh40krorxDPj9eG319vmqzHfK+NzKiijZHS1MDmzg01QxkcbenhLJXBjeZztl0uLAb8LWsX3MByA/Bb51KgO43HtoI/tOgWkdlpscpqHEGH6FLrUXy2TT1lRUVDbhOHiapmmkkdJUyv6Rxc6ZzyXcrvC1pHBXcO+kddjdkxNmOVlvoMbrai4Wp1qvVfb6qknn6TpyypppmT8r+mkDmF5a4HYjYACSEQRNS8O2JWvI8BlsUFvt2K6cyV1fZbJHRvkkiuNUJWOlFTJK4thayeXlgawbOLTz8rGsUsoiAiIg0K8HP8ACTWf8Z8h82rVbzjS+ypb/wACRecVCqHwc/wk1n/GfIfNq1W840vsqW/8CRecVC9hwH51j4ZeW4Yc2z74QEiIuyuUCIiAiIgIiICIiAiIgIiICmvgy9kph/8AaHmFQoUU18GXslMP/tDzCoWt1rm3Mfl1/TLYaTzhgfHT9UNoCIi+fHcBERARefdL7a7LLQxXKpELrjUGlpyWkh0gjfIQT4GjkjedzsOpcbslsYqIKdlwik7Y6blkiPPE3ogDIHvHesI3HU4hVxh1zF4hTNdNO+XqIvJ+ivHhLKx11gZFFTxVTqhzuWnMcjnNYRKe8JJY7qB38HjC5arIbFRQV1RU3ekYy2QOqaz6s0mCJreYveB1gcvWns6+qTj0z0vRRYxi+o+I5dajerXcJoaUSshDrhSS0Rc57Q5nK2drC4Oa4FpAIO/UvWqcgtFM57HV0cskU8NNLHCelfHJK8MYHtbuWglw6z1Abk9QVVWDiUVcSqmYnqsppxsOunj01RMdd3oovJhyvHpm1cnqrTxR0VS6kllmeI2dK1ge4Nc7YO2B6yOrcOHtFeqCHAOaQQesEe2qKqaqfxQqiqKt0v1ERUqhERBRvslHsJc8/plr/wAyplHPYQvsWal/jBSebFSN2Sf2Emef0y1/5lTKOewhfYs1L/GCk82Kmd6I3NlSIihIiIgIiICIiAiIgIiICIiAiIgIiICIiAiIgIiIIt4qm83C/rA3x4FkA/w6dSdA7mgjd42A/wCxRrxRt5uGbVxvjwS/j/D5lI9Ceahp3eOJh/2BBzoiICIiAiIg0K8HP8JNZ/xnyHzatVvONL7Klv8AwJF5xUKofBz/AAk1n/GfIfNq1W840vsqW/8AAkXnFQvYcB+dY+GXluGHNs++EBIiLsrlAiIgIiILCcH+geJa2X2+1GaT1ht9gjpnClppej7YfK5+we/bmDQIz1N2J5h1jbruG3ht4ZqWphxR+D2AXCandNFTSVLjVyQtIDpAC/nIBIBcOrcqpHApqHS4fq3Njlzq2QUeU0nabC9wa3tpjuaHrPjBkaB7ZeFdK6aUUNx15smrL7VA51sslTRGpNU8SCoc8CLaId6QIn1AJ/8A3jq6gRyzhVms3g6nXRXjVUUcW9FptF4jdvjfVE7dsukcG8vlsXTqa6MKmuvjWqvF5tffundEx1Qp3xjcOmD6O0tkybBe3Kamu1VLSz0U8/Ssjc1gc10bnd8Adnbhxd7W23gVYVbXsg+f0N6y+wYFbaxkpsEEtTXNjduGTzcvKx3ic1jN9vFIqlL23BmvM4ul4WJmqpmqbzed9rza/wCjyHCCjAw9RxKMtERTFo2br2i/mIiLetMIiICmvgy9kph/9oeYVChRTXwZeyUw/wDtDzCoWt1rm3Mfl1/TLYaTzhgfHT9UNoCIutV3K3W/Y19fT027XPHSytZ3rQS49Z8AAJPiAXz47g7KLqC7WpzQ4XKlId4D0zevqcfH4mOP/wBJ8RX5Dd7VUP6OC50sj+cx8rZmk8w23btv4esdX3Qg8bOMLizWko6SW4PpBRzTTBzYw/m6Slmg28I22E5d/wDTt7awmt4erRU09ZSwXvtaCp6QshZQsMcfNSUtOAWb8rmjtRpLdtiHlvV4VLaLKwc7j5eLYdVvBjY+TwMz/wAtN0SXXQioulNUf/FdLS1NUxjZTTWdkEHVLVyEtjjka5u5rD1h/MSzdzn8zgchwzSyDEMfvlkivs8st85OkrY4Wxyw8tFDSgt5uYEjoecc24BeRsfbzpFVXqGYxKJw6qtk90encinJYFFcYkU/ejpvPqg+Hhkp4bDPZoctbS9sVMkzm0VtFNStbJSuppSynZKGtkc15cXb8u/VyFver3rbobT26/3O8tySV7LhXwVzYjTkuYY61lWWlxeRsXNIHI1g79znB7u+UpIrleqZvE/FX5R3d3dC3TpuVp3Uec+veiS28PtDSMpGVl/bUtoWxQRMFA1jHRRUVVSxF7ech0u1WXukG3MY2ANbspIxiyjG8btOOiqdUi10MFEJnN2MvRRtZzEbnYnl38Ptr00VjHzmPmYti1X8P86V3BymDl5vh028en/QiIsZkiIiCjfZJ/YSZ5/TLX/mVMo57CF9izUv8YKTzYqRuyT+wkzz+mWv/MqZRz2EL7Fmpf4wUnmxUzvRG5sqREUJEREBERAREQEREBERAREQEREBERAREQEREBERBGnE2Obht1Yb48Hvo/UJlIFpdzWqjd46eM/7oWB8Sjebh01Ub48Kvg/UZlnNiPNZLe7x0sR/3Ag7yIiAiIgIiINCvBz/AAk1n/GfIfNq1W840vsqW/8AAkXnFQqh8HP8JNZ/xnyHzatVvONL7Klv/AkXnFQvYcB+dY+GXluGHNs++EBIiLsrlAiIgIiIPqKWSCVk0Mjo5I3BzHtOxaR1gg+0VZW18emq9vwQ4xPb7fWXlkRghvsxPStb4A50W3K+QDfvjsCdiQevetCLCzum5TUYpjNYcVcWbxf/ADxjdPSy8pn8zkZqnL1zTfZNv8898Ozc7ncL1cam73aslq62sldPUTyuLnySOO7nEnwkldZEWbERTFoYszMzeRERECIiApr4MvZKYf8A2h5hUKFFNfBl7JTD/wC0PMKha3Wubcx+XX9MthpPOGB8dP1Q2gLwclxDHMnmppr7bn1TqaOeFgDncpZNE6KRrmg7OBY9w2IPh3XvL89tfPlru4Xswur0xwaqp2QVNrruihlhnby1dQzldECG9bXAkbOfu09R53bg7ldi26e4Zaqrt23WeeF7qp1a4CWUtfK4sduWk7EB0UbgPAC0EL07NRXiioqxt4qI5nyudK3kmfIGbtG7QXAbN3HUPuldDLLNmNwkparFL9BRGGEtkhn5+SV3Ox7T3vgI5NiSHAtc9u3XuK6Y2xF7KZmYjZDJO2B/JS/EKdsD+Sl+IViVTadSpqmlmZkFsayA1L3xtY5ge4te2AHqO7RzAuB8JG48AXK+2ajT0l2paq/WraohijoHwQyRSwu5XCUvfudzuWOaWtG2xGwPfKmn7yqr7veyjtgfyUvxCnbA/kpfiFYmKLVZtnooX3vH5LmBUirqG00jISS8dA5kZ5js1u/M3mHMRsHN35h9Vdv1Mqenhju9kigkfMG7RyiQRnk6PvhtykASbkde7m7EbdcTsi5G+zKu2B/JS/EKdsD+Sl+IV07JDe4aeVl9qaaaTnb0RgBADOjYCHE+E84efvEL0VM7EQ4u2B/JS/EKdsD+Sl+IVyooS4u2B/JS/EKdsD+Sl+IVyog+WvDxuN/ugjYhfS+I/rpP/m/5BfaCjfZJ/YSZ5/TLX/mVMo57CF9izUv8YKTzYqReyT+wkzz+mWv/ADKmUddhC+xZqX+MFJ5sVM70RubKkRFCRERAREQEREBERAREQEREBERAREQEREBERAREQR3xGjm4etUG+PDL2P1GZZljbubHbU7x0UB/uwsR4hhzaA6lt8eH3kfqUqyvFHc2LWZ3jt9Of7tqD1UREBERAREQaFeDn+Ems/4z5D5tWq3nGl9lS3/gSLzioVQ+Dn+Ems/4z5D5tWq3nGl9lS3/AIEi84qF7DgPzrHwy8tww5tn3wgJERdlcoFKHDj6h1+qVoxfIsRs19ob7O2klbcI5HOgGxdzRcj2gOO23fBw29pRgAXENaCSeoAL0Ke3ZBR1Yko6OviqYJC0OhY8PjeObq3b1g94/wC73p8Sx83he3wK8LjWmYmL9Xf+i/lsT2ONTiWvETGzr7v1TliuV4lf9MMxyyr0VwGOustda6WmEVJVhnJVvmbIXA1BJLRG3l2I269+ZSRQ6L6MDUC+UNE6iuzo8osNHNaTb5oW2uKZzw+ISOdtKJAOst8HL91VNmsWX2yOeimtV2po3HmniMMjWkxgO3cNtu9DgevwB2/tr9YMyjmdVROvAmqDDO6RjpOd5PL0TyR1knnbyk/bDbwrS4+lVYk1TgY80xPfM7PubNs/01brfi6rxO1wdSjDimMbBiqY7rfzbdkf1RG2/wCHrtbP9SMMwHHsMw+sw3II8gFwvd2gq7gLfLRucI20XJAWSEkhnSPIcPD0h8Sm7J8Y4fptR6DTm2Y7Zn3mlr6kzU1Hb6mAR0rLZUSFk8kkjmTP6YQua5gaBsRt46lm1ZLJEac225vjpHOeWdDIWxOcAXHbbvSQ0EnxAeJfr4snjDcjkZc29MC5tcekHMPrCek9sdfL4fb2V3H0yvHopo+0VXiK9t7TM1TeL2tujoi36LeHn6MLEqrjBi0zTstuinfa/X33WEwfhvxymrLJdsohu1TFUzTUdRbKqNkZM3qQ6tY8Oikd1BwHeE7kFhdtuWD6uejWC5TDjlts9muNsipKDG4aiW10Zqqupnu0XOamrLpA1scZYRu1oHNI1u2xBEECfUR0cLm1GQllJ1wkSTERbNI3Z19WzSR1eAEr4d9H1oYbq836ia9ghNQTNHuxvKA0u6u9HMwAeDvh41RORzdeJ7Sczt6Oq956L22xNv8AUK4zmWpw4w4wNm2/XOyOm2y0xf8A3KXKjh2xO0NfFeMvuUklNYbpfaiWkpY3RuZR1rqYRsDnbkvI5tyer7qx/WbRax6a2r1SsuR1ty6K+z2SdtTSsh75lNBUB7eVzurlqA07+20+0o+NBmcTmUPat4DnQyQMhDZeuISFsjAB/FEjSCPBzDr618VNHl9cxzKylvFQ3pS9wlZK8dJuIyTv/G3DWE+HcAfcWThYGapxaa68xenbeLRt27PBYxMbL1YU0U4FqtlpvOzZt8Z2vHRfUkckMjopY3Mexxa5rhsWkeEEe0V8rbtWKa+DL2SmH/2h5hUKFFNfBl7JTD/7Q8wqFrda5tzH5df0y2Gk84YHx0/VDaAvlxjDg5/KDsQCfDsvpeHkGK27IamCarqKmKSGKSIdEGEOa7lPXzNcAWuaxw22627HmaXNPz47g9nnhdu0uYfaI3Cc8QH17BsN/COoLB6DR7CrTcLneIGVvbN1EJrJHzb85ipnQNdttsDyPdvsPD4gAF+N0awvprlVj1SdLdoBSzufVueGwic1AZG124jIldI5r2gPaZCQ4EM5ZjvJ7mbuqIWyiEk8xaX78p5dh4z4B8K5Nh4lHN20HwS+M5bk66k7PjDqWsdRu6J0hkLN6cR798498d37Ejm2c7eQ4WNhiZCHPcGNDQXdZOw8JPjSbIi/S+9h4k2HiTcfd+BNx934FCTYeJNh4k3H3fgTcfd+BA2HiTYeJNx934E3H3fgQNh4k2HiTcfd+BNx934EBrWsGzWgDcnYBfq+Wva8Et36iQdxsvpBRrsk/sJM8/plr/zKmUddhC+xZqX+MFJ5sVIvZJ/YSZ5/TLX/AJlTKOuwhfYs1L/GCk82Kmd6I3NlSIihIiIgIiICIiAiIgIiICIiAiIgIiICIiAiIgIiIMC1+bzaEajt8eI3gfqcqyTDHc2H2J3jttKf7pqx/Xcc2h+obfHil2H6nKvdwV3NhGPO8dqpD/ctQe4iIgIiICIiDQrwc/wk1n/GfIfNq1W840vsqW/8CRecVCqHwc/wk1n/ABnyHzatVvONL7Klv/AkXnFQvYcB+dY+GXluGHNs++EBIiLsrlD9Y9zHB7HEOadwR7RWSyak5nM2Jk1452QAtYx0EZYGkEOaW8uxad+tp6j1bjqCxlFRXhUYn44iferpxK6PwzMMpn1OzeoidBNeQ5j3Me4drxDcsGzfA32v+Z8ZXBRZ9k1DS09BFVxGlpmGOOE08YaGkEOG4G/WCd+vr3O++53x1FR9mwYi0UR4Qq+0YszfjT4str9UcwuFa+tlq6VpdUCpawUURbHIAWtI5mk7tb3oJJOwHWvNqM0ySqszbBPcA6hZE2ERiFgPI3bYFwHMfrWjrPgAC8REpy2DTa1EbO4qx8Wq96p297JItRMtgpRRw3CFkQ3JDaOEFxLmu3c7k3cQWN2JO45RttsF+VuoeXXC31Fsq7o2SnqpJJZR2vEHOc9wc48wbuNyB4D4/GVjiJ9mwYm/Ejwg9vizFuNPjLKW6nZs3rF3ZzfVO+NLCXASTGZ435d9jIebb7w8AAQ6m5mXQvF0iaYZ5alpbRwjeWRnI9ztmd8S3q69+oBYsij7LgfyR4Qn7Rjfzz4y5q2sqLhVzV1XJzzTvL3u5QNyfuDqH9S4URX4iIi0LMzfbIpr4MvZKYf/AGh5hUKFFNfBl7JTD/7Q8wqFrda5tzH5df0y2Gk84YHx0/VDaAuKpbO+nlZSzNimdG4RyOZzBjtuokbjcA+1uuVfD4opdukja/bwcw3Xz47g6VLBc4KORtzr4qp/RAczIejPNseY+HbY9Ww26tvCV+XCG+yxx+otxoKUhh5u2qJ8+526tuWVm33fDv8AcXb7UpT1Gmi+IF+9qUv82i+IEHmPpcvL3GO92cMIdyg2uUkHq5dz2wN9uvfwb7jwbdfrt5g0BxBdt1kDYbrj7Vpf5tF8QJ2rS/zaL4gQcqLi7Vpf5tF8QJ2rS/zaL4gQcqLi7Vpf5tF8QJ2rS/zaL4gQcqLi7Vpf5tF8QJ2rS/zaL4gQcqLi7Vpf5tF8QJ2rS/zaL4gQfUf10n/zf8gvtfjWtYA1jQ0DwADZfqCjXZJ/YSZ5/TLX/mVMo67CF9izUv8AGCk82KkXsk/sJM8/plr/AMyplHXYQvsWal/jBSebFTO9EbmypERQkREQEREBERAREQEREBERAREQEREBERAREQEREGE64Dm0Wz9vjxe6j9UkXrafHmwHGneOz0Z/uWLzNaW82judt8eM3Qfqsi9DTZ3Np3izvHZaE/3DEGRoiICIiAiIg0K8HP8ACTWf8Z8h82rVbzjS+ypb/wACRecVCqHwc/wk1n/GfIfNq1W840vsqW/8CRecVC9hwH51j4ZeW4Yc2z74QEiIuyuUPpkkkTg+N7mOHgLTsVy9v1388n/KFcCKJiJ3piZjc9q02jLL9FJNZqavrWxSMhf0LnOIe5r3NbsDuS4Rv2Ht8pA613IsO1GnbvHjt+/1Yla11PK1z2EgAtBG7h3zfBv4R410ccy7IsSlnmx+5OpTUtaydvRskZK0O35XNeC1w9ogjYguadw4g+7RazakW8tdRZBHE5p5g4UFNvzbtIO/R77jkZsfCNurZYmLGaiqfZRTbovf+0SysKcvxf4s1X7rf3l5FNj+aVVVHRRUFybPLLPA1khdGekhYHytPMRsWNc0nfwbhflnsOY5BHVSWWlrqx1EWiaKKQmXc8x2bHvzvOzHEhoOwaSdgN1+UGbZNbK5tyo7gxtQwylr300UgBkY1j+pzSOtjGjweAfdO/VockvttZPHRXOaJtS4OmAO/OQ17Rvv4eqR/wAO/hAVc041ptFN9nXvvt8rW71uKsK8Xvb9N3Q7hx7O2vbG6x34PftytNNNud3Bg2G3tuIb98geFduHCtQ5rv6gutVwp7gY3Ssp6qXtd8jW+EsEhbz7eJu56j4l25tYtQ6h0jp78JTO5r5xLSxSMmc0nlLmPaWdQJbsAAWue0gh7+bpyanZxLXW+4uve09qbI2kLKaFrY+doa88gYGuc4NaC4gkhrevqCtWzc//ADR57+jo6/Lb3Lszlo3TV5fr09Xn4vi8YnnNht/qvdKWpjoS5jW1LKlssTy50rAGvY4h3fQTDqJ2LDvt1b+D2/Xfzyf8oV610zjK73ZKTHLreZam3ULnvp4Xtb3jnvc9x5tuYkue49ZPh+4F4SyMGnE4v8aIvfo6ujf0rONVh8b+De3f1/o+pJZZnc80j3u223cSTsvlEV7csimvgy9kph/9oeYVChRTXwZeyUw/+0PMKha3Wubcx+XX9MthpPOGB8dP1Q2gKkvZH5JO2cBh6R3RllycWb96XA04B28fWfhV2lAPFNw4X7Xx2OT2HI6C2SWQVTJGVcbyJBN0Z3BbvsR0fg269/D1dfGuDObwcjqmFj5iq1Mca8++mYjzdX4QZbGzmnYmDgReqbbP+0S1o7DxBNh4grZ9zr1F9/uOfEn9BO516i+/3HPiT+gur8qdH7ePCfRzPk3qnYz4x6qmbDxBNh4grZ9zr1F9/uOfEn9BO516i+/3HPiT+gnKnR+3jwn0OTeqdjPjHqrPimK1OWVdXRUQmdPTUj6pkUFOZpJi1zRyNaCDvs4n7wKk6Xhxp4LnQ25+fUbu3qejnD46QERGedsJY8dINnMLiT9wfdUldzr1F9/uOfEn9BO516i+/wBxz4k/oLDzHCPIYlV8LORTHwzP/sMvA0HO4cTGLlZqn4rf+SixvDrU9pw10uYW6OOSfo3NcGB7Y3lrYJtuk+skcJwHHZv1IEFwduIlq6Y0lVNSvB5oZHRndpadwdvAesfeVre516i+/wBxz4k/oJ3OvUX3+458Sf0FXl+EunYcz7XNRV1fdmP7KMbg/n64j2eWmn/tE/3VM2HiCbDxBWz7nXqL7/cc+JP6Cdzr1F9/uOfEn9BZPKnR+3jwn0Y/JvVOxnxj1VM2HiCbDxBWz7nXqL7/AHHPiT+gnc69Rff7jnxJ/QTlTo/bx4T6HJvVOxnxj1WB4JKmoqeHmx9sTyS9DVVkUfO4nlYJ3bNG/gA38CnhR5oJpbU6OaZW3Ba27R3GppZJ5pp4oyxhfJIX7NB69gCBufDtvsN9hIa41q2Nh5jP42LhTemqqqY90y6xpuFXgZPCwsSLVRTET74hRrsk/sJM8/plr/zKmUddhC+xZqX+MFJ5sVIvZJ/YSZ5/TLX/AJlTKOuwhfYs1L/GCk82KwJZkbmypERQkREQEREBERAREQEREBERAREQEREBERAREQEREGIawt5tJM3b48cuQ/VpF2NLzzaaYk7x2KgP6uxcWrTebSrM2+PH7iP1aRfWlB5tLcOd47Bbz+rsQZUiIgIiICIiDQrwc/wk1n/GfIfNq1W840vsqW/8CRecVCqHwc/wk1n/ABnyHzatVvONL7Klv/AkXnFQvYcB+dY+GXluGHNs++EBIiLsrlAiIgIiICIiAiIgIiICIiApr4MvZKYf/aHmFQoUU18GXslMP/tDzCoWt1rm3Mfl1/TLYaTzhgfHT9UNoCIi+fHcBERAREQEREBERAREQEREBERBRrsk/sJM8/plr/zKmUddhC+xZqX+MFJ5sVIvZJvYSZ5/TbX/AJlTKOuwhfYs1L/GCk82Kmd6I3NlSIihIiIgIiICIiAiIgIiICIiAiIgIiICIiAiIgIirlqrxeXnB86yvB8D0By3UF+C09DLkNVaqykhFI+riM0LGRSP6Wb6ls4uYwgdYPgQTLqmObTHL2+Ow3Afq71w6Qu5tJsKd48dtp/Vo1rS4u+NDWTVDB6O4aa6OauacXfHn1E1TWumD7dVW6WEtqYaunb3krQGse1z2u5OV2wHMSPU4COJPiEtOO10eQaJ6o6nXzII6SWjrJLlT0NporRTwhlLDTNqXshiB6SR5c3l5+ZvUeXmJF4bR0WFaL6s41rppdjurWIQVsFoySlNTTxVsbWTxbPcx7Hhpc3dr2OHUSDtuCQs1RIiIgIiINCvBz/CTWf8Z8h82rVbzjS+ypb/AMCRecVCqHwc/wAJNZ/xnyHzatWyjiD0EOq9RSXi03KGhu1C11OXTNJjmh5i4NO3WC1xcQdj9cfuL0nBXPYGn6jTi5ibU2mL9V2g4SZPGz2QqwsCL1Xibe5RZFPbuDrPW+HIrJ8aX0F8+s+z33wWX40voLqvKXSe3jz9HNuT+p9jPl6oGRTz6z7PffBZfjS+gnrPs998Fl+NL6CcpdJ7ePP0OT+p9jPl6oGRTz6z7PPfBZfhl9BPWfZ574LL8MvoJyl0nt48/Q5P6n2M+XqgZFPXrPc898Nl+GX0E9Z7nnvhsvwy+gnKXSe3jz9E8n9T7GfL1QKinr1nuee+Gy/DL6Ces9zz3w2X4ZfQTlNpPbx5+iOT+p9jPl6oFRT16z3PPfDZfhl9BPWe5574bL8MvoJym0nt48/Q5P6n2M+XqgVFPXrPc898Nl+GX0E9Z7nnvhsvwy+gnKbSe3jz9Dk/qfYz5eqBVNfBl7JTD/7Q8wqF3/We5574bJ8aX0FIGgmgGUaU6s2LPr1dbdVUVr7a6WGmLzI7pKaWIbczQOoyAnr8AKwNV4QaZj5DHwsPGiaqqKoiNu2Zpm3QzdN0PUMHO4OJXhTERVTM7t0TC+KLD/pl2r3PrPgb+1Ppl2r3PrPgb+1cX4sutcaGYIsP+mXavc+s+Bv7U+mXavc+s+Bv7VHFk40MwRYf9Mu1e59Z8Df2p9Mu1e59Z8Df2pxZONDMEWH/AEy7V7n1nwN/an0y7V7n1nwN/anFk40MwRYf9Mu1e59Z8Df2p9Mu1e59Z8Df2pxZONDMEWH/AEy7V7n1nwN/av36ZVq/mFX8Df2pxZONDL0WIfTKtX8wq/gb+1Ppk2r3Pq/gb+1TxZONDL0WIjUi1n/8hV/A39qT5/TyQOFFRTCYjZpk22B8fUVHFk40KkdknG3BJnn9Mtf+ZUyjrsIX2LNS/wAYKTzYqReyS7+shzku8JqrUT+kqZR12EL7Fmpf4wUnmxSd5G5sqREUJEREBERAREQEREBERAREQEREBERAREQEREBa7NWMdrr/AK/8UItmCagZLVRQYv0cWL5ibExu9m6+m/6XC2UDw7Oil6vAN+pbE1rr1mw52Xax8VlONIKPUFrG4gXWyXKH2Nz2i0HdxmADXBgJcGucATuBsTuQq6/TvO5WOjk0M1Wex4LXNdqjEQQfCCOkUv8ADBp9kVJnD23PQbWqOmjpWMbJb9VWsbTs6Ro3eGV1MXMHVuwOduB1MdsoG+kpbv8AwDw//wBtD94pv4P9Go6HWGmulBwdUuKPo6WR77s/VaafoGHZpAp4i8zk7/WuAYNubcENVUrdO/8Az1XM7G97CXS38H1fn1QrKqtXY3vYS6W/g+r8+qFZVUrgiIgIiIP55sT1Cbwucc90zvNcfrqwYhlV8ZWUNNsyaTpBUwgs6TYbfVWuBO27eseFXe7szo95Isx/L0vpq4WtXA1ww8QOR/RjqXppBVX1zBHLcaKsnoppwA0DpTA9olIa0NBeCQOoFRx3J/gl8nN1+UVd+9QQJ3ZnR7yRZj+XpfTTuzOj3kizH8vS+mp77k/wS+Tm6/KKu/ep3J/gl8nN1+UVd+9QQJ3ZnR7yRZj+XpfTTuzOj3kizH8vS+mp77k/wS+Tm6/KKu/ep3J/gl8nN1+UVd+9QQJ3ZnR7yRZj+XpfTTuzOj3kizH8vS+mp77k/wAEvk5uvyirv3qdyf4JfJzdflFXfvUECd2Z0e8kWY/l6X007szo95Isx/L0vpqe+5P8Evk5uvyirv3qdyf4JfJzdflFXfvUECd2Z0e8kWY/l6X007szo95Isx/L0vpqe+5P8Evk5uvyirv3qdyf4JfJzdflFXfvUECd2Z0e8kWY/l6X007szo95Isx/L0vpqe+5P8Evk5uvyirv3qdyf4JfJzdflFXfvUECd2Z0e8kWY/l6X007szo95Isx/L0vprX7xo6Z4fo5xO53ppgFukobBYqunhoqeSofO5jXUsMjt3vJc7dz3HrPt+JQog2292Z0e8kWY/l6X007szo95Isx/L0vprUkiDbb3ZnR7yRZj+XpfTTuzOj3kizH8vS+mtSSINtvdmdHvJFmP5el9NO7M6PeSLMfy9L6a1JLa9wA8APDHrzwx49qZqZh1wuN/uNZcIp54rxVU7S2KqkjYAyN4aNmtHtdaDv92Z0e8kWY/l6X007szo95Isx/L0vpqe+5P8Evk5uvyirv3qdyf4JfJzdflFXfvUECd2Z0e8kWY/l6X007szo95Isx/L0vpqe+5P8ABL5Obr8oq796ncn+CXyc3X5RV371BAndmdHvJFmP5el9NO7M6PeSLMfy9L6anvuT/BL5Obr8oq796ncn+CXyc3X5RV371BAndmdHvJFmP5el9NO7M6PeSLMfy9L6anvuT/BL5Obr8oq796ncn+CXyc3X5RV371BAndmdHvJFmP5el9NO7M6PeSLMfy9L6anvuT/BL5Obr8oq796ncn+CXyc3X5RV371BAndmdHvJFmP5el9NO7M6PeSLMfy9L6anvuT/AAS+Tm6/KKu/ep3J/gl8nN1+UVd+9QUi4t+yW6c8RGguQaSY9p1klrrrzLRPjqq2WAxRiGqimO4Y4nrEZA+6VYLsJdjulHopnt+qqOSKhuWSxw0srmkCV0NM3pC3xgGRo3HVvuPCCpfp+xS8ElPURTu0yuMwje15jkyGvLH7HfldtKDsfAetWiw3DMU09xi34Xg+PUFjsdqi6GjoKGERQwt3Ljs0e2XFznE9bnOLiSSSg9pERAREQEREBERAREQEREBERAREQEREBERAREQFrf1uxWhv+unFDXXTTjSvIaS3R4tUPrc5upoWUJbZ+p0LxTybOO56+li6zsSQStkC1u64txo66cUPqw7Rc1hOIikGpfI2ka4Wd5BYTu5zyepgaAd9zufAgqV2hp57yeGn5bj9il7hcxPDb9qfDBadHeGa/wBZTU7qmKnGaGSWIsc0mWOMU1RzOaOv/V9W2/M3wqLvqX/8If8AfUu8LgsLtVaNl9h4MZKaSKSM+pUgbchu079qteC17i3maR1d65x32Ba6qdy3G9djsb3sJdLfwfV+fVCsqq1dje9hLpb+D6vz6oVlVSuCIiAiIgIiICIiAiIgIiICIiAiIgIiIP56+yQ+za1S/CFJ5jTqtasp2SH2bWqX4QpPMadVrQEREBERAW+jsT/sJcQ/CF38+lWhdb6OxP8AsJcQ/CF38+lQXAREQEREBERAREQEREBERAREQEREBERAREQEREBERAREQEREBERAREQEREBERAWuHWvKqTG9duKD1R1K0zxqkkjxYyU2ZWN9y7bd6j7N6BjamMh2/UD0UvXt1LY8tffGlgPF9pzqVk2c8Klpfk1NrDTUseQwMs0VTNZZLdTMpozG+Vxjc2eOVx2fG4gwnbbdBS/6ZGI+U7Qf5CVKmXhX1NxuHUVz6DXbh5slVJTiCGSowuWGSYvkb9Tie+qptnnbYbPO+/1p6lFn0E9lV8nWS/J21/ulmGlsvZYNP8pjutJpHXXEVLRSyQ3THqFsAa5ze+Loeie3bbf/AFgHj+5VMqIpmJX97G97CXS38H1fn1QrKqOOHXR2n4f9FMT0epr5JeBjVEad9e+EQmokfI+WRwYCeRvPI7Zu5IGwJJ6zI6pViIiAiIgIiICIiAiIgIiICjrWniH0Y4eLNSX7WXPaLG6W4SOio2yxSzz1Lm8vP0UMLHyvDednMWtIbzAnbdSKtQPZvXvOqOmcZceUWCsIbv1AmoG5/wBg+BBdTuo/An5c/wDhm8fNE7qPwJ+XP/hm8fNFoBRBv+7qPwJ+XP8A4ZvHzRO6j8Cflz/4ZvHzRaAUQTfxs6j4Xq7xSZ9qNp5efVbHb1WU8tDWdrywdM1tLDG49HM1r27OY4d80eDxKEERAREQEREBbbux78dfCtodwt45pzqjqn6i5FQVlxlqKP1DuVTyNlqpJGHpIKd7Du1wPU47b9exWpFEG/7uo/An5c/+Gbx80Tuo/An5c/8Ahm8fNFoBRBv+7qPwJ+XP/hm8fNF3rH2S3ghyK6U9mt2u1G2pqniOM1dmuVJFzE7Dmlmp2Rt++5wC/nzRB/VQixfSyaWo0xxCeeV8kslht73ve4lznGnYSST4SSsoQEREBERAREQEREBERAREQEREBERAREQEREBERAREQEREBERAREQYfnGsekWmVVS0OpOqmIYnUVsbpaaG+XyloHzsB2LmNme0uAPUSNxuvex3JMdy+y0mSYnf7de7RXs6Slr7dVR1NNUM3I5o5YyWvG4I3BPWCqw695z9AfFdjNy+nJp3pz0+n9dD6oZtS9PSVH+kID0MY7eo9pOrm36R3U0977Y8bWLiAp8ahv14qNa7bW0990fuEmPXLHax9PbrvfIJ5myPtjGzyg1LeaPvWSyStbt3xDdwGd8fPEX63Dh2vd/s9W6PK8hBsWOMiJ6VtXMx3NUN26x0MYfIDsRztjafrgvI4AOKS2a9aAYycsyOAZvaZTjlzgraoCrr6qCHpGzND9nSvkpwJXkA982b2mkqEtYbTkd10x1f1bbcLre8ixy8W2yUNTcLrVvisNlqbdan3J9MPqjaQyNfIZKmOLpGNc93M0AkY7pRbM1ZhmA5PpZU4xcsmuGRXKntV1pKyouMr6eDHJz2sbhVUcXbssUr6lkRd08UTniIyPbC5iDZoi15616022lEB01zvKIJbRj1lutpdetTbjQ1r+lq5H1EkFsihkN2dH0cjKvt2UxwCNzAImseTsLBBAIIIPWCEH6iIgIiICIiAiIgIiICIiAoi4heFPRLihttrt+r2MS3CSyOldbaumrJaaopel5ekDXMIDg7o2btcHDvQdt1LqIKVdyG4NvcXK/09J6KdyG4NvcXK/09J6KuqiClXchuDb3Fyv8AT0nop3Ibg29xcr/T0noq6qIKVdyG4NvcXK/09J6KdyG4NvcXK/09J6KuqiClXchuDb3Fyv8AT0nop3Ibg29xcr/T0noq6qIKVdyG4NvcXK/09J6Krtqxwp9j80s4mtOuHCvseRy1eZB4uNY7JJG+pj5e8oI9gwhz5pgWlpILWujd1hy2vKgur/Y+NKs+4jaae/5ll9RlWeW/JcomyDt1jKi3T0dRa46FkDGMawRQsqhHsQXOA+ub1coZL3Ibg29xcr/T0nop3Ibg29xcr/T0noq5tvp56SgpqSqr5a2eGFkclTK1jXzuDQDI4MAaC4jchoA3PUAOpdhBSruQ3Bt7i5X+npPRTuQ3Bt7i5X+npPRV1UQUq7kNwbe4uV/p6T0V3bJ2Jjgys92pbpLiF9uTaWQSdqVt7mdBKR4A9rOUuG+x232O2x3G4NyEQfLGMjY2ONoa1oAa0DYAeIL6REBERAREQEREBERAREQEREBERAREQEREBERAREQEREBERAREQEREBERBiOsDuTSXNn/a47cj+rSLn0ubyaZYiz7WxUA/V2Lp61O5NG88f9rjN0P6rIvR04byaeYuz7Wy0Q/uGIMiREQEREBERAREQEREBERAREQEREBERAREQEREBERAUVXb6txT4t/6TT+/f1dNcbT+4/2KVVFR+rcU7f8A0mn5/q6a4j9x/sQSqiIgIiICIiAiIgIiICIiAiIgIiICIiAiIgIiICIiAiIgIiICIiAiIgIiICIiAiIgIiIMH11dyaI6hP8AtcVux/VJV7eBt5MGx1n2tppB/ctWPa/u5NB9SH/a4jeD+pyrJsNbyYhY2fa22mH901B7CIiAiIgIiICIiAiIgIiICIiAiIgIiICIiAiIgIqx8SfHLimjGUwaQac4lcdTdVrg0iDGbKebtIlrXMdWyN3MQLXB/KGk8g5ncjS1xjWnyfsreXMN4gtuiGFRSs6WO1176qoniBA2jc+Lpml3jIcBuT9zYLxyysgifNK7ZkbS5x232AG5VYcb4l+H+9a6VmoVHrBixx+64Vj1vttZJcY4hPVVNzuIEHI8h7ZRyML2OaHMG5eGgEiNhxp8TnD5UU7uMbQagfij5WwzZng8r56ak5nhrXz073OcG9Y375juo8rHEgLGOHjgSxSo4yLxxQWGa23XSV7WZLgslNNHJDU3Cq3c/ljB5o2U0nSFvM1vWYSCeV4AbEUREBERAREQEREBERAREQEREBERAREQEREBERAREQEREBERAREQEREBERAREQEREBERBHnEU7k4fdTn/a4bej+pSrMMYbyY1aWfa0MA/u2rCuJR3Jw56qP+1wm+H9RmWdWNvJZLez7WliH+4EHeREQEREBERAREQEREBERAREQEREBcdRUU9HTy1dXPHBBAx0kssjg1jGAblzieoAAbklcirB2SPN8gw7hMyi3YtFG+55lNS4jFzu27yuk6KUDrG5dEZGjxc25BAIQQ3Vao8SHHnlF5otCs9rNI9ELHWyW9mWUcDvVjJZ43bPdTODmuihBHU5rmEc3fGR28UfqVPY5rXQn1bw/ii1wtWVRfVKe81GSCpLZQDsXxtjjc9vfHdvO3cbjfrKs3pvgOO6WYHYdO8Too6W04/QxUNMxjdtw0d893jc53M9xJJLnEkkndZIgrHw/cResOmuslLwn8WdXb7hebrSvqcLzalYY4shY09cEzANmVAHN196O85SCXMfJMHGLrzU8O+hN5zaxwNqsouEsVjxej5A91Td6olsDQz/vOQB8pZ/GbE4e2oP7JLi/bHDq7VS0vZT5Lpde7bk9kquQF0czKqONzd/tdpA8j23RM8W45NcMuZq5xO8KWNEdJYKuguWoc9Owc0b6hlAHUMu7h/wB29ziDtv3/ALW/UGZcJvDNauH3Cn1t6e276iZS83TLcgnDZKmqrZiJJYhL9cYmvJ2G/fO5nkbu6p2REHXr6ChutDU2u6UUFZRVkL6eppqiNskU0T2lr2PY4EOaQSCCNiCQqi6FiXgt4rG8N7aurGkmrkU91wllTKZI7PeY+uooWyv6+R7QNgXOO7qfwufI43CVROyWtfjmkGI6y25gjuummcWi+01Qxm8rGCQscxvtd88wkh3UeQBBZziQ1/xDho0muuqmYRyVMdIWU1vt0Lw2a5V0m4hpoyd9i4gknY8rGvdseXZVLsWgPFbxSU9PqDxO68ZZp1QXCPpaDBMHqXW3tGBx5mCqeeYOm8B5ZGyPbvsXNO7G5LxAtpNZuyA6N6XVsElZYdPMZrNQ6iJpd0clXLMIaV0g5h/qpIYHtJB/1hb4HuVrkFL7nwVa16LRvzHhN4mc5beqH6rHj2XXNtdbLgwBvNC8FgY1zg0gOczq3ADo9udWC4O+KSl4l8ErXX20DHs+xOpNryywODw6iqmuc0PAeAeR/I4gdfKQ5pJ23MnKodyhh0e7J1hd7s8ksVHrbi9bbbzBzHo31tDFzxTbbgA8kMDPbO5cdt3boL2IiICIiAiIgIiICIiAiIgIiICIiAiIgIiICIiAiIgIiICIiAiIgIiICIiAiIgjLifdycNOrT/tcGvx/wAPmUiW1vJbqVn2sLB/uhRtxVO5OF/WB/2uBZAf8OnUnQN5II2fasA/2IORERAREQEREBERAREQEREBERAREQFUzsoGJXrI+Eu8X3H6Xtiuwu62/KGs36gymkIkcR/GDWSPcR1dTSd+pWvqKino6eWrq544IIGOkllkcGsYwDcucT1AADckqoer3ZFOHplzuGj+nuMXrXHILlTTUU9kxagFbQzsc0skimnO7HxFriHOjbK0A7H29gnDT7Ocf1Mwexag4rVdsWnIKCG4UjyNjySNDuVw9pwJLSD1ggj2lkC1r6C3HjK4PaCrrbjw53+76Q3m5VNbS4pR3WO7XrGI3vL/AKmYgOaMjcuYWNaXDmPROc7nmTum+ltzoX0uIaO6tX3JnAww2GDHPq3bRaS2GRzXu5e+ABLQ9wB3DXeBB7PZMM4pcZ4V75icDhNfc6rKKwWijaOeSokdURyScrN9ztFG8bjwOcwe2N/D1sx1mg/EfweXi7PZ2hR2is07rJ4A807Kg0UUFKGlwAaHSynbfZxaw9R26odvF04sW69YnxVcRnClfMpxixQGbHsWx65R1EuMPJDhVy0zA981QA3pO/5Nncu5jMbWMnHUHWrhh7IzovcNGMd1FhxPO6iSOvsdtySM0NdRXaBpfEQNyJBymRjjC55DHPO242QW4RVT4NuL+3apUj9FdVK+ntereIvdarnSy1Ucrbu+Ddr6mnkYeSQnkJe1pOx74btIKtYgKoPZOJZ75odjWktpAlvOpGbWjH6CAScrnOdIX823WS0PZG09R2MjepWjzTNsS06xmvzHOMgo7LZbZC6eqrKuTlYxoBOw9tzjtsGtBc47AAkgKlmmupeE6664Hjg1jye1Yho9pqypsmnsF6qGQzXG4P6qiv6Lm5nO2BDWBriSI9hzROJDONb62l0g7JNpjnV4aKWxak4PUYVDUHqZHXw1Rma079QDuelYAPbf4lbZUE4quJHGuN3BptJuGjQXN9RLjT1rKu1Zs2n9SKGzVkUjCyenqJwHcxHOxzZOh70777jdvo4Nxd698OFopMG4ytEcrrH0kIjo8uxmljr6erjYwACfkcGCTq63BwJJ3LB9cQvUqg5pWR6pdk10mw2yzSzR6TY7dcgvhZH3tO+rg6OJhcN+sl1KSHADleNjuerpXXjxzTVel+hrhK4fM2yO/wBbysjveRWztCyUDXAHppJOfv8AYE964x79RBd9aY94btUMh4IK/Kbzxb6DZ2clzG5iqvmqFE6O80csJ36KKQxbdrxM2ceRpc47/WgNY1obPUWAaP69aP692J2RaR59a8jpYgw1EdPIW1FKXDdomgeBJETsdg9o32O3gWfoCIiAiIgIiICIiAiIgIiICIiAiIgIiICIiAiIgIiICIiAiIgIiICIiAiIgiriw9i5rA37bBL834aCYf8ANSqoq4ruvhi1Yb9thd5b8NHIP+alVAREQEREBERAREQEREBERAREQEREFBtb48t40OKrIOGZ2S19k0e0ppqGry+O2SmKbILjUsEsVJJI13VCG8w5eXqdDMTu4xOjs/pzpXp1pFj0WK6aYba8dtkTWt6GigDXSlo2DpXnd8r+s7veXOO/WVXPhHk5+Kni0EzHicZfbt3Ebbx8lUGD4Afv7jwq2yAuOoqIKSCSqqp44YYWGSSSRwa1jQNy4k9QAHWSVyKnHHhdsx1HzjSrhBwy71Nqp9T66oqcmq6dwEgs9KGvkiHtlrmiZxG7dzC1pJD3BB2su458gz7KqnTfgx0tm1SvFG9sddkc7zBj1AT9tPu3peoH+MwHbdhk22WKXHseec8Q2Q0ef8Y+r0FzucEfLFaMPtNNQRU7CWnon1jo+knb1BvfM5mgHlf19VxNO9OsM0ow624FgFhprRZLVF0dPTQN2G5O7nuPhc9ziXOceskklZIgrHlHY5eFW+YhTYxj+BuxOtt7hLQX2zVUjLnTzAgteZ5C8yEEA9/zbfxeXwrGaPhf428NZTWbAuO2rqLREwt5sgxWmr6uPvupvSTmV0ne+2XDrHUNj1XCRBUaxdj+gy280GU8U+t2X6wV1unNVTWqtmNJZIZD7YpGl3tNYCGua12xDmuB2HQ1e7Fnw46gTeq+CU1Vp9eGyGYPtrRVUEj9y76pRzks5dyO8YWN2G22yuQiCljcx43uFG3U1Lmmn9g1l0/t0Qj9UMPou0btQwt6t30bAGOHKCSI2EDcl0g8CsPoTxE6V8ReMOyXTTIBVmmLY7hQTsMVXQSn/u5o3dY8B2cN2nY7EqTFRPjPwm38L2oOIcaek9DHZJYr7Fas7t9CwxU93oKlxL5pGM2b0m7SC7Ylz3xPO7mdYXsXxLFFPE+CeNskcjSx7HgFrmkbEEHwhfaIKf8AEnweWqwQ13ETwwuOn+p+LxPujBaR0NFd4ohzy080DRybvazq2HK4jZwPNzNtJw1ax0+v+hOGavwUgpX5FbhLUwNcHNiqo3uhqGNI8LRNHIB4DsBuAdwvvM5IosPvss7OeNlsqnPbsDu0RO3GxUPdi49gnpl/bX+cVqC1SIiAiIgIiICIiAiIgIiICIiAiIgIiICIiAiIgIiICIiAiIgIiICIiAiLAMy1006wq6yY3VXKtu9/ii6aSz2K3z3KshZsS10zIGuFMx2xAknMbCermQVZ7KxjmrVs0cbrBpRmN7oIbPTVFhyq0wVDpKOts1dyxvkdTO3jL2ScjecMDwyUu5h0bdpq4KsP1Sx7Q+35LrZl17v2cZrJ9EV19Uql7xQ9MxohpYojs2BrImx8zGtbs9zx7QWHUfGtXZ3YLRd8f4Ws5rccyi4izUFTe6y00kVwke17mmJnbMnSxPYxxbL/AKp38V5HWsjw7jUxO+XS+WTMtJtSsJrMZlbDd/VGyNrIqUvBMcjjQyTvEL2hxbOWCF3K/Z55HEBYlF5+P5DYcrs1JkeMXmiu1qr4+lpa2inbNBMzwczHtJDhuCOo+EFeggIiICIiAiIgIiICIiAiIgIiIKJ8JrHDjH4vHlp5TkNiAO3USI67cf7R8Kt4oF1f4FZs01VvGsmkevuZaU5Bk7IGX9lma2SkuJhjEcT3Qh0ffgAnmcXdbnEbFxJxf1iXET/5hGo/6LZ84QWiVTNV2Nd2RrQ0uaCW4nfy0keA9FKNx/UT8K9H1iXET/5hGo/6LZ84UNN0fzzRPsh+hdmzzXG/anT3ezX+WnrLvTNhfRMbQ1W8bQHv5gS3fwjrQbB0REBERAREQFU7sozIHcGeWmZpL211qMRAHU7t6Ebn/wCku8HjVsVULsqkzouD2+MaJCJrva2O5fAB2wHd99zdo/r2QW9RVbZwK8Q8jGyR9kL1Fc1wBa4WxhBHjH/SF9esS4if/MI1H/RbPnCCfdTecabZYYn8j/UOv5Xc3Lse137Hf2vvqKuxcewT0y/tr/OK1Ydcex9a15DQVFiyjj41Lr7PXxOp66kjomwmogcNnx8/THYOBIPUQQSCCCrX6UaYYjovp1YdLsFo5Kax47SCkpWyv55H9Zc+R7thu973Pe4gAFzjsAOpBliIiAiIgIiICIiAiIgIiICIiAiIgIiICIiAiIgIiICIiAiIgIiICIsD1wzW7YJprc7rjJgORV0lPZrC2ZnSMNzrJmU1M5zNxzsZJK2R43HeRvJLQC4BEWsmud4vOUzYRiQyW24PZa11BmOZWOhkqpoapnI51tpuiDpY+p4bPVxsd0PfMa6OUF8WOtm0i1Bhx3QLRWssdRiVzjlveVPs1Q2QPt0Do2upp5Gu5zPVzujZKZCZHRx1If3zgVNmB4ba9PsPtWG2d0j6a104i6aVxdLUSEl0k0jjuXSSSOfI5xO5c9xPhUSWDSfTDVjVPVHLs30+x6/Cju9Bj1BLcbdFUPjFJQxzSSxue0uid09dPGS3l36LfrBBIZRrTFFBV6YQQRtjjjzmgYxjAA1rRS1QAAHgC4NeLY/GqWh12sMDhesEa+atEA+qXKyOINbROH8fvWiaNp8E0UZHhIOCaw8PulNrrtPI7VY7jQR1maUdNLHSX64QsEZp6kkNaycBh3aNi0AjcgHYneRm8MugbiTcdLLHdzseU3mE3LoyRsXM7ZMnI4jwubs4+2UEXZLqNgdrzKoybhPyOG+6h1sPTV+PY5SOuFmvrGnYNuL4i2lop+Z7Q2rkljkbsGu6Rm8ZtJplqNY9UsThyiyxzUz2zS0Nxt9SA2pttdC4snpJ2gnlkjeCOrcOHK9pc1zXGKuGlkdv0cs+KMiji+g+or8U5GMDe9ttZNRscQOrd0cDHk+3z7+2ueknj004hLZVRVFPT2bVaGS3VkDjy73yjgdLTzN69uaSkiqI39RLugg6+92ITyiIgIiICIiAiIgIiICIiAiIgIiICotxTTUWJdkT4cM3yWaOjtFbaL3Z6erldyRtrHQTMaxzjs0bmqiaOvwv8HgV6VH2tWgWknENi8eIavYbTX6308pnpi+SSGallLS3niljc17DsevY7HYbg7IO+x7ZGh7HBzXDcEHcEeNfSrGzsTHCPG0MZSZm1rRsAMjlAA8XgX73JvhK/m+a/KOb9iCzaKsncm+Er+b5r8o5v2J3JvhK/m+a/KOb9iCzaKsncm+Er+b5r8o5v2J3JvhK/m+a/KOb9iCzap12VC5293DIzCxWRerWVZFbaG00fNvLUytlD3crR1kADrO2wLmjwuG+Vdyb4Sv5vmvyjm/Ysz0l7HVwr6OZpQ6hY/hVbdL/AGqQTW6rvdylrRRyj62SONx6Pnae+a4tJa4BzS0gFBZKkg7VpYabn5uhjbHzbbb7DbfZcyIgIiICIiAiIgIiICIiAiIgIiICIiAiIgIiICIiAiIgIiICIiAiIgIiICgniovddZanSR9vxi55DJNnzSbZbpaWKoqOjst0laGOqpoYdw+NjyHStJa123N9aZ2UOcU9VQ49p7a9R7hWQUtPgmR23IKiWaVrGtpGyGCscNzs5wpKipc1vhLmgDc7BB4f03dQP/C3qf8ApDGP/u6jrRHVHOKa05VPDw36i18lXml+mmfT12OhsTxWyMER6S6MJexrGNcQC3mBDXOaA4zWzVXS+RoezUjFnNcNwReKcgjx/XqNdG9StOrXe9TLFVZ7j0Xa2Z1FXA59zhayaGrpKWpD2Hm5XDnlkadvA5jt+tBj2sOqWcVddp46o4b9RaI0+aUc0YnrsdJqHinqQImdHdHbPO5IL+VuzTu4HYGRfpu6gf8Ahb1P/SGMf/d1jmtGpGndVX6bmmz3HJRBnFFLKWXSB3IwU1UC52zuobkdZ6usKSvpp6Y+UbF/0vT+mghLRjVLOKBucUlJw36i1sQzS6TAU9djoFO+Uslkid0l0aC8PkeSWFzd3dTt9w31dQ9RMxvNz0/bW6D5zjbqfPbAYrlc62xPgi6WrbTygiluM0xJgnmHeRu8J32bzEd3QPUnTo4rfb7U59jkPq9l1/uULZLrA1zqY3CaOnk2LtwHwxRPG/WA8Dq22HsZFluIaj6s6a6d47ldnuLobnUZZXCjr4p3Ngt8W0bNmuOznVNRTuG/8WGXYHYloWLREQEREBERAREQEREBERAREQEREBERAREQEREBERAREQEREBERAREQEREBERAREQEREBERAREQEREBERAREQEREBERAREQEREBERAUFcTj8dbftIfovNr9RRmFW6qF0cwUfN6hXNsXSGTvB9UcwNJ/jOG3WQp1XUulptV7on229Wykr6SXbngqoWyxu++1wIKDVjr2/se30H0sWszdLRqgDy3AabduGjE7ZiJA40g2B5PCJ+/5vHsFXj/q3/8A3L/F1uiybQLRXL7DXY3fNLsZkorhC6GXorZDDK0HwOjkY0PjeD1te0hzSAQQQoLz3hMvdJjVTiWN47i+a2OfZ9NNXxwWrIrXLG8SQyQVzIHw1JY9jS0TRscdiJJJQ4hTE2UzTfpa0f8Aq3//AHL/ABdP+rf/APcv8XV6Kyy6i1lnw2lz3gqvEV7x3JY6y41VmtVlnp7nRRRzRh4bDVHkkkMkZMR7wEE8/LttkFg0n1T1IzuTMLvwoYxidBaOkhxu35JWW5lJGJAGvuFRHQ9sSVFUWlzGQObEyJvPtK90pcxdHE75UYwBvYu35dQDLTVepW8hn7YN6Ee4jcW83R999dy+D29t+rdXlLuFCbEMHj4eBpy5zc8xR1K3HhS9tja80nTFwZ9W5uia/nLu+5AS7q3U14Jwn6dWK8DMc9tlly/JTB0LJH2KmpLZQAnvu0qFoc2Iu8BkkfNNtu3peUlqk+1aeYBY6+K62TB8ft9bBzdFU0tsgilZu0tPK9rQRuCQdj4CQkzdVEWZAiIoSIiICIiAiIgIiICIiAiIgIiICIiAiIgIiICIiAiIgIiICIiAiIgIiICIiAiIgIiICIiAiIgIiICIiAiIgIiICIiAiIgIiIC8q9ZXi+N1VsosiyS1WuovdWKC2Q1tZHA+tqSCRDC15BlkIBPI3c7A9S9VVn4zcUr8yuGmFoszuS7w3m53G1SdW7K+ltVTUUxBIO31WJnX4t0FgZMwxKHIn4fNlNoZfmUJujrW6uiFW2jDuQ1Bh5ucRc3e8+3Lv1b7rzsH1T0x1NZWS6baj4vljLe5jKt1jvFPXinc7flEhhe7kJ5Xbb7b7HxKklNU47rdld71cyuwZLJYtUdP8pY2mtMHPdW2KCotlLD0MTh1u72oqAzZ2/TO71xPKZH0szOvvmqVMMAzDTTXC9WbDJ6SiyWzzTWZlug7ag5KK7TUb6yldJM0Okj5KaJzXU0vLC1sjiwLWXbILDYXUTL5e6C3OudWygohV1LITU1LwSyGPmI55HBrtmN3J2Ow6l9Q3yyVF4qcdgvFDJdaOCKqqaFlQw1EMMhcI5Hxg8zWOMbw1xGxLHbeAqqOslHq/rlm8+IY5g2JS3bT7HW1NY6bLKqGltWRVj2zUktJOy3vfUywRUrXbPjg6qrbfZxXJgmv+mtDqzV626gZdacRsWeadWN9uqLzVspIpaykqa0VtEySQhjqiF8zA6Fri/rHe+FBOt84iuH3GJaaHJdddPLTJWwCqpmV2T0MDpoS5zRIwPlHMzmY9vMOrdrh7RWS43nuDZkGnD80sV956SK4N9TbjDVc1LK57Ypx0bjvG90cga/60ljgCdiqt+p1ztXDBoJSXi11luqznWNzvpayF0M8TZLg6RofG7vmO5XtJaQCN9iAVldZbtUbhxgZ0NNcxxawuZg+O9tm+Y3UXYSg1Vx5ejENdS9Ht32+/PvuPBt1hYu0Xi0ZBboLxYbrR3KgqQXQ1VJO2aGUAkEte0lrusEdR8IK6JzXDRejjZy2zeq7ahtGaDt+LtkTuhM7Yui5ubnMLXSBu25Y0u22G6r5w/5lqPg/DpiN9OC2m/YtabBV110q6C7TsvD5IpKhz46S2mmdHLuWt5Q6sYe+PhLRzYNPkOP5NWavcROF3SjvNgxTMMbyWhvFBIKinngordDHcmxSxkteW001RG7YkBxLT1ggBbd+oGBx0F2ukmbWBtFYas0F1qTcoRFQVQLQYJ3820Um8jByPId37errCxi18SPDvfL3T4zZde9ObheKuoFJT2+lymhlqZpydhGyJspc55PVygb7qt+OYBdLXlOGYbVxFn04ZbVm9/ZJ7ddQ1M1wrAQdx19JQQ+EktYAT1AmaMT9mHqL+I2NedXJBNyIiAiIgIiICIiAiIgIiICIiAiIgIiICIiAiIgIiICIiAiIgIiICIiAiIgIiICIiAiIgIiICIiAiIgIiICIiAiIgIiICIiAiIgIiICIiAiIgIiICIiAiIg//9k=	96	\N	2026-07-21 11:38:47.140213	christians	2026-07-21 11:37:53.927	christians	2026-07-21 11:40:35.144	2026-07-21 11:40:35.147	2999-12-31 23:59:59	0912345670	Praderas
141	1	1	1725544335	Javier12	Prueba12	1995-05-18	1	1	2026-04-10	\N	1250.50	1	1	4	1	5	1	1	1	17	\N	1	1	0.00	+593999999999	christian.op@plataformawebtthh.com	1	\N	data:image/png;base64,iVBORw0KGgoAAAANSUhEUgAA	57	\N	2026-04-18 08:53:38.685398	christians	2026-04-12 20:36:34.875	christians	2026-07-21 09:03:54.795	2026-04-18 08:53:38.677	2026-07-21 09:03:54.795	\N	\N
\.


--
-- TOC entry 6247 (class 0 OID 41666)
-- Dependencies: 233
-- Data for Name: ge_dia_semana; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.ge_dia_semana (id_gedse, id_sicom, id_sisuc, nombre_gedse, numero_dia_gedse, es_laboral_gedse, usu_creacion, fecha_creacion, usu_modificacion, fecha_modificacion, fecha_desde, fecha_hasta) FROM stdin;
1	1	1	LUNES	1	t	sergio.dev	2026-05-31 08:50:47.841343	\N	\N	2026-05-31 08:50:47.841343	2999-12-31 23:59:59
2	1	1	MARTES	2	t	sergio.dev	2026-05-31 08:50:47.841343	\N	\N	2026-05-31 08:50:47.841343	2999-12-31 23:59:59
3	1	1	MIÉRCOLES	3	t	sergio.dev	2026-05-31 08:50:47.841343	\N	\N	2026-05-31 08:50:47.841343	2999-12-31 23:59:59
4	1	1	JUEVES	4	t	sergio.dev	2026-05-31 08:50:47.841343	\N	\N	2026-05-31 08:50:47.841343	2999-12-31 23:59:59
5	1	1	VIERNES	5	t	sergio.dev	2026-05-31 08:50:47.841343	\N	\N	2026-05-31 08:50:47.841343	2999-12-31 23:59:59
6	1	1	SÁBADO	6	f	admin.tthh	2026-05-31 08:50:47.841343	\N	\N	2026-05-31 08:50:47.841343	2999-12-31 23:59:59
7	1	1	DOMINGO	7	f	admin.tthh	2026-05-31 08:50:47.841343	\N	\N	2026-05-31 08:50:47.841343	2999-12-31 23:59:59
\.


--
-- TOC entry 6248 (class 0 OID 41685)
-- Dependencies: 234
-- Data for Name: ge_estado_civil; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.ge_estado_civil (id_geeci, id_sicom, id_sisuc, nombre_geeci, codigo_geeci, activo_geeci, usu_creacion, fecha_creacion, usu_modificacion, fecha_modificacion, fecha_desde, fecha_hasta) FROM stdin;
1	1	1	SOLTERO/A	S	t	ADMIN_SISTEMA	2026-04-06 19:55:33.252533	\N	\N	2026-04-06 19:55:33.252533	2999-12-31 23:59:59
2	1	1	CASADO/A	C	t	ADMIN_SISTEMA	2026-04-06 19:55:33.252533	\N	\N	2026-04-06 19:55:33.252533	2999-12-31 23:59:59
3	1	1	DIVORCIADO/A	D	t	ADMIN_SISTEMA	2026-04-06 19:55:33.252533	\N	\N	2026-04-06 19:55:33.252533	2999-12-31 23:59:59
4	1	1	VIUDO/A	V	t	ADMIN_SISTEMA	2026-04-06 19:55:33.252533	\N	\N	2026-04-06 19:55:33.252533	2999-12-31 23:59:59
5	1	1	UNIÓN DE HECHO	UL	t	ADMIN_SISTEMA	2026-04-06 19:55:33.252533	\N	\N	2026-04-06 19:55:33.252533	2999-12-31 23:59:59
\.


--
-- TOC entry 6249 (class 0 OID 41702)
-- Dependencies: 235
-- Data for Name: ge_forma_pago; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.ge_forma_pago (id_gefpg, id_sicom, id_sisuc, nombre_gefpg, codigo_gefpg, requiere_banco_gefpg, genera_archivo_gefpg, activo_gefpg, usu_creacion, fecha_creacion, usu_modificacion, fecha_modificacion, fecha_desde, fecha_hasta) FROM stdin;
1	1	1	TRANSFERENCIA BANCARIA	TRA	t	t	t	ADMIN_SISTEMA	2026-04-06 20:03:52.445489	\N	\N	2026-04-06 20:03:52.445489	2999-12-31 23:59:59
2	1	1	EFECTIVO	EFE	f	f	t	ADMIN_SISTEMA	2026-04-06 20:03:52.445489	\N	\N	2026-04-06 20:03:52.445489	2999-12-31 23:59:59
3	1	1	CHEQUE	CHQ	f	f	t	ADMIN_SISTEMA	2026-04-06 20:03:52.445489	\N	\N	2026-04-06 20:03:52.445489	2999-12-31 23:59:59
4	1	1	OTROS	OTR	f	f	t	ADMIN_SISTEMA	2026-04-06 20:03:52.445489	\N	\N	2026-04-06 20:03:52.445489	2999-12-31 23:59:59
\.


--
-- TOC entry 6250 (class 0 OID 41721)
-- Dependencies: 236
-- Data for Name: ge_genero; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.ge_genero (id_gegen, id_sicom, id_sisuc, nombre_gegen, codigo_gegen, activo_gegen, usu_creacion, fecha_creacion, usu_modificacion, fecha_modificacion, fecha_desde, fecha_hasta) FROM stdin;
1	1	1	MASCULINO	M	t	ADMIN_SISTEMA	2026-04-06 19:50:33.793312	\N	\N	2026-04-06 19:50:33.793312	2999-12-31 23:59:59
2	1	1	FEMENINO	F	t	ADMIN_SISTEMA	2026-04-06 19:50:33.793312	\N	\N	2026-04-06 19:50:33.793312	2999-12-31 23:59:59
\.


--
-- TOC entry 6251 (class 0 OID 41738)
-- Dependencies: 237
-- Data for Name: ge_lugar_geograf; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.ge_lugar_geograf (id_gelge, id_sicom, id_lugar_id_gelge, nombre_gelge, codigo_gelge, nivel_gelge, usu_creacion, fecha_creacion, usu_modificacion, fecha_modificacion, fecha_desde, fecha_hasta, id_sisuc) FROM stdin;
1	1	\N	ECUADOR	EC	1	ADMIN	2026-04-06 19:39:15.424522	\N	\N	2026-04-06 19:39:15.424522	2999-12-31 23:59:59	\N
2	1	1	GUAYAS	09	2	ADMIN	2026-04-06 19:39:15.424522	\N	\N	2026-04-06 19:39:15.424522	2999-12-31 23:59:59	\N
3	1	2	GUAYAQUIL	0901	3	ADMIN	2026-04-06 19:39:15.424522	\N	\N	2026-04-06 19:39:15.424522	2999-12-31 23:59:59	\N
4	1	1	PICHINCHA	17	2	ADMIN	2026-04-06 19:45:15.476524	\N	\N	2026-04-06 19:45:15.476524	2999-12-31 23:59:59	\N
6	1	1	AZUAY	01	2	ADMIN	2026-04-06 19:45:25.566146	\N	\N	2026-04-06 19:45:25.566146	2999-12-31 23:59:59	\N
8	1	1	MANABÍ	13	2	ADMIN	2026-04-06 19:45:25.566146	\N	\N	2026-04-06 19:45:25.566146	2999-12-31 23:59:59	\N
10	1	2	SAMBORONDÓN	0916	3	ADMIN	2026-04-06 19:45:43.767804	\N	\N	2026-04-06 19:45:43.767804	2999-12-31 23:59:59	\N
11	1	2	DURÁN	0907	3	ADMIN	2026-04-06 19:45:43.767804	\N	\N	2026-04-06 19:45:43.767804	2999-12-31 23:59:59	\N
5	1	4	QUITO	1701	3	ADMIN	2026-04-06 19:45:43.767804	\N	\N	2026-04-06 19:45:43.767804	2999-12-31 23:59:59	\N
7	1	6	CUENCA	0101	3	ADMIN	2026-04-06 19:45:43.767804	\N	\N	2026-04-06 19:45:43.767804	2999-12-31 23:59:59	\N
9	1	8	MANTA	1308	3	ADMIN	2026-04-06 19:45:43.767804	\N	\N	2026-04-06 19:45:43.767804	2999-12-31 23:59:59	\N
\.


--
-- TOC entry 6365 (class 0 OID 57445)
-- Dependencies: 351
-- Data for Name: no_acumulado_provision; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.no_acumulado_provision (id_noacp, id_gecon, id_sicom, anio_noacp, decimo_tercero_noacp, decimo_cuarto_noacp, fondo_reserva_noacp, fecha_desde, fecha_hasta, usu_creacion, fecha_creacion, usu_modificacion, fecha_modificacion) FROM stdin;
69	141	1	2026	150.00	39.17	149.94	2026-07-21 16:27:41.535	2999-12-31 23:59:59	christians	2026-07-21 16:27:39.667	\N	\N
70	441	1	2026	104.21	39.17	104.17	2026-07-21 16:27:41.559	2999-12-31 23:59:59	christians	2026-07-21 16:27:39.667	\N	\N
71	505	1	2026	100.00	39.17	99.96	2026-07-21 16:27:41.567	2999-12-31 23:59:59	christians	2026-07-21 16:27:39.667	\N	\N
72	507	1	2026	208.33	39.17	208.25	2026-07-21 16:27:41.575	2999-12-31 23:59:59	christians	2026-07-21 16:27:39.667	\N	\N
73	2	1	2026	458.33	39.17	458.15	2026-07-21 16:27:41.587	2999-12-31 23:59:59	christians	2026-07-21 16:27:39.667	\N	\N
74	506	1	2026	54.17	39.17	54.15	2026-07-21 16:27:41.597	2999-12-31 23:59:59	christians	2026-07-21 16:27:39.667	\N	\N
75	1	1	2026	208.33	39.17	208.25	2026-07-21 16:27:41.606	2999-12-31 23:59:59	christians	2026-07-21 16:27:39.667	\N	\N
76	511	1	2026	133.33	39.17	133.28	2026-07-21 16:27:41.613	2999-12-31 23:59:59	christians	2026-07-21 16:27:39.667	\N	\N
77	551	1	2026	91.67	39.17	91.63	2026-07-21 16:27:41.624	2999-12-31 23:59:59	christians	2026-07-21 16:27:39.667	\N	\N
78	421	1	2026	104.21	39.17	104.17	2026-07-21 16:27:41.637	2999-12-31 23:59:59	christians	2026-07-21 16:27:39.667	\N	\N
79	611	1	2026	125.00	39.17	124.95	2026-07-21 16:27:41.644	2999-12-31 23:59:59	christians	2026-07-21 16:27:39.667	\N	\N
80	632	1	2026	133.33	39.17	133.28	2026-07-21 16:27:41.651	2999-12-31 23:59:59	christians	2026-07-21 16:27:39.667	\N	\N
\.


--
-- TOC entry 6348 (class 0 OID 49315)
-- Dependencies: 334
-- Data for Name: no_asiento_nomina; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.no_asiento_nomina (id_noasi, id_sicom, fecha_hasta, id_nopro, id_cocas, estado_noasi, fecha_generacion) FROM stdin;
\.


--
-- TOC entry 6339 (class 0 OID 49162)
-- Dependencies: 325
-- Data for Name: no_cab_prestamo; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.no_cab_prestamo (id_nocpr, id_sicom, id_sisuc, id_gecon, id_norub, fecha_prestamo_nocpr, valor_prestamo_nocpr, numero_cuotas_nocpr, valor_cuota_nocpr, saldo_pendiente_nocpr, observacion_nocpr, estado_nocpr, usu_creacion, fecha_creacion, usu_modificacion, fecha_modificacion, fecha_desde, fecha_hasta, descontar_en_nomina_nocpr, estado_cobranza_nocpr, estado_aprobacion_nocpr, usuario_aprobacion_nocpr, fecha_aprobacion_nocpr, observacion_aprobacion_nocpr) FROM stdin;
151	1	1	507	102	2026-07-10	1800.00	18	100.00	1800.00	Actualización del préstamo	BOR	admin	2026-07-04 14:15:53.613	admin	2026-07-04 14:27:24.211	2026-07-04 14:15:53.679	2026-07-04 14:27:24.211	t	\N	PEN	\N	\N	\N
103	1	1	507	102	2026-07-03	1200.00	12	100.00	0.00	Préstamo de prueba	PAG	admin	2026-07-04 12:36:08.25	christians	2026-07-18 07:44:58.88	2026-07-18 07:44:58.88	2999-12-31 23:59:59	t	\N	APR	jefe.tthh	2026-07-04 15:30:24.898	Aprobado para pruebas
251	1	1	505	102	2026-07-08	1200.00	12	100.00	0.00	Actualización del préstamo	PAG	admin	2026-07-08 12:44:48.014	christians	2026-07-18 07:54:33.542	2026-07-18 07:54:33.542	2999-12-31 23:59:59	t	\N	APR	jefe.tthh	2026-07-08 14:51:26.661	Aprobado para pruebas
701	1	1	507	102	2026-07-18	2600.00	3	866.67	2600.00	ok	CAN	christians	2026-07-18 07:40:55.507	\N	\N	2026-07-18 09:09:33.843	2999-12-31 23:59:59	t	\N	REC	Admin	2026-07-18 09:09:33.843	Rechazado para pruebas
501	1	1	141	102	2026-07-16	1000.00	24	41.67	1000.00	creación del prestamo	CAN	christians	2026-07-16 22:24:47.602	\N	\N	2026-07-17 14:27:20.51	2999-12-31 23:59:59	t	\N	REC	christians	2026-07-17 14:27:20.51	
301	1	1	511	102	2026-07-13	3000.00	36	83.33	2250.03	Creación del préstamo	ACT	maiteg	2026-07-13 11:20:06.991	christians	2026-07-18 08:01:39.37	2026-07-18 08:01:39.37	2999-12-31 23:59:59	t	\N	APR	jefe.tthh	2026-07-13 11:28:08.774	Aprobado para pruebas
201	1	1	507	102	2026-07-10	1800.00	18	100.00	1700.00	Actualización del préstamo	CAN	admin	2026-07-04 18:07:45.396	christians	2026-07-18 08:31:59.14	2026-07-18 08:31:59.14	2999-12-31 23:59:59	t	\N	REC	christians	2026-07-18 08:31:36.785	
251	1	1	505	102	2026-07-10	1800.00	18	100.00	1800.00	Creación del préstamo	BOR	admin	2026-07-08 12:44:48.014	admin	2026-07-08 12:47:27.597	2026-07-08 12:44:48.084	2026-07-08 12:47:27.597	t	\N	PEN	\N	\N	\N
252	1	1	505	102	2026-07-08	1200.00	12	100.00	1200.00	Actualización del préstamo	BOR	admin	2026-07-08 12:46:22.822	admin	2026-07-08 14:43:37.072	2026-07-08 12:46:22.824	2026-07-08 14:43:37.072	t	\N	PEN	\N	\N	\N
301	1	1	511	102	2026-07-13	3000.00	36	83.33	3000.00	Creación del préstamo	BOR	maiteg	2026-07-13 11:20:06.991	maiteg	2026-07-13 11:22:44.076	2026-07-13 11:20:07.254	2026-07-13 11:22:44.076	t	\N	PEN	\N	\N	\N
752	1	1	141	102	2026-07-18	1000.00	12	83.33	1000.00	Creación del préstamo	CAN	maiteg	2026-07-18 09:27:18.938	\N	\N	2026-07-18 09:29:57.959	2999-12-31 23:59:59	t	\N	REC	Admin	2026-07-18 09:29:57.959	Rechazado para pruebas
651	1	1	141	102	2026-07-17	1500.00	3	500.00	0.00	prueba	PAG	christians	2026-07-17 16:33:16.729	christians	2026-07-17 16:34:45.744	2026-07-17 16:34:45.744	2999-12-31 23:59:59	t	\N	APR	christians	2026-07-17 16:33:29.799	
601	1	1	505	102	2026-07-17	2000.00	24	83.33	1916.67	pruebas	ACT	christians	2026-07-17 16:21:09.288	christians	2026-07-19 20:37:31.312	2026-07-19 20:37:31.312	2999-12-31 23:59:59	t	\N	APR	christians	2026-07-17 16:21:31.984	
802	1	1	1	303	2026-07-18	2500.00	12	208.33	2291.67	prestamos	ACT	christians	2026-07-18 09:58:19.172	christians	2026-07-19 20:37:31.356	2026-07-19 20:37:31.356	2999-12-31 23:59:59	t	\N	APR	christians	2026-07-18 09:58:55.89	
551	1	1	2	102	2026-07-17	1000.00	12	83.33	916.67	prestamo	ACT	pabloz	2026-07-17 14:32:58.377	christians	2026-07-19 20:37:31.382	2026-07-19 20:37:31.382	2999-12-31 23:59:59	t	\N	REC	christians	2026-07-18 07:39:58.15	
451	1	1	506	102	2026-07-16	3000.00	12	250.00	2750.00	pruebas	ACT	christians	2026-07-16 22:01:44.904	christians	2026-07-19 20:37:31.413	2026-07-19 20:37:31.413	2999-12-31 23:59:59	t	\N	REC	christians	2026-07-17 14:26:02.446	
351	1	1	511	102	2026-07-13	3000.00	36	83.33	3000.00	Creación del préstamo	CAN	maiteg	2026-07-16 11:13:43.194	\N	\N	2026-07-18 08:30:57.876	2999-12-31 23:59:59	t	\N	REC	christians	2026-07-18 08:30:57.87	
851	1	1	506	102	2026-07-19	3000.00	12	250.00	2750.00	ok	ACT	christians	2026-07-19 20:03:42.43	christians	2026-07-19 20:37:31.433	2026-07-19 20:37:31.433	2999-12-31 23:59:59	t	\N	APR	christians	2026-07-19 20:03:56.291	
151	1	1	507	102	2026-07-10	1800.00	18	100.00	1800.00	Actualización del préstamo	CAN	admin	2026-07-04 14:15:53.613	admin	2026-07-04 14:27:24.205	2026-07-18 09:05:08.499	2999-12-31 23:59:59	t	\N	REC	Admin	2026-07-18 09:05:08.499	Rechazado para pruebas
152	1	1	507	102	2026-07-10	1800.00	18	100.00	1800.00	Actualización del préstamo	CAN	admin	2026-07-04 14:30:12.656	\N	\N	2026-07-18 09:05:52.677	2999-12-31 23:59:59	t	\N	REC	Admin	2026-07-18 09:05:52.677	Rechazado para pruebas
252	1	1	505	102	2026-07-08	2000.00	18	111.11	2000.00	Actualización del préstamo	CAN	admin	2026-07-08 12:46:22.822	admin	2026-07-08 14:43:37.001	2026-07-18 09:06:48.773	2999-12-31 23:59:59	t	\N	REC	Admin	2026-07-18 09:06:48.773	Rechazado para pruebas
401	1	1	511	102	2026-07-13	3000.00	36	83.33	2500.02	Creación del préstamo	CAN	maiteg	2026-07-16 14:47:35.818	christians	2026-07-18 08:15:54.685	2026-07-18 08:15:54.685	2999-12-31 23:59:59	t	\N	REC	christians	2026-07-18 07:55:40.12	
801	1	1	141	105	2026-07-18	3000.00	12	250.00	3000.00	prestamos	CAN	christians	2026-07-18 09:54:48.397	\N	\N	2026-07-18 09:55:43.146	2999-12-31 23:59:59	t	\N	REC	christians	2026-07-18 09:55:43.146	
751	1	1	141	102	2026-07-18	1000.00	12	83.33	583.35	Creación del préstamo	ACT	maiteg	2026-07-18 09:27:01.127	christians	2026-07-18 16:18:43.262	2026-07-18 16:18:43.262	2999-12-31 23:59:59	t	\N	APR	Admin	2026-07-18 09:27:54.933	Aprobado para pruebas
\.


--
-- TOC entry 6252 (class 0 OID 41754)
-- Dependencies: 238
-- Data for Name: no_cab_rubr_fijo; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.no_cab_rubr_fijo (id_nocrf, id_sicom, id_sisuc, id_gecon, descripcion_nocrf, estado_nocrf, fecha_siste_nocrf, usu_creacion, fecha_creacion, usu_modificacion, fecha_modificacion, fecha_desde, fecha_hasta) FROM stdin;
1	1	1	1	RUBROS FIJOS MENSUALES - SERGIO DEV	ACT	2026-05-31	sergio.dev	2026-05-31 09:21:41.548864	\N	\N	2026-05-31 09:21:41.548864	2999-12-31 23:59:59
2	1	1	2	RUBROS FIJOS MENSUALES - CHRISTIAN OPERATIVO	ACT	2026-05-31	admin.tthh	2026-05-31 09:21:41.548864	\N	\N	2026-05-31 09:21:41.548864	2999-12-31 23:59:59
3	1	1	507	RUBROS FIJOS MENSUALES - RICARDO MANAGER	ACT	2026-05-31	admin.tthh	2026-05-31 09:21:41.548864	\N	\N	2026-05-31 09:21:41.548864	2999-12-31 23:59:59
\.


--
-- TOC entry 6253 (class 0 OID 41772)
-- Dependencies: 239
-- Data for Name: no_cabece_report; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.no_cabece_report (id_nocre, id_sicom, id_sisuc, nombre_nocre, descripcion_nocre, tipo_repor_nocre, estado_nocre, usu_creacion, fecha_creacion, usu_modificacion, fecha_modificacion, fecha_desde, fecha_hasta) FROM stdin;
1	1	1	ROL DE PAGOS INDIVIDUAL	Formato estándar del comprobante de pago mensual para el colaborador	ROL_IND	ACT	sergio.dev	2026-05-31 09:24:12.08558	\N	\N	2026-05-31 09:24:12.08558	2999-12-31 23:59:59
2	1	1	PLANILLA CONSOLIDADA DE NÓMINA	Reporte general de ingresos, egresos y netos a pagar de todos los colaboradores	NOMI_CON	ACT	sergio.dev	2026-05-31 09:24:12.08558	\N	\N	2026-05-31 09:24:12.08558	2999-12-31 23:59:59
3	1	1	ARCHIVO CASH MANAGEMENT BANCO	Estructura de datos para la generación del archivo plano de transferencias masivas	CASH_BAN	ACT	admin.tthh	2026-05-31 09:24:12.08558	\N	\N	2026-05-31 09:24:12.08558	2999-12-31 23:59:59
\.


--
-- TOC entry 6254 (class 0 OID 41789)
-- Dependencies: 240
-- Data for Name: no_cabecera_rol; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.no_cabecera_rol (id_nocro, id_sicom, id_sisuc, id_notro, id_noest, fecha_inici_nocro, fecha_final_nocro, total_ingresos_nocro, total_egresos_nocro, total_neto_nocro, cantidad_empleados_nocro, observacion_nocro, usu_creacion, fecha_creacion, usu_modificacion, fecha_modificacion, fecha_desde, fecha_hasta, id_noesr, id_cocom, estado_contable_nocro) FROM stdin;
81	1	1	1	1	2026-07-01	2026-07-31	23171.00	2667.62	20503.38	12	\N	christians	2026-07-21 16:27:20.154	\N	\N	2026-07-21 16:27:39.667	2999-12-31 23:59:59	3	17	C
\.


--
-- TOC entry 6340 (class 0 OID 49207)
-- Dependencies: 326
-- Data for Name: no_det_prestamo; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.no_det_prestamo (id_nodpr, id_sicom, id_sisuc, id_nocpr, numero_cuota_nodpr, fecha_vencimiento_nodpr, valor_cuota_nodpr, valor_pagado_nodpr, saldo_nodpr, fecha_pago_nodpr, observacion_nodpr, estado_nodpr, usu_creacion, fecha_creacion, usu_modificacion, fecha_modificacion, fecha_desde, fecha_hasta, id_nodrr, id_nocro_proceso) FROM stdin;
1	1	1	103	1	2026-08-03	100.00	100.00	0.00	2026-07-04	\N	PAG	jefe.tthh	2026-07-04 15:30:25.063	admin	2026-07-04 16:56:09.39	2026-07-04 16:56:09.39	2999-12-31 23:59:59	\N	\N
2	1	1	103	2	2026-09-03	100.00	100.00	0.00	2026-07-04	\N	PAG	jefe.tthh	2026-07-04 15:30:25.066	admin	2026-07-04 17:24:39.124	2026-07-04 17:24:39.125	2999-12-31 23:59:59	\N	\N
3	1	1	103	3	2026-10-03	100.00	100.00	0.00	2026-07-04	\N	PAG	jefe.tthh	2026-07-04 15:30:25.067	admin	2026-07-04 17:35:20.934	2026-07-04 17:35:20.935	2999-12-31 23:59:59	\N	\N
4	1	1	103	4	2026-11-03	100.00	100.00	0.00	2026-07-04	null | Pago registrado por: admin	PAG	jefe.tthh	2026-07-04 15:30:25.068	admin	2026-07-04 17:48:00.59	2026-07-04 17:48:00.59	2999-12-31 23:59:59	\N	\N
5	1	1	103	5	2026-12-03	100.00	100.00	0.00	2026-07-04	Pago Total | Pago registrado por: admin	PAG	jefe.tthh	2026-07-04 15:30:25.072	admin	2026-07-04 17:51:57.764	2026-07-04 17:51:57.764	2999-12-31 23:59:59	\N	\N
6	1	1	103	6	2027-01-03	100.00	101.00	0.00	2026-07-04	Pago Total | Pago registrado por: admin	PAG	jefe.tthh	2026-07-04 15:30:25.075	admin	2026-07-04 17:52:36.988	2026-07-04 17:52:36.988	2999-12-31 23:59:59	\N	\N
7	1	1	103	7	2027-02-03	100.00	100.00	0.00	2026-07-04	Descuento automático liquidación #1 | Pago registrado por: admin	PAG	jefe.tthh	2026-07-04 15:30:25.076	admin	2026-07-04 18:59:26.855	2026-07-04 18:59:26.855	2999-12-31 23:59:59	\N	\N
8	1	1	103	8	2027-03-03	100.00	100.00	0.00	2026-07-04	Descuento automático liquidación #1 | Pago registrado por: admin	PAG	jefe.tthh	2026-07-04 15:30:25.079	admin	2026-07-04 18:59:26.952	2026-07-04 18:59:26.952	2999-12-31 23:59:59	\N	\N
9	1	1	103	9	2027-04-03	100.00	100.00	0.00	2026-07-04	Descuento automático liquidación #1 | Pago registrado por: admin	PAG	jefe.tthh	2026-07-04 15:30:25.08	admin	2026-07-04 18:59:27.013	2026-07-04 18:59:27.013	2999-12-31 23:59:59	\N	\N
10	1	1	103	10	2027-05-03	100.00	100.00	0.00	2026-07-04	Descuento automático liquidación #1 | Pago registrado por: admin	PAG	jefe.tthh	2026-07-04 15:30:25.082	admin	2026-07-04 18:59:27.042	2026-07-04 18:59:27.042	2999-12-31 23:59:59	\N	\N
11	1	1	103	11	2027-06-03	100.00	100.00	0.00	2026-07-04	Descuento automático liquidación #1 | Pago registrado por: admin	PAG	jefe.tthh	2026-07-04 15:30:25.085	admin	2026-07-04 18:59:27.075	2026-07-04 18:59:27.075	2999-12-31 23:59:59	\N	\N
101	1	1	251	1	2026-08-08	100.00	100.00	0.00	2026-07-08	Pago Final | Pago registrado por: admin	PAG	jefe.tthh	2026-07-08 14:51:26.725	admin	2026-07-08 14:56:31.116	2026-07-08 14:56:31.116	2999-12-31 23:59:59	\N	\N
102	1	1	251	2	2026-09-08	100.00	100.00	0.00	2026-07-08	Pago Final | Pago registrado por: admin	PAG	jefe.tthh	2026-07-08 14:51:26.731	admin	2026-07-08 14:58:16.956	2026-07-08 14:58:16.956	2999-12-31 23:59:59	\N	\N
201	1	1	301	1	2026-08-13	83.33	83.33	0.00	2026-07-13	Pago Cuota | Pago registrado por: pabloz	PAG	jefe.tthh	2026-07-13 11:28:08.803	pabloz	2026-07-13 11:31:10.178	2026-07-13 11:31:10.179	2999-12-31 23:59:59	\N	\N
103	1	1	251	3	2026-10-08	100.00	100.00	0.00	2026-07-08	Descuento automático liquidación #1 | Pago registrado por: admin	PAG	jefe.tthh	2026-07-08 14:51:26.731	admin	2026-07-08 15:06:27.727	2026-07-08 15:06:27.727	2999-12-31 23:59:59	\N	\N
104	1	1	251	4	2026-11-08	100.00	100.00	0.00	2026-07-08	Descuento automático liquidación #1 | Pago registrado por: admin	PAG	jefe.tthh	2026-07-08 14:51:26.731	admin	2026-07-08 15:06:27.754	2026-07-08 15:06:27.754	2999-12-31 23:59:59	\N	\N
105	1	1	251	5	2026-12-08	100.00	100.00	0.00	2026-07-08	Descuento automático liquidación #1 | Pago registrado por: admin	PAG	jefe.tthh	2026-07-08 14:51:26.731	admin	2026-07-08 15:06:27.781	2026-07-08 15:06:27.781	2999-12-31 23:59:59	\N	\N
106	1	1	251	6	2027-01-08	100.00	100.00	0.00	2026-07-08	Descuento automático liquidación #1 | Pago registrado por: admin	PAG	jefe.tthh	2026-07-08 14:51:26.737	admin	2026-07-08 15:06:27.797	2026-07-08 15:06:27.797	2999-12-31 23:59:59	\N	\N
107	1	1	251	7	2027-02-08	100.00	100.00	0.00	2026-07-08	Descuento automático liquidación #1 | Pago registrado por: admin	PAG	jefe.tthh	2026-07-08 14:51:26.738	admin	2026-07-08 15:06:27.818	2026-07-08 15:06:27.818	2999-12-31 23:59:59	\N	\N
109	1	1	251	9	2027-04-08	100.00	100.00	0.00	2026-07-18	total | Pago registrado por: christians	PAG	jefe.tthh	2026-07-08 14:51:26.738	christians	2026-07-18 07:42:55.959	2026-07-18 07:42:55.959	2999-12-31 23:59:59	\N	\N
210	1	1	301	10	2027-05-13	83.33	0.00	83.33	\N	\N	PEN	jefe.tthh	2026-07-13 11:28:08.816	\N	\N	2026-07-13 11:28:08.816	2999-12-31 23:59:59	\N	\N
211	1	1	301	11	2027-06-13	83.33	0.00	83.33	\N	\N	PEN	jefe.tthh	2026-07-13 11:28:08.821	\N	\N	2026-07-13 11:28:08.821	2999-12-31 23:59:59	\N	\N
212	1	1	301	12	2027-07-13	83.33	0.00	83.33	\N	\N	PEN	jefe.tthh	2026-07-13 11:28:08.823	\N	\N	2026-07-13 11:28:08.823	2999-12-31 23:59:59	\N	\N
213	1	1	301	13	2027-08-13	83.33	0.00	83.33	\N	\N	PEN	jefe.tthh	2026-07-13 11:28:08.823	\N	\N	2026-07-13 11:28:08.823	2999-12-31 23:59:59	\N	\N
214	1	1	301	14	2027-09-13	83.33	0.00	83.33	\N	\N	PEN	jefe.tthh	2026-07-13 11:28:08.823	\N	\N	2026-07-13 11:28:08.823	2999-12-31 23:59:59	\N	\N
215	1	1	301	15	2027-10-13	83.33	0.00	83.33	\N	\N	PEN	jefe.tthh	2026-07-13 11:28:08.827	\N	\N	2026-07-13 11:28:08.827	2999-12-31 23:59:59	\N	\N
216	1	1	301	16	2027-11-13	83.33	0.00	83.33	\N	\N	PEN	jefe.tthh	2026-07-13 11:28:08.83	\N	\N	2026-07-13 11:28:08.83	2999-12-31 23:59:59	\N	\N
217	1	1	301	17	2027-12-13	83.33	0.00	83.33	\N	\N	PEN	jefe.tthh	2026-07-13 11:28:08.83	\N	\N	2026-07-13 11:28:08.83	2999-12-31 23:59:59	\N	\N
218	1	1	301	18	2028-01-13	83.33	0.00	83.33	\N	\N	PEN	jefe.tthh	2026-07-13 11:28:08.83	\N	\N	2026-07-13 11:28:08.83	2999-12-31 23:59:59	\N	\N
219	1	1	301	19	2028-02-13	83.33	0.00	83.33	\N	\N	PEN	jefe.tthh	2026-07-13 11:28:08.836	\N	\N	2026-07-13 11:28:08.836	2999-12-31 23:59:59	\N	\N
220	1	1	301	20	2028-03-13	83.33	0.00	83.33	\N	\N	PEN	jefe.tthh	2026-07-13 11:28:08.837	\N	\N	2026-07-13 11:28:08.837	2999-12-31 23:59:59	\N	\N
221	1	1	301	21	2028-04-13	83.33	0.00	83.33	\N	\N	PEN	jefe.tthh	2026-07-13 11:28:08.837	\N	\N	2026-07-13 11:28:08.837	2999-12-31 23:59:59	\N	\N
222	1	1	301	22	2028-05-13	83.33	0.00	83.33	\N	\N	PEN	jefe.tthh	2026-07-13 11:28:08.837	\N	\N	2026-07-13 11:28:08.837	2999-12-31 23:59:59	\N	\N
223	1	1	301	23	2028-06-13	83.33	0.00	83.33	\N	\N	PEN	jefe.tthh	2026-07-13 11:28:08.837	\N	\N	2026-07-13 11:28:08.837	2999-12-31 23:59:59	\N	\N
224	1	1	301	24	2028-07-13	83.33	0.00	83.33	\N	\N	PEN	jefe.tthh	2026-07-13 11:28:08.844	\N	\N	2026-07-13 11:28:08.844	2999-12-31 23:59:59	\N	\N
202	1	1	301	2	2026-09-13	83.33	83.33	0.00	2026-07-17	cuota total | Pago registrado por: christians	PAG	jefe.tthh	2026-07-13 11:28:08.805	christians	2026-07-17 12:01:12.061	2026-07-17 12:01:12.061	2999-12-31 23:59:59	\N	\N
204	1	1	301	4	2026-11-13	83.33	83.33	0.00	2026-07-17	total | Pago registrado por: christians	PAG	jefe.tthh	2026-07-13 11:28:08.808	christians	2026-07-17 12:26:49.578	2026-07-17 12:26:49.578	2999-12-31 23:59:59	\N	\N
203	1	1	301	3	2026-10-13	83.33	83.33	0.00	2026-07-17	diferencia | Pago registrado por: christians	PAG	jefe.tthh	2026-07-13 11:28:08.807	christians	2026-07-17 12:25:49.13	2026-07-17 12:25:49.13	2999-12-31 23:59:59	\N	\N
205	1	1	301	5	2026-12-13	83.33	83.33	0.00	2026-07-17	total | Pago registrado por: christians	PAG	jefe.tthh	2026-07-13 11:28:08.809	christians	2026-07-17 12:27:24.176	2026-07-17 12:27:24.176	2999-12-31 23:59:59	\N	\N
207	1	1	301	7	2027-02-13	83.33	83.33	0.00	2026-07-17	ok | Pago registrado por: christians	PAG	jefe.tthh	2026-07-13 11:28:08.812	christians	2026-07-17 14:10:45.191	2026-07-17 14:10:45.191	2999-12-31 23:59:59	\N	\N
108	1	1	251	8	2027-03-08	100.00	100.00	0.00	2026-07-18	total | Pago registrado por: christians	PAG	jefe.tthh	2026-07-08 14:51:26.738	christians	2026-07-18 07:42:13.69	2026-07-18 07:42:13.69	2999-12-31 23:59:59	\N	\N
206	1	1	301	6	2027-01-13	83.33	83.33	0.00	2026-07-17	ok | Pago registrado por: christians	PAG	jefe.tthh	2026-07-13 11:28:08.812	christians	2026-07-17 14:05:23.705	2026-07-17 14:05:23.705	2999-12-31 23:59:59	\N	\N
12	1	1	103	12	2027-07-03	100.00	100.00	0.00	2026-07-18	ok | Pago registrado por: christians	PAG	jefe.tthh	2026-07-04 15:30:25.087	christians	2026-07-18 07:44:58.863	2026-07-18 07:44:58.87	2999-12-31 23:59:59	\N	\N
111	1	1	251	11	2027-06-08	100.00	100.00	0.00	2026-07-18	ok | Pago registrado por: christians	PAG	jefe.tthh	2026-07-08 14:51:26.738	christians	2026-07-18 07:52:23.555	2026-07-18 07:52:23.555	2999-12-31 23:59:59	\N	\N
208	1	1	301	8	2027-03-13	83.33	83.33	0.00	2026-07-18	ok | Pago registrado por: christians	PAG	jefe.tthh	2026-07-13 11:28:08.815	christians	2026-07-18 07:56:10.485	2026-07-18 07:56:10.485	2999-12-31 23:59:59	\N	\N
209	1	1	301	9	2027-04-13	83.33	83.33	0.00	2026-07-18	ok | Pago registrado por: christians	PAG	jefe.tthh	2026-07-13 11:28:08.816	christians	2026-07-18 08:01:39.357	2026-07-18 08:01:39.357	2999-12-31 23:59:59	\N	\N
225	1	1	301	25	2028-08-13	83.33	0.00	83.33	\N	\N	PEN	jefe.tthh	2026-07-13 11:28:08.844	\N	\N	2026-07-13 11:28:08.844	2999-12-31 23:59:59	\N	\N
226	1	1	301	26	2028-09-13	83.33	0.00	83.33	\N	\N	PEN	jefe.tthh	2026-07-13 11:28:08.844	\N	\N	2026-07-13 11:28:08.844	2999-12-31 23:59:59	\N	\N
227	1	1	301	27	2028-10-13	83.33	0.00	83.33	\N	\N	PEN	jefe.tthh	2026-07-13 11:28:08.844	\N	\N	2026-07-13 11:28:08.844	2999-12-31 23:59:59	\N	\N
228	1	1	301	28	2028-11-13	83.33	0.00	83.33	\N	\N	PEN	jefe.tthh	2026-07-13 11:28:08.85	\N	\N	2026-07-13 11:28:08.85	2999-12-31 23:59:59	\N	\N
229	1	1	301	29	2028-12-13	83.33	0.00	83.33	\N	\N	PEN	jefe.tthh	2026-07-13 11:28:08.851	\N	\N	2026-07-13 11:28:08.851	2999-12-31 23:59:59	\N	\N
230	1	1	301	30	2029-01-13	83.33	0.00	83.33	\N	\N	PEN	jefe.tthh	2026-07-13 11:28:08.851	\N	\N	2026-07-13 11:28:08.851	2999-12-31 23:59:59	\N	\N
231	1	1	301	31	2029-02-13	83.33	0.00	83.33	\N	\N	PEN	jefe.tthh	2026-07-13 11:28:08.851	\N	\N	2026-07-13 11:28:08.851	2999-12-31 23:59:59	\N	\N
232	1	1	301	32	2029-03-13	83.33	0.00	83.33	\N	\N	PEN	jefe.tthh	2026-07-13 11:28:08.851	\N	\N	2026-07-13 11:28:08.851	2999-12-31 23:59:59	\N	\N
233	1	1	301	33	2029-04-13	83.33	0.00	83.33	\N	\N	PEN	jefe.tthh	2026-07-13 11:28:08.858	\N	\N	2026-07-13 11:28:08.858	2999-12-31 23:59:59	\N	\N
234	1	1	301	34	2029-05-13	83.33	0.00	83.33	\N	\N	PEN	jefe.tthh	2026-07-13 11:28:08.858	\N	\N	2026-07-13 11:28:08.858	2999-12-31 23:59:59	\N	\N
235	1	1	301	35	2029-06-13	83.33	0.00	83.33	\N	\N	PEN	jefe.tthh	2026-07-13 11:28:08.858	\N	\N	2026-07-13 11:28:08.858	2999-12-31 23:59:59	\N	\N
236	1	1	301	36	2029-07-13	83.45	0.00	83.45	\N	\N	PEN	jefe.tthh	2026-07-13 11:28:08.858	\N	\N	2026-07-13 11:28:08.858	2999-12-31 23:59:59	\N	\N
302	1	1	451	2	2026-09-16	250.00	0.00	250.00	\N	\N	PEN	christians	2026-07-17 14:26:02.485	\N	\N	2026-07-17 14:26:02.485	2999-12-31 23:59:59	\N	\N
303	1	1	451	3	2026-10-16	250.00	0.00	250.00	\N	\N	PEN	christians	2026-07-17 14:26:02.485	\N	\N	2026-07-17 14:26:02.485	2999-12-31 23:59:59	\N	\N
304	1	1	451	4	2026-11-16	250.00	0.00	250.00	\N	\N	PEN	christians	2026-07-17 14:26:02.485	\N	\N	2026-07-17 14:26:02.485	2999-12-31 23:59:59	\N	\N
305	1	1	451	5	2026-12-16	250.00	0.00	250.00	\N	\N	PEN	christians	2026-07-17 14:26:02.485	\N	\N	2026-07-17 14:26:02.485	2999-12-31 23:59:59	\N	\N
306	1	1	451	6	2027-01-16	250.00	0.00	250.00	\N	\N	PEN	christians	2026-07-17 14:26:02.493	\N	\N	2026-07-17 14:26:02.493	2999-12-31 23:59:59	\N	\N
307	1	1	451	7	2027-02-16	250.00	0.00	250.00	\N	\N	PEN	christians	2026-07-17 14:26:02.493	\N	\N	2026-07-17 14:26:02.493	2999-12-31 23:59:59	\N	\N
308	1	1	451	8	2027-03-16	250.00	0.00	250.00	\N	\N	PEN	christians	2026-07-17 14:26:02.493	\N	\N	2026-07-17 14:26:02.493	2999-12-31 23:59:59	\N	\N
309	1	1	451	9	2027-04-16	250.00	0.00	250.00	\N	\N	PEN	christians	2026-07-17 14:26:02.493	\N	\N	2026-07-17 14:26:02.493	2999-12-31 23:59:59	\N	\N
310	1	1	451	10	2027-05-16	250.00	0.00	250.00	\N	\N	PEN	christians	2026-07-17 14:26:02.493	\N	\N	2026-07-17 14:26:02.493	2999-12-31 23:59:59	\N	\N
311	1	1	451	11	2027-06-16	250.00	0.00	250.00	\N	\N	PEN	christians	2026-07-17 14:26:02.493	\N	\N	2026-07-17 14:26:02.493	2999-12-31 23:59:59	\N	\N
312	1	1	451	12	2027-07-16	250.00	0.00	250.00	\N	\N	PEN	christians	2026-07-17 14:26:02.493	\N	\N	2026-07-17 14:26:02.493	2999-12-31 23:59:59	\N	\N
402	1	1	601	2	2026-09-17	83.33	0.00	83.33	\N	\N	PEN	christians	2026-07-17 16:21:31.991	\N	\N	2026-07-17 16:21:31.991	2999-12-31 23:59:59	\N	\N
403	1	1	601	3	2026-10-17	83.33	0.00	83.33	\N	\N	PEN	christians	2026-07-17 16:21:31.991	\N	\N	2026-07-17 16:21:31.991	2999-12-31 23:59:59	\N	\N
404	1	1	601	4	2026-11-17	83.33	0.00	83.33	\N	\N	PEN	christians	2026-07-17 16:21:31.997	\N	\N	2026-07-17 16:21:31.997	2999-12-31 23:59:59	\N	\N
405	1	1	601	5	2026-12-17	83.33	0.00	83.33	\N	\N	PEN	christians	2026-07-17 16:21:31.997	\N	\N	2026-07-17 16:21:31.997	2999-12-31 23:59:59	\N	\N
406	1	1	601	6	2027-01-17	83.33	0.00	83.33	\N	\N	PEN	christians	2026-07-17 16:21:31.997	\N	\N	2026-07-17 16:21:31.997	2999-12-31 23:59:59	\N	\N
407	1	1	601	7	2027-02-17	83.33	0.00	83.33	\N	\N	PEN	christians	2026-07-17 16:21:31.997	\N	\N	2026-07-17 16:21:31.997	2999-12-31 23:59:59	\N	\N
408	1	1	601	8	2027-03-17	83.33	0.00	83.33	\N	\N	PEN	christians	2026-07-17 16:21:31.997	\N	\N	2026-07-17 16:21:31.997	2999-12-31 23:59:59	\N	\N
409	1	1	601	9	2027-04-17	83.33	0.00	83.33	\N	\N	PEN	christians	2026-07-17 16:21:31.997	\N	\N	2026-07-17 16:21:31.997	2999-12-31 23:59:59	\N	\N
410	1	1	601	10	2027-05-17	83.33	0.00	83.33	\N	\N	PEN	christians	2026-07-17 16:21:32.004	\N	\N	2026-07-17 16:21:32.004	2999-12-31 23:59:59	\N	\N
411	1	1	601	11	2027-06-17	83.33	0.00	83.33	\N	\N	PEN	christians	2026-07-17 16:21:32.004	\N	\N	2026-07-17 16:21:32.004	2999-12-31 23:59:59	\N	\N
412	1	1	601	12	2027-07-17	83.33	0.00	83.33	\N	\N	PEN	christians	2026-07-17 16:21:32.004	\N	\N	2026-07-17 16:21:32.004	2999-12-31 23:59:59	\N	\N
413	1	1	601	13	2027-08-17	83.33	0.00	83.33	\N	\N	PEN	christians	2026-07-17 16:21:32.004	\N	\N	2026-07-17 16:21:32.004	2999-12-31 23:59:59	\N	\N
414	1	1	601	14	2027-09-17	83.33	0.00	83.33	\N	\N	PEN	christians	2026-07-17 16:21:32.004	\N	\N	2026-07-17 16:21:32.004	2999-12-31 23:59:59	\N	\N
415	1	1	601	15	2027-10-17	83.33	0.00	83.33	\N	\N	PEN	christians	2026-07-17 16:21:32.004	\N	\N	2026-07-17 16:21:32.004	2999-12-31 23:59:59	\N	\N
416	1	1	601	16	2027-11-17	83.33	0.00	83.33	\N	\N	PEN	christians	2026-07-17 16:21:32.004	\N	\N	2026-07-17 16:21:32.004	2999-12-31 23:59:59	\N	\N
417	1	1	601	17	2027-12-17	83.33	0.00	83.33	\N	\N	PEN	christians	2026-07-17 16:21:32.012	\N	\N	2026-07-17 16:21:32.012	2999-12-31 23:59:59	\N	\N
418	1	1	601	18	2028-01-17	83.33	0.00	83.33	\N	\N	PEN	christians	2026-07-17 16:21:32.012	\N	\N	2026-07-17 16:21:32.012	2999-12-31 23:59:59	\N	\N
419	1	1	601	19	2028-02-17	83.33	0.00	83.33	\N	\N	PEN	christians	2026-07-17 16:21:32.012	\N	\N	2026-07-17 16:21:32.012	2999-12-31 23:59:59	\N	\N
420	1	1	601	20	2028-03-17	83.33	0.00	83.33	\N	\N	PEN	christians	2026-07-17 16:21:32.012	\N	\N	2026-07-17 16:21:32.012	2999-12-31 23:59:59	\N	\N
421	1	1	601	21	2028-04-17	83.33	0.00	83.33	\N	\N	PEN	christians	2026-07-17 16:21:32.012	\N	\N	2026-07-17 16:21:32.012	2999-12-31 23:59:59	\N	\N
422	1	1	601	22	2028-05-17	83.33	0.00	83.33	\N	\N	PEN	christians	2026-07-17 16:21:32.012	\N	\N	2026-07-17 16:21:32.012	2999-12-31 23:59:59	\N	\N
423	1	1	601	23	2028-06-17	83.33	0.00	83.33	\N	\N	PEN	christians	2026-07-17 16:21:32.018	\N	\N	2026-07-17 16:21:32.018	2999-12-31 23:59:59	\N	\N
424	1	1	601	24	2028-07-17	83.41	0.00	83.41	\N	\N	PEN	christians	2026-07-17 16:21:32.018	\N	\N	2026-07-17 16:21:32.018	2999-12-31 23:59:59	\N	\N
501	1	1	651	1	2026-08-17	500.00	500.00	0.00	2026-07-17	pago | Pago registrado por: christians	PAG	christians	2026-07-17 16:33:29.812	christians	2026-07-17 16:34:08.265	2026-07-17 16:34:08.265	2999-12-31 23:59:59	\N	\N
401	1	1	601	1	2026-08-17	83.33	83.33	0.00	2026-07-19	Cuota descontada automáticamente en nómina | Pago registrado por: christians	PAG	christians	2026-07-17 16:21:31.991	christians	2026-07-19 20:37:31.286	2026-07-19 20:37:31.286	2999-12-31 23:59:59	\N	\N
502	1	1	651	2	2026-09-17	500.00	500.00	0.00	2026-07-17	total | Pago registrado por: christians	PAG	christians	2026-07-17 16:33:29.812	christians	2026-07-17 16:34:38.571	2026-07-17 16:34:38.571	2999-12-31 23:59:59	\N	\N
503	1	1	651	3	2026-10-17	500.00	500.00	0.00	2026-07-17	pago | Pago registrado por: christians	PAG	christians	2026-07-17 16:33:29.812	christians	2026-07-17 16:34:45.737	2026-07-17 16:34:45.737	2999-12-31 23:59:59	\N	\N
602	1	1	551	2	2026-09-17	83.33	0.00	83.33	\N	\N	PEN	christians	2026-07-18 07:39:58.287	\N	\N	2026-07-18 07:39:58.287	2999-12-31 23:59:59	\N	\N
603	1	1	551	3	2026-10-17	83.33	0.00	83.33	\N	\N	PEN	christians	2026-07-18 07:39:58.297	\N	\N	2026-07-18 07:39:58.297	2999-12-31 23:59:59	\N	\N
604	1	1	551	4	2026-11-17	83.33	0.00	83.33	\N	\N	PEN	christians	2026-07-18 07:39:58.297	\N	\N	2026-07-18 07:39:58.297	2999-12-31 23:59:59	\N	\N
605	1	1	551	5	2026-12-17	83.33	0.00	83.33	\N	\N	PEN	christians	2026-07-18 07:39:58.299	\N	\N	2026-07-18 07:39:58.299	2999-12-31 23:59:59	\N	\N
606	1	1	551	6	2027-01-17	83.33	0.00	83.33	\N	\N	PEN	christians	2026-07-18 07:39:58.299	\N	\N	2026-07-18 07:39:58.299	2999-12-31 23:59:59	\N	\N
607	1	1	551	7	2027-02-17	83.33	0.00	83.33	\N	\N	PEN	christians	2026-07-18 07:39:58.304	\N	\N	2026-07-18 07:39:58.304	2999-12-31 23:59:59	\N	\N
608	1	1	551	8	2027-03-17	83.33	0.00	83.33	\N	\N	PEN	christians	2026-07-18 07:39:58.304	\N	\N	2026-07-18 07:39:58.304	2999-12-31 23:59:59	\N	\N
601	1	1	551	1	2026-08-17	83.33	83.33	0.00	2026-07-19	Cuota descontada automáticamente en nómina | Pago registrado por: christians	PAG	christians	2026-07-18 07:39:58.287	christians	2026-07-19 20:37:31.368	2026-07-19 20:37:31.368	2999-12-31 23:59:59	\N	\N
609	1	1	551	9	2027-04-17	83.33	0.00	83.33	\N	\N	PEN	christians	2026-07-18 07:39:58.306	\N	\N	2026-07-18 07:39:58.306	2999-12-31 23:59:59	\N	\N
610	1	1	551	10	2027-05-17	83.33	0.00	83.33	\N	\N	PEN	christians	2026-07-18 07:39:58.307	\N	\N	2026-07-18 07:39:58.307	2999-12-31 23:59:59	\N	\N
611	1	1	551	11	2027-06-17	83.33	0.00	83.33	\N	\N	PEN	christians	2026-07-18 07:39:58.307	\N	\N	2026-07-18 07:39:58.307	2999-12-31 23:59:59	\N	\N
612	1	1	551	12	2027-07-17	83.37	0.00	83.37	\N	\N	PEN	christians	2026-07-18 07:39:58.31	\N	\N	2026-07-18 07:39:58.31	2999-12-31 23:59:59	\N	\N
110	1	1	251	10	2027-05-08	100.00	100.00	0.00	2026-07-18	total | Pago registrado por: christians	PAG	jefe.tthh	2026-07-08 14:51:26.738	christians	2026-07-18 07:43:43.699	2026-07-18 07:43:43.699	2999-12-31 23:59:59	\N	\N
112	1	1	251	12	2027-07-08	100.00	100.00	0.00	2026-07-18	ok | Pago registrado por: christians	PAG	jefe.tthh	2026-07-08 14:51:26.738	christians	2026-07-18 07:54:33.52	2026-07-18 07:54:33.52	2999-12-31 23:59:59	\N	\N
707	1	1	401	7	2027-02-13	83.33	0.00	83.33	\N	\N	PEN	christians	2026-07-18 07:55:40.131	\N	\N	2026-07-18 07:55:40.131	2999-12-31 23:59:59	\N	\N
708	1	1	401	8	2027-03-13	83.33	0.00	83.33	\N	\N	PEN	christians	2026-07-18 07:55:40.131	\N	\N	2026-07-18 07:55:40.131	2999-12-31 23:59:59	\N	\N
709	1	1	401	9	2027-04-13	83.33	0.00	83.33	\N	\N	PEN	christians	2026-07-18 07:55:40.131	\N	\N	2026-07-18 07:55:40.131	2999-12-31 23:59:59	\N	\N
710	1	1	401	10	2027-05-13	83.33	0.00	83.33	\N	\N	PEN	christians	2026-07-18 07:55:40.131	\N	\N	2026-07-18 07:55:40.131	2999-12-31 23:59:59	\N	\N
711	1	1	401	11	2027-06-13	83.33	0.00	83.33	\N	\N	PEN	christians	2026-07-18 07:55:40.131	\N	\N	2026-07-18 07:55:40.131	2999-12-31 23:59:59	\N	\N
712	1	1	401	12	2027-07-13	83.33	0.00	83.33	\N	\N	PEN	christians	2026-07-18 07:55:40.131	\N	\N	2026-07-18 07:55:40.131	2999-12-31 23:59:59	\N	\N
713	1	1	401	13	2027-08-13	83.33	0.00	83.33	\N	\N	PEN	christians	2026-07-18 07:55:40.131	\N	\N	2026-07-18 07:55:40.131	2999-12-31 23:59:59	\N	\N
714	1	1	401	14	2027-09-13	83.33	0.00	83.33	\N	\N	PEN	christians	2026-07-18 07:55:40.137	\N	\N	2026-07-18 07:55:40.137	2999-12-31 23:59:59	\N	\N
715	1	1	401	15	2027-10-13	83.33	0.00	83.33	\N	\N	PEN	christians	2026-07-18 07:55:40.138	\N	\N	2026-07-18 07:55:40.138	2999-12-31 23:59:59	\N	\N
716	1	1	401	16	2027-11-13	83.33	0.00	83.33	\N	\N	PEN	christians	2026-07-18 07:55:40.138	\N	\N	2026-07-18 07:55:40.138	2999-12-31 23:59:59	\N	\N
717	1	1	401	17	2027-12-13	83.33	0.00	83.33	\N	\N	PEN	christians	2026-07-18 07:55:40.138	\N	\N	2026-07-18 07:55:40.138	2999-12-31 23:59:59	\N	\N
718	1	1	401	18	2028-01-13	83.33	0.00	83.33	\N	\N	PEN	christians	2026-07-18 07:55:40.138	\N	\N	2026-07-18 07:55:40.138	2999-12-31 23:59:59	\N	\N
719	1	1	401	19	2028-02-13	83.33	0.00	83.33	\N	\N	PEN	christians	2026-07-18 07:55:40.138	\N	\N	2026-07-18 07:55:40.138	2999-12-31 23:59:59	\N	\N
720	1	1	401	20	2028-03-13	83.33	0.00	83.33	\N	\N	PEN	christians	2026-07-18 07:55:40.138	\N	\N	2026-07-18 07:55:40.138	2999-12-31 23:59:59	\N	\N
721	1	1	401	21	2028-04-13	83.33	0.00	83.33	\N	\N	PEN	christians	2026-07-18 07:55:40.145	\N	\N	2026-07-18 07:55:40.145	2999-12-31 23:59:59	\N	\N
722	1	1	401	22	2028-05-13	83.33	0.00	83.33	\N	\N	PEN	christians	2026-07-18 07:55:40.145	\N	\N	2026-07-18 07:55:40.145	2999-12-31 23:59:59	\N	\N
723	1	1	401	23	2028-06-13	83.33	0.00	83.33	\N	\N	PEN	christians	2026-07-18 07:55:40.145	\N	\N	2026-07-18 07:55:40.145	2999-12-31 23:59:59	\N	\N
724	1	1	401	24	2028-07-13	83.33	0.00	83.33	\N	\N	PEN	christians	2026-07-18 07:55:40.145	\N	\N	2026-07-18 07:55:40.145	2999-12-31 23:59:59	\N	\N
725	1	1	401	25	2028-08-13	83.33	0.00	83.33	\N	\N	PEN	christians	2026-07-18 07:55:40.145	\N	\N	2026-07-18 07:55:40.145	2999-12-31 23:59:59	\N	\N
726	1	1	401	26	2028-09-13	83.33	0.00	83.33	\N	\N	PEN	christians	2026-07-18 07:55:40.152	\N	\N	2026-07-18 07:55:40.152	2999-12-31 23:59:59	\N	\N
727	1	1	401	27	2028-10-13	83.33	0.00	83.33	\N	\N	PEN	christians	2026-07-18 07:55:40.152	\N	\N	2026-07-18 07:55:40.152	2999-12-31 23:59:59	\N	\N
728	1	1	401	28	2028-11-13	83.33	0.00	83.33	\N	\N	PEN	christians	2026-07-18 07:55:40.152	\N	\N	2026-07-18 07:55:40.152	2999-12-31 23:59:59	\N	\N
729	1	1	401	29	2028-12-13	83.33	0.00	83.33	\N	\N	PEN	christians	2026-07-18 07:55:40.152	\N	\N	2026-07-18 07:55:40.152	2999-12-31 23:59:59	\N	\N
730	1	1	401	30	2029-01-13	83.33	0.00	83.33	\N	\N	PEN	christians	2026-07-18 07:55:40.157	\N	\N	2026-07-18 07:55:40.157	2999-12-31 23:59:59	\N	\N
731	1	1	401	31	2029-02-13	83.33	0.00	83.33	\N	\N	PEN	christians	2026-07-18 07:55:40.158	\N	\N	2026-07-18 07:55:40.158	2999-12-31 23:59:59	\N	\N
732	1	1	401	32	2029-03-13	83.33	0.00	83.33	\N	\N	PEN	christians	2026-07-18 07:55:40.159	\N	\N	2026-07-18 07:55:40.159	2999-12-31 23:59:59	\N	\N
733	1	1	401	33	2029-04-13	83.33	0.00	83.33	\N	\N	PEN	christians	2026-07-18 07:55:40.159	\N	\N	2026-07-18 07:55:40.159	2999-12-31 23:59:59	\N	\N
734	1	1	401	34	2029-05-13	83.33	0.00	83.33	\N	\N	PEN	christians	2026-07-18 07:55:40.159	\N	\N	2026-07-18 07:55:40.159	2999-12-31 23:59:59	\N	\N
735	1	1	401	35	2029-06-13	83.33	0.00	83.33	\N	\N	PEN	christians	2026-07-18 07:55:40.159	\N	\N	2026-07-18 07:55:40.159	2999-12-31 23:59:59	\N	\N
736	1	1	401	36	2029-07-13	83.45	0.00	83.45	\N	\N	PEN	christians	2026-07-18 07:55:40.159	\N	\N	2026-07-18 07:55:40.159	2999-12-31 23:59:59	\N	\N
701	1	1	401	1	2026-08-13	83.33	83.33	0.00	2026-07-18	ok | Pago registrado por: christians	PAG	christians	2026-07-18 07:55:40.123	christians	2026-07-18 08:04:34.552	2026-07-18 08:04:34.557	2999-12-31 23:59:59	\N	\N
702	1	1	401	2	2026-09-13	83.33	83.33	0.00	2026-07-18	ok | Pago registrado por: christians	PAG	christians	2026-07-18 07:55:40.123	christians	2026-07-18 08:06:18.176	2026-07-18 08:06:18.176	2999-12-31 23:59:59	\N	\N
703	1	1	401	3	2026-10-13	83.33	83.33	0.00	2026-07-18	ok | Pago registrado por: christians	PAG	christians	2026-07-18 07:55:40.123	christians	2026-07-18 08:08:56.288	2026-07-18 08:08:56.288	2999-12-31 23:59:59	\N	\N
704	1	1	401	4	2026-11-13	83.33	83.33	0.00	2026-07-18	ok | Pago registrado por: christians	PAG	christians	2026-07-18 07:55:40.123	christians	2026-07-18 08:10:48.34	2026-07-18 08:10:48.34	2999-12-31 23:59:59	\N	\N
705	1	1	401	5	2026-12-13	83.33	83.33	0.00	2026-07-18	ok | Pago registrado por: christians	PAG	christians	2026-07-18 07:55:40.123	christians	2026-07-18 08:13:13.54	2026-07-18 08:13:13.54	2999-12-31 23:59:59	\N	\N
706	1	1	401	6	2027-01-13	83.33	83.33	0.00	2026-07-18	ok | Pago registrado por: christians	PAG	christians	2026-07-18 07:55:40.13	christians	2026-07-18 08:15:54.682	2026-07-18 08:15:54.682	2999-12-31 23:59:59	\N	\N
802	1	1	201	2	2026-09-10	100.00	0.00	100.00	\N	\N	PEN	christians	2026-07-18 08:31:36.808	\N	\N	2026-07-18 08:31:36.808	2999-12-31 23:59:59	\N	\N
803	1	1	201	3	2026-10-10	100.00	0.00	100.00	\N	\N	PEN	christians	2026-07-18 08:31:36.808	\N	\N	2026-07-18 08:31:36.808	2999-12-31 23:59:59	\N	\N
804	1	1	201	4	2026-11-10	100.00	0.00	100.00	\N	\N	PEN	christians	2026-07-18 08:31:36.808	\N	\N	2026-07-18 08:31:36.808	2999-12-31 23:59:59	\N	\N
805	1	1	201	5	2026-12-10	100.00	0.00	100.00	\N	\N	PEN	christians	2026-07-18 08:31:36.808	\N	\N	2026-07-18 08:31:36.808	2999-12-31 23:59:59	\N	\N
806	1	1	201	6	2027-01-10	100.00	0.00	100.00	\N	\N	PEN	christians	2026-07-18 08:31:36.808	\N	\N	2026-07-18 08:31:36.808	2999-12-31 23:59:59	\N	\N
807	1	1	201	7	2027-02-10	100.00	0.00	100.00	\N	\N	PEN	christians	2026-07-18 08:31:36.816	\N	\N	2026-07-18 08:31:36.816	2999-12-31 23:59:59	\N	\N
808	1	1	201	8	2027-03-10	100.00	0.00	100.00	\N	\N	PEN	christians	2026-07-18 08:31:36.816	\N	\N	2026-07-18 08:31:36.816	2999-12-31 23:59:59	\N	\N
809	1	1	201	9	2027-04-10	100.00	0.00	100.00	\N	\N	PEN	christians	2026-07-18 08:31:36.816	\N	\N	2026-07-18 08:31:36.816	2999-12-31 23:59:59	\N	\N
810	1	1	201	10	2027-05-10	100.00	0.00	100.00	\N	\N	PEN	christians	2026-07-18 08:31:36.816	\N	\N	2026-07-18 08:31:36.816	2999-12-31 23:59:59	\N	\N
811	1	1	201	11	2027-06-10	100.00	0.00	100.00	\N	\N	PEN	christians	2026-07-18 08:31:36.82	\N	\N	2026-07-18 08:31:36.82	2999-12-31 23:59:59	\N	\N
812	1	1	201	12	2027-07-10	100.00	0.00	100.00	\N	\N	PEN	christians	2026-07-18 08:31:36.82	\N	\N	2026-07-18 08:31:36.82	2999-12-31 23:59:59	\N	\N
813	1	1	201	13	2027-08-10	100.00	0.00	100.00	\N	\N	PEN	christians	2026-07-18 08:31:36.82	\N	\N	2026-07-18 08:31:36.82	2999-12-31 23:59:59	\N	\N
801	1	1	201	1	2026-08-10	100.00	100.00	0.00	2026-07-18	ok | Pago registrado por: christians	PAG	christians	2026-07-18 08:31:36.808	christians	2026-07-18 08:31:59.132	2026-07-18 08:31:59.132	2999-12-31 23:59:59	\N	\N
814	1	1	201	14	2027-09-10	100.00	0.00	100.00	\N	\N	PEN	christians	2026-07-18 08:31:36.82	\N	\N	2026-07-18 08:31:36.82	2999-12-31 23:59:59	\N	\N
815	1	1	201	15	2027-10-10	100.00	0.00	100.00	\N	\N	PEN	christians	2026-07-18 08:31:36.82	\N	\N	2026-07-18 08:31:36.82	2999-12-31 23:59:59	\N	\N
816	1	1	201	16	2027-11-10	100.00	0.00	100.00	\N	\N	PEN	christians	2026-07-18 08:31:36.82	\N	\N	2026-07-18 08:31:36.82	2999-12-31 23:59:59	\N	\N
817	1	1	201	17	2027-12-10	100.00	0.00	100.00	\N	\N	PEN	christians	2026-07-18 08:31:36.82	\N	\N	2026-07-18 08:31:36.82	2999-12-31 23:59:59	\N	\N
818	1	1	201	18	2028-01-10	100.00	0.00	100.00	\N	\N	PEN	christians	2026-07-18 08:31:36.831	\N	\N	2026-07-18 08:31:36.831	2999-12-31 23:59:59	\N	\N
906	1	1	751	6	2027-01-18	83.33	0.00	83.33	\N	\N	PEN	Admin	2026-07-18 09:27:54.947	\N	\N	2026-07-18 09:27:54.947	2999-12-31 23:59:59	\N	\N
907	1	1	751	7	2027-02-18	83.33	0.00	83.33	\N	\N	PEN	Admin	2026-07-18 09:27:54.953	\N	\N	2026-07-18 09:27:54.953	2999-12-31 23:59:59	\N	\N
908	1	1	751	8	2027-03-18	83.33	0.00	83.33	\N	\N	PEN	Admin	2026-07-18 09:27:54.954	\N	\N	2026-07-18 09:27:54.954	2999-12-31 23:59:59	\N	\N
909	1	1	751	9	2027-04-18	83.33	0.00	83.33	\N	\N	PEN	Admin	2026-07-18 09:27:54.954	\N	\N	2026-07-18 09:27:54.954	2999-12-31 23:59:59	\N	\N
910	1	1	751	10	2027-05-18	83.33	0.00	83.33	\N	\N	PEN	Admin	2026-07-18 09:27:54.954	\N	\N	2026-07-18 09:27:54.954	2999-12-31 23:59:59	\N	\N
911	1	1	751	11	2027-06-18	83.33	0.00	83.33	\N	\N	PEN	Admin	2026-07-18 09:27:54.954	\N	\N	2026-07-18 09:27:54.954	2999-12-31 23:59:59	\N	\N
912	1	1	751	12	2027-07-18	83.37	0.00	83.37	\N	\N	PEN	Admin	2026-07-18 09:27:54.954	\N	\N	2026-07-18 09:27:54.954	2999-12-31 23:59:59	\N	\N
901	1	1	751	1	2026-08-18	83.33	83.33	0.00	2026-07-18	ok | Pago registrado por: christians	PAG	Admin	2026-07-18 09:27:54.94	christians	2026-07-18 09:32:16.171	2026-07-18 09:32:16.171	2999-12-31 23:59:59	\N	\N
902	1	1	751	2	2026-09-18	83.33	83.33	0.00	2026-07-18	ok | Pago registrado por: christians	PAG	Admin	2026-07-18 09:27:54.94	christians	2026-07-18 09:52:34.336	2026-07-18 09:52:34.336	2999-12-31 23:59:59	\N	\N
903	1	1	751	3	2026-10-18	83.33	83.33	0.00	2026-07-18	total | Pago registrado por: christians	PAG	Admin	2026-07-18 09:27:54.947	christians	2026-07-18 09:53:38.442	2026-07-18 09:53:38.442	2999-12-31 23:59:59	\N	\N
1002	1	1	802	2	2026-09-18	208.33	0.00	208.33	\N	\N	PEN	christians	2026-07-18 09:58:55.9	\N	\N	2026-07-18 09:58:55.9	2999-12-31 23:59:59	\N	\N
1003	1	1	802	3	2026-10-18	208.33	0.00	208.33	\N	\N	PEN	christians	2026-07-18 09:58:55.905	\N	\N	2026-07-18 09:58:55.905	2999-12-31 23:59:59	\N	\N
1004	1	1	802	4	2026-11-18	208.33	0.00	208.33	\N	\N	PEN	christians	2026-07-18 09:58:55.905	\N	\N	2026-07-18 09:58:55.905	2999-12-31 23:59:59	\N	\N
1005	1	1	802	5	2026-12-18	208.33	0.00	208.33	\N	\N	PEN	christians	2026-07-18 09:58:55.905	\N	\N	2026-07-18 09:58:55.905	2999-12-31 23:59:59	\N	\N
1006	1	1	802	6	2027-01-18	208.33	0.00	208.33	\N	\N	PEN	christians	2026-07-18 09:58:55.905	\N	\N	2026-07-18 09:58:55.905	2999-12-31 23:59:59	\N	\N
1007	1	1	802	7	2027-02-18	208.33	0.00	208.33	\N	\N	PEN	christians	2026-07-18 09:58:55.905	\N	\N	2026-07-18 09:58:55.905	2999-12-31 23:59:59	\N	\N
1008	1	1	802	8	2027-03-18	208.33	0.00	208.33	\N	\N	PEN	christians	2026-07-18 09:58:55.905	\N	\N	2026-07-18 09:58:55.905	2999-12-31 23:59:59	\N	\N
1009	1	1	802	9	2027-04-18	208.33	0.00	208.33	\N	\N	PEN	christians	2026-07-18 09:58:55.905	\N	\N	2026-07-18 09:58:55.905	2999-12-31 23:59:59	\N	\N
1010	1	1	802	10	2027-05-18	208.33	0.00	208.33	\N	\N	PEN	christians	2026-07-18 09:58:55.905	\N	\N	2026-07-18 09:58:55.905	2999-12-31 23:59:59	\N	\N
1011	1	1	802	11	2027-06-18	208.33	0.00	208.33	\N	\N	PEN	christians	2026-07-18 09:58:55.905	\N	\N	2026-07-18 09:58:55.905	2999-12-31 23:59:59	\N	\N
1012	1	1	802	12	2027-07-18	208.37	0.00	208.37	\N	\N	PEN	christians	2026-07-18 09:58:55.916	\N	\N	2026-07-18 09:58:55.916	2999-12-31 23:59:59	\N	\N
904	1	1	751	4	2026-11-18	83.33	83.33	0.00	2026-07-18	ok | Pago registrado por: christians	PAG	Admin	2026-07-18 09:27:54.947	christians	2026-07-18 16:18:19.165	2026-07-18 16:18:19.166	2999-12-31 23:59:59	\N	\N
905	1	1	751	5	2026-12-18	83.33	83.33	0.00	2026-07-18	ok total | Pago registrado por: christians	PAG	Admin	2026-07-18 09:27:54.947	christians	2026-07-18 16:18:43.247	2026-07-18 16:18:43.247	2999-12-31 23:59:59	\N	\N
1102	1	1	851	2	2026-09-19	250.00	0.00	250.00	\N	\N	PEN	christians	2026-07-19 20:03:56.307	\N	\N	2026-07-19 20:03:56.307	2999-12-31 23:59:59	\N	\N
1103	1	1	851	3	2026-10-19	250.00	0.00	250.00	\N	\N	PEN	christians	2026-07-19 20:03:56.308	\N	\N	2026-07-19 20:03:56.308	2999-12-31 23:59:59	\N	\N
1104	1	1	851	4	2026-11-19	250.00	0.00	250.00	\N	\N	PEN	christians	2026-07-19 20:03:56.311	\N	\N	2026-07-19 20:03:56.311	2999-12-31 23:59:59	\N	\N
1105	1	1	851	5	2026-12-19	250.00	0.00	250.00	\N	\N	PEN	christians	2026-07-19 20:03:56.312	\N	\N	2026-07-19 20:03:56.312	2999-12-31 23:59:59	\N	\N
1106	1	1	851	6	2027-01-19	250.00	0.00	250.00	\N	\N	PEN	christians	2026-07-19 20:03:56.312	\N	\N	2026-07-19 20:03:56.312	2999-12-31 23:59:59	\N	\N
1107	1	1	851	7	2027-02-19	250.00	0.00	250.00	\N	\N	PEN	christians	2026-07-19 20:03:56.313	\N	\N	2026-07-19 20:03:56.313	2999-12-31 23:59:59	\N	\N
1108	1	1	851	8	2027-03-19	250.00	0.00	250.00	\N	\N	PEN	christians	2026-07-19 20:03:56.315	\N	\N	2026-07-19 20:03:56.315	2999-12-31 23:59:59	\N	\N
1109	1	1	851	9	2027-04-19	250.00	0.00	250.00	\N	\N	PEN	christians	2026-07-19 20:03:56.316	\N	\N	2026-07-19 20:03:56.316	2999-12-31 23:59:59	\N	\N
1110	1	1	851	10	2027-05-19	250.00	0.00	250.00	\N	\N	PEN	christians	2026-07-19 20:03:56.317	\N	\N	2026-07-19 20:03:56.317	2999-12-31 23:59:59	\N	\N
1111	1	1	851	11	2027-06-19	250.00	0.00	250.00	\N	\N	PEN	christians	2026-07-19 20:03:56.318	\N	\N	2026-07-19 20:03:56.318	2999-12-31 23:59:59	\N	\N
1112	1	1	851	12	2027-07-19	250.00	0.00	250.00	\N	\N	PEN	christians	2026-07-19 20:03:56.319	\N	\N	2026-07-19 20:03:56.319	2999-12-31 23:59:59	\N	\N
1001	1	1	802	1	2026-08-18	208.33	208.33	0.00	2026-07-19	Cuota descontada automáticamente en nómina | Pago registrado por: christians	PAG	christians	2026-07-18 09:58:55.9	christians	2026-07-19 20:37:31.342	2026-07-19 20:37:31.342	2999-12-31 23:59:59	\N	\N
301	1	1	451	1	2026-08-16	250.00	250.00	0.00	2026-07-19	Cuota descontada automáticamente en nómina | Pago registrado por: christians	PAG	christians	2026-07-17 14:26:02.485	christians	2026-07-19 20:37:31.398	2026-07-19 20:37:31.398	2999-12-31 23:59:59	\N	\N
1101	1	1	851	1	2026-08-19	250.00	250.00	0.00	2026-07-19	Cuota descontada automáticamente en nómina | Pago registrado por: christians	PAG	christians	2026-07-19 20:03:56.304	christians	2026-07-19 20:37:31.42	2026-07-19 20:37:31.42	2999-12-31 23:59:59	\N	\N
\.


--
-- TOC entry 6347 (class 0 OID 49303)
-- Dependencies: 333
-- Data for Name: no_det_resultado_nomina; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.no_det_resultado_nomina (id_nodrn, id_sicom, fecha_hasta, id_norna, id_norub, valor_ingreso, valor_egreso, formula_aplicada, origen_nodrn) FROM stdin;
\.


--
-- TOC entry 6255 (class 0 OID 41812)
-- Dependencies: 241
-- Data for Name: no_det_rubr_fijo; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.no_det_rubr_fijo (id_nodrf, id_sicom, id_sisuc, id_nocrf, id_norub, valor_nodrf, observacion_nodrf, usu_creacion, fecha_creacion, usu_modificacion, fecha_modificacion, fecha_desde, fecha_hasta) FROM stdin;
1	1	1	1	105	60.00	Bono de alimentación fijo estipulado por contrato	sergio.dev	2026-05-31 09:30:26.750424	\N	\N	2026-05-31 09:30:26.750424	2999-12-31 23:59:59
2	1	1	1	205	45.50	Deducción mensual por plan familiar de seguro médico privado	sergio.dev	2026-05-31 09:30:26.750424	\N	\N	2026-05-31 09:30:26.750424	2999-12-31 23:59:59
\.


--
-- TOC entry 6256 (class 0 OID 41831)
-- Dependencies: 242
-- Data for Name: no_deta_rol_empl; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.no_deta_rol_empl (id_nodre, id_sicom, id_sisuc, id_nocro, id_gecon, id_rheor, id_gefpg, id_rheem, id_rhseg, id_rhtem, id_rhtco, total_ingresos_nodre, total_egresos_nodre, total_neto_nodre, usu_creacion, fecha_creacion, usu_modificacion, fecha_modificacion, fecha_desde, fecha_hasta, base_iess_nodre, aporte_iess_nodre, base_renta_nodre, impuesto_renta_nodre, fondo_reserva_nodre, decimo_tercero_nodre, decimo_cuarto_nodre, total_provisiones_nodre, observacion_calculo_nodre, dias_laborados_nodre, horas_extra_nodre, horas_atraso_nodre) FROM stdin;
3801	1	1	81	141	\N	1	1	1	1	1	1860.00	215.60	1644.40	christians	2026-07-21 16:27:39.667	\N	\N	2026-07-21 16:27:39.667	2999-12-31 23:59:59	1800.00	170.10	1800.00	0.00	149.94	150.00	39.17	339.11	\N	0.00	0.00	0.00
3802	1	1	81	441	\N	1	1	1	1	1	1310.50	163.67	1146.83	christians	2026-07-21 16:27:39.667	\N	\N	2026-07-21 16:27:39.667	2999-12-31 23:59:59	1250.50	118.17	1250.50	0.00	104.17	104.21	39.17	247.55	\N	0.00	0.00	0.00
3803	1	1	81	505	\N	1	1	1	1	1	1260.00	158.90	1101.10	christians	2026-07-21 16:27:39.667	\N	\N	2026-07-21 16:27:39.667	2999-12-31 23:59:59	1200.00	113.40	1200.00	0.00	99.96	100.00	39.17	239.13	\N	0.00	0.00	0.00
3804	1	1	81	507	\N	1	1	1	1	1	2560.00	281.75	2278.25	christians	2026-07-21 16:27:39.667	\N	\N	2026-07-21 16:27:39.667	2999-12-31 23:59:59	2500.00	236.25	2500.00	0.00	208.25	208.33	39.17	455.75	\N	0.00	0.00	0.00
3805	1	1	81	2	\N	1	1	1	1	1	5560.00	565.25	4994.75	christians	2026-07-21 16:27:39.667	\N	\N	2026-07-21 16:27:39.667	2999-12-31 23:59:59	5500.00	519.75	5500.00	0.00	458.15	458.33	39.17	955.65	\N	0.00	0.00	0.00
3806	1	1	81	506	\N	1	1	1	2	1	710.00	106.93	603.07	christians	2026-07-21 16:27:39.667	\N	\N	2026-07-21 16:27:39.667	2999-12-31 23:59:59	650.00	61.43	650.00	0.00	54.15	54.17	39.17	147.49	\N	0.00	0.00	0.00
3807	1	1	81	1	\N	1	1	1	1	1	2560.00	281.75	2278.25	christians	2026-07-21 16:27:39.667	\N	\N	2026-07-21 16:27:39.667	2999-12-31 23:59:59	2500.00	236.25	2500.00	0.00	208.25	208.33	39.17	455.75	\N	0.00	0.00	0.00
3808	1	1	81	511	\N	1	1	1	1	1	1660.00	196.70	1463.30	christians	2026-07-21 16:27:39.667	\N	\N	2026-07-21 16:27:39.667	2999-12-31 23:59:59	1600.00	151.20	1600.00	0.00	133.28	133.33	39.17	305.78	\N	0.00	0.00	0.00
3809	1	1	81	551	\N	1	1	1	1	1	1160.00	149.45	1010.55	christians	2026-07-21 16:27:39.667	\N	\N	2026-07-21 16:27:39.667	2999-12-31 23:59:59	1100.00	103.95	1100.00	0.00	91.63	91.67	39.17	222.47	\N	0.00	0.00	0.00
3810	1	1	81	421	\N	1	1	1	1	1	1310.50	163.67	1146.83	christians	2026-07-21 16:27:39.667	\N	\N	2026-07-21 16:27:39.667	2999-12-31 23:59:59	1250.50	118.17	1250.50	0.00	104.17	104.21	39.17	247.55	\N	0.00	0.00	0.00
3811	1	1	81	611	\N	1	1	1	1	1	1560.00	187.25	1372.75	christians	2026-07-21 16:27:39.667	\N	\N	2026-07-21 16:27:39.667	2999-12-31 23:59:59	1500.00	141.75	1500.00	0.00	124.95	125.00	39.17	289.12	\N	0.00	0.00	0.00
3812	1	1	81	632	\N	1	1	1	1	1	1660.00	196.70	1463.30	christians	2026-07-21 16:27:39.667	\N	\N	2026-07-21 16:27:39.667	2999-12-31 23:59:59	1600.00	151.20	1600.00	0.00	133.28	133.33	39.17	305.78	\N	0.00	0.00	0.00
\.


--
-- TOC entry 6257 (class 0 OID 41851)
-- Dependencies: 243
-- Data for Name: no_deta_rol_rubr; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.no_deta_rol_rubr (id_nodrr, id_sicom, id_sisuc, id_nodre, id_norub, cantidad_nodrr, valor_nodrr, tipo_mov_nodrr, orden_nodrr, usu_creacion, fecha_creacion, usu_modificacion, fecha_modificacion, fecha_desde, fecha_hasta, valor_unitario_nodrr, observacion_nodrr, formula_aplicada_nodrr, variable_resultado_nodrr) FROM stdin;
7401	1	1	3801	101	1.00	1800.00	I	0	christians	2026-07-21 16:27:39.667	\N	\N	2026-07-21 16:27:39.667	2999-12-31 23:59:59	0.000000	\N	\N	\N
7402	1	1	3801	105	1.00	60.00	I	0	christians	2026-07-21 16:27:39.667	\N	\N	2026-07-21 16:27:39.667	2999-12-31 23:59:59	0.000000	\N	\N	\N
7403	1	1	3801	205	1.00	45.50	E	0	christians	2026-07-21 16:27:39.667	\N	\N	2026-07-21 16:27:39.667	2999-12-31 23:59:59	0.000000	\N	\N	\N
7404	1	1	3801	302	1.00	170.10	E	0	christians	2026-07-21 16:27:39.667	\N	\N	2026-07-21 16:27:39.667	2999-12-31 23:59:59	0.000000	\N	\N	\N
7405	1	1	3801	401	1.00	149.94	R	0	christians	2026-07-21 16:27:39.667	\N	\N	2026-07-21 16:27:39.667	2999-12-31 23:59:59	0.000000	\N	\N	\N
7406	1	1	3801	402	1.00	150.00	R	0	christians	2026-07-21 16:27:39.667	\N	\N	2026-07-21 16:27:39.667	2999-12-31 23:59:59	0.000000	\N	\N	\N
7407	1	1	3801	403	1.00	39.17	R	0	christians	2026-07-21 16:27:39.667	\N	\N	2026-07-21 16:27:39.667	2999-12-31 23:59:59	0.000000	\N	\N	\N
7408	1	1	3802	101	1.00	1250.50	I	0	christians	2026-07-21 16:27:39.667	\N	\N	2026-07-21 16:27:39.667	2999-12-31 23:59:59	0.000000	\N	\N	\N
7409	1	1	3802	105	1.00	60.00	I	0	christians	2026-07-21 16:27:39.667	\N	\N	2026-07-21 16:27:39.667	2999-12-31 23:59:59	0.000000	\N	\N	\N
7410	1	1	3802	205	1.00	45.50	E	0	christians	2026-07-21 16:27:39.667	\N	\N	2026-07-21 16:27:39.667	2999-12-31 23:59:59	0.000000	\N	\N	\N
7411	1	1	3802	302	1.00	118.17	E	0	christians	2026-07-21 16:27:39.667	\N	\N	2026-07-21 16:27:39.667	2999-12-31 23:59:59	0.000000	\N	\N	\N
7412	1	1	3802	401	1.00	104.17	R	0	christians	2026-07-21 16:27:39.667	\N	\N	2026-07-21 16:27:39.667	2999-12-31 23:59:59	0.000000	\N	\N	\N
7413	1	1	3802	402	1.00	104.21	R	0	christians	2026-07-21 16:27:39.667	\N	\N	2026-07-21 16:27:39.667	2999-12-31 23:59:59	0.000000	\N	\N	\N
7414	1	1	3802	403	1.00	39.17	R	0	christians	2026-07-21 16:27:39.667	\N	\N	2026-07-21 16:27:39.667	2999-12-31 23:59:59	0.000000	\N	\N	\N
7415	1	1	3803	101	1.00	1200.00	I	0	christians	2026-07-21 16:27:39.667	\N	\N	2026-07-21 16:27:39.667	2999-12-31 23:59:59	0.000000	\N	\N	\N
7416	1	1	3803	105	1.00	60.00	I	0	christians	2026-07-21 16:27:39.667	\N	\N	2026-07-21 16:27:39.667	2999-12-31 23:59:59	0.000000	\N	\N	\N
7417	1	1	3803	205	1.00	45.50	E	0	christians	2026-07-21 16:27:39.667	\N	\N	2026-07-21 16:27:39.667	2999-12-31 23:59:59	0.000000	\N	\N	\N
7418	1	1	3803	302	1.00	113.40	E	0	christians	2026-07-21 16:27:39.667	\N	\N	2026-07-21 16:27:39.667	2999-12-31 23:59:59	0.000000	\N	\N	\N
7419	1	1	3803	401	1.00	99.96	R	0	christians	2026-07-21 16:27:39.667	\N	\N	2026-07-21 16:27:39.667	2999-12-31 23:59:59	0.000000	\N	\N	\N
7420	1	1	3803	402	1.00	100.00	R	0	christians	2026-07-21 16:27:39.667	\N	\N	2026-07-21 16:27:39.667	2999-12-31 23:59:59	0.000000	\N	\N	\N
7421	1	1	3803	403	1.00	39.17	R	0	christians	2026-07-21 16:27:39.667	\N	\N	2026-07-21 16:27:39.667	2999-12-31 23:59:59	0.000000	\N	\N	\N
7422	1	1	3804	101	1.00	2500.00	I	0	christians	2026-07-21 16:27:39.667	\N	\N	2026-07-21 16:27:39.667	2999-12-31 23:59:59	0.000000	\N	\N	\N
7423	1	1	3804	105	1.00	60.00	I	0	christians	2026-07-21 16:27:39.667	\N	\N	2026-07-21 16:27:39.667	2999-12-31 23:59:59	0.000000	\N	\N	\N
7424	1	1	3804	205	1.00	45.50	E	0	christians	2026-07-21 16:27:39.667	\N	\N	2026-07-21 16:27:39.667	2999-12-31 23:59:59	0.000000	\N	\N	\N
7425	1	1	3804	302	1.00	236.25	E	0	christians	2026-07-21 16:27:39.667	\N	\N	2026-07-21 16:27:39.667	2999-12-31 23:59:59	0.000000	\N	\N	\N
7426	1	1	3804	401	1.00	208.25	R	0	christians	2026-07-21 16:27:39.667	\N	\N	2026-07-21 16:27:39.667	2999-12-31 23:59:59	0.000000	\N	\N	\N
7427	1	1	3804	402	1.00	208.33	R	0	christians	2026-07-21 16:27:39.667	\N	\N	2026-07-21 16:27:39.667	2999-12-31 23:59:59	0.000000	\N	\N	\N
7428	1	1	3804	403	1.00	39.17	R	0	christians	2026-07-21 16:27:39.667	\N	\N	2026-07-21 16:27:39.667	2999-12-31 23:59:59	0.000000	\N	\N	\N
7429	1	1	3805	101	1.00	5500.00	I	0	christians	2026-07-21 16:27:39.667	\N	\N	2026-07-21 16:27:39.667	2999-12-31 23:59:59	0.000000	\N	\N	\N
7430	1	1	3805	105	1.00	60.00	I	0	christians	2026-07-21 16:27:39.667	\N	\N	2026-07-21 16:27:39.667	2999-12-31 23:59:59	0.000000	\N	\N	\N
7431	1	1	3805	205	1.00	45.50	E	0	christians	2026-07-21 16:27:39.667	\N	\N	2026-07-21 16:27:39.667	2999-12-31 23:59:59	0.000000	\N	\N	\N
7432	1	1	3805	302	1.00	519.75	E	0	christians	2026-07-21 16:27:39.667	\N	\N	2026-07-21 16:27:39.667	2999-12-31 23:59:59	0.000000	\N	\N	\N
7433	1	1	3805	401	1.00	458.15	R	0	christians	2026-07-21 16:27:39.667	\N	\N	2026-07-21 16:27:39.667	2999-12-31 23:59:59	0.000000	\N	\N	\N
7434	1	1	3805	402	1.00	458.33	R	0	christians	2026-07-21 16:27:39.667	\N	\N	2026-07-21 16:27:39.667	2999-12-31 23:59:59	0.000000	\N	\N	\N
7435	1	1	3805	403	1.00	39.17	R	0	christians	2026-07-21 16:27:39.667	\N	\N	2026-07-21 16:27:39.667	2999-12-31 23:59:59	0.000000	\N	\N	\N
7436	1	1	3806	101	1.00	650.00	I	0	christians	2026-07-21 16:27:39.667	\N	\N	2026-07-21 16:27:39.667	2999-12-31 23:59:59	0.000000	\N	\N	\N
7437	1	1	3806	105	1.00	60.00	I	0	christians	2026-07-21 16:27:39.667	\N	\N	2026-07-21 16:27:39.667	2999-12-31 23:59:59	0.000000	\N	\N	\N
7438	1	1	3806	205	1.00	45.50	E	0	christians	2026-07-21 16:27:39.667	\N	\N	2026-07-21 16:27:39.667	2999-12-31 23:59:59	0.000000	\N	\N	\N
7439	1	1	3806	302	1.00	61.43	E	0	christians	2026-07-21 16:27:39.667	\N	\N	2026-07-21 16:27:39.667	2999-12-31 23:59:59	0.000000	\N	\N	\N
7440	1	1	3806	401	1.00	54.15	R	0	christians	2026-07-21 16:27:39.667	\N	\N	2026-07-21 16:27:39.667	2999-12-31 23:59:59	0.000000	\N	\N	\N
7441	1	1	3806	402	1.00	54.17	R	0	christians	2026-07-21 16:27:39.667	\N	\N	2026-07-21 16:27:39.667	2999-12-31 23:59:59	0.000000	\N	\N	\N
7442	1	1	3806	403	1.00	39.17	R	0	christians	2026-07-21 16:27:39.667	\N	\N	2026-07-21 16:27:39.667	2999-12-31 23:59:59	0.000000	\N	\N	\N
7443	1	1	3807	101	1.00	2500.00	I	0	christians	2026-07-21 16:27:39.667	\N	\N	2026-07-21 16:27:39.667	2999-12-31 23:59:59	0.000000	\N	\N	\N
7444	1	1	3807	105	1.00	60.00	I	0	christians	2026-07-21 16:27:39.667	\N	\N	2026-07-21 16:27:39.667	2999-12-31 23:59:59	0.000000	\N	\N	\N
7445	1	1	3807	205	1.00	45.50	E	0	christians	2026-07-21 16:27:39.667	\N	\N	2026-07-21 16:27:39.667	2999-12-31 23:59:59	0.000000	\N	\N	\N
7446	1	1	3807	302	1.00	236.25	E	0	christians	2026-07-21 16:27:39.667	\N	\N	2026-07-21 16:27:39.667	2999-12-31 23:59:59	0.000000	\N	\N	\N
7447	1	1	3807	401	1.00	208.25	R	0	christians	2026-07-21 16:27:39.667	\N	\N	2026-07-21 16:27:39.667	2999-12-31 23:59:59	0.000000	\N	\N	\N
7448	1	1	3807	402	1.00	208.33	R	0	christians	2026-07-21 16:27:39.667	\N	\N	2026-07-21 16:27:39.667	2999-12-31 23:59:59	0.000000	\N	\N	\N
7449	1	1	3807	403	1.00	39.17	R	0	christians	2026-07-21 16:27:39.667	\N	\N	2026-07-21 16:27:39.667	2999-12-31 23:59:59	0.000000	\N	\N	\N
7450	1	1	3808	101	1.00	1600.00	I	0	christians	2026-07-21 16:27:39.667	\N	\N	2026-07-21 16:27:39.667	2999-12-31 23:59:59	0.000000	\N	\N	\N
7451	1	1	3808	105	1.00	60.00	I	0	christians	2026-07-21 16:27:39.667	\N	\N	2026-07-21 16:27:39.667	2999-12-31 23:59:59	0.000000	\N	\N	\N
7452	1	1	3808	205	1.00	45.50	E	0	christians	2026-07-21 16:27:39.667	\N	\N	2026-07-21 16:27:39.667	2999-12-31 23:59:59	0.000000	\N	\N	\N
7453	1	1	3808	302	1.00	151.20	E	0	christians	2026-07-21 16:27:39.667	\N	\N	2026-07-21 16:27:39.667	2999-12-31 23:59:59	0.000000	\N	\N	\N
7454	1	1	3808	401	1.00	133.28	R	0	christians	2026-07-21 16:27:39.667	\N	\N	2026-07-21 16:27:39.667	2999-12-31 23:59:59	0.000000	\N	\N	\N
7455	1	1	3808	402	1.00	133.33	R	0	christians	2026-07-21 16:27:39.667	\N	\N	2026-07-21 16:27:39.667	2999-12-31 23:59:59	0.000000	\N	\N	\N
7456	1	1	3808	403	1.00	39.17	R	0	christians	2026-07-21 16:27:39.667	\N	\N	2026-07-21 16:27:39.667	2999-12-31 23:59:59	0.000000	\N	\N	\N
7457	1	1	3809	101	1.00	1100.00	I	0	christians	2026-07-21 16:27:39.667	\N	\N	2026-07-21 16:27:39.667	2999-12-31 23:59:59	0.000000	\N	\N	\N
7458	1	1	3809	105	1.00	60.00	I	0	christians	2026-07-21 16:27:39.667	\N	\N	2026-07-21 16:27:39.667	2999-12-31 23:59:59	0.000000	\N	\N	\N
7459	1	1	3809	205	1.00	45.50	E	0	christians	2026-07-21 16:27:39.667	\N	\N	2026-07-21 16:27:39.667	2999-12-31 23:59:59	0.000000	\N	\N	\N
7460	1	1	3809	302	1.00	103.95	E	0	christians	2026-07-21 16:27:39.667	\N	\N	2026-07-21 16:27:39.667	2999-12-31 23:59:59	0.000000	\N	\N	\N
7461	1	1	3809	401	1.00	91.63	R	0	christians	2026-07-21 16:27:39.667	\N	\N	2026-07-21 16:27:39.667	2999-12-31 23:59:59	0.000000	\N	\N	\N
7462	1	1	3809	402	1.00	91.67	R	0	christians	2026-07-21 16:27:39.667	\N	\N	2026-07-21 16:27:39.667	2999-12-31 23:59:59	0.000000	\N	\N	\N
7463	1	1	3809	403	1.00	39.17	R	0	christians	2026-07-21 16:27:39.667	\N	\N	2026-07-21 16:27:39.667	2999-12-31 23:59:59	0.000000	\N	\N	\N
7464	1	1	3810	101	1.00	1250.50	I	0	christians	2026-07-21 16:27:39.667	\N	\N	2026-07-21 16:27:39.667	2999-12-31 23:59:59	0.000000	\N	\N	\N
7465	1	1	3810	105	1.00	60.00	I	0	christians	2026-07-21 16:27:39.667	\N	\N	2026-07-21 16:27:39.667	2999-12-31 23:59:59	0.000000	\N	\N	\N
7466	1	1	3810	205	1.00	45.50	E	0	christians	2026-07-21 16:27:39.667	\N	\N	2026-07-21 16:27:39.667	2999-12-31 23:59:59	0.000000	\N	\N	\N
7467	1	1	3810	302	1.00	118.17	E	0	christians	2026-07-21 16:27:39.667	\N	\N	2026-07-21 16:27:39.667	2999-12-31 23:59:59	0.000000	\N	\N	\N
7468	1	1	3810	401	1.00	104.17	R	0	christians	2026-07-21 16:27:39.667	\N	\N	2026-07-21 16:27:39.667	2999-12-31 23:59:59	0.000000	\N	\N	\N
7469	1	1	3810	402	1.00	104.21	R	0	christians	2026-07-21 16:27:39.667	\N	\N	2026-07-21 16:27:39.667	2999-12-31 23:59:59	0.000000	\N	\N	\N
7470	1	1	3810	403	1.00	39.17	R	0	christians	2026-07-21 16:27:39.667	\N	\N	2026-07-21 16:27:39.667	2999-12-31 23:59:59	0.000000	\N	\N	\N
7471	1	1	3811	101	1.00	1500.00	I	0	christians	2026-07-21 16:27:39.667	\N	\N	2026-07-21 16:27:39.667	2999-12-31 23:59:59	0.000000	\N	\N	\N
7472	1	1	3811	105	1.00	60.00	I	0	christians	2026-07-21 16:27:39.667	\N	\N	2026-07-21 16:27:39.667	2999-12-31 23:59:59	0.000000	\N	\N	\N
7473	1	1	3811	205	1.00	45.50	E	0	christians	2026-07-21 16:27:39.667	\N	\N	2026-07-21 16:27:39.667	2999-12-31 23:59:59	0.000000	\N	\N	\N
7474	1	1	3811	302	1.00	141.75	E	0	christians	2026-07-21 16:27:39.667	\N	\N	2026-07-21 16:27:39.667	2999-12-31 23:59:59	0.000000	\N	\N	\N
7475	1	1	3811	401	1.00	124.95	R	0	christians	2026-07-21 16:27:39.667	\N	\N	2026-07-21 16:27:39.667	2999-12-31 23:59:59	0.000000	\N	\N	\N
7476	1	1	3811	402	1.00	125.00	R	0	christians	2026-07-21 16:27:39.667	\N	\N	2026-07-21 16:27:39.667	2999-12-31 23:59:59	0.000000	\N	\N	\N
7477	1	1	3811	403	1.00	39.17	R	0	christians	2026-07-21 16:27:39.667	\N	\N	2026-07-21 16:27:39.667	2999-12-31 23:59:59	0.000000	\N	\N	\N
7478	1	1	3812	101	1.00	1600.00	I	0	christians	2026-07-21 16:27:39.667	\N	\N	2026-07-21 16:27:39.667	2999-12-31 23:59:59	0.000000	\N	\N	\N
7479	1	1	3812	105	1.00	60.00	I	0	christians	2026-07-21 16:27:39.667	\N	\N	2026-07-21 16:27:39.667	2999-12-31 23:59:59	0.000000	\N	\N	\N
7480	1	1	3812	205	1.00	45.50	E	0	christians	2026-07-21 16:27:39.667	\N	\N	2026-07-21 16:27:39.667	2999-12-31 23:59:59	0.000000	\N	\N	\N
7481	1	1	3812	302	1.00	151.20	E	0	christians	2026-07-21 16:27:39.667	\N	\N	2026-07-21 16:27:39.667	2999-12-31 23:59:59	0.000000	\N	\N	\N
7482	1	1	3812	401	1.00	133.28	R	0	christians	2026-07-21 16:27:39.667	\N	\N	2026-07-21 16:27:39.667	2999-12-31 23:59:59	0.000000	\N	\N	\N
7483	1	1	3812	402	1.00	133.33	R	0	christians	2026-07-21 16:27:39.667	\N	\N	2026-07-21 16:27:39.667	2999-12-31 23:59:59	0.000000	\N	\N	\N
7484	1	1	3812	403	1.00	39.17	R	0	christians	2026-07-21 16:27:39.667	\N	\N	2026-07-21 16:27:39.667	2999-12-31 23:59:59	0.000000	\N	\N	\N
\.


--
-- TOC entry 6258 (class 0 OID 41871)
-- Dependencies: 244
-- Data for Name: no_detall_report; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.no_detall_report (id_nodre, id_sicom, id_sisuc, id_nocre, id_norub, orden_nodre, etiqueta_nodre, mostrar_total_nodre, usu_creacion, fecha_creacion, usu_modificacion, fecha_modificacion, fecha_desde, fecha_hasta) FROM stdin;
1	1	1	1	101	1	SUELDO GANADO BASE	t	sergio.dev	2026-05-31 09:45:06.468854	\N	\N	2026-05-31 09:45:06.468854	2999-12-31 23:59:59
2	1	1	1	102	2	HORAS SUPLEMENTARIAS (50%)	t	sergio.dev	2026-05-31 09:45:06.468854	\N	\N	2026-05-31 09:45:06.468854	2999-12-31 23:59:59
3	1	1	1	105	3	BONO DE ALIMENTACIÓN	f	admin.tthh	2026-05-31 09:45:06.468854	\N	\N	2026-05-31 09:45:06.468854	2999-12-31 23:59:59
4	1	1	1	201	4	DESCUENTO POR ATRASOS	t	admin.tthh	2026-05-31 09:45:06.468854	\N	\N	2026-05-31 09:45:06.468854	2999-12-31 23:59:59
5	1	1	1	205	5	RETENCIÓN SEGURO MÉDICO PRIVADO	t	admin.tthh	2026-05-31 09:45:06.468854	\N	\N	2026-05-31 09:45:06.468854	2999-12-31 23:59:59
\.


--
-- TOC entry 6360 (class 0 OID 57394)
-- Dependencies: 346
-- Data for Name: no_estado_rol; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.no_estado_rol (id_noesr, id_sicom, codigo_noesr, nombre_noesr, usu_creacion, fecha_creacion, usu_modificacion, fecha_modificacion, fecha_desde, fecha_hasta) FROM stdin;
1	1	ABIERTO	ABIERTO	admin	2026-07-09 15:08:39.508424	\N	\N	2026-07-09 15:08:39.508424	2999-12-31 23:59:59
2	1	PROCESANDO	PROCESANDO	admin	2026-07-09 15:09:51.928291	\N	\N	2026-07-09 15:09:51.928291	2999-12-31 23:59:59
3	1	CALCULADO	CALCULADO	admin	2026-07-09 15:10:31.87814	\N	\N	2026-07-09 15:10:31.87814	2999-12-31 23:59:59
4	1	CERRADO	CERRADO	admin	2026-07-09 15:12:00.208595	\N	\N	2026-07-09 15:12:00.208595	2999-12-31 23:59:59
5	1	ANULADO	ANULADO	admin	2026-07-09 15:29:32.392851	\N	\N	2026-07-09 15:29:32.392851	2999-12-31 23:59:59
\.


--
-- TOC entry 6259 (class 0 OID 41890)
-- Dependencies: 245
-- Data for Name: no_estado_rubro; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.no_estado_rubro (id_noeru, id_sicom, id_sisuc, nombre_noeru, permite_calculo_noeru, solo_lectura_noeru, color_hex_noeru, usu_creacion, fecha_creacion, usu_modificacion, fecha_modificacion, fecha_desde, fecha_hasta) FROM stdin;
1	1	1	ACTIVO	t	f	#28A745	sergio.dev	2026-05-31 09:50:10.36166	\N	\N	2026-05-31 09:50:10.36166	2999-12-31 23:59:59
2	1	1	SUSPENDIDO	f	f	#FFC107	sergio.dev	2026-05-31 09:50:10.36166	\N	\N	2026-05-31 09:50:10.36166	2999-12-31 23:59:59
3	1	1	SISTEMA (SOLO LECTURA)	t	t	#007BFF	admin.tthh	2026-05-31 09:50:10.36166	\N	\N	2026-05-31 09:50:10.36166	2999-12-31 23:59:59
4	1	1	INACTIVO	f	t	#6C757D	admin.tthh	2026-05-31 09:50:10.36166	\N	\N	2026-05-31 09:50:10.36166	2999-12-31 23:59:59
\.


--
-- TOC entry 6260 (class 0 OID 41909)
-- Dependencies: 246
-- Data for Name: no_forma_calculo; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.no_forma_calculo (id_nofca, id_sicom, id_sisuc, nombre_nofca, codigo_tecnico_nofca, usu_creacion, fecha_creacion, usu_modificacion, fecha_modificacion, fecha_desde, fecha_hasta, codigo_nofca) FROM stdin;
1	1	1	VALOR FIJO	VALOR_FIJO	sergio.dev	2026-05-31 09:53:34.494391	\N	\N	2026-05-31 09:53:34.494391	2999-12-31 23:59:59	FIJO
2	1	1	CALCULO DESDE ASISTENCIA	HORAS_EXTRAS	sergio.dev	2026-05-31 09:53:34.494391	\N	\N	2026-05-31 09:53:34.494391	2999-12-31 23:59:59	ASISTENCIA
3	1	1	CALCULO DESDE AUSENTISMOS	ATRASOS_ASIST	admin.tthh	2026-05-31 09:53:34.494391	\N	\N	2026-05-31 09:53:34.494391	2999-12-31 23:59:59	AUSENTISMO
4	1	1	CALCULO POR PORCENTAJE	PORCENTAJE_SUELDO	admin.tthh	2026-05-31 09:53:34.494391	\N	\N	2026-05-31 09:53:34.494391	2999-12-31 23:59:59	PORCENTAJE
5	1	1	CALCULO POR FORMULA	FORMULA	admin.tthh	2026-07-05 11:37:11.326911	\N	\N	2026-07-05 11:37:11.326911	2999-12-31 23:59:59	FORMULA
6	1	1	DESCUENTO POR PRESTAMO	PRESTAMO	admin.tthh	2026-07-05 11:37:29.341796	\N	\N	2026-07-05 11:37:29.341796	2999-12-31 23:59:59	PRESTAMO
7	1	1	INGRESO MANUAL	MANUAL	admin.tthh	2026-07-05 11:37:48.405265	\N	\N	2026-07-05 11:37:48.405265	2999-12-31 23:59:59	MANUAL
\.


--
-- TOC entry 6356 (class 0 OID 49370)
-- Dependencies: 342
-- Data for Name: no_log_calculo; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.no_log_calculo (id_nolog, id_sicom, fecha_hasta, id_nopro, id_gecon, nivel_nolog, mensaje_nolog, usu_creacion, fecha_creacion, fecha_desde) FROM stdin;
\.


--
-- TOC entry 6349 (class 0 OID 49324)
-- Dependencies: 335
-- Data for Name: no_novedad_importada; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.no_novedad_importada (id_nonov, id_sicom, fecha_hasta, id_nopro, cedula_nonov, tipo_nonov, cantidad_nonov, valor_nonov, observacion_nonov) FROM stdin;
\.


--
-- TOC entry 6341 (class 0 OID 49246)
-- Dependencies: 327
-- Data for Name: no_pago_prestamo; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.no_pago_prestamo (id_noppr, id_sicom, id_sisuc, id_nodpr, fecha_pago_noppr, valor_pago_noppr, observacion_noppr, usu_creacion, fecha_creacion, usu_modificacion, fecha_modificacion, fecha_desde, fecha_hasta, origen_noppr, id_documento_origen) FROM stdin;
1	1	1	1	2026-07-04	40.00	Pago parcial	admin	2026-07-04 15:44:34.123	\N	\N	2026-07-04 15:44:34.124	2999-12-31 23:59:59	MAN	\N
101	1	1	1	2026-07-05	60.00	Pago final	admin	2026-07-04 16:56:09.364	\N	\N	2026-07-04 16:56:09.364	2999-12-31 23:59:59	MAN	\N
201	1	1	2	2026-07-05	100.00	Pago Total	admin	2026-07-04 17:24:39.045	\N	\N	2026-07-04 17:24:39.046	2999-12-31 23:59:59	MAN	\N
301	1	1	3	2026-07-05	100.00	Pago Total	admin	2026-07-04 17:34:45.561	\N	\N	2026-07-04 17:35:20.696	2999-12-31 23:59:59	MAN	\N
501	1	1	4	2026-08-05	100.00	Pago Total	admin	2026-07-04 17:48:00.516	\N	\N	2026-07-04 17:48:00.516	2999-12-31 23:59:59	MAN	\N
601	1	1	5	2026-08-05	100.00	Pago Total	admin	2026-07-04 17:51:57.652	\N	\N	2026-07-04 17:51:57.652	2999-12-31 23:59:59	MAN	\N
602	1	1	6	2026-08-05	101.00	Pago Total	admin	2026-07-04 17:52:36.98	\N	\N	2026-07-04 17:52:36.98	2999-12-31 23:59:59	MAN	\N
701	1	1	7	2026-07-04	100.00	Descuento automático liquidación #1	admin	2026-07-04 18:59:26.742	\N	\N	2026-07-04 18:59:26.743	2999-12-31 23:59:59	LIQ	\N
702	1	1	8	2026-07-04	100.00	Descuento automático liquidación #1	admin	2026-07-04 18:59:26.941	\N	\N	2026-07-04 18:59:26.941	2999-12-31 23:59:59	LIQ	\N
703	1	1	9	2026-07-04	100.00	Descuento automático liquidación #1	admin	2026-07-04 18:59:27.004	\N	\N	2026-07-04 18:59:27.004	2999-12-31 23:59:59	LIQ	\N
704	1	1	10	2026-07-04	100.00	Descuento automático liquidación #1	admin	2026-07-04 18:59:27.033	\N	\N	2026-07-04 18:59:27.034	2999-12-31 23:59:59	LIQ	\N
705	1	1	11	2026-07-04	100.00	Descuento automático liquidación #1	admin	2026-07-04 18:59:27.065	\N	\N	2026-07-04 18:59:27.065	2999-12-31 23:59:59	LIQ	\N
801	1	1	101	2026-07-04	40.00	Pago Parcial	admin	2026-07-08 14:56:08.076	\N	\N	2026-07-08 14:56:08.076	2999-12-31 23:59:59	MAN	\N
802	1	1	101	2026-07-07	60.00	Pago Final	admin	2026-07-08 14:56:31.111	\N	\N	2026-07-08 14:56:31.111	2999-12-31 23:59:59	MAN	\N
803	1	1	102	2026-07-07	60.00	Pago Parcial	admin	2026-07-08 14:57:41.468	\N	\N	2026-07-08 14:57:41.468	2999-12-31 23:59:59	MAN	\N
804	1	1	102	2026-07-07	40.00	Pago Final	admin	2026-07-08 14:58:16.95	\N	\N	2026-07-08 14:58:16.95	2999-12-31 23:59:59	MAN	\N
805	1	1	103	2026-07-07	45.00	Pago Parcial	admin	2026-07-08 14:59:59.39	\N	\N	2026-07-08 14:59:59.39	2999-12-31 23:59:59	MAN	\N
901	1	1	103	2026-07-08	55.00	Descuento automático liquidación #1	admin	2026-07-08 15:06:27.716	\N	\N	2026-07-08 15:06:27.716	2999-12-31 23:59:59	LIQ	\N
902	1	1	104	2026-07-08	100.00	Descuento automático liquidación #1	admin	2026-07-08 15:06:27.748	\N	\N	2026-07-08 15:06:27.748	2999-12-31 23:59:59	LIQ	\N
903	1	1	105	2026-07-08	100.00	Descuento automático liquidación #1	admin	2026-07-08 15:06:27.776	\N	\N	2026-07-08 15:06:27.776	2999-12-31 23:59:59	LIQ	\N
904	1	1	106	2026-07-08	100.00	Descuento automático liquidación #1	admin	2026-07-08 15:06:27.791	\N	\N	2026-07-08 15:06:27.791	2999-12-31 23:59:59	LIQ	\N
905	1	1	107	2026-07-08	100.00	Descuento automático liquidación #1	admin	2026-07-08 15:06:27.811	\N	\N	2026-07-08 15:06:27.811	2999-12-31 23:59:59	LIQ	\N
906	1	1	108	2026-07-08	45.00	Descuento automático liquidación #1	admin	2026-07-08 15:06:27.829	\N	\N	2026-07-08 15:06:27.83	2999-12-31 23:59:59	LIQ	\N
1001	1	1	201	2026-07-13	83.33	Pago Cuota	pabloz	2026-07-13 11:31:10.14	\N	\N	2026-07-13 11:31:10.14	2999-12-31 23:59:59	MAN	\N
1201	1	1	203	2026-07-17	35.00	parcial	christians	2026-07-17 12:24:39.735	\N	\N	2026-07-17 12:24:39.735	2999-12-31 23:59:59	MAN	\N
1301	1	1	203	2026-07-17	48.33	diferencia	christians	2026-07-17 12:25:49.123	\N	\N	2026-07-17 12:25:49.123	2999-12-31 23:59:59	MAN	\N
1302	1	1	204	2026-07-17	83.33	total	christians	2026-07-17 12:26:49.578	\N	\N	2026-07-17 12:26:49.578	2999-12-31 23:59:59	MAN	\N
1303	1	1	205	2026-07-17	83.33	total	christians	2026-07-17 12:27:24.176	\N	\N	2026-07-17 12:27:24.176	2999-12-31 23:59:59	MAN	\N
1101	1	1	202	2026-07-17	83.33	cuota total	christians	2026-07-17 12:01:11.956	\N	\N	2026-07-17 12:01:11.956	2999-12-31 23:59:59	MAN	\N
1401	1	1	206	2026-07-17	83.33	ok	christians	2026-07-17 13:57:16.666	\N	\N	2026-07-17 13:57:16.666	2999-12-31 23:59:59	MAN	\N
1402	1	1	206	2026-07-17	83.33	ok	christians	2026-07-17 13:57:38.168	\N	\N	2026-07-17 13:57:38.168	2999-12-31 23:59:59	MAN	\N
1403	1	1	206	2026-07-17	83.33	ok	christians	2026-07-17 13:59:30.407	\N	\N	2026-07-17 13:59:30.407	2999-12-31 23:59:59	MAN	\N
1501	1	1	206	2026-07-17	83.33	ok	christians	2026-07-17 14:05:23.643	\N	\N	2026-07-17 14:05:23.643	2999-12-31 23:59:59	MAN	\N
1502	1	1	207	2026-07-17	83.33	ok	christians	2026-07-17 14:10:45.179	\N	\N	2026-07-17 14:10:45.179	2999-12-31 23:59:59	MAN	\N
1601	1	1	501	2026-07-17	500.00	pago	christians	2026-07-17 16:34:08.244	\N	\N	2026-07-17 16:34:08.244	2999-12-31 23:59:59	MAN	\N
1602	1	1	502	2026-07-17	250.00	parcial	christians	2026-07-17 16:34:27.568	\N	\N	2026-07-17 16:34:27.568	2999-12-31 23:59:59	MAN	\N
1603	1	1	502	2026-07-17	250.00	total	christians	2026-07-17 16:34:38.568	\N	\N	2026-07-17 16:34:38.568	2999-12-31 23:59:59	MAN	\N
1604	1	1	503	2026-07-17	500.00	pago	christians	2026-07-17 16:34:45.729	\N	\N	2026-07-17 16:34:45.729	2999-12-31 23:59:59	MAN	\N
1701	1	1	108	2026-07-18	55.00	total	christians	2026-07-18 07:42:13.675	\N	\N	2026-07-18 07:42:13.675	2999-12-31 23:59:59	MAN	\N
1702	1	1	109	2026-07-18	100.00	total	christians	2026-07-18 07:42:55.955	\N	\N	2026-07-18 07:42:55.955	2999-12-31 23:59:59	MAN	\N
1703	1	1	110	2026-07-18	100.00	total	christians	2026-07-18 07:43:43.699	\N	\N	2026-07-18 07:43:43.699	2999-12-31 23:59:59	MAN	\N
1704	1	1	12	2026-07-18	100.00	ok	christians	2026-07-18 07:44:58.863	\N	\N	2026-07-18 07:44:58.863	2999-12-31 23:59:59	MAN	\N
1705	1	1	111	2026-07-18	100.00	ok	christians	2026-07-18 07:52:23.543	\N	\N	2026-07-18 07:52:23.543	2999-12-31 23:59:59	MAN	\N
1801	1	1	112	2026-07-18	100.00	ok	christians	2026-07-18 07:54:33.511	\N	\N	2026-07-18 07:54:33.511	2999-12-31 23:59:59	MAN	\N
1901	1	1	208	2026-07-18	83.33	ok	christians	2026-07-18 07:56:10.485	\N	\N	2026-07-18 07:56:10.485	2999-12-31 23:59:59	MAN	\N
2001	1	1	209	2026-07-18	83.33	ok	christians	2026-07-18 08:01:39.329	\N	\N	2026-07-18 08:01:39.329	2999-12-31 23:59:59	MAN	\N
2101	1	1	701	2026-07-18	83.33	ok	christians	2026-07-18 08:04:34.544	\N	\N	2026-07-18 08:04:34.544	2999-12-31 23:59:59	MAN	\N
2102	1	1	702	2026-07-18	83.33	ok	christians	2026-07-18 08:06:18.172	\N	\N	2026-07-18 08:06:18.172	2999-12-31 23:59:59	MAN	\N
2103	1	1	703	2026-07-18	83.33	ok	christians	2026-07-18 08:08:56.288	\N	\N	2026-07-18 08:08:56.288	2999-12-31 23:59:59	MAN	\N
2104	1	1	704	2026-07-18	83.33	ok	christians	2026-07-18 08:10:48.336	\N	\N	2026-07-18 08:10:48.336	2999-12-31 23:59:59	MAN	\N
2105	1	1	705	2026-07-18	83.33	ok	christians	2026-07-18 08:13:13.531	\N	\N	2026-07-18 08:13:13.531	2999-12-31 23:59:59	MAN	\N
2201	1	1	706	2026-07-18	83.33	ok	christians	2026-07-18 08:15:54.671	\N	\N	2026-07-18 08:15:54.671	2999-12-31 23:59:59	MAN	\N
2301	1	1	801	2026-07-18	100.00	ok	christians	2026-07-18 08:31:59.124	\N	\N	2026-07-18 08:31:59.124	2999-12-31 23:59:59	MAN	\N
2401	1	1	901	2026-07-18	83.33	ok	christians	2026-07-18 09:32:16.151	\N	\N	2026-07-18 09:32:16.151	2999-12-31 23:59:59	MAN	\N
2402	1	1	902	2026-07-18	83.33	ok	christians	2026-07-18 09:52:34.323	\N	\N	2026-07-18 09:52:34.323	2999-12-31 23:59:59	MAN	\N
2501	1	1	903	2026-07-18	50.00		christians	2026-07-18 09:53:20.012	\N	\N	2026-07-18 09:53:20.012	2999-12-31 23:59:59	MAN	\N
2502	1	1	903	2026-07-18	33.33	total	christians	2026-07-18 09:53:38.435	\N	\N	2026-07-18 09:53:38.435	2999-12-31 23:59:59	MAN	\N
2601	1	1	904	2026-07-18	83.33	ok	christians	2026-07-18 16:18:19.11	\N	\N	2026-07-18 16:18:19.112	2999-12-31 23:59:59	MAN	\N
2602	1	1	905	2026-07-18	83.33	ok total	christians	2026-07-18 16:18:43.247	\N	\N	2026-07-18 16:18:43.247	2999-12-31 23:59:59	MAN	\N
2701	1	1	401	2026-08-31	83.33	Cuota descontada automáticamente en nómina	christians	2026-07-19 20:37:31.271	\N	\N	2026-07-19 20:37:31.271	2999-12-31 23:59:59	NOM	\N
2702	1	1	1001	2026-08-31	208.33	Cuota descontada automáticamente en nómina	christians	2026-07-19 20:37:31.334	\N	\N	2026-07-19 20:37:31.334	2999-12-31 23:59:59	NOM	\N
2703	1	1	601	2026-08-31	83.33	Cuota descontada automáticamente en nómina	christians	2026-07-19 20:37:31.368	\N	\N	2026-07-19 20:37:31.368	2999-12-31 23:59:59	NOM	\N
2704	1	1	301	2026-08-31	250.00	Cuota descontada automáticamente en nómina	christians	2026-07-19 20:37:31.393	\N	\N	2026-07-19 20:37:31.393	2999-12-31 23:59:59	NOM	\N
2705	1	1	1101	2026-08-31	250.00	Cuota descontada automáticamente en nómina	christians	2026-07-19 20:37:31.42	\N	\N	2026-07-19 20:37:31.42	2999-12-31 23:59:59	NOM	\N
\.


--
-- TOC entry 6357 (class 0 OID 49383)
-- Dependencies: 343
-- Data for Name: no_parametro_nomina; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.no_parametro_nomina (id_nopar, id_sicom, fecha_hasta, codigo_nopar, nombre_nopar, valor_nopar, descripcion_nopar, estado_nopar, usu_creacion, fecha_creacion, usu_modificacion, fecha_modificacion, fecha_desde) FROM stdin;
1	1	2999-12-31 23:59:59	SBU	SALARIO BASICO UNIFICADO	470.000000	Salario Básico Unificado Ecuador	ACT	ADMIN	2026-07-04 20:52:43.966158	\N	\N	2026-07-04 20:52:43.966158
2	1	2999-12-31 23:59:59	IESS_PERSONAL	APORTE PERSONAL IESS	9.450000	Porcentaje aporte personal	ACT	ADMIN	2026-07-04 20:53:05.147672	\N	\N	2026-07-04 20:53:05.147672
3	1	2999-12-31 23:59:59	IESS_PATRONAL	APORTE PATRONAL IESS	12.150000	Porcentaje aporte patronal	ACT	ADMIN	2026-07-04 20:53:22.887711	\N	\N	2026-07-04 20:53:22.887711
4	1	2999-12-31 23:59:59	FONDO_RESERVA	FONDO DE RESERVA	8.330000	Porcentaje fondo de reserva	ACT	ADMIN	2026-07-04 20:53:41.026288	\N	\N	2026-07-04 20:53:41.026288
5	1	2999-12-31 23:59:59	DECIMO_TERCERO	DECIMO TERCERO	8.330000	Provisión mensual décimo tercero	ACT	ADMIN	2026-07-04 20:53:56.457897	\N	\N	2026-07-04 20:53:56.457897
6	1	2999-12-31 23:59:59	DECIMO_CUARTO	DECIMO CUARTO	8.330000	Provisión mensual décimo cuarto	ACT	ADMIN	2026-07-04 20:54:11.173881	\N	\N	2026-07-04 20:54:11.173881
7	1	2999-12-31 23:59:59	VACACIONES	PROVISION VACACIONES	4.170000	Provisión mensual vacaciones	ACT	ADMIN	2026-07-04 20:54:28.206523	\N	\N	2026-07-04 20:54:28.206523
8	1	2999-12-31 23:59:59	HORA_SUPLEMENTARIA	HORA SUPLEMENTARIA	1.500000	Recargo 50%	ACT	ADMIN	2026-07-04 20:56:11.816707	\N	\N	2026-07-04 20:56:11.816707
9	1	2999-12-31 23:59:59	HORA_EXTRAORDINARIA	HORA EXTRAORDINARIA	2.000000	Recargo 100%	ACT	ADMIN	2026-07-04 20:56:28.992304	\N	\N	2026-07-04 20:56:28.992304
10	1	2999-12-31 23:59:59	DIAS_MES	DIAS BASE NOMINA	30.000000	Base cálculo mensual	ACT	ADMIN	2026-07-04 20:56:46.032849	\N	\N	2026-07-04 20:56:46.032849
11	1	2999-12-31 23:59:59	HORAS_MES	HORAS LABORABLES MES	240.000000	240 horas mensuales	ACT	ADMIN	2026-07-04 20:57:03.290456	\N	\N	2026-07-04 20:57:03.290456
\.


--
-- TOC entry 6345 (class 0 OID 49281)
-- Dependencies: 331
-- Data for Name: no_proceso_nomina; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.no_proceso_nomina (id_nopro, id_sicom, fecha_hasta, periodo_anio, periodo_mes, fecha_ejecucion, estado_nopro, total_empleados, total_ingresos, total_egresos, total_neto, usu_creacion, fecha_creacion, usu_modificacion, fecha_modificacion, fecha_desde) FROM stdin;
\.


--
-- TOC entry 6346 (class 0 OID 49293)
-- Dependencies: 332
-- Data for Name: no_resultado_nomina; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.no_resultado_nomina (id_norna, id_sicom, fecha_hasta, id_nopro, id_gecon, ingresos_norna, egresos_norna, provisiones_norna, neto_norna, estado_norna, usu_creacion, fecha_creacion, usu_modificacion, fecha_modificacion, fecha_desde) FROM stdin;
\.


--
-- TOC entry 6261 (class 0 OID 41926)
-- Dependencies: 247
-- Data for Name: no_rubro; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.no_rubro (id_norub, id_sicom, id_sisuc, id_notru, id_nofca, id_noeru, nombre_norub, codigo_norub, valor_norub, formula_norub, aplica_iess_norub, aplica_renta_norub, es_provision_norub, usu_creacion, fecha_creacion, usu_modificacion, fecha_modificacion, fecha_desde, fecha_hasta, orden_calculo_norub, variable_resultado_norub, afecta_neto_norub, es_acumulador_norub, mostrar_rol) FROM stdin;
304	1	1	2	1	1	IMPUESTO A LA RENTA	RENTA	0.0000	\N	f	f	f	admin.tthh	2026-07-05 11:04:40.334034	\N	\N	2026-07-05 11:04:40.334034	2999-12-31 23:59:59	210	IMP_RENTA	t	f	t
205	1	1	2	1	1	DESCUENTO POR SEGURO MÉD PRIVADO COLECTIVO	SEG_MED	45.5000	\N	f	f	f	admin.tthh	2026-05-31 09:59:45.573257	\N	\N	2026-05-31 09:59:45.573257	2999-12-31 23:59:59	220	SEG_MED	t	f	t
302	1	1	2	5	1	APORTE PERSONAL IESS	IESS	0.0000	BASE_IESS * 0.0945	f	f	f	admin.tthh	2026-07-05 11:03:22.676635	\N	\N	2026-07-05 11:03:22.676635	2999-12-31 23:59:59	110	APORTE_IESS	t	f	t
201	1	1	2	5	1	PENALIZACIÓN POR ATRASOS INJUSTIFICADOS	DESC_ATR	0.0000	(SUELDO / 240) * HORAS_ATRASO	f	f	f	admin.tthh	2026-05-31 09:59:45.573257	\N	\N	2026-05-31 09:59:45.573257	2999-12-31 23:59:59	230	DESC_ATR	t	f	t
301	1	1	4	5	1	BASE IESS	BASE_IESS	0.0000	SUELDO + HE_50	f	f	f	admin.tthh	2026-07-05 11:00:46.471158	\N	\N	2026-07-05 11:00:46.471158	2999-12-31 23:59:59	100	BASE_IESS	f	t	t
303	1	1	4	5	1	BASE IMPUESTO RENTA	BASE_RENTA	0.0000	BASE_IESS - APORTE_IESS	f	f	f	admin.tthh	2026-07-05 11:04:05.306692	\N	\N	2026-07-05 11:04:05.306692	2999-12-31 23:59:59	200	BASE_RENTA	f	t	t
403	1	1	3	1	1	DECIMO CUARTO	DEC_14	39.1700	\N	f	f	t	admin.tthh	2026-07-05 11:06:13.090484	\N	\N	2026-07-05 11:06:13.090484	2999-12-31 23:59:59	320	DECIMO_CUARTO	f	f	f
401	1	1	3	5	1	FONDO DE RESERVA	FON_RES	0.0000	BASE_IESS * 0.0833	f	f	t	admin.tthh	2026-07-05 11:05:27.011076	\N	\N	2026-07-05 11:05:27.011076	2999-12-31 23:59:59	300	FONDO_RESERVA	f	f	f
402	1	1	3	5	1	DECIMO TERCERO	DEC_13	0.0000	BASE_IESS / 12	f	f	t	admin.tthh	2026-07-05 11:05:50.519035	\N	\N	2026-07-05 11:05:50.519035	2999-12-31 23:59:59	310	DECIMO_TERCERO	f	f	f
501	1	1	3	3	1	BASE NETO	BASE_NET	0.0000	SUELDO + HE_50 + BONO_ALIM	f	f	f	admin.tthh	2026-07-05 11:13:50.874766	\N	\N	2026-07-05 11:13:50.874766	2999-12-31 23:59:59	400	BASE_NETO	f	f	t
502	1	1	3	3	1	NETO A PAGAR	NETO	0.0000	BASE_NETO - APORTE_IESS - SEG_MED - DESC_ATR	f	f	f	admin.tthh	2026-07-05 11:14:11.905674	\N	\N	2026-07-05 11:14:11.905674	2999-12-31 23:59:59	410	NETO_PAGAR	f	f	t
101	1	1	1	1	3	SUELDO BÁSICO MENSUAL	SUELDO	0.0000	\N	t	t	f	sergio.dev	2026-05-31 09:59:45.573257	\N	\N	2026-05-31 09:59:45.573257	2999-12-31 23:59:59	10	SUELDO	t	f	t
105	1	1	1	1	1	BONO DE ALIMENTACIÓN FIJO	BONO_ALIM	60.0000	\N	f	f	f	admin.tthh	2026-05-31 09:59:45.573257	\N	\N	2026-05-31 09:59:45.573257	2999-12-31 23:59:59	30	BONO_ALIM	t	f	t
102	1	1	1	2	1	HORAS EXTRAS SUPLEMENTARIAS 50%	HE_50	0.5000	((SUELDO / 240) * 1.50) * HORAS_EXTRA_50	t	t	f	sergio.dev	2026-05-31 09:59:45.573257	\N	\N	2026-05-31 09:59:45.573257	2999-12-31 23:59:59	20	HE_50	t	f	t
\.


--
-- TOC entry 6262 (class 0 OID 41950)
-- Dependencies: 248
-- Data for Name: no_rubro_contrat; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.no_rubro_contrat (id_noruc, id_sicom, id_sisuc, id_norub, id_rhtco, es_obligatorio_noruc, valor_sugerido_noruc, usu_creacion, fecha_creacion, usu_modificacion, fecha_modificacion, fecha_desde, fecha_hasta) FROM stdin;
1	1	1	101	1	t	0.0000	admin.tthh	2026-05-31 10:03:12.304112	\N	\N	2026-05-31 10:03:12.304112	2999-12-31 23:59:59
2	1	1	105	1	t	60.0000	admin.tthh	2026-05-31 10:03:12.304112	\N	\N	2026-05-31 10:03:12.304112	2999-12-31 23:59:59
3	1	1	205	1	f	45.5000	admin.tthh	2026-05-31 10:03:12.304112	\N	\N	2026-05-31 10:03:12.304112	2999-12-31 23:59:59
\.


--
-- TOC entry 6263 (class 0 OID 41969)
-- Dependencies: 249
-- Data for Name: no_tipo_rol; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.no_tipo_rol (id_notro, id_sicom, id_sisuc, nombre_notro, codigo_notro, es_nomina_normal, aplica_prestamos, meses_calculo_notro, usu_creacion, fecha_creacion, usu_modificacion, fecha_modificacion, fecha_desde, fecha_hasta) FROM stdin;
1	1	1	ROL MENSUAL ORDINARIO	RO-MEN	t	t	1	ADMIN_SISTEMA	2026-04-06 20:25:29.635382	\N	\N	2026-04-06 20:25:29.635382	2999-12-31 23:59:59
2	1	1	DÉCIMO TERCERA REMUNERACIÓN	D13	f	f	12	ADMIN_SISTEMA	2026-04-06 20:25:29.635382	\N	\N	2026-04-06 20:25:29.635382	2999-12-31 23:59:59
3	1	1	DÉCIMO CUARTA REMUNERACIÓN	D14	f	f	12	ADMIN_SISTEMA	2026-04-06 20:25:29.635382	\N	\N	2026-04-06 20:25:29.635382	2999-12-31 23:59:59
4	1	1	LIQUIDACIÓN DE HABERES	LIQ	t	t	1	ADMIN_SISTEMA	2026-04-06 20:25:29.635382	\N	\N	2026-04-06 20:25:29.635382	2999-12-31 23:59:59
5	1	1	PARTICIPACIÓN DE UTILIDADES	UTI	f	f	12	ADMIN_SISTEMA	2026-04-06 20:25:29.635382	\N	\N	2026-04-06 20:25:29.635382	2999-12-31 23:59:59
\.


--
-- TOC entry 6264 (class 0 OID 41988)
-- Dependencies: 250
-- Data for Name: no_tipo_rubro; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.no_tipo_rubro (id_notru, id_sicom, id_sisuc, nombre_notru, signo_notru, color_ui_notru, orden_visual_notru, usu_creacion, fecha_creacion, usu_modificacion, fecha_modificacion, fecha_desde, fecha_hasta, codigo_notru, tipo_movimiento_notru) FROM stdin;
1	1	1	INGRESOS	1	#28A745	1	admin.tthh	2026-05-31 10:11:50.889375	\N	\N	2026-05-31 10:11:50.889375	2999-12-31 23:59:59	INGRESO	I
2	1	1	EGRESOS / DEDUCCIONES	-1	#DC3545	2	admin.tthh	2026-05-31 10:11:50.889375	\N	\N	2026-05-31 10:11:50.889375	2999-12-31 23:59:59	EGRESO	E
3	1	1	PROVISIONES / BENEFICIOS SOCIALES	0	#17A2B8	3	admin.tthh	2026-05-31 10:11:50.889375	\N	\N	2026-05-31 10:11:50.889375	2999-12-31 23:59:59	PROVISION	R
4	1	1	INFORMATIVOS / VARIABLES TECNICAS	0	#6C757D	4	admin.tthh	2026-07-05 12:01:03.001566	\N	\N	2026-07-05 12:01:03.001566	2999-12-31 23:59:59	INFORMATIVO	P
\.


--
-- TOC entry 6359 (class 0 OID 57378)
-- Dependencies: 345
-- Data for Name: no_variable_formula; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.no_variable_formula (id_novaf, id_sicom, codigo_novaf, nombre_novaf, descripcion_novaf, activa_novaf, usu_creacion, fecha_creacion, fecha_desde, fecha_hasta, categoria_novaf) FROM stdin;
8	1	PRESTAMOS	Total Prestamos	\N	t	admin	2026-07-05 15:06:12.627039	2026-07-05 15:06:12.627039	2999-12-31 23:59:59	\N
9	1	BONO_ALIM	Bono Alimentacion	\N	t	admin	2026-07-05 15:06:23.470429	2026-07-05 15:06:23.470429	2999-12-31 23:59:59	\N
1	1	SUELDO	Sueldo	\N	t	admin	2026-07-05 15:04:16.869883	2026-07-05 15:04:16.869883	2999-12-31 23:59:59	ENTRADA
3	1	HORAS_EXTRA_50	Cantidad Horas Extras	\N	t	admin	2026-07-05 15:04:43.19723	2026-07-05 15:04:43.19723	2999-12-31 23:59:59	ENTRADA
4	1	HORAS_ATRASO	Horas de Atraso	\N	t	admin	2026-07-05 15:05:00.955525	2026-07-05 15:05:00.955525	2999-12-31 23:59:59	ENTRADA
2	1	HE_50	Horas Extras 50%	\N	t	admin	2026-07-05 15:04:31.334819	2026-07-05 15:04:31.334819	2999-12-31 23:59:59	CALCULADA
5	1	BASE_IESS	Base IESS	\N	t	admin	2026-07-05 15:05:12.766576	2026-07-05 15:05:12.766576	2999-12-31 23:59:59	TECNICA
6	1	APORTE_IESS	Aporte IESS	\N	t	admin	2026-07-05 15:05:39.723803	2026-07-05 15:05:39.723803	2999-12-31 23:59:59	TECNICA
7	1	BASE_RENTA	Base Renta	\N	t	admin	2026-07-05 15:05:50.803913	2026-07-05 15:05:50.803913	2999-12-31 23:59:59	TECNICA
\.


--
-- TOC entry 6265 (class 0 OID 42008)
-- Dependencies: 251
-- Data for Name: rh_ausentismo; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.rh_ausentismo (id_rhaus, id_sicom, id_sisuc, id_gecon, id_rhmau, fecha_inici_rhaus, fecha_final_rhaus, hora_inici_rhaus, hora_final_rhaus, observacion_rhaus, documento_rhaus, estado_rhaus, usu_creacion, fecha_creacion, usu_modificacion, fecha_modificacion, fecha_desde, fecha_hasta, es_descontado_rhaus, procesado_rhaus, id_nocro_proceso) FROM stdin;
441	1	1	141	4	2026-06-25	2026-06-25	09:00:00	14:00:00	pruebas de aus	\N	PEN	christians	2026-06-25 14:33:16.998	\N	\N	2026-06-25 14:33:17.027	2999-12-31 23:59:59	\N	\N	\N
569	1	1	141	4	2026-06-30	2026-06-30	08:30:00	12:30:00	prubas		PEN	christians	2026-06-30 11:49:11.542	\N	\N	2026-06-30 11:49:11.542	2999-12-31 23:59:59	\N	\N	\N
571	1	1	141	4	2026-06-30	2026-06-30	08:30:00	12:30:00	prubas		PEN	christians	2026-06-30 11:50:06.366	\N	\N	2026-06-30 11:50:06.366	2999-12-31 23:59:59	\N	\N	\N
601	1	1	141	4	2026-06-30	2026-06-30	08:30:00	12:30:00	prubas	C:\\Users\\Christian\\Downloads\\documentos_Talentia\\ausentismos\\ausentismos_601.pdf	PEN	christians	2026-06-30 11:56:14.153	\N	\N	2026-06-30 11:56:14.201	2999-12-31 23:59:59	\N	\N	\N
281	1	1	141	2	2026-06-21	2026-06-21	08:30:00	17:30:00	PRUEBA  varios	\N	REC	christians	2026-07-01 20:50:10.94	\N	\N	2026-07-01 20:50:11.095	2999-12-31 23:59:59	t	\N	\N
641	1	1	141	4	2026-06-30	2026-06-30	08:30:00	12:30:00	prubas		PEN	javiers	2026-07-01 20:58:08.326	\N	\N	2026-07-01 20:58:08.33	2999-12-31 23:59:59	\N	\N	\N
501	1	1	421	2	2026-06-29	2026-06-30	08:30:00	17:30:00	prubas 1	\N	PEN	christians	2026-06-30 11:16:21.22	\N	\N	2026-06-30 11:16:21.293	2999-12-31 23:59:59	\N	\N	\N
223	1	1	506	2	2026-06-25	2026-06-28	08:32:00	12:30:00	Actualización: Cambiada fecha final de 29 a 32.	pruebas.pdf	PEN	christians	2026-06-20 18:09:52.324	christians	2026-06-20 18:15:43.152	2026-06-20 18:09:57.939	2026-06-20 18:15:43.152	\N	\N	\N
241	1	1	506	2	2026-06-25	2026-06-28	08:32:00	12:30:00	Actualización: Cambiada fecha final de 29 a 32.	pruebaUno.pdf	PEN	christians	2026-06-20 18:14:58.464	christians	2026-06-20 18:17:03.079	2026-06-20 18:15:03.994	2026-06-20 18:17:03.079	\N	\N	\N
221	1	1	507	4	2026-06-25	2026-06-28	08:30:00	12:30:00	Actualización: Cambiada fecha final de 29 a 30.	pruebas.pdf	PEN	christians	2026-06-20 18:07:48.916	christians	2026-06-20 18:44:16.519	2026-06-20 18:07:53.462	2026-06-20 18:44:16.519	\N	\N	\N
61	1	1	141	4	2026-06-25	2026-06-28	\N	\N	Actualización: Cambiada fecha final de 27 a 28.	\N	PEN	christians	2026-06-18 10:29:58.817	christians	2026-06-22 21:42:25.438	2026-06-18 10:30:03.453	2026-06-22 21:42:25.438	f	\N	\N
81	1	1	141	4	2026-06-25	2026-06-28	\N	\N	Actualización: Cambiada fecha final de 27 a 28.	\N	PEN	christians	2026-06-18 11:25:50.867	christians	2026-06-22 21:44:31.726	2026-06-18 11:25:50.867	2026-06-22 21:44:31.726	f	\N	\N
221	1	1	507	4	2026-06-25	2026-06-28	08:30:00	12:30:00	Actualización: Cambiada fecha final de 29 a 30.	pruebas.pdf	APR	christians	2026-06-20 18:44:16.222	christians	2026-06-25 15:57:04.929	2026-06-20 18:44:28.4	2026-06-25 15:57:04.929	t	\N	\N
141	1	1	507	5	2026-06-25	2026-06-28	08:30:00	12:30:00	Actualización: Cambiada fecha final de 29 a 30.	\N	PEN	christians	2026-06-20 09:12:07.676	christians	2026-06-20 11:58:49.731	2026-06-20 09:12:07.701	2026-06-20 11:58:49.731	f	\N	\N
1	1	1	1	1	2026-05-14	2026-05-15	\N	\N	Reposo médico de 48 horas emitido por el seguro social debido a cuadro gripal severo.	/uploads/justificativos/2026/05/cert_med_506_1405.pdf	APR	admin.tthh	2026-05-31 10:30:00.227482	christians	2026-06-21 22:32:57.428	2026-05-31 10:30:00.227482	2026-06-21 22:32:57.428	f	\N	\N
2	1	1	2	2	2026-05-28	2026-05-28	14:00:00	16:00:00	Trámite urgente en la agencia de matriculación vehicular nacional.	\N	PEN	sergio.dev	2026-05-31 10:30:00.227482	christians	2026-06-21 22:56:01.797	2026-05-31 10:30:00.227482	2026-06-21 22:56:01.797	f	\N	\N
161	1	1	507	5	2026-06-25	2026-06-28	08:30:00	12:30:00	Actualización: Cambiada fecha final de 29 a 30.	\N	PEN	christians	2026-06-20 12:02:10.222	christians	2026-06-20 12:21:15.123	2026-06-20 12:02:17.556	2026-06-20 12:21:15.123	f	\N	\N
222	1	1	507	2	2026-06-25	2026-06-28	08:30:00	12:30:00	Actualización: Cambiada fecha final de 29 a 30.	pruebas.pdf	PEN	christians	2026-06-20 18:08:35.539	christians	2026-06-21 23:14:57.597	2026-06-20 18:08:39.253	2026-06-21 23:14:57.597	\N	\N	\N
3	1	1	507	4	2026-06-30	2026-07-01	\N	\N	Solicitud de vacaciones por motivos personales.	\N	PEN	admin.tthh	2026-05-31 10:30:00.227482	christians	2026-06-22 20:49:37.65	2026-06-17 21:07:25.81	2026-06-22 20:49:37.65	f	\N	\N
21	1	1	507	4	2026-06-30	2026-07-01	\N	\N	Solicitud de vacaciones por motivos personales.	\N	PEN	christians	2026-06-17 21:07:57.769	christians	2026-06-22 20:51:18.31	2026-06-17 21:07:57.777	2026-06-22 20:51:18.31	f	\N	\N
141	1	1	507	5	2026-06-25	2026-06-28	08:30:00	12:30:00	Actualización: Cambiada fecha final de 29 a 30.	\N	PEN	christians	2026-06-20 11:58:41.345	christians	2026-06-20 13:00:01.369	2026-06-20 11:59:45.227	2026-06-20 13:00:01.369	f	\N	\N
241	1	1	506	2	2026-06-25	2026-06-28	08:32:00	12:30:00	Actualización: Cambiada fecha final de 29 a 32.	\N	APR	christians	2026-06-20 18:17:03.073	christians	2026-06-22 21:22:37.382	2026-06-20 18:17:30.532	2026-06-22 21:22:37.382	t	\N	\N
141	1	1	507	5	2026-06-25	2026-06-28	\N	\N	Actualización: Cambiada fecha final de 29 a 30.	\N	APR	christians	2026-06-20 13:00:01.118	christians	2026-06-20 13:13:18.583	2026-06-20 13:01:33.804	2026-06-20 13:13:18.583	f	\N	\N
41	1	1	507	4	2026-06-30	2026-07-01	\N	\N	Solicitud de vacaciones por motivos personales.	\N	PEN	christians	2026-06-17 21:12:08.006	christians	2026-06-22 21:36:29.125	2026-06-17 21:12:08.017	2026-06-22 21:36:29.125	f	\N	\N
182	1	1	507	4	2026-06-25	2026-06-28	08:30:00	12:30:00	Actualización: Cambiada fecha final de 29 a 30.	prueba.pdf	PEN	christians	2026-06-20 16:58:50.814	christians	2026-06-20 16:59:23.794	2026-06-20 16:58:59.698	2026-06-20 16:59:23.794	\N	\N	\N
141	1	1	507	5	2026-06-25	2026-06-28	08:30:00	12:30:00	Actualización: Cambiada fecha final de 29 a 30.	\N	REC	christians	2026-06-20 13:13:18.563	christians	2026-06-20 13:15:27.735	2026-06-20 13:13:24.943	2026-06-20 13:15:27.735	f	\N	\N
82	1	1	505	4	2026-06-25	2026-06-28	\N	\N	Actualización: Cambiada fecha final de 27 a 28.	\N	PEN	christians	2026-06-18 11:28:27.007	christians	2026-06-25 15:59:28.66	2026-06-18 11:28:27.007	2026-06-25 15:59:28.66	f	\N	\N
141	1	1	507	5	2026-06-25	2026-06-28	08:30:00	12:30:00	Actualización: Cambiada fecha final de 29 a 30.	\N	REC	christians	2026-06-20 13:15:27.728	christians	2026-06-20 13:22:18.576	2026-06-20 13:15:32.807	2026-06-20 13:22:18.576	f	\N	\N
181	1	1	507	1	2026-06-25	2026-06-28	08:30:00	12:30:00	Actualización: Cambiada fecha final de 29 a 30.	prueba.pdf	PEN	christians	2026-06-20 16:55:17.487	christians	2026-06-20 16:56:44.986	2026-06-20 16:55:25.798	2026-06-20 16:56:44.986	\N	\N	\N
181	1	1	507	1	2026-06-25	2026-06-28	08:30:00	12:30:00	Actualización: Cambiada fecha final de 29 a 30.	prueba.pdf	PEN	christians	2026-06-20 16:56:36.296	christians	2026-06-20 16:58:09.989	2026-06-20 16:56:48.216	2026-06-20 16:58:09.989	\N	\N	\N
182	1	1	507	4	2026-06-25	2026-06-28	08:30:00	12:30:00	Actualización: Cambiada fecha final de 29 a 30.	prueba.pdf	PEN	christians	2026-06-20 16:58:27.369	christians	2026-06-20 16:58:57.955	2026-06-20 16:58:30.075	2026-06-20 16:58:57.955	\N	\N	\N
183	1	1	507	4	2026-06-25	2026-06-28	08:30:00	12:30:00	Actualización: Cambiada fecha final de 29 a 30.	prueba.pdf	PEN	christians	2026-06-20 17:03:56.874	christians	2026-06-20 17:04:43.847	2026-06-20 17:04:02.957	2026-06-20 17:04:43.847	\N	\N	\N
183	1	1	507	4	2026-06-25	2026-06-28	08:30:00	12:30:00	Actualización: Cambiada fecha final de 29 a 30.	prueba.pdf	PEN	christians	2026-06-20 17:04:36.127	christians	2026-06-20 17:36:03.852	2026-06-20 17:05:13.629	2026-06-20 17:36:03.852	\N	\N	\N
183	1	1	507	4	2026-06-25	2026-06-28	08:30:00	12:30:00	Actualización: Cambiada fecha final de 29 a 30.	\N	APR	christians	2026-06-20 17:36:03.502	christians	2026-06-20 17:36:03.502	2026-06-20 17:37:30.714	2999-12-31 23:59:59	t	\N	\N
141	1	1	507	3	2026-06-25	2026-06-28	08:30:00	12:30:00	Actualización: Cambiada fecha final de 29 a 30.	\N	APR	christians	2026-06-20 13:22:18.556	\N	\N	2026-06-20 13:22:24.585	2999-12-31 23:59:59	f	\N	\N
281	1	1	141	2	2026-06-21	2026-06-21	08:30:00	17:30:00	PRUEBA	\N	PEN	christians	2026-06-21 21:43:05.459	christians	2026-06-21 23:08:59.928	2026-06-21 21:43:05.533	2026-06-21 23:08:59.928	\N	\N	\N
643	1	1	141	4	2026-06-30	2026-06-30	08:30:00	12:30:00	PRUEBA DE CARGA		PEN	javiers	2026-07-01 21:09:21.791	\N	\N	2026-07-01 21:09:21.811	2999-12-31 23:59:59	\N	\N	\N
281	1	1	141	2	2026-06-21	2026-06-21	08:30:00	17:30:00	PRUEBA  varios	\N	PEN	christians	2026-06-21 23:08:59.847	christians	2026-06-21 23:49:11.839	2026-06-21 23:08:59.935	2026-06-21 23:49:11.839	\N	\N	\N
645	1	1	141	4	2026-06-30	2026-06-30	08:30:00	12:30:00	PRUEBA DE CARGA		PEN	javiers	2026-07-01 21:12:35.915	\N	\N	2026-07-01 21:12:35.92	2999-12-31 23:59:59	\N	\N	\N
281	1	1	141	2	2026-06-21	2026-06-21	08:30:00	17:00:00	PRUEBA  varios	\N	PEN	christians	2026-06-21 23:49:11.792	christians	2026-06-21 23:49:38.723	2026-06-21 23:49:11.846	2026-06-21 23:49:38.723	\N	\N	\N
661	1	1	141	4	2026-06-30	2026-06-30	08:30:00	12:30:00	PRUEBA DE CARGA		PEN	javiers	2026-07-01 21:16:58.218	\N	\N	2026-07-01 21:16:58.236	2999-12-31 23:59:59	\N	\N	\N
681	1	1	141	4	2026-06-30	2026-06-30	08:30:00	12:30:00	PRUEBA DE CARGA	C:\\Users\\Christian\\Downloads\\documentos_Talentia\\ausentismos\\ausentismos_681.pdf	PEN	javiers	2026-07-01 21:28:02.353	\N	\N	2026-07-01 21:28:02.427	2999-12-31 23:59:59	\N	\N	\N
341	1	1	2	4	2026-06-21	2026-06-21	01:00:00	06:00:00		\N	PEN	christians	2026-06-21 23:19:25.035	christians	2026-06-22 20:50:07.203	2026-06-21 23:19:25.101	2026-06-22 20:50:07.203	\N	\N	\N
21	1	1	507	4	2026-06-29	2026-07-01	\N	\N	Solicitud de vacaciones por motivos personales.	\N	PEN	christians	2026-06-22 20:51:18.305	christians	2026-06-22 20:51:49.458	2026-06-22 20:51:18.313	2026-06-22 20:51:49.458	\N	\N	\N
21	1	1	507	4	2026-06-29	2026-07-01	12:30:00	14:30:00	Solicitud de vacaciones por motivos personales.	\N	PEN	christians	2026-06-22 20:51:49.449	\N	\N	2026-06-22 20:51:49.459	2999-12-31 23:59:59	\N	\N	\N
401	1	1	1	2	2026-06-25	2026-06-25	12:00:00	14:00:00	pruebas	\N	PEN	christians	2026-06-25 13:46:08.147	\N	\N	2026-06-25 13:46:08.165	2999-12-31 23:59:59	\N	\N	\N
402	1	1	1	2	2026-06-25	2026-06-25	12:00:00	14:00:00	pruebas	\N	PEN	christians	2026-06-25 13:46:35.813	\N	\N	2026-06-25 13:46:35.816	2999-12-31 23:59:59	\N	\N	\N
421	1	1	1	4	2026-06-25	2026-06-25	10:00:00	11:00:00	pruebas de ausentismos	\N	PEN	christians	2026-06-25 14:12:38.78	\N	\N	2026-06-25 14:12:38.793	2999-12-31 23:59:59	\N	\N	\N
461	1	1	2	2	2026-06-25	2026-06-25	10:00:00	12:00:00	pruebas	\N	PEN	christians	2026-06-25 15:15:56.806	\N	\N	2026-06-25 15:15:56.812	2999-12-31 23:59:59	\N	\N	\N
462	1	1	2	2	2026-06-25	2026-06-25	10:00:00	12:00:00	pruebas	\N	PEN	christians	2026-06-25 15:16:12.686	\N	\N	2026-06-25 15:16:12.693	2999-12-31 23:59:59	\N	\N	\N
463	1	1	2	2	2026-06-25	2026-06-25	10:00:00	12:00:00	pruebas	\N	PEN	christians	2026-06-25 15:17:26.727	\N	\N	2026-06-25 15:17:26.734	2999-12-31 23:59:59	\N	\N	\N
481	1	1	506	4	2026-06-25	2026-06-25	15:00:00	17:00:00	pruebas	\N	PEN	christians	2026-06-25 15:41:49.227	christians	2026-06-25 15:42:14.525	2026-06-25 15:41:49.267	2026-06-25 15:42:14.525	\N	\N	\N
221	1	1	507	4	2026-06-25	2026-06-28	08:30:00	12:30:00	Actualización: Cambiada fecha final de 29 a 30.	C:\\Users\\Christian\\Downloads\\documentos_Talentia\\ausentismos\\ausentismos_221.pdf	PEN	christians	2026-06-25 15:57:04.929	\N	\N	2026-06-25 15:57:04.935	2999-12-31 23:59:59	\N	\N	\N
564	1	1	421	2	2026-06-29	2026-06-30	08:30:00	17:30:00	prubas 1	\N	PEN	christians	2026-06-30 11:39:19.653	christians	2026-06-30 11:41:14.341	2026-06-30 11:39:19.653	2026-06-30 11:41:14.341	\N	\N	\N
601	1	1	141	4	2026-06-30	2026-06-30	08:30:00	12:30:00	prubas		PEN	christians	2026-06-30 11:55:21.541	christians	2026-06-30 11:56:14.195	2026-06-30 11:55:21.567	2026-06-30 11:56:14.195	\N	\N	\N
502	1	1	421	2	2026-06-29	2026-06-30	08:30:00	17:30:00	prubas 1	\N	PEN	christians	2026-06-30 11:18:36.951	\N	\N	2026-06-30 11:18:36.953	2999-12-31 23:59:59	\N	\N	\N
521	1	1	421	2	2026-06-29	2026-06-30	08:30:00	17:30:00	prubas 1	\N	PEN	christians	2026-06-30 11:21:49.329	\N	\N	2026-06-30 11:21:49.339	2999-12-31 23:59:59	\N	\N	\N
561	1	1	421	2	2026-06-29	2026-06-30	08:30:00	17:30:00	prubas 1	\N	PEN	christians	2026-06-30 11:37:09.914	\N	\N	2026-06-30 11:37:09.919	2999-12-31 23:59:59	\N	\N	\N
562	1	1	421	2	2026-06-29	2026-06-30	08:30:00	17:30:00	prubas 1	\N	PEN	christians	2026-06-30 11:37:24.079	\N	\N	2026-06-30 11:37:24.083	2999-12-31 23:59:59	\N	\N	\N
563	1	1	421	2	2026-06-29	2026-06-30	08:30:00	17:30:00	prubas 1	\N	PEN	christians	2026-06-30 11:37:45.325	\N	\N	2026-06-30 11:37:45.336	2999-12-31 23:59:59	\N	\N	\N
565	1	1	421	2	2026-06-29	2026-06-30	08:30:00	17:30:00	prubas 1	\N	PEN	christians	2026-06-30 11:39:46.007	\N	\N	2026-06-30 11:39:46.007	2999-12-31 23:59:59	\N	\N	\N
564	1	1	421	2	2026-06-29	2026-06-30	08:30:00	17:30:00	prubas 1	\N	PEN	christians	2026-06-30 11:41:14.267	\N	\N	2026-06-30 11:41:14.348	2999-12-31 23:59:59	\N	\N	\N
566	1	1	421	2	2026-06-29	2026-06-30	08:30:00	17:30:00	prubas 1		PEN	christians	2026-06-30 11:47:10.574	\N	\N	2026-06-30 11:47:10.574	2999-12-31 23:59:59	\N	\N	\N
567	1	1	421	2	2026-06-29	2026-06-30	08:30:00	17:30:00	prubas 1		PEN	christians	2026-06-30 11:47:43.279	\N	\N	2026-06-30 11:47:43.28	2999-12-31 23:59:59	\N	\N	\N
570	1	1	421	2	2026-06-29	2026-06-30	08:30:00	17:30:00	prubas 1		PEN	christians	2026-06-30 11:49:12.965	\N	\N	2026-06-30 11:49:12.967	2999-12-31 23:59:59	\N	\N	\N
602	1	1	421	2	2026-06-29	2026-06-30	08:30:00	17:30:00	prubas 1		PEN	christians	2026-06-30 11:55:24.582	\N	\N	2026-06-30 11:55:24.587	2999-12-31 23:59:59	\N	\N	\N
581	1	1	421	2	2026-06-29	2026-06-30	08:30:00	17:30:00	prubas 1		APR	christians	2026-07-01 20:50:33.701	\N	\N	2026-07-01 20:50:33.842	2999-12-31 23:59:59	t	\N	\N
642	1	1	421	2	2026-06-29	2026-06-30	08:30:00	17:30:00	prubas 1		PEN	javiers	2026-07-01 20:58:14.121	\N	\N	2026-07-01 20:58:14.121	2999-12-31 23:59:59	\N	\N	\N
644	1	1	421	2	2026-06-29	2026-06-30	08:30:00	17:30:00	PRUEBA DE CARGA		PEN	javiers	2026-07-01 21:09:27.327	\N	\N	2026-07-01 21:09:27.327	2999-12-31 23:59:59	\N	\N	\N
646	1	1	421	2	2026-06-29	2026-06-30	08:30:00	17:30:00	PRUEBA DE CARGA		PEN	javiers	2026-07-01 21:13:16.727	\N	\N	2026-07-01 21:13:16.727	2999-12-31 23:59:59	\N	\N	\N
662	1	1	421	2	2026-06-29	2026-06-30	08:30:00	17:30:00	PRUEBA DE CARGA		PEN	javiers	2026-07-01 21:17:07.305	\N	\N	2026-07-01 21:17:07.309	2999-12-31 23:59:59	\N	\N	\N
682	1	1	421	2	2026-06-29	2026-06-30	08:30:00	17:30:00	PRUEBA DE CARGA		ING	javiers	2026-07-01 21:24:36.33	\N	\N	2026-07-01 21:24:36.33	2999-12-31 23:59:59	\N	\N	\N
621	1	1	506	4	2026-06-30	2026-06-30	09:30:00	11:30:00	pruebas	\N	PEN	christians	2026-06-30 12:01:30.545	christians	2026-06-30 12:01:46.907	2026-06-30 12:01:30.546	2026-06-30 12:01:46.907	\N	\N	\N
181	1	1	507	4	2026-06-25	2026-06-28	08:30:00	12:30:00	Actualización: Cambiada fecha final de 29 a 30.	prueba.pdf	PEN	christians	2026-06-20 16:58:06.829	christians	2026-06-30 15:35:46.766	2026-06-20 16:58:11.443	2026-06-30 15:35:46.766	\N	\N	\N
181	1	1	507	4	2026-06-25	2026-06-28	08:30:00	12:30:00	Actualización: Cambiada fecha final de 29 a 30.	prueba.pdf	APR	christians	2026-06-30 15:35:46.52	\N	\N	2026-06-30 15:35:47.517	2999-12-31 23:59:59	t	\N	\N
101	1	1	505	4	2026-06-25	2026-06-28	08:30:00	12:30:00	Actualización: Cambiada fecha final de 29 a 30.	\N	PEN	christians	2026-06-18 14:30:32.469	christians	2026-06-30 16:09:13.031	2026-06-18 14:30:32.469	2026-06-30 16:09:13.031	f	\N	\N
102	1	1	141	4	2026-06-25	2026-06-28	08:30:00	12:30:00	Actualización: Cambiada fecha final de 29 a 30.	\N	PEN	christians	2026-06-18 14:34:20.663	christians	2026-06-30 16:10:35.282	2026-06-18 14:34:20.663	2026-06-30 16:10:35.282	f	\N	\N
182	1	1	507	4	2026-06-25	2026-06-28	08:30:00	12:30:00	Actualización: Cambiada fecha final de 29 a 30.	prueba.pdf	PEN	christians	2026-06-20 16:59:18.404	christians	2026-06-30 16:13:34.184	2026-06-20 16:59:25.446	2026-06-30 16:13:34.184	\N	\N	\N
201	1	1	507	4	2026-06-25	2026-06-28	08:30:00	12:30:00	Actualización: Cambiada fecha final de 29 a 30.	pruebas.pdf	PEN	christians	2026-06-20 17:42:06.393	christians	2026-06-30 16:23:28.687	2026-06-20 17:42:11.291	2026-06-30 16:23:28.687	\N	\N	\N
201	1	1	507	4	2026-06-25	2026-06-28	08:30:00	12:30:00	Actualización: Cambiada fecha final de 29 a 30.	pruebas.pdf	APR	christians	2026-06-30 16:23:28.687	\N	\N	2026-06-30 16:23:28.744	2999-12-31 23:59:59	t	\N	\N
82	1	1	505	4	2026-06-25	2026-06-28	10:00:00	14:00:00	Actualización: Cambiada fecha final de 27 a 28.	C:\\Users\\Christian\\Downloads\\documentos_Talentia\\ausentismos\\ausentismos_82.pdf	PEN	christians	2026-06-25 15:59:28.659	\N	\N	2026-06-25 15:59:28.66	2999-12-31 23:59:59	\N	\N	\N
261	1	1	506	2	2026-06-25	2026-06-28	08:32:00	12:30:00	Actualización: Cambiada fecha final de 29 a 32.	pruebaUno.pdf	PEN	christians	2026-06-21 20:24:00.375	maiteg	2026-07-01 12:43:27.368	2026-06-21 20:24:01.001	2026-07-01 12:43:27.368	\N	\N	\N
1	1	1	1	4	2026-05-14	2026-05-15	08:00:00	17:00:00	Reposo médico de 48 horas emitido por el seguro social debido a cuadro gripal severo.	\N	PEN	christians	2026-06-21 22:32:56.569	maiteg	2026-07-01 12:44:07.738	2026-06-21 22:32:57.453	2026-07-01 12:44:07.738	\N	\N	\N
301	1	1	421	2	2026-06-21	2026-06-21	09:00:00	18:00:00	por pruebas	\N	PEN	christians	2026-06-21 22:54:22.573	maiteg	2026-07-01 12:45:01.59	2026-06-21 22:54:22.633	2026-07-01 12:45:01.59	\N	\N	\N
321	1	1	1	4	2026-06-21	2026-06-21	08:00:00	17:00:00	calamidad	\N	PEN	christians	2026-06-21 23:03:03.71	christians	2026-07-01 14:03:57.166	2026-06-21 23:03:03.761	2026-07-01 14:03:57.166	\N	\N	\N
2	1	1	2	2	2026-05-28	2026-05-28	14:00:00	17:00:00	Trámite urgente en la agencia de matriculación vehicular nacional.	\N	PEN	christians	2026-06-21 22:56:01.727	christians	2026-07-01 14:24:45.671	2026-06-21 22:56:01.811	2026-07-01 14:24:45.671	\N	\N	\N
2	1	1	2	2	2026-05-28	2026-05-28	14:00:00	17:00:00	Trámite urgente en la agencia de matriculación vehicular nacional.	\N	APR	christians	2026-07-01 14:24:45.668	\N	\N	2026-07-01 14:24:45.744	2999-12-31 23:59:59	t	\N	\N
222	1	1	1	2	2026-06-25	2026-06-28	08:30:00	12:30:01	Actualización: Cambiada fecha final de 29 a 30.	\N	PEN	christians	2026-06-21 23:14:57.555	christians	2026-07-01 15:21:56.03	2026-06-21 23:14:57.602	2026-07-01 15:21:56.03	\N	\N	\N
83	1	1	505	4	2026-06-25	2026-06-28	\N	\N	Actualización: Cambiada fecha final de 27 a 28.	\N	PEN	christians	2026-06-18 11:32:23.139	christians	2026-07-01 15:35:54.559	2026-06-18 11:32:23.139	2026-07-01 15:35:54.559	f	\N	\N
361	1	1	1	4	2026-06-21	2026-06-21	09:00:00	10:00:00	pruebas	\N	PEN	christians	2026-06-21 23:47:20.891	christians	2026-07-01 15:55:12.655	2026-06-21 23:47:20.959	2026-07-01 15:55:12.655	\N	\N	\N
361	1	1	1	4	2026-06-21	2026-06-21	09:00:00	10:00:00	pruebas	\N	APR	christians	2026-07-01 15:55:08.842	\N	\N	2026-07-01 15:55:49.977	2999-12-31 23:59:59	t	\N	\N
281	1	1	141	2	2026-06-21	2026-06-21	08:30:00	17:30:00	PRUEBA  varios	\N	PEN	christians	2026-06-21 23:49:38.717	christians	2026-07-01 20:50:10.957	2026-06-21 23:49:38.726	2026-07-01 20:50:10.957	\N	\N	\N
581	1	1	421	2	2026-06-29	2026-06-30	08:30:00	17:30:00	prubas 1		PEN	christians	2026-06-30 11:50:30.221	christians	2026-07-01 20:50:33.708	2026-06-30 11:50:30.256	2026-07-01 20:50:33.708	\N	\N	\N
681	1	1	141	4	2026-06-30	2026-06-30	08:30:00	12:30:00	PRUEBA DE CARGA		ING	javiers	2026-07-01 21:24:33.925	javiers	2026-07-01 21:28:02.424	2026-07-01 21:24:33.974	2026-07-01 21:28:02.424	\N	\N	\N
3	1	1	507	4	2026-06-30	2026-07-01	10:00:00	12:00:00	Solicitud de vacaciones por motivos personales.	\N	PEN	christians	2026-06-22 20:49:37.35	maiteg	2026-07-01 22:10:37.742	2026-06-22 20:49:37.665	2026-07-01 22:10:37.742	\N	\N	\N
3	1	1	507	4	2026-06-30	2026-07-01	10:00:00	12:00:00	Solicitud de vacaciones por motivos personales.	\N	REC	maiteg	2026-07-01 22:10:37.725	\N	\N	2026-07-01 22:10:37.821	2999-12-31 23:59:59	t	\N	\N
701	1	1	2	2	2026-07-13	2026-07-13	08:30:00	10:30:00	PERMISOS PERSONALES	\N	ING	pabloz	2026-07-13 10:51:48.115	pabloz	2026-07-13 10:53:16.761	2026-07-13 10:51:48.128	2026-07-13 10:53:16.761	\N	\N	\N
701	1	1	2	2	2026-07-13	2026-07-13	08:30:00	10:30:00	PERMISOS PERSONALES	C:\\Users\\Christian\\Downloads\\documentos_Talentia\\ausentismos\\ausentismos_701.pdf	PEN	pabloz	2026-07-13 10:53:16.657	christians	2026-07-13 10:56:08.223	2026-07-13 10:53:16.764	2026-07-13 10:56:08.223	\N	\N	\N
701	1	1	2	2	2026-07-13	2026-07-13	08:30:00	10:30:00	PERMISOS PERSONALES	C:\\Users\\Christian\\Downloads\\documentos_Talentia\\ausentismos\\ausentismos_701.pdf	APR	christians	2026-07-13 10:56:08.215	\N	\N	2026-07-13 10:56:08.333	2999-12-31 23:59:59	t	\N	\N
341	1	1	2	4	2026-06-21	2026-06-21	01:00:00	06:00:00	prueba	\N	PEN	christians	2026-06-22 20:50:07.198	christians	2026-07-14 16:05:08.965	2026-06-22 20:50:07.203	2026-07-14 16:05:08.965	\N	\N	\N
341	1	1	2	4	2026-06-21	2026-06-21	01:00:00	06:00:00	prueba	\N	APR	christians	2026-07-14 16:05:08.903	\N	\N	2026-07-14 16:05:09.669	2999-12-31 23:59:59	t	\N	\N
381	1	1	506	2	2026-06-25	2026-06-28	08:32:00	12:30:00	Actualización: Cambiada fecha final de 29 a 32.	pruebaUno.pdf	PEN	christians	2026-06-24 21:20:48.001	\N	\N	2026-06-24 21:20:48.487	2999-12-31 23:59:59	\N	\N	\N
481	1	1	506	4	2026-06-25	2026-06-25	15:00:00	17:00:00	pruebas	C:\\Users\\Christian\\Downloads\\documentos_Talentia\\ausentismos\\ausentismos_481.pdf	PEN	christians	2026-06-25 15:42:13.747	\N	\N	2026-06-25 15:42:14.525	2999-12-31 23:59:59	\N	\N	\N
522	1	1	506	2	2026-06-25	2026-06-28	08:32:00	12:30:00	Actualización: Cambiada fecha final de 29 a 32.	pruebaUno.pdf	PEN	christians	2026-06-30 11:23:55.476	\N	\N	2026-06-30 11:23:55.48	2999-12-31 23:59:59	\N	\N	\N
541	1	1	506	2	2026-06-25	2026-06-28	08:32:00	12:30:00	Actualización: Cambiada fecha final de 29 a 32.	\N	PEN	christians	2026-06-30 11:25:35.673	\N	\N	2026-06-30 11:25:35.682	2999-12-31 23:59:59	\N	\N	\N
568	1	1	506	4	2026-06-25	2026-06-28	08:32:00	12:30:00	Actualización: Cambiada fecha final de 29 a 32.	\N	PEN	christians	2026-06-30 11:48:32.782	\N	\N	2026-06-30 11:48:32.785	2999-12-31 23:59:59	\N	\N	\N
621	1	1	506	4	2026-06-30	2026-06-30	09:30:00	11:30:00	pruebas	C:\\Users\\Christian\\Downloads\\documentos_Talentia\\ausentismos\\ausentismos_621.pdf	PEN	christians	2026-06-30 12:01:46.9	\N	\N	2026-06-30 12:01:46.911	2999-12-31 23:59:59	\N	\N	\N
261	1	1	506	2	2026-06-25	2026-06-28	08:32:00	12:30:00	Actualización: Cambiada fecha final de 29 a 32.	pruebaUno.pdf	APR	maiteg	2026-07-01 12:43:27.253	\N	\N	2026-07-01 12:43:28.202	2999-12-31 23:59:59	t	\N	\N
\.


--
-- TOC entry 6266 (class 0 OID 42028)
-- Dependencies: 252
-- Data for Name: rh_caract_emplea; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.rh_caract_emplea (id_rhcem, id_sicom, id_sisuc, nombre_rhcem, descripcion_rhcem, tipo_dato_rhcem, tiene_valor_rhcem, grupo_rhcem, usu_creacion, fecha_creacion, usu_modificacion, fecha_modificacion, fecha_desde, fecha_hasta, tiene_val_rhcem) FROM stdin;
1	1	1	TALLA DE CAMISETA / UNIFORME	Dimensión textil del colaborador para la entrega anual de dotación y ropa de trabajo.	1	t	DOTACIÓN Y SEGURIDAD	admin.tthh	2026-05-31 10:35:13.489854	\N	\N	2026-05-31 10:35:13.489854	2999-12-31 23:59:59	t
2	1	1	DISPONE DE LICENCIA DE CONDUCIR VIGENTE	Indica si el colaborador cuenta con habilitación legal para operar vehículos institucionales.	3	t	LOGÍSTICA Y REQUISITOS	admin.tthh	2026-05-31 10:35:13.489854	\N	\N	2026-05-31 10:35:13.489854	2999-12-31 23:59:59	t
3	1	1	GRUPO SANGUÍNEO Y FACTOR RH	Información de salud crucial para protocolos de emergencia o accidentes laborales.	1	t	FICHA MÉDICA / SALUD	admin.tthh	2026-05-31 10:35:13.489854	\N	\N	2026-05-31 10:35:13.489854	2999-12-31 23:59:59	t
4	1	1	PORCENTAJE DE DISCAPACIDAD CALIFICADO	Grado numérico oficial emitido por el organismo de salud pública regulador.	2	t	FICHA MÉDICA / SALUD	admin.tthh	2026-05-31 10:35:13.489854	\N	\N	2026-05-31 10:35:13.489854	2999-12-31 23:59:59	t
\.


--
-- TOC entry 6267 (class 0 OID 42046)
-- Dependencies: 253
-- Data for Name: rh_cargo; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.rh_cargo (id_rhcar, id_sicom, id_sisuc, nombre_rhcar, descripcion_rhcar, sueldo_min_rhcar, sueldo_max_rhcar, nivel_rhcar, activo_rhcar, usu_creacion, fecha_creacion, usu_modificacion, fecha_modificacion, fecha_desde, fecha_hasta) FROM stdin;
1	1	1	GERENTE GENERAL	Máxima autoridad ejecutiva, responsable de la toma de decisiones estratégicas.	3500.00	6000.00	3	t	ADMIN_SISTEMA	2026-04-06 20:14:17.032335	\N	\N	2026-04-06 20:14:17.032335	2999-12-31 23:59:59
2	1	1	DESARROLLADOR SENIOR	Liderazgo técnico en desarrollo de software, arquitectura y mentoría.	1800.00	3000.00	1	t	ADMIN_SISTEMA	2026-04-06 20:14:17.032335	\N	\N	2026-04-06 20:14:17.032335	2999-12-31 23:59:59
3	1	1	CONTADOR GENERAL	Gestión de estados financieros, cumplimiento tributario y auditoría interna.	1200.00	2200.00	2	t	ADMIN_SISTEMA	2026-04-06 20:14:17.032335	\N	\N	2026-04-06 20:14:17.032335	2999-12-31 23:59:59
4	1	1	ANALISTA DE TALENTO HUMANO	Gestión de nómina, selección de personal y bienestar laboral.	800.00	1500.00	1	t	ADMIN_SISTEMA	2026-04-06 20:14:17.032335	\N	\N	2026-04-06 20:14:17.032335	2999-12-31 23:59:59
\.


--
-- TOC entry 6268 (class 0 OID 42067)
-- Dependencies: 254
-- Data for Name: rh_causa_salida; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.rh_causa_salida (id_rhcsa, id_sicom, id_sisuc, nombre_rhcsa, codigo_legal_rhcsa, paga_indemnizacion_rhcsa, permite_recontratar_rhcsa, requiere_soporte_rhcsa, usu_creacion, fecha_creacion, usu_modificacion, fecha_modificacion, fecha_desde, fecha_hasta) FROM stdin;
1	1	1	RENUNCIA VOLUNTARIA DEL TRABAJADOR	ART-169-2	f	t	t	admin.tthh	2026-05-31 10:38:56.119965	\N	\N	2026-05-31 10:38:56.119965	2999-12-31 23:59:59
2	1	1	DESPIDO INTEMPESTIVO / UNILATERAL	ART-188	t	t	t	admin.tthh	2026-05-31 10:38:56.119965	\N	\N	2026-05-31 10:38:56.119965	2999-12-31 23:59:59
3	1	1	CONCLUSIÓN DEL PLAZO ESTIPULADO EN EL CONTRATO	ART-169-3	f	t	f	admin.tthh	2026-05-31 10:38:56.119965	\N	\N	2026-05-31 10:38:56.119965	2999-12-31 23:59:59
4	1	1	TERMINACIÓN POR CAUSAS JUSTIFICADAS / VISTO BUENO (FALTAS GRAVES)	ART-172	f	f	t	admin.tthh	2026-05-31 10:38:56.119965	\N	\N	2026-05-31 10:38:56.119965	2999-12-31 23:59:59
\.


--
-- TOC entry 6269 (class 0 OID 42086)
-- Dependencies: 255
-- Data for Name: rh_condicion; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.rh_condicion (id_rhcon, id_sicom, id_sisuc, nombre_rhcon, codigo_rhcon, aplica_exoneracion_rhcon, porcentaje_bono_rhcon, usu_creacion, fecha_creacion, usu_modificacion, fecha_modificacion, fecha_desde, fecha_hasta) FROM stdin;
1	1	1	NINGUNA	N/A	f	0.00	ADMIN_SISTEMA	2026-04-06 20:23:50.677533	\N	\N	2026-04-06 20:23:50.677533	2999-12-31 23:59:59
2	1	1	DISCAPACIDAD	DISC	t	0.00	ADMIN_SISTEMA	2026-04-06 20:23:50.677533	\N	\N	2026-04-06 20:23:50.677533	2999-12-31 23:59:59
3	1	1	SUSTITUTO DISCAPACIDAD	SUST	t	0.00	ADMIN_SISTEMA	2026-04-06 20:23:50.677533	\N	\N	2026-04-06 20:23:50.677533	2999-12-31 23:59:59
4	1	1	EXPATRIADO	EXPAT	f	0.00	ADMIN_SISTEMA	2026-04-06 20:23:50.677533	\N	\N	2026-04-06 20:23:50.677533	2999-12-31 23:59:59
5	1	1	TRABAJO DE ALTO RIESGO	RIES	f	10.00	ADMIN_SISTEMA	2026-04-06 20:23:50.677533	\N	\N	2026-04-06 20:23:50.677533	2999-12-31 23:59:59
\.


--
-- TOC entry 6270 (class 0 OID 42104)
-- Dependencies: 256
-- Data for Name: rh_det_cara_empl; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.rh_det_cara_empl (id_rhdce, id_sicom, id_sisuc, id_gecon, id_rhcem, valor_rhdce, usu_creacion, fecha_creacion, usu_modificacion, fecha_modificacion, fecha_desde, fecha_hasta) FROM stdin;
1	1	1	1	1	M	sergio.dev	2026-05-31 10:41:21.570715	\N	\N	2026-05-31 10:41:21.570715	2999-12-31 23:59:59
2	1	1	1	2	false	sergio.dev	2026-05-31 10:41:21.570715	\N	\N	2026-05-31 10:41:21.570715	2999-12-31 23:59:59
3	1	1	1	3	O+	sergio.dev	2026-05-31 10:41:21.570715	\N	\N	2026-05-31 10:41:21.570715	2999-12-31 23:59:59
4	1	1	2	1	L	admin.tthh	2026-05-31 10:41:21.570715	\N	\N	2026-05-31 10:41:21.570715	2999-12-31 23:59:59
5	1	1	2	2	true	admin.tthh	2026-05-31 10:41:21.570715	\N	\N	2026-05-31 10:41:21.570715	2999-12-31 23:59:59
6	1	1	2	3	A+	admin.tthh	2026-05-31 10:41:21.570715	\N	\N	2026-05-31 10:41:21.570715	2999-12-31 23:59:59
7	1	1	507	1	XL	admin.tthh	2026-05-31 10:41:21.570715	\N	\N	2026-05-31 10:41:21.570715	2999-12-31 23:59:59
8	1	1	507	4	0	admin.tthh	2026-05-31 10:41:21.570715	\N	\N	2026-05-31 10:41:21.570715	2999-12-31 23:59:59
\.


--
-- TOC entry 6271 (class 0 OID 42121)
-- Dependencies: 257
-- Data for Name: rh_detall_ausent; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.rh_detall_ausent (id_rhdau, id_sicom, id_sisuc, id_rhaus, id_norub, cantidad_rhdau, valor_rhdau, es_pagado_rhdau, id_nocrp, usu_creacion, fecha_creacion, usu_modificacion, fecha_modificacion, fecha_desde, fecha_hasta) FROM stdin;
151	1	1	61	1	4.00	0.00	t	\N	christians	2026-06-18 10:29:58.817	christians	2026-06-22 21:42:25.426	2026-06-18 10:30:03.462065	2026-06-22 21:42:25.426
252	1	1	81	1	4.00	0.00	t	\N	christians	2026-06-18 11:25:50.867	christians	2026-06-22 21:44:31.726	2026-06-18 11:25:50.888524	2026-06-22 21:44:31.726
951	1	1	221	201	0.00	0.00	f	\N	christians	2026-06-20 18:44:27.216	christians	2026-06-25 15:57:04.929	2026-06-20 18:44:27.216	2026-06-25 15:57:04.929
253	1	1	82	1	4.00	0.00	t	\N	christians	2026-06-18 11:28:27.007	christians	2026-06-25 15:59:28.66	2026-06-18 11:30:44.82788	2026-06-25 15:59:28.66
1001	1	1	181	201	0.00	0.00	f	\N	christians	2026-06-30 15:35:47.517	\N	\N	2026-06-30 15:35:47.517	2999-12-31 23:59:59
301	1	1	101	1	4.00	0.00	t	\N	christians	2026-06-18 14:30:32.469	\N	\N	2026-06-18 14:30:32.566854	2999-12-31 23:59:59
302	1	1	102	1	8.00	0.00	t	\N	christians	2026-06-18 14:34:20.663	\N	\N	2026-06-18 14:34:20.676556	2999-12-31 23:59:59
303	1	1	102	1	5.00	0.00	t	\N	christians	2026-06-18 14:34:20.663	\N	\N	2026-06-18 14:34:20.676556	2999-12-31 23:59:59
1101	1	1	201	201	0.00	0.00	f	\N	christians	2026-06-30 16:23:28.743	\N	\N	2026-06-30 16:23:28.743	2999-12-31 23:59:59
1201	1	1	2	201	0.00	0.00	f	\N	christians	2026-07-01 14:24:45.744	\N	\N	2026-07-01 14:24:45.744	2999-12-31 23:59:59
254	1	1	83	1	4.00	0.00	t	\N	christians	2026-06-18 11:32:23.139	\N	\N	2026-06-18 11:34:52.911953	2999-12-31 23:59:59
1251	1	1	361	201	0.00	0.00	f	\N	christians	2026-07-01 15:55:42.256	\N	\N	2026-07-01 15:55:42.256	2999-12-31 23:59:59
1351	1	1	701	201	0.00	0.00	f	\N	christians	2026-07-13 10:56:08.333	\N	\N	2026-07-13 10:56:08.333	2999-12-31 23:59:59
1401	1	1	341	201	0.00	0.00	f	\N	christians	2026-07-14 16:05:09.669	\N	\N	2026-07-14 16:05:09.669	2999-12-31 23:59:59
1151	1	1	261	201	0.00	0.00	f	\N	maiteg	2026-07-01 12:43:28.197	\N	\N	2026-07-01 12:43:28.197	2999-12-31 23:59:59
1301	1	1	581	201	0.00	0.00	f	\N	christians	2026-07-01 20:50:33.842	\N	\N	2026-07-01 20:50:33.842	2999-12-31 23:59:59
451	1	1	141	1	10.00	0.00	t	\N	christians	2026-06-20 09:12:07.676	christians	2026-06-20 11:58:46.939	2026-06-20 09:12:07.676	2026-06-20 11:58:46.939
452	1	1	141	1	10.00	0.00	t	\N	christians	2026-06-20 09:12:07.676	christians	2026-06-20 11:58:46.939	2026-06-20 09:12:07.676	2026-06-20 11:58:46.939
551	1	1	161	1	9.00	0.00	t	\N	christians	2026-06-20 12:02:10.222	christians	2026-06-20 12:21:14.982	2026-06-20 12:02:10.222	2026-06-20 12:21:14.982
552	1	1	161	1	5.00	0.00	t	\N	christians	2026-06-20 12:02:10.222	christians	2026-06-20 12:21:14.982	2026-06-20 12:02:10.222	2026-06-20 12:21:14.982
451	1	1	141	1	9.00	0.00	t	\N	christians	2026-06-20 11:58:41.345	christians	2026-06-20 12:43:29.89	2026-06-20 11:58:41.345	2026-06-20 12:43:29.89
452	1	1	141	1	5.00	0.00	t	\N	christians	2026-06-20 11:58:41.345	\N	\N	2026-06-20 13:22:18.556	2999-12-31 23:59:59
701	1	1	183	201	0.00	0.00	f	\N	christians	2026-06-20 17:36:09.271	christians	2026-06-20 17:36:03.502	2026-06-20 17:36:09.271	2999-12-31 23:59:59
1	1	1	1	101	16.00	0.00	t	\N	admin.tthh	2026-05-31 10:44:02.940565	christians	2026-06-21 22:32:56.724	2026-05-31 10:44:02.940565	2026-06-21 22:32:56.724
2	1	1	2	201	2.00	10.00	f	\N	sergio.dev	2026-05-31 10:44:02.940565	christians	2026-06-21 22:56:01.734	2026-05-31 10:44:02.940565	2026-06-21 22:56:01.734
3	1	1	3	101	16.00	0.00	t	\N	christians	2026-06-17 21:07:25.805	christians	2026-06-22 20:49:37.364	2026-06-17 21:07:25.826589	2026-06-22 20:49:37.364
51	1	1	21	101	16.00	0.00	t	\N	christians	2026-06-17 21:07:57.769	christians	2026-06-22 20:51:18.305	2026-06-17 21:07:57.792201	2026-06-22 20:51:18.305
901	1	1	241	201	0.00	0.00	f	\N	christians	2026-06-20 18:17:06.968	christians	2026-06-22 21:22:37.317	2026-06-20 18:17:06.968	2026-06-22 21:22:37.317
101	1	1	41	101	15.00	0.00	t	\N	christians	2026-06-17 21:12:08.006	christians	2026-06-22 21:36:29.107	2026-06-17 21:12:08.034541	2026-06-22 21:36:29.107
102	1	1	41	101	20.00	0.00	t	\N	christians	2026-06-17 21:12:08.006	christians	2026-06-22 21:36:29.107	2026-06-17 21:12:08.037021	2026-06-22 21:36:29.107
\.


--
-- TOC entry 6272 (class 0 OID 42141)
-- Dependencies: 258
-- Data for Name: rh_estado_emplea; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.rh_estado_emplea (id_rheem, id_sicom, id_sisuc, nombre_rheem, genera_nomina_rheem, color_hex_rheem, usu_creacion, fecha_creacion, usu_modificacion, fecha_modificacion, fecha_desde, fecha_hasta) FROM stdin;
1	1	1	ACTIVO	t	#28A745	ADMIN_SISTEMA	2026-04-06 20:06:41.460998	\N	\N	2026-04-06 20:06:41.460998	2999-12-31 23:59:59
2	1	1	VACACIONES	t	#007BFF	ADMIN_SISTEMA	2026-04-06 20:06:41.460998	\N	\N	2026-04-06 20:06:41.460998	2999-12-31 23:59:59
3	1	1	SUSPENDIDO	f	#FFC107	ADMIN_SISTEMA	2026-04-06 20:06:41.460998	\N	\N	2026-04-06 20:06:41.460998	2999-12-31 23:59:59
4	1	1	LIQUIDADO	f	#DC3545	ADMIN_SISTEMA	2026-04-06 20:06:41.460998	\N	\N	2026-04-06 20:06:41.460998	2999-12-31 23:59:59
5	1	1	PERIODO DE PRUEBA	t	#17A2B8	ADMIN_SISTEMA	2026-04-06 20:06:41.460998	\N	\N	2026-04-06 20:06:41.460998	2999-12-31 23:59:59
\.


--
-- TOC entry 6273 (class 0 OID 42159)
-- Dependencies: 259
-- Data for Name: rh_estruc_organi; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.rh_estruc_organi (id_rheor, id_sicom, id_sisuc, id_padre_rheor, nombre_rheor, codigo_rheor, centro_costo_rheor, usu_creacion, fecha_creacion, usu_modificacion, fecha_modificacion, fecha_desde, fecha_hasta) FROM stdin;
1	1	1	\N	GERENCIA GENERAL	GG-001	100-ADM	ADMIN_SISTEMA	2026-04-06 20:16:21.600368	\N	\N	2026-04-06 20:16:21.600368	2999-12-31 23:59:59
2	1	1	1	DIRECCIÓN DE TECNOLOGÍA	DT-002	200-SIST	ADMIN_SISTEMA	2026-04-06 20:16:21.600368	\N	\N	2026-04-06 20:16:21.600368	2999-12-31 23:59:59
3	1	1	1	DIRECCIÓN ADMINISTRATIVA FINANCIERA	DAF-003	300-FIN	ADMIN_SISTEMA	2026-04-06 20:16:21.600368	\N	\N	2026-04-06 20:16:21.600368	2999-12-31 23:59:59
4	1	1	2	DEPARTAMENTO DE DESARROLLO DE SOFTWARE	DS-004	201-DEV	ADMIN_SISTEMA	2026-04-06 20:16:21.600368	\N	\N	2026-04-06 20:16:21.600368	2999-12-31 23:59:59
5	1	1	3	CONTABILIDAD Y TRIBUTACIÓN	CONT-005	301-CONT	ADMIN_SISTEMA	2026-04-06 20:16:21.600368	\N	\N	2026-04-06 20:16:21.600368	2999-12-31 23:59:59
6	1	1	3	TALENTO HUMANO	RRHH-006	302-TTHH	ADMIN_SISTEMA	2026-04-06 20:16:21.600368	\N	\N	2026-04-06 20:16:21.600368	2999-12-31 23:59:59
\.


--
-- TOC entry 6369 (class 0 OID 57469)
-- Dependencies: 355
-- Data for Name: rh_indicador_mensual; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.rh_indicador_mensual (id_rhind, id_sicom, anio_rhind, mes_rhind, empleados_rhind, ingresos_rhind, egresos_rhind, horas_extra_rhind, ausentismos_rhind, fecha_desde, fecha_hasta, usu_creacion, fecha_creacion, usu_modificacion, fecha_modificacion, horas_atraso_rhind, provisiones_rhind, neto_rhind) FROM stdin;
36	1	2026	7	12	23171.00	2667.62	0.00	\N	2026-07-21 16:27:39.667	2999-12-31 23:59:59	christians	2026-07-21 16:27:39.667	\N	\N	0.00	4211.13	20503.38
\.


--
-- TOC entry 6274 (class 0 OID 42175)
-- Dependencies: 260
-- Data for Name: rh_motivo_ausent; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.rh_motivo_ausent (id_rhmau, id_sicom, id_sisuc, id_norub, nombre_rhmau, tipo_unidad_rhmau, es_justificado_rhmau, con_goce_sueldo_rhmau, requiere_adjunto_rhmau, usu_creacion, fecha_creacion, usu_modificacion, fecha_modificacion, fecha_desde, fecha_hasta) FROM stdin;
1	1	1	101	ENFERMEDAD / INCAPACIDAD MÉDICA AMBULATORIA	DI	t	t	t	admin.tthh	2026-05-31 10:47:05.797659	\N	\N	2026-05-31 10:47:05.797659	2999-12-31 23:59:59
2	1	1	201	PERMISO PARA ASUNTOS PARTICULARES / TRÁMITES	HO	t	f	f	admin.tthh	2026-05-31 10:47:05.797659	\N	\N	2026-05-31 10:47:05.797659	2999-12-31 23:59:59
3	1	1	101	CALAMIDAD DOMÉSTICA COMPROBADA	DI	t	t	t	admin.tthh	2026-05-31 10:47:05.797659	\N	\N	2026-05-31 10:47:05.797659	2999-12-31 23:59:59
4	1	1	201	AUSENCIA INJUSTIFICADA AL PUESTO DE TRABAJO	DI	f	f	f	admin.tthh	2026-05-31 10:47:05.797659	\N	\N	2026-05-31 10:47:05.797659	2999-12-31 23:59:59
\.


--
-- TOC entry 6361 (class 0 OID 57407)
-- Dependencies: 347
-- Data for Name: rh_porcentaje_iess; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.rh_porcentaje_iess (id_rhpoi, id_sicom, codigo_rhpoi, porcentaje_rhpoi, fecha_desde, fecha_hasta) FROM stdin;
1	1	APORTE_PERSONAL	0.094500	2026-07-06 21:39:58.604778	2999-12-31 23:59:59
\.


--
-- TOC entry 6367 (class 0 OID 57457)
-- Dependencies: 353
-- Data for Name: rh_renta_acumulada; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.rh_renta_acumulada (id_rhrac, id_gecon, id_sicom, anio_rhrac, ingreso_gravado_rhrac, aporte_iess_rhrac, base_renta_rhrac, impuesto_retenido_rhrac, fecha_desde, fecha_hasta, usu_creacion, fecha_creacion, usu_modificacion, fecha_modificacion) FROM stdin;
69	141	1	2026	1860.00	170.10	1800.00	0.00	2026-07-21 16:27:41.672	2999-12-31 23:59:59	christians	2026-07-21 16:27:39.667	\N	\N
70	441	1	2026	1310.50	118.17	1250.50	0.00	2026-07-21 16:27:41.7	2999-12-31 23:59:59	christians	2026-07-21 16:27:39.667	\N	\N
71	505	1	2026	1260.00	113.40	1200.00	0.00	2026-07-21 16:27:41.71	2999-12-31 23:59:59	christians	2026-07-21 16:27:39.667	\N	\N
72	507	1	2026	2560.00	236.25	2500.00	0.00	2026-07-21 16:27:41.719	2999-12-31 23:59:59	christians	2026-07-21 16:27:39.667	\N	\N
73	2	1	2026	5560.00	519.75	5500.00	0.00	2026-07-21 16:27:41.727	2999-12-31 23:59:59	christians	2026-07-21 16:27:39.667	\N	\N
74	506	1	2026	710.00	61.43	650.00	0.00	2026-07-21 16:27:41.734	2999-12-31 23:59:59	christians	2026-07-21 16:27:39.667	\N	\N
75	1	1	2026	2560.00	236.25	2500.00	0.00	2026-07-21 16:27:41.748	2999-12-31 23:59:59	christians	2026-07-21 16:27:39.667	\N	\N
76	511	1	2026	1660.00	151.20	1600.00	0.00	2026-07-21 16:27:41.755	2999-12-31 23:59:59	christians	2026-07-21 16:27:39.667	\N	\N
77	551	1	2026	1160.00	103.95	1100.00	0.00	2026-07-21 16:27:41.767	2999-12-31 23:59:59	christians	2026-07-21 16:27:39.667	\N	\N
78	421	1	2026	1310.50	118.17	1250.50	0.00	2026-07-21 16:27:41.776	2999-12-31 23:59:59	christians	2026-07-21 16:27:39.667	\N	\N
79	611	1	2026	1560.00	141.75	1500.00	0.00	2026-07-21 16:27:41.789	2999-12-31 23:59:59	christians	2026-07-21 16:27:39.667	\N	\N
80	632	1	2026	1660.00	151.20	1600.00	0.00	2026-07-21 16:27:41.797	2999-12-31 23:59:59	christians	2026-07-21 16:27:39.667	\N	\N
\.


--
-- TOC entry 6363 (class 0 OID 57431)
-- Dependencies: 349
-- Data for Name: rh_saldo_vacacion; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.rh_saldo_vacacion (id_rhsav, id_gecon, id_sicom, dias_generados_rhsav, dias_tomados_rhsav, saldo_dias_rhsav, fecha_desde, fecha_hasta, usu_creacion, fecha_creacion, usu_modificacion, fecha_modificacion) FROM stdin;
33	141	1	7.50	0.00	7.50	2026-07-19 10:35:31.68	2026-07-19 11:45:45.138	christians	2026-07-19 10:35:30.199	NOMINA	2026-07-19 11:45:45.138
33	141	1	17.50	0.00	17.50	2026-07-19 20:05:33.417	2026-07-19 20:37:31.71	christians	2026-07-19 20:04:59.38	NOMINA	2026-07-19 20:37:31.71
34	421	1	7.50	0.00	7.50	2026-07-19 10:35:31.709	2026-07-19 11:45:45.201	christians	2026-07-19 10:35:30.199	NOMINA	2026-07-19 11:45:45.201
35	441	1	7.50	0.00	7.50	2026-07-19 10:35:31.722	2026-07-19 11:45:45.214	christians	2026-07-19 10:35:30.199	NOMINA	2026-07-19 11:45:45.214
34	421	1	17.50	0.00	17.50	2026-07-19 20:05:33.521	2026-07-19 20:37:31.75	christians	2026-07-19 20:04:59.38	NOMINA	2026-07-19 20:37:31.75
36	505	1	7.50	0.00	7.50	2026-07-19 10:35:31.738	2026-07-19 11:45:45.228	christians	2026-07-19 10:35:30.199	NOMINA	2026-07-19 11:45:45.228
41	511	1	2.50	0.00	2.50	2026-07-19 10:35:31.75	2026-07-19 11:45:45.243	christians	2026-07-19 10:35:30.199	NOMINA	2026-07-19 11:45:45.243
35	441	1	17.50	0.00	17.50	2026-07-19 20:05:33.624	2026-07-19 20:37:31.759	christians	2026-07-19 20:04:59.38	NOMINA	2026-07-19 20:37:31.759
37	507	1	7.50	0.00	7.50	2026-07-19 10:35:31.763	2026-07-19 11:45:45.257	christians	2026-07-19 10:35:30.199	NOMINA	2026-07-19 11:45:45.257
38	1	1	7.50	0.00	7.50	2026-07-19 10:35:31.777	2026-07-19 11:45:45.271	christians	2026-07-19 10:35:30.199	NOMINA	2026-07-19 11:45:45.271
36	505	1	17.50	0.00	17.50	2026-07-19 20:05:33.725	2026-07-19 20:37:31.768	christians	2026-07-19 20:04:59.38	NOMINA	2026-07-19 20:37:31.768
39	2	1	7.50	0.00	7.50	2026-07-19 10:35:31.806	2026-07-19 11:45:45.286	christians	2026-07-19 10:35:30.199	NOMINA	2026-07-19 11:45:45.286
41	511	1	12.50	0.00	12.50	2026-07-19 20:05:33.832	2026-07-19 20:37:31.78	christians	2026-07-19 20:04:59.38	NOMINA	2026-07-19 20:37:31.78
37	507	1	17.50	0.00	17.50	2026-07-19 20:05:33.934	2026-07-19 20:37:31.793	christians	2026-07-19 20:04:59.38	NOMINA	2026-07-19 20:37:31.793
38	1	1	17.50	0.00	17.50	2026-07-19 20:05:34.037	2026-07-19 20:37:31.807	christians	2026-07-19 20:04:59.38	NOMINA	2026-07-19 20:37:31.807
39	2	1	17.50	0.00	17.50	2026-07-19 20:05:34.14	2026-07-19 20:37:31.83	christians	2026-07-19 20:04:59.38	NOMINA	2026-07-19 20:37:31.83
33	141	1	3.75	0.00	3.75	2026-07-12 16:51:20.775	2026-07-12 18:45:55.991	christians	2026-07-12 16:51:11.854	NOMINA	2026-07-12 18:45:55.991
34	421	1	3.75	0.00	3.75	2026-07-12 16:51:20.859	2026-07-12 18:45:56.003	christians	2026-07-12 16:51:11.854	NOMINA	2026-07-12 18:45:56.003
35	441	1	3.75	0.00	3.75	2026-07-12 16:51:20.942	2026-07-12 18:45:56.016	christians	2026-07-12 16:51:11.854	NOMINA	2026-07-12 18:45:56.016
33	141	1	1.25	0.00	1.25	2026-07-12 16:25:02.065	2026-07-12 16:39:16.981	christians	2026-07-12 16:23:52.878	NOMINA	2026-07-12 16:39:16.981
36	505	1	3.75	0.00	3.75	2026-07-12 16:51:21.027	2026-07-12 18:45:56.03	christians	2026-07-12 16:51:11.854	NOMINA	2026-07-12 18:45:56.03
34	421	1	1.25	0.00	1.25	2026-07-12 16:25:02.143	2026-07-12 16:39:17.068	christians	2026-07-12 16:23:52.878	NOMINA	2026-07-12 16:39:17.068
35	441	1	1.25	0.00	1.25	2026-07-12 16:25:02.195	2026-07-12 16:39:17.126	christians	2026-07-12 16:23:52.878	NOMINA	2026-07-12 16:39:17.126
37	507	1	3.75	0.00	3.75	2026-07-12 16:51:21.114	2026-07-12 18:45:56.037	christians	2026-07-12 16:51:11.854	NOMINA	2026-07-12 18:45:56.037
36	505	1	1.25	0.00	1.25	2026-07-12 16:25:02.247	2026-07-12 16:39:17.189	christians	2026-07-12 16:23:52.878	NOMINA	2026-07-12 16:39:17.189
37	507	1	1.25	0.00	1.25	2026-07-12 16:25:02.298	2026-07-12 16:39:17.252	christians	2026-07-12 16:23:52.878	NOMINA	2026-07-12 16:39:17.252
38	1	1	3.75	0.00	3.75	2026-07-12 16:51:21.195	2026-07-12 18:45:56.051	christians	2026-07-12 16:51:11.854	NOMINA	2026-07-12 18:45:56.051
38	1	1	1.25	0.00	1.25	2026-07-12 16:25:02.353	2026-07-12 16:39:17.312	christians	2026-07-12 16:23:52.878	NOMINA	2026-07-12 16:39:17.312
39	2	1	1.25	0.00	1.25	2026-07-12 16:25:02.404	2026-07-12 16:39:17.393	christians	2026-07-12 16:23:52.878	NOMINA	2026-07-12 16:39:17.393
39	2	1	3.75	0.00	3.75	2026-07-12 16:51:21.294	2026-07-12 18:45:56.065	christians	2026-07-12 16:51:11.854	NOMINA	2026-07-12 18:45:56.065
40	506	1	1.25	0.00	1.25	2026-07-12 16:25:02.462	2026-07-12 16:39:17.453	christians	2026-07-12 16:23:52.878	NOMINA	2026-07-12 16:39:17.453
33	141	1	2.50	0.00	2.50	2026-07-12 16:39:17.021	2026-07-12 16:51:20.73	christians	2026-07-12 16:38:56.664	NOMINA	2026-07-12 16:51:20.73
34	421	1	2.50	0.00	2.50	2026-07-12 16:39:17.094	2026-07-12 16:51:20.815	christians	2026-07-12 16:38:56.664	NOMINA	2026-07-12 16:51:20.815
35	441	1	2.50	0.00	2.50	2026-07-12 16:39:17.156	2026-07-12 16:51:20.901	christians	2026-07-12 16:38:56.664	NOMINA	2026-07-12 16:51:20.901
36	505	1	2.50	0.00	2.50	2026-07-12 16:39:17.219	2026-07-12 16:51:20.986	christians	2026-07-12 16:38:56.664	NOMINA	2026-07-12 16:51:20.986
37	507	1	2.50	0.00	2.50	2026-07-12 16:39:17.279	2026-07-12 16:51:21.073	christians	2026-07-12 16:38:56.664	NOMINA	2026-07-12 16:51:21.073
38	1	1	2.50	0.00	2.50	2026-07-12 16:39:17.343	2026-07-12 16:51:21.157	christians	2026-07-12 16:38:56.664	NOMINA	2026-07-12 16:51:21.157
39	2	1	2.50	0.00	2.50	2026-07-12 16:39:17.419	2026-07-12 16:51:21.252	christians	2026-07-12 16:38:56.664	NOMINA	2026-07-12 16:51:21.252
40	506	1	2.50	0.00	2.50	2026-07-12 16:39:17.481	2026-07-12 16:51:21.342	christians	2026-07-12 16:38:56.664	NOMINA	2026-07-12 16:51:21.342
40	506	1	3.75	0.00	3.75	2026-07-12 16:51:21.394	2026-07-12 18:45:56.072	christians	2026-07-12 16:51:11.854	NOMINA	2026-07-12 18:45:56.072
33	141	1	5.00	0.00	5.00	2026-07-12 18:45:55.995	2026-07-13 11:42:00.138	christians	2026-07-12 18:45:54.791	NOMINA	2026-07-13 11:42:00.138
34	421	1	5.00	0.00	5.00	2026-07-12 18:45:56.009	2026-07-13 11:42:00.169	christians	2026-07-12 18:45:54.791	NOMINA	2026-07-13 11:42:00.169
35	441	1	5.00	0.00	5.00	2026-07-12 18:45:56.023	2026-07-13 11:42:00.183	christians	2026-07-12 18:45:54.791	NOMINA	2026-07-13 11:42:00.183
36	505	1	5.00	0.00	5.00	2026-07-12 18:45:56.03	2026-07-13 11:42:00.194	christians	2026-07-12 18:45:54.791	NOMINA	2026-07-13 11:42:00.194
37	507	1	5.00	0.00	5.00	2026-07-12 18:45:56.044	2026-07-13 11:42:00.215	christians	2026-07-12 18:45:54.791	NOMINA	2026-07-13 11:42:00.215
38	1	1	5.00	0.00	5.00	2026-07-12 18:45:56.058	2026-07-13 11:42:00.229	christians	2026-07-12 18:45:54.791	NOMINA	2026-07-13 11:42:00.229
39	2	1	5.00	0.00	5.00	2026-07-12 18:45:56.065	2026-07-13 11:42:00.243	christians	2026-07-12 18:45:54.791	NOMINA	2026-07-13 11:42:00.243
40	506	1	5.00	0.00	5.00	2026-07-12 18:45:56.079	2026-07-13 11:42:00.257	christians	2026-07-12 18:45:54.791	NOMINA	2026-07-13 11:42:00.257
33	141	1	6.25	0.00	6.25	2026-07-13 11:42:00.152	2026-07-19 10:35:31.664	christians	2026-07-13 11:41:58.58	NOMINA	2026-07-19 10:35:31.664
34	421	1	6.25	0.00	6.25	2026-07-13 11:42:00.176	2026-07-19 10:35:31.703	christians	2026-07-13 11:41:58.58	NOMINA	2026-07-19 10:35:31.703
35	441	1	6.25	0.00	6.25	2026-07-13 11:42:00.187	2026-07-19 10:35:31.715	christians	2026-07-13 11:41:58.58	NOMINA	2026-07-19 10:35:31.715
36	505	1	6.25	0.00	6.25	2026-07-13 11:42:00.201	2026-07-19 10:35:31.729	christians	2026-07-13 11:41:58.58	NOMINA	2026-07-19 10:35:31.729
41	511	1	1.25	0.00	1.25	2026-07-13 11:42:00.208	2026-07-19 10:35:31.745	christians	2026-07-13 11:41:58.58	NOMINA	2026-07-19 10:35:31.745
37	507	1	6.25	0.00	6.25	2026-07-13 11:42:00.222	2026-07-19 10:35:31.759	christians	2026-07-13 11:41:58.58	NOMINA	2026-07-19 10:35:31.759
38	1	1	6.25	0.00	6.25	2026-07-13 11:42:00.236	2026-07-19 10:35:31.771	christians	2026-07-13 11:41:58.58	NOMINA	2026-07-19 10:35:31.771
39	2	1	6.25	0.00	6.25	2026-07-13 11:42:00.25	2026-07-19 10:35:31.784	christians	2026-07-13 11:41:58.58	NOMINA	2026-07-19 10:35:31.784
40	506	1	6.25	0.00	6.25	2026-07-13 11:42:00.264	2026-07-19 10:35:31.813	christians	2026-07-13 11:41:58.58	NOMINA	2026-07-19 10:35:31.813
40	506	1	7.50	0.00	7.50	2026-07-19 10:35:31.821	2026-07-19 11:45:45.301	christians	2026-07-19 10:35:30.199	NOMINA	2026-07-19 11:45:45.301
40	506	1	17.50	0.00	17.50	2026-07-19 20:05:34.276	2026-07-19 20:37:31.84	christians	2026-07-19 20:04:59.38	NOMINA	2026-07-19 20:37:31.84
33	141	1	8.75	0.00	8.75	2026-07-19 11:45:45.173	2026-07-19 16:09:01.971	christians	2026-07-19 11:45:43.325	NOMINA	2026-07-19 16:09:01.971
34	421	1	8.75	0.00	8.75	2026-07-19 11:45:45.207	2026-07-19 16:09:02.012	christians	2026-07-19 11:45:43.325	NOMINA	2026-07-19 16:09:02.012
35	441	1	8.75	0.00	8.75	2026-07-19 11:45:45.221	2026-07-19 16:09:02.028	christians	2026-07-19 11:45:43.325	NOMINA	2026-07-19 16:09:02.028
36	505	1	8.75	0.00	8.75	2026-07-19 11:45:45.236	2026-07-19 16:09:02.041	christians	2026-07-19 11:45:43.325	NOMINA	2026-07-19 16:09:02.041
41	511	1	3.75	0.00	3.75	2026-07-19 11:45:45.249	2026-07-19 16:09:02.054	christians	2026-07-19 11:45:43.325	NOMINA	2026-07-19 16:09:02.054
37	507	1	8.75	0.00	8.75	2026-07-19 11:45:45.266	2026-07-19 16:09:02.066	christians	2026-07-19 11:45:43.325	NOMINA	2026-07-19 16:09:02.066
38	1	1	8.75	0.00	8.75	2026-07-19 11:45:45.277	2026-07-19 16:09:02.081	christians	2026-07-19 11:45:43.325	NOMINA	2026-07-19 16:09:02.081
39	2	1	8.75	0.00	8.75	2026-07-19 11:45:45.293	2026-07-19 16:09:02.108	christians	2026-07-19 11:45:43.325	NOMINA	2026-07-19 16:09:02.108
40	506	1	8.75	0.00	8.75	2026-07-19 11:45:45.306	2026-07-19 16:09:02.122	christians	2026-07-19 11:45:43.325	NOMINA	2026-07-19 16:09:02.122
33	141	1	10.00	0.00	10.00	2026-07-19 16:09:01.989	2026-07-19 18:12:12.307	christians	2026-07-19 16:09:00.751	NOMINA	2026-07-19 18:12:12.307
34	421	1	10.00	0.00	10.00	2026-07-19 16:09:02.02	2026-07-19 18:12:12.321	christians	2026-07-19 16:09:00.751	NOMINA	2026-07-19 18:12:12.321
35	441	1	10.00	0.00	10.00	2026-07-19 16:09:02.034	2026-07-19 18:12:12.335	christians	2026-07-19 16:09:00.751	NOMINA	2026-07-19 18:12:12.335
36	505	1	10.00	0.00	10.00	2026-07-19 16:09:02.047	2026-07-19 18:12:12.349	christians	2026-07-19 16:09:00.751	NOMINA	2026-07-19 18:12:12.349
41	511	1	5.00	0.00	5.00	2026-07-19 16:09:02.061	2026-07-19 18:12:12.36	christians	2026-07-19 16:09:00.751	NOMINA	2026-07-19 18:12:12.36
37	507	1	10.00	0.00	10.00	2026-07-19 16:09:02.072	2026-07-19 18:12:12.37	christians	2026-07-19 16:09:00.751	NOMINA	2026-07-19 18:12:12.37
38	1	1	10.00	0.00	10.00	2026-07-19 16:09:02.087	2026-07-19 18:12:12.387	christians	2026-07-19 16:09:00.751	NOMINA	2026-07-19 18:12:12.387
39	2	1	10.00	0.00	10.00	2026-07-19 16:09:02.115	2026-07-19 18:12:12.398	christians	2026-07-19 16:09:00.751	NOMINA	2026-07-19 18:12:12.398
40	506	1	10.00	0.00	10.00	2026-07-19 16:09:02.125	2026-07-19 18:12:12.411	christians	2026-07-19 16:09:00.751	NOMINA	2026-07-19 18:12:12.411
33	141	1	11.25	0.00	11.25	2026-07-19 18:12:12.317	2026-07-19 18:51:40.589	christians	2026-07-19 18:12:11.09	NOMINA	2026-07-19 18:51:40.589
34	421	1	11.25	0.00	11.25	2026-07-19 18:12:12.328	2026-07-19 18:51:40.61	christians	2026-07-19 18:12:11.09	NOMINA	2026-07-19 18:51:40.61
35	441	1	11.25	0.00	11.25	2026-07-19 18:12:12.342	2026-07-19 18:51:40.622	christians	2026-07-19 18:12:11.09	NOMINA	2026-07-19 18:51:40.622
36	505	1	11.25	0.00	11.25	2026-07-19 18:12:12.353	2026-07-19 18:51:40.653	christians	2026-07-19 18:12:11.09	NOMINA	2026-07-19 18:51:40.653
41	511	1	6.25	0.00	6.25	2026-07-19 18:12:12.363	2026-07-19 18:51:40.665	christians	2026-07-19 18:12:11.09	NOMINA	2026-07-19 18:51:40.665
37	507	1	11.25	0.00	11.25	2026-07-19 18:12:12.379	2026-07-19 18:51:40.68	christians	2026-07-19 18:12:11.09	NOMINA	2026-07-19 18:51:40.68
38	1	1	11.25	0.00	11.25	2026-07-19 18:12:12.391	2026-07-19 18:51:40.689	christians	2026-07-19 18:12:11.09	NOMINA	2026-07-19 18:51:40.689
39	2	1	11.25	0.00	11.25	2026-07-19 18:12:12.404	2026-07-19 18:51:40.707	christians	2026-07-19 18:12:11.09	NOMINA	2026-07-19 18:51:40.707
40	506	1	11.25	0.00	11.25	2026-07-19 18:12:12.415	2026-07-19 18:51:40.719	christians	2026-07-19 18:12:11.09	NOMINA	2026-07-19 18:51:40.719
33	141	1	12.50	0.00	12.50	2026-07-19 18:51:40.598	2026-07-19 19:10:29.577	christians	2026-07-19 18:51:39.204	NOMINA	2026-07-19 19:10:29.577
34	421	1	12.50	0.00	12.50	2026-07-19 18:51:40.616	2026-07-19 19:10:29.6	christians	2026-07-19 18:51:39.204	NOMINA	2026-07-19 19:10:29.6
35	441	1	12.50	0.00	12.50	2026-07-19 18:51:40.646	2026-07-19 19:10:29.613	christians	2026-07-19 18:51:39.204	NOMINA	2026-07-19 19:10:29.613
36	505	1	12.50	0.00	12.50	2026-07-19 18:51:40.66	2026-07-19 19:10:29.621	christians	2026-07-19 18:51:39.204	NOMINA	2026-07-19 19:10:29.621
41	511	1	7.50	0.00	7.50	2026-07-19 18:51:40.671	2026-07-19 19:10:29.626	christians	2026-07-19 18:51:39.204	NOMINA	2026-07-19 19:10:29.626
37	507	1	12.50	0.00	12.50	2026-07-19 18:51:40.68	2026-07-19 19:10:29.64	christians	2026-07-19 18:51:39.204	NOMINA	2026-07-19 19:10:29.64
38	1	1	12.50	0.00	12.50	2026-07-19 18:51:40.701	2026-07-19 19:10:29.648	christians	2026-07-19 18:51:39.204	NOMINA	2026-07-19 19:10:29.648
39	2	1	12.50	0.00	12.50	2026-07-19 18:51:40.714	2026-07-19 19:10:29.66	christians	2026-07-19 18:51:39.204	NOMINA	2026-07-19 19:10:29.66
40	506	1	12.50	0.00	12.50	2026-07-19 18:51:40.726	2026-07-19 19:10:29.666	christians	2026-07-19 18:51:39.204	NOMINA	2026-07-19 19:10:29.666
33	141	1	13.75	0.00	13.75	2026-07-19 19:10:29.594	2026-07-19 19:22:57.125	christians	2026-07-19 19:10:28.511	NOMINA	2026-07-19 19:22:57.125
34	421	1	13.75	0.00	13.75	2026-07-19 19:10:29.608	2026-07-19 19:22:57.256	christians	2026-07-19 19:10:28.511	NOMINA	2026-07-19 19:22:57.256
35	441	1	13.75	0.00	13.75	2026-07-19 19:10:29.617	2026-07-19 19:22:57.348	christians	2026-07-19 19:10:28.511	NOMINA	2026-07-19 19:22:57.348
36	505	1	13.75	0.00	13.75	2026-07-19 19:10:29.626	2026-07-19 19:22:57.438	christians	2026-07-19 19:10:28.511	NOMINA	2026-07-19 19:22:57.438
41	511	1	8.75	0.00	8.75	2026-07-19 19:10:29.626	2026-07-19 19:22:57.531	christians	2026-07-19 19:10:28.511	NOMINA	2026-07-19 19:22:57.531
37	507	1	13.75	0.00	13.75	2026-07-19 19:10:29.64	2026-07-19 19:22:57.622	christians	2026-07-19 19:10:28.511	NOMINA	2026-07-19 19:22:57.622
38	1	1	13.75	0.00	13.75	2026-07-19 19:10:29.656	2026-07-19 19:22:57.727	christians	2026-07-19 19:10:28.511	NOMINA	2026-07-19 19:22:57.727
39	2	1	13.75	0.00	13.75	2026-07-19 19:10:29.66	2026-07-19 19:22:57.821	christians	2026-07-19 19:10:28.511	NOMINA	2026-07-19 19:22:57.821
40	506	1	13.75	0.00	13.75	2026-07-19 19:10:29.666	2026-07-19 19:22:57.915	christians	2026-07-19 19:10:28.511	NOMINA	2026-07-19 19:22:57.915
33	141	1	15.00	0.00	15.00	2026-07-19 19:22:57.183	2026-07-19 19:40:18.083	christians	2026-07-19 19:21:10.304	NOMINA	2026-07-19 19:40:18.083
34	421	1	15.00	0.00	15.00	2026-07-19 19:22:57.298	2026-07-19 19:40:18.217	christians	2026-07-19 19:21:10.304	NOMINA	2026-07-19 19:40:18.217
35	441	1	15.00	0.00	15.00	2026-07-19 19:22:57.391	2026-07-19 19:40:18.332	christians	2026-07-19 19:21:10.304	NOMINA	2026-07-19 19:40:18.332
36	505	1	15.00	0.00	15.00	2026-07-19 19:22:57.483	2026-07-19 19:40:18.435	christians	2026-07-19 19:21:10.304	NOMINA	2026-07-19 19:40:18.435
41	511	1	10.00	0.00	10.00	2026-07-19 19:22:57.574	2026-07-19 19:40:18.539	christians	2026-07-19 19:21:10.304	NOMINA	2026-07-19 19:40:18.539
37	507	1	15.00	0.00	15.00	2026-07-19 19:22:57.668	2026-07-19 19:40:18.652	christians	2026-07-19 19:21:10.304	NOMINA	2026-07-19 19:40:18.652
38	1	1	15.00	0.00	15.00	2026-07-19 19:22:57.772	2026-07-19 19:40:18.77	christians	2026-07-19 19:21:10.304	NOMINA	2026-07-19 19:40:18.77
33	141	1	18.75	0.00	18.75	2026-07-19 20:37:31.737	2026-07-21 16:27:41.813	christians	2026-07-19 20:37:29.798	NOMINA	2026-07-21 16:27:41.813
39	2	1	15.00	0.00	15.00	2026-07-19 19:22:57.866	2026-07-19 19:40:18.876	christians	2026-07-19 19:21:10.304	NOMINA	2026-07-19 19:40:18.876
33	141	1	20.00	0.00	20.00	2026-07-21 16:27:41.831	2999-12-31 23:59:59	christians	2026-07-21 16:27:39.667	\N	\N
40	506	1	15.00	0.00	15.00	2026-07-19 19:22:57.958	2026-07-19 19:40:18.979	christians	2026-07-19 19:21:10.304	NOMINA	2026-07-19 19:40:18.979
35	441	1	18.75	0.00	18.75	2026-07-19 20:37:31.766	2026-07-21 16:27:41.853	christians	2026-07-19 20:37:29.798	NOMINA	2026-07-21 16:27:41.853
33	141	1	16.25	0.00	16.25	2026-07-19 19:40:18.145	2026-07-19 20:05:33.365	christians	2026-07-19 19:39:35.714	NOMINA	2026-07-19 20:05:33.365
34	421	1	16.25	0.00	16.25	2026-07-19 19:40:18.276	2026-07-19 20:05:33.47	christians	2026-07-19 19:39:35.714	NOMINA	2026-07-19 20:05:33.47
35	441	1	16.25	0.00	16.25	2026-07-19 19:40:18.381	2026-07-19 20:05:33.576	christians	2026-07-19 19:39:35.714	NOMINA	2026-07-19 20:05:33.576
36	505	1	16.25	0.00	16.25	2026-07-19 19:40:18.486	2026-07-19 20:05:33.678	christians	2026-07-19 19:39:35.714	NOMINA	2026-07-19 20:05:33.678
41	511	1	11.25	0.00	11.25	2026-07-19 19:40:18.598	2026-07-19 20:05:33.78	christians	2026-07-19 19:39:35.714	NOMINA	2026-07-19 20:05:33.78
37	507	1	16.25	0.00	16.25	2026-07-19 19:40:18.703	2026-07-19 20:05:33.885	christians	2026-07-19 19:39:35.714	NOMINA	2026-07-19 20:05:33.885
38	1	1	16.25	0.00	16.25	2026-07-19 19:40:18.82	2026-07-19 20:05:33.986	christians	2026-07-19 19:39:35.714	NOMINA	2026-07-19 20:05:33.986
39	2	1	16.25	0.00	16.25	2026-07-19 19:40:18.927	2026-07-19 20:05:34.09	christians	2026-07-19 19:39:35.714	NOMINA	2026-07-19 20:05:34.09
40	506	1	16.25	0.00	16.25	2026-07-19 19:40:19.028	2026-07-19 20:05:34.224	christians	2026-07-19 19:39:35.714	NOMINA	2026-07-19 20:05:34.224
35	441	1	20.00	0.00	20.00	2026-07-21 16:27:41.859	2999-12-31 23:59:59	christians	2026-07-21 16:27:39.667	\N	\N
36	505	1	18.75	0.00	18.75	2026-07-19 20:37:31.774	2026-07-21 16:27:41.859	christians	2026-07-19 20:37:29.798	NOMINA	2026-07-21 16:27:41.859
36	505	1	20.00	0.00	20.00	2026-07-21 16:27:41.87	2999-12-31 23:59:59	christians	2026-07-21 16:27:39.667	\N	\N
37	507	1	18.75	0.00	18.75	2026-07-19 20:37:31.799	2026-07-21 16:27:41.873	christians	2026-07-19 20:37:29.798	NOMINA	2026-07-21 16:27:41.873
37	507	1	20.00	0.00	20.00	2026-07-21 16:27:41.88	2999-12-31 23:59:59	christians	2026-07-21 16:27:39.667	\N	\N
39	2	1	18.75	0.00	18.75	2026-07-19 20:37:31.836	2026-07-21 16:27:41.887	christians	2026-07-19 20:37:29.798	NOMINA	2026-07-21 16:27:41.887
39	2	1	20.00	0.00	20.00	2026-07-21 16:27:41.895	2999-12-31 23:59:59	christians	2026-07-21 16:27:39.667	\N	\N
40	506	1	18.75	0.00	18.75	2026-07-19 20:37:31.846	2026-07-21 16:27:41.901	christians	2026-07-19 20:37:29.798	NOMINA	2026-07-21 16:27:41.901
40	506	1	20.00	0.00	20.00	2026-07-21 16:27:41.906	2999-12-31 23:59:59	christians	2026-07-21 16:27:39.667	\N	\N
38	1	1	18.75	0.00	18.75	2026-07-19 20:37:31.823	2026-07-21 16:27:41.917	christians	2026-07-19 20:37:29.798	NOMINA	2026-07-21 16:27:41.917
38	1	1	20.00	0.00	20.00	2026-07-21 16:27:41.922	2999-12-31 23:59:59	christians	2026-07-21 16:27:39.667	\N	\N
41	511	1	13.75	0.00	13.75	2026-07-19 20:37:31.786	2026-07-21 16:27:41.929	christians	2026-07-19 20:37:29.798	NOMINA	2026-07-21 16:27:41.929
41	511	1	15.00	0.00	15.00	2026-07-21 16:27:41.929	2999-12-31 23:59:59	christians	2026-07-21 16:27:39.667	\N	\N
42	551	1	1.25	0.00	1.25	2026-07-21 16:27:41.943	2999-12-31 23:59:59	christians	2026-07-21 16:27:39.667	\N	\N
34	421	1	18.75	0.00	18.75	2026-07-19 20:37:31.755	2026-07-21 16:27:41.95	christians	2026-07-19 20:37:29.798	NOMINA	2026-07-21 16:27:41.95
34	421	1	20.00	0.00	20.00	2026-07-21 16:27:41.957	2999-12-31 23:59:59	christians	2026-07-21 16:27:39.667	\N	\N
43	611	1	1.25	0.00	1.25	2026-07-21 16:27:41.967	2999-12-31 23:59:59	christians	2026-07-21 16:27:39.667	\N	\N
44	632	1	1.25	0.00	1.25	2026-07-21 16:27:41.977	2999-12-31 23:59:59	christians	2026-07-21 16:27:39.667	\N	\N
\.


--
-- TOC entry 6275 (class 0 OID 42195)
-- Dependencies: 261
-- Data for Name: rh_seguro; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.rh_seguro (id_rhseg, id_sicom, id_sisuc, nombre_rhseg, codigo_rhseg, porcentaje_empleado_rhseg, porcentaje_patronal_rhseg, es_seguro_publico_rhseg, activo_rhseg, usu_creacion, fecha_creacion, usu_modificacion, fecha_modificacion, fecha_desde, fecha_hasta) FROM stdin;
1	1	1	IESS SECTOR PRIVADO	IESS-PRI	9.45	12.15	t	t	ADMIN_SISTEMA	2026-04-06 20:19:37.348467	\N	\N	2026-04-06 20:19:37.348467	2999-12-31 23:59:59
2	1	1	IESS SECTOR PÚBLICO	IESS-PUB	11.45	9.15	t	t	ADMIN_SISTEMA	2026-04-06 20:19:37.348467	\N	\N	2026-04-06 20:19:37.348467	2999-12-31 23:59:59
3	1	1	MEDICINA PREPAGADA (PRIVADO)	PREP-01	0.00	0.00	f	t	ADMIN_SISTEMA	2026-04-06 20:19:37.348467	\N	\N	2026-04-06 20:19:37.348467	2999-12-31 23:59:59
4	1	1	SIN SEGURO / OTROS	N/A	0.00	0.00	f	t	ADMIN_SISTEMA	2026-04-06 20:19:37.348467	\N	\N	2026-04-06 20:19:37.348467	2999-12-31 23:59:59
\.


--
-- TOC entry 6362 (class 0 OID 57418)
-- Dependencies: 348
-- Data for Name: rh_tabla_renta; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.rh_tabla_renta (id_rhitr, id_sicom, fraccion_basica_rhitr, exceso_hasta_rhitr, impuesto_fraccion_rhitr, porcentaje_excedente_rhitr, fecha_desde, fecha_hasta) FROM stdin;
\.


--
-- TOC entry 6276 (class 0 OID 42215)
-- Dependencies: 262
-- Data for Name: rh_tipo_contrato; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.rh_tipo_contrato (id_rhtco, id_sicom, id_sisuc, nombre_rhtco, codigo_iess_rhtco, tiene_fin_rhtco, aplica_prueba_rhtco, paga_decimos_rhtco, paga_fondo_reserva_rhtco, usu_creacion, fecha_creacion, usu_modificacion, fecha_modificacion, fecha_desde, fecha_hasta) FROM stdin;
1	1	1	INDEFINIDO	01	f	t	t	t	ADMIN_SISTEMA	2026-04-06 20:08:26.682048	\N	\N	2026-04-06 20:08:26.682048	2999-12-31 23:59:59
2	1	1	EVENTUAL / TEMPORAL	02	t	f	t	t	ADMIN_SISTEMA	2026-04-06 20:08:26.682048	\N	\N	2026-04-06 20:08:26.682048	2999-12-31 23:59:59
3	1	1	PASANTÍAS / PRÁCTICAS	09	t	f	f	f	ADMIN_SISTEMA	2026-04-06 20:08:26.682048	\N	\N	2026-04-06 20:08:26.682048	2999-12-31 23:59:59
4	1	1	POR OBRA CIERTA	05	t	t	t	t	ADMIN_SISTEMA	2026-04-06 20:08:26.682048	\N	\N	2026-04-06 20:08:26.682048	2999-12-31 23:59:59
\.


--
-- TOC entry 6277 (class 0 OID 42235)
-- Dependencies: 263
-- Data for Name: rh_tipo_empleado; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.rh_tipo_empleado (id_rhtem, id_sicom, id_sisuc, nombre_rhtem, codigo_rhtem, frecuencia_pago_rhtem, usu_creacion, fecha_creacion, usu_modificacion, fecha_modificacion, fecha_desde, fecha_hasta) FROM stdin;
1	1	1	ADMINISTRATIVO	ADM	1	ADMIN_SISTEMA	2026-04-06 20:17:56.259718	\N	\N	2026-04-06 20:17:56.259718	2999-12-31 23:59:59
2	1	1	OPERATIVO	OPE	2	ADMIN_SISTEMA	2026-04-06 20:17:56.259718	\N	\N	2026-04-06 20:17:56.259718	2999-12-31 23:59:59
3	1	1	VENTAS	VEN	1	ADMIN_SISTEMA	2026-04-06 20:17:56.259718	\N	\N	2026-04-06 20:17:56.259718	2999-12-31 23:59:59
4	1	1	EVENTUAL	EVE	3	ADMIN_SISTEMA	2026-04-06 20:17:56.259718	\N	\N	2026-04-06 20:17:56.259718	2999-12-31 23:59:59
\.


--
-- TOC entry 6278 (class 0 OID 42252)
-- Dependencies: 264
-- Data for Name: rh_titulo; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.rh_titulo (id_rhtit, id_sicom, id_sisuc, nombre_rhtit, abreviatura_rhtit, nivel_instruccion_rhtit, usu_creacion, fecha_creacion, usu_modificacion, fecha_modificacion, fecha_desde, fecha_hasta) FROM stdin;
1	1	1	BACHILLER EN CIENCIAS	BACH.	2	ADMIN_SISTEMA	2026-04-06 20:22:17.536547	\N	\N	2026-04-06 20:22:17.536547	2999-12-31 23:59:59
2	1	1	INGENIERO EN SISTEMAS / COMPUTACIÓN	ING.	3	ADMIN_SISTEMA	2026-04-06 20:22:17.536547	\N	\N	2026-04-06 20:22:17.536547	2999-12-31 23:59:59
3	1	1	LICENCIADO EN ADMINISTRACIÓN DE EMPRESAS	LIC.	3	ADMIN_SISTEMA	2026-04-06 20:22:17.536547	\N	\N	2026-04-06 20:22:17.536547	2999-12-31 23:59:59
4	1	1	MAGÍSTER EN TECNOLOGÍAS DE LA INFORMACIÓN	MGTR.	4	ADMIN_SISTEMA	2026-04-06 20:22:17.536547	\N	\N	2026-04-06 20:22:17.536547	2999-12-31 23:59:59
5	1	1	DOCTOR EN CIENCIAS DE LA COMPUTACIÓN (PHD)	PHD.	5	ADMIN_SISTEMA	2026-04-06 20:22:17.536547	\N	\N	2026-04-06 20:22:17.536547	2999-12-31 23:59:59
\.


--
-- TOC entry 6323 (class 0 OID 42313)
-- Dependencies: 309
-- Data for Name: si_campo; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.si_campo (id_sicam, id_sicom, id_sisuc, id_sidop, nombre_sicam, descripcion_sicam, visible_sicam, lectura_solo_sicam, obligatorio_sicam, usu_creacion, fecha_creacion, usu_modificacion, fecha_modificacion, fecha_desde, fecha_hasta) FROM stdin;
\.


--
-- TOC entry 6325 (class 0 OID 42334)
-- Dependencies: 311
-- Data for Name: si_compania; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.si_compania (id_sicom, nombre_sicom, nombre_comercial_sicom, ruc_sicom, direccion_sicom, telefono_sicom, correo_sicom, web_sicom, representante_legal_sicom, path_logo_sicom, activo_sicom, usu_creacion, fecha_creacion, usu_modificacion, fecha_modificacion, fecha_desde, fecha_hasta) FROM stdin;
1	Corporación TTHH Tech S.A.	TFM Tech Solutions	1790000000001	Av. Amazonas y Naciones Unidas, Quito	022999999	contacto@tfmtech.com	www.tfmtech.com	Ing. Christian	/assets/logos/logo_tfm.png	t	ADMIN_SISTEMA	2026-04-06 19:35:48.782202	\N	\N	2026-04-06 19:35:48.782202	2999-12-31 23:59:59
\.


--
-- TOC entry 6327 (class 0 OID 42352)
-- Dependencies: 313
-- Data for Name: si_detall_opcion; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.si_detall_opcion (id_sidop, id_sicom, id_sisuc, id_siper, id_siopc, puede_leer_sidop, puede_crear_sidop, puede_modif_sidop, puede_elimin_sidop, puede_report_sidop, usu_creacion, fecha_creacion, usu_modificacion, fecha_modificacion, fecha_desde, fecha_hasta) FROM stdin;
\.


--
-- TOC entry 6329 (class 0 OID 42375)
-- Dependencies: 315
-- Data for Name: si_opcion; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.si_opcion (id_siopc, id_sicom, id_sisuc, nombre_siopc, url_siopc, icono_siopc, id_padre_siopc, orden_siopc, ventana_siopc, estado_siopc, usu_creacion, fecha_creacion, usu_modificacion, fecha_modificacion, fecha_desde, fecha_hasta) FROM stdin;
\.


--
-- TOC entry 6331 (class 0 OID 42394)
-- Dependencies: 317
-- Data for Name: si_perfil; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.si_perfil (id_siper, id_sicom, id_sisuc, nombre_siper, descripcion_siper, es_admin_siper, activo_siper, usu_creacion, fecha_creacion, usu_modificacion, fecha_modificacion, fecha_desde, fecha_hasta) FROM stdin;
2	1	1	JEFE_TTHH	Responsable de Talento Humano - Gestión de Nómina	f	t	SISTEMA	2026-04-06 21:08:55.557979	\N	\N	2026-04-06 21:08:55.557979	2999-12-31 23:59:59
3	1	1	EMP_TTHH	Analista de Talento Humano - Operativo	f	t	SISTEMA	2026-04-06 21:08:55.557979	\N	\N	2026-04-06 21:08:55.557979	2999-12-31 23:59:59
1	1	1	ADMIN	Administrador Global del Sistema - Acceso Total	t	t	SISTEMA	2026-04-06 21:08:55.557979	\N	\N	2026-04-06 21:08:55.557979	2999-12-31 23:59:59
\.


--
-- TOC entry 6333 (class 0 OID 42413)
-- Dependencies: 319
-- Data for Name: si_perfil_proces; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.si_perfil_proces (id_sipro, id_sicom, id_sisuc, id_siper, id_siusu, nombre_sipro, descripcion_sipro, puede_ejecutar_sipro, notificar_ejecucion_sipro, usu_creacion, fecha_creacion, usu_modificacion, fecha_modificacion, fecha_desde, fecha_hasta) FROM stdin;
\.


--
-- TOC entry 6335 (class 0 OID 42433)
-- Dependencies: 321
-- Data for Name: si_sucursal; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.si_sucursal (id_sisuc, id_sicom, id_gelge, nombre_sisuc, codigo_establecimiento_sisuc, direccion_sisuc, telefono_sisuc, correo_sisuc, es_matriz_sisuc, activo_sisuc, usu_creacion, fecha_creacion, usu_modificacion, fecha_modificacion, fecha_desde, fecha_hasta) FROM stdin;
2	1	5	Sucursal Quito Norte	002	Av. Amazonas y NNUU	022999999	sucursal.uio@tfmtech.com	f	t	ADMIN	2026-04-06 19:48:40.34667	\N	\N	2026-04-06 19:48:40.34667	2999-12-31 23:59:59
3	1	7	Sucursal Cuenca Centro	003	Calle Larga y Huayna Cápac	072888888	sucursal.cue@tfmtech.com	f	t	ADMIN	2026-04-06 19:48:40.34667	\N	\N	2026-04-06 19:48:40.34667	2999-12-31 23:59:59
4	1	9	Sucursal Manta Puerto	004	Malecón de Manta	052666666	sucursal.mec@tfmtech.com	f	t	ADMIN	2026-04-06 19:48:40.34667	\N	\N	2026-04-06 19:48:40.34667	2999-12-31 23:59:59
1	1	3	Matriz Guayaquil	001	Av. Francisco de Orellana y Justino Cornejo	042000000	matriz.gye@tfmtech.com	t	t	ADMIN	2026-04-06 19:48:40.34667	\N	\N	2026-04-06 19:48:40.34667	2999-12-31 23:59:59
\.


--
-- TOC entry 6337 (class 0 OID 42452)
-- Dependencies: 323
-- Data for Name: si_usuario; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.si_usuario (id_siusu, id_sicom, id_sisuc, id_siper, username_siusu, password_siusu, email_siusu, nombr_compl_siusu, estado_siusu, requiere_cambio_siusu, intentos_fallidos_siusu, ultimo_login_siusu, token_recupera_siusu, fecha_expira_token_siusu, usu_creacion, fecha_creacion, usu_modificacion, fecha_modificacion, fecha_desde, fecha_hasta, fecha_token_siusu) FROM stdin;
16	1	1	1	christians	$2a$10$tFe/UN4flCEARnqTmbT3O.vZVxfuk60tPEXOkhR.AV1Zk54pI69Ua	christians.tthh@ejemplo.com	CHRISTIAN SUAREZ	1	t	0	\N	\N	\N	adminTTHH	2026-04-06 22:16:47.076	adminTTHH	2026-04-06 22:20:38.158	2026-04-06 22:16:47.208	2026-04-06 22:20:38.158	\N
16	1	1	1	christians	$2a$10$s9V.qoVoen0BOh50NDbKxeKldBxJ12QjdyAH4UDUquc61L5K2ep36	christians.tthh@ejemplo.com	CHRISTIAN SUAREZ	1	t	0	\N	\N	\N	adminTTHH	2026-04-06 22:16:47.076	adminTTHH	2026-04-06 22:36:11.756	2026-04-06 22:20:38.278	2026-04-06 22:36:11.756	\N
16	1	1	1	christians	$2a$10$FFyreu5qN9c.AjQGWxsqpuGMc/hqIH8zaE/Ow1jj1sM9KEBSiVu6y	christians.tthh@ejemplo.com	CHRISTIAN SUAREZ	1	t	0	\N	\N	\N	adminTTHH	2026-04-06 22:16:47.076	adminTTHH	2026-04-06 22:49:17.146	2026-04-06 22:36:11.875	2026-04-06 22:49:17.146	\N
16	1	1	1	christians	$2a$10$IgEpuBe806Vd8cWKjKIE1uAS2ijLuOKn9SP4Nref/CVFXGSQHgO7G	christians.tthh@ejemplo.com	CHRISTIAN SUAREZ	1	t	0	\N	\N	\N	adminTTHH	2026-04-06 22:16:47.076	adminTTHH	2026-04-08 21:07:41.872	2026-04-06 22:49:17.279	2026-04-08 21:07:41.872	\N
16	1	1	1	christians	$2a$10$NpIonPirbL8fj6RU6zmYeOsk5660BkGgLdIM5.wwdP4Msa.u2mqfG	christians.tthh@ejemplo.com	CHRISTIAN SUAREZ	1	t	0	\N	\N	\N	adminTTHH	2026-04-06 22:16:47.076	christians	2026-04-09 21:08:04.616	2026-04-08 21:07:42.074	2026-04-09 21:08:04.616	\N
16	1	1	1	christians	$2a$10$B5mEs3tfzf7tk21R3UpjCO6e1Fvb6VbkbrT5XQU73tw/aCwsVpk02	christians.tthh@ejemplo.com	CHRISTIAN SUAREZ	1	f	0	\N	\N	\N	christians	2026-04-06 22:16:47.076	SYS-RECOVERY	2026-04-09 21:14:13.848	2026-04-09 21:08:04.725	2026-04-09 21:14:13.848	\N
16	1	1	1	christians	$2a$10$uD2l7JLVC9bij/kMMRx7kO9EHIxD21u.z7TqgP7gzIbLJ4yI8ybQy	christians.tthh@ejemplo.com	CHRISTIAN SUAREZ	1	t	0	\N	\N	\N	SYS-RECOVERY	2026-04-06 22:16:47.076	christians	2026-04-09 21:16:15.412	2026-04-09 21:14:13.863	2026-04-09 21:16:15.412	\N
16	1	1	1	christians	$2a$10$dCyoQ0L1zZ2fojl7NOgs4.24x8JsJJ7ln1uw1Y06IWk3QHY4mHRCe	christians.tthh@ejemplo.com	CHRISTIAN SUAREZ	1	f	0	\N	\N	\N	christians	2026-04-06 22:16:47.076	christians	2026-04-09 21:35:07.33	2026-04-09 21:16:15.423	2026-04-09 21:35:07.33	\N
16	1	1	1	christians	$2a$10$tDcE2qjAZMsIvrWd5n4aa.76Gt20hhwAxmvSY/aIZRlYjmgbxyrUS	christians.tthh@ejemplo.com	CHRISTIAN SUAREZ	1	f	0	\N	\N	\N	christians	2026-04-06 22:16:47.076	SYS-RECOVERY	2026-04-11 07:06:05.786	2026-04-09 21:35:07.344	2026-04-11 07:06:05.786	\N
16	1	1	1	christians	$2a$10$7zYgD7GCu1KF/v28G0z4xuEXzBjA7c3gzLcCxBCFpExVZh5qYd7/2	christians.tthh@ejemplo.com	CHRISTIAN SUAREZ	1	t	0	\N	\N	\N	SYS-RECOVERY	2026-04-06 22:16:47.076	christians	2026-04-11 10:10:17.06	2026-04-11 07:06:05.925	2026-04-11 10:10:17.06	\N
16	1	1	1	christians	$2a$10$ViO0iDWSa4xDtUHFwWMaH.U8meY2HaAdDfTnz8tSw2Gbxfnn5PLeW	christians.tthh@ejemplo.com	CHRISTIAN SUAREZ	1	f	0	\N	\N	\N	SYS-RECOVERY	2026-04-06 22:16:47.076	SYS-RECOVERY	2026-04-11 16:26:24.435	2026-04-11 10:10:17.177	2026-04-11 16:26:24.435	\N
16	1	1	1	christians	$2a$10$xAtgVNJ..R/xWre.NgFKHe1Gye7Sz5bfWA8C0MTjdbbOBKJri0g5S	christians.tthh@ejemplo.com	CHRISTIAN SUAREZ	1	t	0	\N	\N	\N	SYS-RECOVERY	2026-04-06 22:16:47.076	christians	2026-04-11 16:27:00.85	2026-04-11 16:26:24.449	2026-04-11 16:27:00.85	\N
61	1	1	3	sergiof	$2a$10$SdmjvRWhuMWFwdhtAlE4rujUloNRlh60j1Rjq7QCZX4aFvIxpx9Wa	sergio.figueroa@tthh.com	Sergio Dev	1	t	0	\N	\N	\N	christians	2026-07-01 10:12:00.102	christians	2026-07-01 10:12:00.102	2026-07-01 10:12:12.435	2999-12-31 23:59:59	\N
76	1	1	2	maiteg	$2a$10$1FcR3LHT1lVuGkuDCfk2au/IMSLZbXKvrowWPeQARCn9VdSJwE1cy	maite.garcia@tthh.com	MAITE GARCIA	1	t	0	\N	\N	\N	christians	2026-07-01 12:06:18.836	christians	2026-07-01 12:06:18.836	2026-07-01 12:06:19.008	2999-12-31 23:59:59	\N
77	1	1	2	danielag	$2a$10$z3COpJX7KYJtOVvJieLDM.6ZvR7YefwIHQ.aSsu5OwsQYqiFlaF4q	daniela.garcia@tthh.com	Christian Operativo	1	t	0	\N	\N	\N	christians	2026-07-01 12:10:33.766	christians	2026-07-01 12:10:33.766	2026-07-01 12:10:33.892	2999-12-31 23:59:59	\N
16	1	1	1	christians	$2a$10$eGX/Ec2Nu4KgYm5bId7oBO2i.l8xYhwnosAzUbmZtfL4lDrHYacRK	christians.tthh@ejemplo.com	CHRISTIAN SUAREZ	1	f	0	\N	\N	\N	SYS-RECOVERY	2026-04-06 22:16:47.076	SYS-RECOVERY	2026-07-13 09:37:21.42	2026-04-11 16:27:00.864	2026-07-13 09:37:21.42	\N
16	1	1	1	christians	$2a$10$KbcyrXO3puT.BDLz2nNb5.8vzwqLMHzRLoO.rY5QhZaVso/gXDUBG	christians.tthh@ejemplo.com	CHRISTIAN SUAREZ	1	t	0	\N	\N	\N	SYS-RECOVERY	2026-04-06 22:16:47.076	SYS-RECOVERY	2026-07-13 09:37:53.96	2026-07-13 09:37:21.566	2026-07-13 09:37:53.96	\N
86	1	1	3	jessicav	$2a$10$MSkCBMZEh1eQcb1tEOjj6uktkTx1DgAOjrc4yh832/oh9so4zplOC	jessica.vasquez@tthh.com	Jessica Vasquez	1	t	0	\N	\N	\N	christians	2026-07-19 23:35:08.849	christians	2026-07-19 23:35:08.849	2026-07-19 23:35:09.641	2999-12-31 23:59:59	\N
91	1	1	3	elizabethz	$2a$10$mNuEIwhyH5QDaD.jz0REmOVnp/tj2ccSxPFLbAU1D35H94WzSfv66	elizabeth@talentia.com	Elizabeth Diana Zambrano Lopez	1	t	0	\N	\N	\N	christians	2026-07-21 00:27:58.16	elizabethz	2026-07-21 00:37:54.37	2026-07-21 00:27:58.352	2026-07-21 00:37:54.37	\N
91	1	1	3	elizabethz	$2a$10$3TkMGN8ofcvJH2gCzqyi0.UykYuO2qCC9obJPmOomjaDUxcVbNRcK	elizabeth@talentia.com	Elizabeth Diana Zambrano Lopez	1	f	0	\N	\N	\N	christians	2026-07-21 00:27:58.16	elizabethz	2026-07-21 00:27:58.16	2026-07-21 00:37:54.537	2999-12-31 23:59:59	\N
16	1	1	1	christians	$2a$10$ZvCAHaaLtQ3uujkdXBwv..0CCS/bqRVdwXagZ3GhdV7Hah6VT0Zc2	christians.tthh@ejemplo.com	CHRISTIAN SUAREZ	1	t	0	\N	\N	\N	SYS-RECOVERY	2026-04-06 22:16:47.076	christians	2026-07-21 08:36:59.793	2026-07-13 09:37:53.96	2026-07-21 08:36:59.793	\N
16	1	1	1	christians	$2a$10$v5X3s600Yxxg97Gp4f4Vpe4XLkJr64uOz9Nd2UnBjWaMxhfOEnAS2	christians.tthh@ejemplo.com	CHRISTIAN SUAREZ	1	f	0	\N	\N	\N	SYS-RECOVERY	2026-04-06 22:16:47.076	christians	2026-04-08 21:07:41.946	2026-07-21 08:36:59.843	2999-12-31 23:59:59	\N
96	1	1	2	ricardon	$2a$10$CahrXIzWZBirnM9NKAhVuuoT4ETYaaB9ij2sa2YL3oJUNSyKvHPlK	ricardon@talentia.com	Ricardo Freddy Navas Mendieta	1	t	0	\N	\N	\N	christians	2026-07-21 11:40:34.931	ricardon	2026-07-21 11:41:40.774	2026-07-21 11:40:35.093	2026-07-21 11:41:40.774	\N
96	1	1	2	ricardon	$2a$10$MUlCuFxmxqngVBYRMDzG1.wUWBTsYjC86q3N0P/HBHubZeTwk7B3y	ricardon@talentia.com	Ricardo Freddy Navas Mendieta	1	f	0	\N	\N	\N	christians	2026-07-21 11:40:34.931	ricardon	2026-07-21 11:40:34.931	2026-07-21 11:41:40.812	2999-12-31 23:59:59	\N
57	1	1	3	javiers	$2a$10$MUlCuFxmxqngVBYRMDzG1.wUWBTsYjC86q3N0P/HBHubZeTwk7B3y	chris.suarez@tthh.com	Javier12 Prueba12	1	t	0	\N	\N	\N	christians	2026-07-01 09:39:11.933	christians	2026-07-01 09:39:11.933	2026-07-01 09:39:49.129	2999-12-31 23:59:59	\N
81	1	1	3	pabloz	$2a$10$u7YpatyHarH7sU69ChZtQuGaWOmqgTNbEq1R2gqUwqHCtvNParRcu	pablo.zambrano@tthh.com	Pablo Zambrano	1	t	0	\N	\N	\N	christians	2026-07-13 10:15:16.76	pabloz	2026-07-21 13:06:29.092	2026-07-13 10:15:17.171	2026-07-21 13:06:29.092	\N
81	1	1	3	pabloz	$2a$10$DOCvPlT.0DFjBBKL5CNhvePa6T6ma.kw2lFATyTDi3WGY0Y4IC3qi	pablo.zambrano@tthh.com	Pablo Zambrano	1	f	0	\N	\N	\N	christians	2026-07-13 10:15:16.76	pabloz	2026-07-13 10:15:16.76	2026-07-21 13:06:29.122	2999-12-31 23:59:59	\N
\.


--
-- TOC entry 6445 (class 0 OID 0)
-- Dependencies: 265
-- Name: seq_as_asistencia; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.seq_as_asistencia', 3900, true);


--
-- TOC entry 6446 (class 0 OID 0)
-- Dependencies: 266
-- Name: seq_as_cab_hora_rota; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.seq_as_cab_hora_rota', 1, false);


--
-- TOC entry 6447 (class 0 OID 0)
-- Dependencies: 267
-- Name: seq_as_cab_perf_hora; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.seq_as_cab_perf_hora', 26, true);


--
-- TOC entry 6448 (class 0 OID 0)
-- Dependencies: 268
-- Name: seq_as_cab_resu_asis; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.seq_as_cab_resu_asis', 1, false);


--
-- TOC entry 6449 (class 0 OID 0)
-- Dependencies: 269
-- Name: seq_as_det_empl_rota; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.seq_as_det_empl_rota', 1, false);


--
-- TOC entry 6450 (class 0 OID 0)
-- Dependencies: 270
-- Name: seq_as_det_hora_perf; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.seq_as_det_hora_perf', 47, true);


--
-- TOC entry 6451 (class 0 OID 0)
-- Dependencies: 271
-- Name: seq_as_det_perf_rota; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.seq_as_det_perf_rota', 1, false);


--
-- TOC entry 6452 (class 0 OID 0)
-- Dependencies: 272
-- Name: seq_as_det_resu_asis; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.seq_as_det_resu_asis', 1, false);


--
-- TOC entry 6453 (class 0 OID 0)
-- Dependencies: 273
-- Name: seq_as_deta_dia_perf; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.seq_as_deta_dia_perf', 56, true);


--
-- TOC entry 6454 (class 0 OID 0)
-- Dependencies: 274
-- Name: seq_as_estado_asisten; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.seq_as_estado_asisten', 1, false);


--
-- TOC entry 6455 (class 0 OID 0)
-- Dependencies: 275
-- Name: seq_as_tipo_asistenc; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.seq_as_tipo_asistenc', 1, false);


--
-- TOC entry 6456 (class 0 OID 0)
-- Dependencies: 276
-- Name: seq_as_tipo_hora; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.seq_as_tipo_hora', 1, false);


--
-- TOC entry 6457 (class 0 OID 0)
-- Dependencies: 363
-- Name: seq_co_cab_comprobante; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.seq_co_cab_comprobante', 17, true);


--
-- TOC entry 6458 (class 0 OID 0)
-- Dependencies: 362
-- Name: seq_co_centro_costo; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.seq_co_centro_costo', 1, false);


--
-- TOC entry 6459 (class 0 OID 0)
-- Dependencies: 365
-- Name: seq_co_det_comprobante; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.seq_co_det_comprobante', 80, true);


--
-- TOC entry 6460 (class 0 OID 0)
-- Dependencies: 359
-- Name: seq_co_periodo; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.seq_co_periodo', 1, false);


--
-- TOC entry 6461 (class 0 OID 0)
-- Dependencies: 357
-- Name: seq_co_plan_cuenta; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.seq_co_plan_cuenta', 1, false);


--
-- TOC entry 6462 (class 0 OID 0)
-- Dependencies: 367
-- Name: seq_co_plantilla_contable; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.seq_co_plantilla_contable', 1, false);


--
-- TOC entry 6463 (class 0 OID 0)
-- Dependencies: 369
-- Name: seq_co_plantilla_detalle; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.seq_co_plantilla_detalle', 1, false);


--
-- TOC entry 6464 (class 0 OID 0)
-- Dependencies: 231
-- Name: seq_ge_contacto; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.seq_ge_contacto', 650, true);


--
-- TOC entry 6465 (class 0 OID 0)
-- Dependencies: 277
-- Name: seq_ge_dia_semana; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.seq_ge_dia_semana', 1, false);


--
-- TOC entry 6466 (class 0 OID 0)
-- Dependencies: 278
-- Name: seq_ge_estado_civil; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.seq_ge_estado_civil', 1, false);


--
-- TOC entry 6467 (class 0 OID 0)
-- Dependencies: 279
-- Name: seq_ge_forma_pago; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.seq_ge_forma_pago', 1, false);


--
-- TOC entry 6468 (class 0 OID 0)
-- Dependencies: 280
-- Name: seq_ge_genero; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.seq_ge_genero', 1, false);


--
-- TOC entry 6469 (class 0 OID 0)
-- Dependencies: 281
-- Name: seq_ge_lugar_geograf; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.seq_ge_lugar_geograf', 1, false);


--
-- TOC entry 6470 (class 0 OID 0)
-- Dependencies: 352
-- Name: seq_no_acumulado_provision; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.seq_no_acumulado_provision', 80, true);


--
-- TOC entry 6471 (class 0 OID 0)
-- Dependencies: 339
-- Name: seq_no_asiento_nomina; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.seq_no_asiento_nomina', 1, false);


--
-- TOC entry 6472 (class 0 OID 0)
-- Dependencies: 328
-- Name: seq_no_cab_prestamo; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.seq_no_cab_prestamo', 900, true);


--
-- TOC entry 6473 (class 0 OID 0)
-- Dependencies: 282
-- Name: seq_no_cab_rubr_fijo; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.seq_no_cab_rubr_fijo', 1, false);


--
-- TOC entry 6474 (class 0 OID 0)
-- Dependencies: 283
-- Name: seq_no_cabece_report; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.seq_no_cabece_report', 1, false);


--
-- TOC entry 6475 (class 0 OID 0)
-- Dependencies: 284
-- Name: seq_no_cabecera_rol; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.seq_no_cabecera_rol', 85, true);


--
-- TOC entry 6476 (class 0 OID 0)
-- Dependencies: 329
-- Name: seq_no_det_prestamo; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.seq_no_det_prestamo', 1200, true);


--
-- TOC entry 6477 (class 0 OID 0)
-- Dependencies: 338
-- Name: seq_no_det_resultado_nomina; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.seq_no_det_resultado_nomina', 1, false);


--
-- TOC entry 6478 (class 0 OID 0)
-- Dependencies: 285
-- Name: seq_no_det_rubr_fijo; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.seq_no_det_rubr_fijo', 1, false);


--
-- TOC entry 6479 (class 0 OID 0)
-- Dependencies: 286
-- Name: seq_no_deta_rol_empl; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.seq_no_deta_rol_empl', 3900, true);


--
-- TOC entry 6480 (class 0 OID 0)
-- Dependencies: 287
-- Name: seq_no_deta_rol_rubr; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.seq_no_deta_rol_rubr', 7600, true);


--
-- TOC entry 6481 (class 0 OID 0)
-- Dependencies: 288
-- Name: seq_no_detall_report; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.seq_no_detall_report', 1, false);


--
-- TOC entry 6482 (class 0 OID 0)
-- Dependencies: 289
-- Name: seq_no_estado_rubro; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.seq_no_estado_rubro', 1, false);


--
-- TOC entry 6483 (class 0 OID 0)
-- Dependencies: 290
-- Name: seq_no_forma_calculo; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.seq_no_forma_calculo', 1, false);


--
-- TOC entry 6484 (class 0 OID 0)
-- Dependencies: 341
-- Name: seq_no_log_calculo; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.seq_no_log_calculo', 1, false);


--
-- TOC entry 6485 (class 0 OID 0)
-- Dependencies: 340
-- Name: seq_no_novedad_importada; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.seq_no_novedad_importada', 1, false);


--
-- TOC entry 6486 (class 0 OID 0)
-- Dependencies: 330
-- Name: seq_no_pago_prestamo; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.seq_no_pago_prestamo', 2800, true);


--
-- TOC entry 6487 (class 0 OID 0)
-- Dependencies: 344
-- Name: seq_no_parametro_nomina; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.seq_no_parametro_nomina', 11, true);


--
-- TOC entry 6488 (class 0 OID 0)
-- Dependencies: 336
-- Name: seq_no_proceso_nomina; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.seq_no_proceso_nomina', 1, false);


--
-- TOC entry 6489 (class 0 OID 0)
-- Dependencies: 337
-- Name: seq_no_resultado_nomina; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.seq_no_resultado_nomina', 1, false);


--
-- TOC entry 6490 (class 0 OID 0)
-- Dependencies: 291
-- Name: seq_no_rubro; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.seq_no_rubro', 1, false);


--
-- TOC entry 6491 (class 0 OID 0)
-- Dependencies: 292
-- Name: seq_no_rubro_contrat; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.seq_no_rubro_contrat', 1, false);


--
-- TOC entry 6492 (class 0 OID 0)
-- Dependencies: 293
-- Name: seq_no_tipo_rol; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.seq_no_tipo_rol', 1, false);


--
-- TOC entry 6493 (class 0 OID 0)
-- Dependencies: 294
-- Name: seq_no_tipo_rubro; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.seq_no_tipo_rubro', 1, false);


--
-- TOC entry 6494 (class 0 OID 0)
-- Dependencies: 295
-- Name: seq_rh_ausentismo; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.seq_rh_ausentismo', 720, true);


--
-- TOC entry 6495 (class 0 OID 0)
-- Dependencies: 296
-- Name: seq_rh_caract_emplea; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.seq_rh_caract_emplea', 1, false);


--
-- TOC entry 6496 (class 0 OID 0)
-- Dependencies: 297
-- Name: seq_rh_cargo; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.seq_rh_cargo', 1, false);


--
-- TOC entry 6497 (class 0 OID 0)
-- Dependencies: 298
-- Name: seq_rh_causa_salida; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.seq_rh_causa_salida', 1, false);


--
-- TOC entry 6498 (class 0 OID 0)
-- Dependencies: 299
-- Name: seq_rh_condicion; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.seq_rh_condicion', 1, false);


--
-- TOC entry 6499 (class 0 OID 0)
-- Dependencies: 300
-- Name: seq_rh_det_cara_empl; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.seq_rh_det_cara_empl', 1, false);


--
-- TOC entry 6500 (class 0 OID 0)
-- Dependencies: 301
-- Name: seq_rh_detall_ausent; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.seq_rh_detall_ausent', 1450, true);


--
-- TOC entry 6501 (class 0 OID 0)
-- Dependencies: 302
-- Name: seq_rh_estado_emplea; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.seq_rh_estado_emplea', 1, false);


--
-- TOC entry 6502 (class 0 OID 0)
-- Dependencies: 303
-- Name: seq_rh_estruc_organi; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.seq_rh_estruc_organi', 1, false);


--
-- TOC entry 6503 (class 0 OID 0)
-- Dependencies: 356
-- Name: seq_rh_indicador_mensual; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.seq_rh_indicador_mensual', 36, true);


--
-- TOC entry 6504 (class 0 OID 0)
-- Dependencies: 304
-- Name: seq_rh_motivo_ausent; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.seq_rh_motivo_ausent', 1, false);


--
-- TOC entry 6505 (class 0 OID 0)
-- Dependencies: 354
-- Name: seq_rh_renta_acumulada; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.seq_rh_renta_acumulada', 80, true);


--
-- TOC entry 6506 (class 0 OID 0)
-- Dependencies: 350
-- Name: seq_rh_saldo_vacacion; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.seq_rh_saldo_vacacion', 44, true);


--
-- TOC entry 6507 (class 0 OID 0)
-- Dependencies: 305
-- Name: seq_rh_seguro; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.seq_rh_seguro', 1, false);


--
-- TOC entry 6508 (class 0 OID 0)
-- Dependencies: 306
-- Name: seq_rh_tipo_contrato; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.seq_rh_tipo_contrato', 1, false);


--
-- TOC entry 6509 (class 0 OID 0)
-- Dependencies: 307
-- Name: seq_rh_tipo_empleado; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.seq_rh_tipo_empleado', 1, false);


--
-- TOC entry 6510 (class 0 OID 0)
-- Dependencies: 308
-- Name: seq_rh_titulo; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.seq_rh_titulo', 1, false);


--
-- TOC entry 6511 (class 0 OID 0)
-- Dependencies: 310
-- Name: seq_si_campo; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.seq_si_campo', 1, false);


--
-- TOC entry 6512 (class 0 OID 0)
-- Dependencies: 312
-- Name: seq_si_compania; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.seq_si_compania', 1, false);


--
-- TOC entry 6513 (class 0 OID 0)
-- Dependencies: 314
-- Name: seq_si_detall_opcion; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.seq_si_detall_opcion', 1, false);


--
-- TOC entry 6514 (class 0 OID 0)
-- Dependencies: 316
-- Name: seq_si_opcion; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.seq_si_opcion', 1, false);


--
-- TOC entry 6515 (class 0 OID 0)
-- Dependencies: 318
-- Name: seq_si_perfil; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.seq_si_perfil', 5, true);


--
-- TOC entry 6516 (class 0 OID 0)
-- Dependencies: 320
-- Name: seq_si_perfil_proces; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.seq_si_perfil_proces', 1, false);


--
-- TOC entry 6517 (class 0 OID 0)
-- Dependencies: 322
-- Name: seq_si_sucursal; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.seq_si_sucursal', 1, false);


--
-- TOC entry 6518 (class 0 OID 0)
-- Dependencies: 324
-- Name: seq_si_usuario; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.seq_si_usuario', 100, true);


--
-- TOC entry 5961 (class 2606 OID 57539)
-- Name: co_cab_comprobante co_cab_comprobante_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.co_cab_comprobante
    ADD CONSTRAINT co_cab_comprobante_pkey PRIMARY KEY (id_cocom, id_sicom, fecha_hasta);


--
-- TOC entry 5959 (class 2606 OID 57524)
-- Name: co_centro_costo co_centro_costo_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.co_centro_costo
    ADD CONSTRAINT co_centro_costo_pkey PRIMARY KEY (id_cocco, id_sicom, fecha_hasta);


--
-- TOC entry 5963 (class 2606 OID 57555)
-- Name: co_det_comprobante co_det_comprobante_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.co_det_comprobante
    ADD CONSTRAINT co_det_comprobante_pkey PRIMARY KEY (id_codco, id_sicom, fecha_hasta);


--
-- TOC entry 5957 (class 2606 OID 57511)
-- Name: co_periodo co_periodo_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.co_periodo
    ADD CONSTRAINT co_periodo_pkey PRIMARY KEY (id_coper, id_sicom, fecha_hasta);


--
-- TOC entry 5965 (class 2606 OID 57565)
-- Name: co_plantilla_contable co_plantilla_contable_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.co_plantilla_contable
    ADD CONSTRAINT co_plantilla_contable_pkey PRIMARY KEY (id_copla, id_sicom, fecha_hasta);


--
-- TOC entry 5967 (class 2606 OID 57579)
-- Name: co_plantilla_detalle co_plantilla_detalle_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.co_plantilla_detalle
    ADD CONSTRAINT co_plantilla_detalle_pkey PRIMARY KEY (id_copld, id_sicom, fecha_hasta);


--
-- TOC entry 5949 (class 2606 OID 57455)
-- Name: no_acumulado_provision no_acumulado_provision_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.no_acumulado_provision
    ADD CONSTRAINT no_acumulado_provision_pkey PRIMARY KEY (id_noacp, id_sicom, fecha_hasta);


--
-- TOC entry 5924 (class 2606 OID 49323)
-- Name: no_asiento_nomina no_asiento_nomina_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.no_asiento_nomina
    ADD CONSTRAINT no_asiento_nomina_pkey PRIMARY KEY (id_noasi, id_sicom, fecha_hasta);


--
-- TOC entry 5920 (class 2606 OID 49314)
-- Name: no_det_resultado_nomina no_det_resultado_nomina_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.no_det_resultado_nomina
    ADD CONSTRAINT no_det_resultado_nomina_pkey PRIMARY KEY (id_nodrn, id_sicom, fecha_hasta);


--
-- TOC entry 5941 (class 2606 OID 57406)
-- Name: no_estado_rol no_estado_rol_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.no_estado_rol
    ADD CONSTRAINT no_estado_rol_pkey PRIMARY KEY (id_noesr, id_sicom, fecha_hasta);


--
-- TOC entry 5933 (class 2606 OID 49380)
-- Name: no_log_calculo no_log_calculo_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.no_log_calculo
    ADD CONSTRAINT no_log_calculo_pkey PRIMARY KEY (id_nolog, id_sicom, fecha_hasta);


--
-- TOC entry 5929 (class 2606 OID 49334)
-- Name: no_novedad_importada no_novedad_importada_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.no_novedad_importada
    ADD CONSTRAINT no_novedad_importada_pkey PRIMARY KEY (id_nonov, id_sicom, fecha_hasta);


--
-- TOC entry 5937 (class 2606 OID 49395)
-- Name: no_parametro_nomina no_parametro_nomina_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.no_parametro_nomina
    ADD CONSTRAINT no_parametro_nomina_pkey PRIMARY KEY (id_nopar, id_sicom, fecha_hasta);


--
-- TOC entry 5910 (class 2606 OID 49292)
-- Name: no_proceso_nomina no_proceso_nomina_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.no_proceso_nomina
    ADD CONSTRAINT no_proceso_nomina_pkey PRIMARY KEY (id_nopro, id_sicom, fecha_hasta);


--
-- TOC entry 5915 (class 2606 OID 49302)
-- Name: no_resultado_nomina no_resultado_nomina_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.no_resultado_nomina
    ADD CONSTRAINT no_resultado_nomina_pkey PRIMARY KEY (id_norna, id_sicom, fecha_hasta);


--
-- TOC entry 5629 (class 2606 OID 42529)
-- Name: as_asistencia pk_as_asistencia_hist; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.as_asistencia
    ADD CONSTRAINT pk_as_asistencia_hist PRIMARY KEY (id_asasi, id_sicom, fecha_hasta);


--
-- TOC entry 5633 (class 2606 OID 42531)
-- Name: as_cab_hora_rota pk_as_cab_hora_rota_hist; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.as_cab_hora_rota
    ADD CONSTRAINT pk_as_cab_hora_rota_hist PRIMARY KEY (id_aschr, id_sicom, fecha_hasta);


--
-- TOC entry 5637 (class 2606 OID 42533)
-- Name: as_cab_perf_hora pk_as_cab_perf_hora_hist; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.as_cab_perf_hora
    ADD CONSTRAINT pk_as_cab_perf_hora_hist PRIMARY KEY (id_ascph, id_sicom, fecha_hasta);


--
-- TOC entry 5642 (class 2606 OID 42535)
-- Name: as_cab_resu_asis pk_as_cab_resu_asis_hist; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.as_cab_resu_asis
    ADD CONSTRAINT pk_as_cab_resu_asis_hist PRIMARY KEY (id_ascra, id_sicom, fecha_hasta);


--
-- TOC entry 5647 (class 2606 OID 42537)
-- Name: as_det_empl_rota pk_as_det_empl_rota_hist; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.as_det_empl_rota
    ADD CONSTRAINT pk_as_det_empl_rota_hist PRIMARY KEY (id_asder, id_sicom, fecha_hasta);


--
-- TOC entry 5650 (class 2606 OID 42539)
-- Name: as_det_hora_perf pk_as_det_hora_perf_hist; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.as_det_hora_perf
    ADD CONSTRAINT pk_as_det_hora_perf_hist PRIMARY KEY (id_asdhp, id_sicom, fecha_hasta);


--
-- TOC entry 5654 (class 2606 OID 42541)
-- Name: as_det_perf_rota pk_as_det_perf_rota_hist; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.as_det_perf_rota
    ADD CONSTRAINT pk_as_det_perf_rota_hist PRIMARY KEY (id_asdpr, id_sicom, fecha_hasta);


--
-- TOC entry 5660 (class 2606 OID 42543)
-- Name: as_det_resu_asis pk_as_det_resu_asis_hist; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.as_det_resu_asis
    ADD CONSTRAINT pk_as_det_resu_asis_hist PRIMARY KEY (id_asdra, id_sicom, fecha_hasta);


--
-- TOC entry 5664 (class 2606 OID 42545)
-- Name: as_deta_dia_perf pk_as_deta_dia_perf_hist; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.as_deta_dia_perf
    ADD CONSTRAINT pk_as_deta_dia_perf_hist PRIMARY KEY (id_asddp, id_sicom, fecha_hasta);


--
-- TOC entry 5669 (class 2606 OID 42547)
-- Name: as_estado_asisten pk_as_estado_asisten_hist; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.as_estado_asisten
    ADD CONSTRAINT pk_as_estado_asisten_hist PRIMARY KEY (id_aseas, id_sicom, fecha_hasta);


--
-- TOC entry 5674 (class 2606 OID 42549)
-- Name: as_tipo_asistenc pk_as_tipo_asistenc_hist; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.as_tipo_asistenc
    ADD CONSTRAINT pk_as_tipo_asistenc_hist PRIMARY KEY (id_astas, id_sicom, fecha_hasta);


--
-- TOC entry 5679 (class 2606 OID 42551)
-- Name: as_tipo_hora pk_as_tipo_hora_hist; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.as_tipo_hora
    ADD CONSTRAINT pk_as_tipo_hora_hist PRIMARY KEY (id_astho, id_sicom, fecha_hasta);


--
-- TOC entry 5955 (class 2606 OID 57496)
-- Name: co_plan_cuenta pk_co_plan_cuenta; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.co_plan_cuenta
    ADD CONSTRAINT pk_co_plan_cuenta PRIMARY KEY (id_copcu, id_sicom, fecha_hasta);


--
-- TOC entry 5684 (class 2606 OID 42553)
-- Name: ge_contacto pk_ge_contacto_hist; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.ge_contacto
    ADD CONSTRAINT pk_ge_contacto_hist PRIMARY KEY (id_gecon, id_sicom, fecha_hasta);


--
-- TOC entry 5690 (class 2606 OID 42555)
-- Name: ge_dia_semana pk_ge_dia_semana_hist; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.ge_dia_semana
    ADD CONSTRAINT pk_ge_dia_semana_hist PRIMARY KEY (id_gedse, id_sicom, fecha_hasta);


--
-- TOC entry 5695 (class 2606 OID 42557)
-- Name: ge_estado_civil pk_ge_estado_civil_hist; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.ge_estado_civil
    ADD CONSTRAINT pk_ge_estado_civil_hist PRIMARY KEY (id_geeci, id_sicom, fecha_hasta);


--
-- TOC entry 5700 (class 2606 OID 42559)
-- Name: ge_forma_pago pk_ge_forma_pago_hist; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.ge_forma_pago
    ADD CONSTRAINT pk_ge_forma_pago_hist PRIMARY KEY (id_gefpg, id_sicom, fecha_hasta);


--
-- TOC entry 5705 (class 2606 OID 42561)
-- Name: ge_genero pk_ge_genero_hist; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.ge_genero
    ADD CONSTRAINT pk_ge_genero_hist PRIMARY KEY (id_gegen, id_sicom, fecha_hasta);


--
-- TOC entry 5711 (class 2606 OID 42563)
-- Name: ge_lugar_geograf pk_ge_lugar_geograf_hist; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.ge_lugar_geograf
    ADD CONSTRAINT pk_ge_lugar_geograf_hist PRIMARY KEY (id_gelge, id_sicom, fecha_hasta);


--
-- TOC entry 5899 (class 2606 OID 49186)
-- Name: no_cab_prestamo pk_no_cab_prestamo_hist; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.no_cab_prestamo
    ADD CONSTRAINT pk_no_cab_prestamo_hist PRIMARY KEY (id_nocpr, id_sicom, fecha_hasta);


--
-- TOC entry 5716 (class 2606 OID 42565)
-- Name: no_cab_rubr_fijo pk_no_cab_rubr_fijo_hist; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.no_cab_rubr_fijo
    ADD CONSTRAINT pk_no_cab_rubr_fijo_hist PRIMARY KEY (id_nocrf, id_sicom, fecha_hasta);


--
-- TOC entry 5721 (class 2606 OID 42567)
-- Name: no_cabece_report pk_no_cabece_report_hist; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.no_cabece_report
    ADD CONSTRAINT pk_no_cabece_report_hist PRIMARY KEY (id_nocre, id_sicom, fecha_hasta);


--
-- TOC entry 5726 (class 2606 OID 42569)
-- Name: no_cabecera_rol pk_no_cabecera_rol_hist; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.no_cabecera_rol
    ADD CONSTRAINT pk_no_cabecera_rol_hist PRIMARY KEY (id_nocro, id_sicom, fecha_hasta);


--
-- TOC entry 5902 (class 2606 OID 49230)
-- Name: no_det_prestamo pk_no_det_prestamo_hist; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.no_det_prestamo
    ADD CONSTRAINT pk_no_det_prestamo_hist PRIMARY KEY (id_nodpr, id_sicom, fecha_hasta);


--
-- TOC entry 5731 (class 2606 OID 42571)
-- Name: no_det_rubr_fijo pk_no_det_rubr_fijo_hist; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.no_det_rubr_fijo
    ADD CONSTRAINT pk_no_det_rubr_fijo_hist PRIMARY KEY (id_nodrf, id_sicom, fecha_hasta);


--
-- TOC entry 5738 (class 2606 OID 42573)
-- Name: no_deta_rol_empl pk_no_deta_rol_empl_hist; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.no_deta_rol_empl
    ADD CONSTRAINT pk_no_deta_rol_empl_hist PRIMARY KEY (id_nodre, id_sicom, fecha_hasta);


--
-- TOC entry 5746 (class 2606 OID 42575)
-- Name: no_deta_rol_rubr pk_no_deta_rol_rubr_hist; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.no_deta_rol_rubr
    ADD CONSTRAINT pk_no_deta_rol_rubr_hist PRIMARY KEY (id_nodrr, id_sicom, fecha_hasta);


--
-- TOC entry 5750 (class 2606 OID 42577)
-- Name: no_detall_report pk_no_detall_report_hist; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.no_detall_report
    ADD CONSTRAINT pk_no_detall_report_hist PRIMARY KEY (id_nodre, id_sicom, fecha_hasta);


--
-- TOC entry 5754 (class 2606 OID 42579)
-- Name: no_estado_rubro pk_no_estado_rubro_hist; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.no_estado_rubro
    ADD CONSTRAINT pk_no_estado_rubro_hist PRIMARY KEY (id_noeru, id_sicom, fecha_hasta);


--
-- TOC entry 5759 (class 2606 OID 42581)
-- Name: no_forma_calculo pk_no_forma_calculo_hist; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.no_forma_calculo
    ADD CONSTRAINT pk_no_forma_calculo_hist PRIMARY KEY (id_nofca, id_sicom, fecha_hasta);


--
-- TOC entry 5905 (class 2606 OID 49265)
-- Name: no_pago_prestamo pk_no_pago_prestamo_hist; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.no_pago_prestamo
    ADD CONSTRAINT pk_no_pago_prestamo_hist PRIMARY KEY (id_noppr, id_sicom, fecha_hasta);


--
-- TOC entry 5773 (class 2606 OID 42583)
-- Name: no_rubro_contrat pk_no_rubro_contrat_hist; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.no_rubro_contrat
    ADD CONSTRAINT pk_no_rubro_contrat_hist PRIMARY KEY (id_noruc, id_sicom, fecha_hasta);


--
-- TOC entry 5766 (class 2606 OID 42585)
-- Name: no_rubro pk_no_rubro_hist; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.no_rubro
    ADD CONSTRAINT pk_no_rubro_hist PRIMARY KEY (id_norub, id_sicom, fecha_hasta);


--
-- TOC entry 5777 (class 2606 OID 42587)
-- Name: no_tipo_rol pk_no_tipo_rol_hist; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.no_tipo_rol
    ADD CONSTRAINT pk_no_tipo_rol_hist PRIMARY KEY (id_notro, id_sicom, fecha_hasta);


--
-- TOC entry 5784 (class 2606 OID 42589)
-- Name: no_tipo_rubro pk_no_tipo_rubro_hist; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.no_tipo_rubro
    ADD CONSTRAINT pk_no_tipo_rubro_hist PRIMARY KEY (id_notru, id_sicom, fecha_hasta);


--
-- TOC entry 5939 (class 2606 OID 57393)
-- Name: no_variable_formula pk_no_variable_formula; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.no_variable_formula
    ADD CONSTRAINT pk_no_variable_formula PRIMARY KEY (id_novaf, id_sicom, fecha_hasta);


--
-- TOC entry 5788 (class 2606 OID 42591)
-- Name: rh_ausentismo pk_rh_ausentismo_hist; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.rh_ausentismo
    ADD CONSTRAINT pk_rh_ausentismo_hist PRIMARY KEY (id_rhaus, id_sicom, fecha_hasta);


--
-- TOC entry 5793 (class 2606 OID 42593)
-- Name: rh_caract_emplea pk_rh_caract_emplea_hist; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.rh_caract_emplea
    ADD CONSTRAINT pk_rh_caract_emplea_hist PRIMARY KEY (id_rhcem, id_sicom, fecha_hasta);


--
-- TOC entry 5798 (class 2606 OID 42595)
-- Name: rh_cargo pk_rh_cargo_hist; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.rh_cargo
    ADD CONSTRAINT pk_rh_cargo_hist PRIMARY KEY (id_rhcar, id_sicom, fecha_hasta);


--
-- TOC entry 5803 (class 2606 OID 42597)
-- Name: rh_causa_salida pk_rh_causa_salida_hist; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.rh_causa_salida
    ADD CONSTRAINT pk_rh_causa_salida_hist PRIMARY KEY (id_rhcsa, id_sicom, fecha_hasta);


--
-- TOC entry 5808 (class 2606 OID 42599)
-- Name: rh_condicion pk_rh_condicion_hist; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.rh_condicion
    ADD CONSTRAINT pk_rh_condicion_hist PRIMARY KEY (id_rhcon, id_sicom, fecha_hasta);


--
-- TOC entry 5813 (class 2606 OID 42601)
-- Name: rh_det_cara_empl pk_rh_det_cara_empl_hist; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.rh_det_cara_empl
    ADD CONSTRAINT pk_rh_det_cara_empl_hist PRIMARY KEY (id_rhdce, id_sicom, fecha_hasta);


--
-- TOC entry 5818 (class 2606 OID 42603)
-- Name: rh_detall_ausent pk_rh_detall_ausent_hist; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.rh_detall_ausent
    ADD CONSTRAINT pk_rh_detall_ausent_hist PRIMARY KEY (id_rhdau, id_sicom, fecha_hasta);


--
-- TOC entry 5822 (class 2606 OID 42605)
-- Name: rh_estado_emplea pk_rh_estado_emplea_hist; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.rh_estado_emplea
    ADD CONSTRAINT pk_rh_estado_emplea_hist PRIMARY KEY (id_rheem, id_sicom, fecha_hasta);


--
-- TOC entry 5828 (class 2606 OID 42607)
-- Name: rh_estruc_organi pk_rh_estruc_organi_hist; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.rh_estruc_organi
    ADD CONSTRAINT pk_rh_estruc_organi_hist PRIMARY KEY (id_rheor, id_sicom, fecha_hasta);


--
-- TOC entry 5832 (class 2606 OID 42609)
-- Name: rh_motivo_ausent pk_rh_motivo_ausent_hist; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.rh_motivo_ausent
    ADD CONSTRAINT pk_rh_motivo_ausent_hist PRIMARY KEY (id_rhmau, id_sicom, fecha_hasta);


--
-- TOC entry 5837 (class 2606 OID 42611)
-- Name: rh_seguro pk_rh_seguro_hist; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.rh_seguro
    ADD CONSTRAINT pk_rh_seguro_hist PRIMARY KEY (id_rhseg, id_sicom, fecha_hasta);


--
-- TOC entry 5842 (class 2606 OID 42613)
-- Name: rh_tipo_contrato pk_rh_tipo_contrato_hist; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.rh_tipo_contrato
    ADD CONSTRAINT pk_rh_tipo_contrato_hist PRIMARY KEY (id_rhtco, id_sicom, fecha_hasta);


--
-- TOC entry 5847 (class 2606 OID 42615)
-- Name: rh_tipo_empleado pk_rh_tipo_empleado_hist; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.rh_tipo_empleado
    ADD CONSTRAINT pk_rh_tipo_empleado_hist PRIMARY KEY (id_rhtem, id_sicom, fecha_hasta);


--
-- TOC entry 5852 (class 2606 OID 42617)
-- Name: rh_titulo pk_rh_titulo_hist; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.rh_titulo
    ADD CONSTRAINT pk_rh_titulo_hist PRIMARY KEY (id_rhtit, id_sicom, fecha_hasta);


--
-- TOC entry 5857 (class 2606 OID 42619)
-- Name: si_campo pk_si_campo_hist; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.si_campo
    ADD CONSTRAINT pk_si_campo_hist PRIMARY KEY (id_sicam, id_sicom, fecha_hasta);


--
-- TOC entry 5861 (class 2606 OID 42621)
-- Name: si_compania pk_si_compania_hist; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.si_compania
    ADD CONSTRAINT pk_si_compania_hist PRIMARY KEY (id_sicom, fecha_hasta);


--
-- TOC entry 5867 (class 2606 OID 42623)
-- Name: si_detall_opcion pk_si_detall_opcion_hist; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.si_detall_opcion
    ADD CONSTRAINT pk_si_detall_opcion_hist PRIMARY KEY (id_sidop, id_sicom, fecha_hasta);


--
-- TOC entry 5873 (class 2606 OID 42625)
-- Name: si_opcion pk_si_opcion_hist; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.si_opcion
    ADD CONSTRAINT pk_si_opcion_hist PRIMARY KEY (id_siopc, id_sicom, fecha_hasta);


--
-- TOC entry 5878 (class 2606 OID 42627)
-- Name: si_perfil pk_si_perfil_hist; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.si_perfil
    ADD CONSTRAINT pk_si_perfil_hist PRIMARY KEY (id_siper, id_sicom, fecha_hasta);


--
-- TOC entry 5884 (class 2606 OID 42629)
-- Name: si_perfil_proces pk_si_perfil_proces_hist; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.si_perfil_proces
    ADD CONSTRAINT pk_si_perfil_proces_hist PRIMARY KEY (id_sipro, id_sicom, fecha_hasta);


--
-- TOC entry 5887 (class 2606 OID 42631)
-- Name: si_sucursal pk_si_sucursal_hist; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.si_sucursal
    ADD CONSTRAINT pk_si_sucursal_hist PRIMARY KEY (id_sisuc, id_sicom, fecha_hasta);


--
-- TOC entry 5893 (class 2606 OID 42633)
-- Name: si_usuario pk_si_usuario_hist; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.si_usuario
    ADD CONSTRAINT pk_si_usuario_hist PRIMARY KEY (id_siusu, id_sicom, fecha_hasta);


--
-- TOC entry 5953 (class 2606 OID 57479)
-- Name: rh_indicador_mensual rh_indicador_mensual_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.rh_indicador_mensual
    ADD CONSTRAINT rh_indicador_mensual_pkey PRIMARY KEY (id_rhind, id_sicom, fecha_hasta);


--
-- TOC entry 5943 (class 2606 OID 57417)
-- Name: rh_porcentaje_iess rh_porcentaje_iess_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.rh_porcentaje_iess
    ADD CONSTRAINT rh_porcentaje_iess_pkey PRIMARY KEY (id_rhpoi, id_sicom, fecha_hasta);


--
-- TOC entry 5951 (class 2606 OID 57467)
-- Name: rh_renta_acumulada rh_renta_acumulada_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.rh_renta_acumulada
    ADD CONSTRAINT rh_renta_acumulada_pkey PRIMARY KEY (id_rhrac, id_sicom, fecha_hasta);


--
-- TOC entry 5947 (class 2606 OID 57443)
-- Name: rh_saldo_vacacion rh_saldo_vacacion_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.rh_saldo_vacacion
    ADD CONSTRAINT rh_saldo_vacacion_pkey PRIMARY KEY (id_rhsav, id_sicom, fecha_hasta);


--
-- TOC entry 5945 (class 2606 OID 57430)
-- Name: rh_tabla_renta rh_tabla_renta_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.rh_tabla_renta
    ADD CONSTRAINT rh_tabla_renta_pkey PRIMARY KEY (id_rhitr, id_sicom, fecha_hasta);


--
-- TOC entry 5713 (class 2606 OID 42635)
-- Name: ge_lugar_geograf uq_gelge_id_sicom; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.ge_lugar_geograf
    ADD CONSTRAINT uq_gelge_id_sicom UNIQUE (id_gelge, id_sicom);


--
-- TOC entry 5864 (class 2606 OID 42637)
-- Name: si_compania uq_si_compania_id; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.si_compania
    ADD CONSTRAINT uq_si_compania_id UNIQUE (id_sicom);


--
-- TOC entry 5881 (class 2606 OID 42639)
-- Name: si_perfil uq_si_perfil_id; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.si_perfil
    ADD CONSTRAINT uq_si_perfil_id UNIQUE (id_siper, id_sicom);


--
-- TOC entry 5890 (class 2606 OID 42641)
-- Name: si_sucursal uq_si_sucursal_id; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.si_sucursal
    ADD CONSTRAINT uq_si_sucursal_id UNIQUE (id_sisuc, id_sicom);


--
-- TOC entry 5859 (class 2606 OID 42643)
-- Name: si_campo uq_sicam_id_sicom; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.si_campo
    ADD CONSTRAINT uq_sicam_id_sicom UNIQUE (id_sicam, id_sicom);


--
-- TOC entry 5870 (class 2606 OID 42645)
-- Name: si_detall_opcion uq_sidop_id_sicom; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.si_detall_opcion
    ADD CONSTRAINT uq_sidop_id_sicom UNIQUE (id_sidop, id_sicom);


--
-- TOC entry 5875 (class 2606 OID 42647)
-- Name: si_opcion uq_siopc_id_sicom; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.si_opcion
    ADD CONSTRAINT uq_siopc_id_sicom UNIQUE (id_siopc, id_sicom);


--
-- TOC entry 5625 (class 1259 OID 42648)
-- Name: idx_asasi_procesamiento; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_asasi_procesamiento ON public.as_asistencia USING btree (id_gecon, fecha_asasi, es_procesada_asasi, id_sicom);


--
-- TOC entry 5626 (class 1259 OID 42649)
-- Name: idx_asasi_reporte; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_asasi_reporte ON public.as_asistencia USING btree (id_sisuc, fecha_asasi, id_astas);


--
-- TOC entry 5631 (class 1259 OID 42650)
-- Name: idx_aschr_busqueda; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_aschr_busqueda ON public.as_cab_hora_rota USING btree (id_sicom, fecha_inici_aschr, fecha_final_aschr) WHERE ((fecha_hasta = '2999-12-31 23:59:59'::timestamp without time zone) AND ((estado_aschr)::text = 'APR'::text));


--
-- TOC entry 5635 (class 1259 OID 42651)
-- Name: idx_ascph_busqueda; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_ascph_busqueda ON public.as_cab_perf_hora USING btree (id_sicom, fecha_hasta, nombre_ascph);


--
-- TOC entry 5640 (class 1259 OID 42652)
-- Name: idx_ascra_nomina; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_ascra_nomina ON public.as_cab_resu_asis USING btree (id_sicom, id_notro, fecha_final_ascra) WHERE ((id_aseas = 3) AND (fecha_hasta = '2999-12-31 23:59:59'::timestamp without time zone));


--
-- TOC entry 5662 (class 1259 OID 42653)
-- Name: idx_asddp_motor; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_asddp_motor ON public.as_deta_dia_perf USING btree (id_ascph, id_gedse, id_sicom, fecha_hasta);


--
-- TOC entry 5645 (class 1259 OID 42654)
-- Name: idx_asder_vigencia; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_asder_vigencia ON public.as_det_empl_rota USING btree (id_gecon, id_sicom, fecha_hasta) WHERE ((fecha_hasta = '2999-12-31 23:59:59'::timestamp without time zone) AND ((estado_asder)::text = 'ACT'::text));


--
-- TOC entry 5648 (class 1259 OID 42655)
-- Name: idx_asdhp_rango_calculo; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_asdhp_rango_calculo ON public.as_det_hora_perf USING btree (id_ascph, hora_inicia_asdhp, hora_final_asdhp, fecha_hasta);


--
-- TOC entry 5652 (class 1259 OID 42656)
-- Name: idx_asdpr_empleado_vigente; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_asdpr_empleado_vigente ON public.as_det_perf_rota USING btree (id_rhemp, id_sicom, fecha_hasta);


--
-- TOC entry 5658 (class 1259 OID 42657)
-- Name: idx_asdra_pago; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_asdra_pago ON public.as_det_resu_asis USING btree (id_gecon, id_ascra, id_sicom) WHERE ((id_aseas = 3) AND (fecha_hasta = '2999-12-31 23:59:59'::timestamp without time zone));


--
-- TOC entry 5667 (class 1259 OID 42658)
-- Name: idx_aseas_alerta; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_aseas_alerta ON public.as_estado_asisten USING btree (id_sicom, genera_alerta_aseas, fecha_hasta);


--
-- TOC entry 5672 (class 1259 OID 42659)
-- Name: idx_astas_sentido; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_astas_sentido ON public.as_tipo_asistenc USING btree (id_sicom, sentido_astas, fecha_hasta);


--
-- TOC entry 5677 (class 1259 OID 42660)
-- Name: idx_astho_calculo; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_astho_calculo ON public.as_tipo_hora USING btree (id_sicom, id_norub, fecha_hasta);


--
-- TOC entry 5682 (class 1259 OID 42661)
-- Name: idx_gecon_departamento; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_gecon_departamento ON public.ge_contacto USING btree (id_rheor, id_sicom, fecha_hasta);


--
-- TOC entry 5688 (class 1259 OID 42662)
-- Name: idx_gedse_orden; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_gedse_orden ON public.ge_dia_semana USING btree (id_sicom, numero_dia_gedse, fecha_hasta);


--
-- TOC entry 5693 (class 1259 OID 42663)
-- Name: idx_geeci_vigente; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_geeci_vigente ON public.ge_estado_civil USING btree (id_sicom, fecha_hasta, activo_geeci);


--
-- TOC entry 5698 (class 1259 OID 42664)
-- Name: idx_gefpg_vigente; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_gefpg_vigente ON public.ge_forma_pago USING btree (id_sicom, fecha_hasta, activo_gefpg);


--
-- TOC entry 5703 (class 1259 OID 42665)
-- Name: idx_gegen_vigente; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_gegen_vigente ON public.ge_genero USING btree (id_sicom, fecha_hasta, activo_gegen);


--
-- TOC entry 5708 (class 1259 OID 42666)
-- Name: idx_gelge_busqueda; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_gelge_busqueda ON public.ge_lugar_geograf USING btree (nombre_gelge, codigo_gelge, id_sicom, fecha_hasta);


--
-- TOC entry 5709 (class 1259 OID 42667)
-- Name: idx_gelge_padre; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_gelge_padre ON public.ge_lugar_geograf USING btree (id_lugar_id_gelge, id_sicom, fecha_hasta);


--
-- TOC entry 5762 (class 1259 OID 57355)
-- Name: idx_no_rubro_orden; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_no_rubro_orden ON public.no_rubro USING btree (id_sicom, orden_calculo_norub);


--
-- TOC entry 5921 (class 1259 OID 49366)
-- Name: idx_noasi_estado; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_noasi_estado ON public.no_asiento_nomina USING btree (estado_noasi);


--
-- TOC entry 5922 (class 1259 OID 49365)
-- Name: idx_noasi_proceso; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_noasi_proceso ON public.no_asiento_nomina USING btree (id_nopro, id_sicom, fecha_hasta);


--
-- TOC entry 5897 (class 1259 OID 49271)
-- Name: idx_nocpr_vigente; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_nocpr_vigente ON public.no_cab_prestamo USING btree (id_gecon, id_sicom) WHERE (fecha_hasta = '2999-12-31 23:59:59'::timestamp without time zone);


--
-- TOC entry 5719 (class 1259 OID 42668)
-- Name: idx_nocre_activos; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_nocre_activos ON public.no_cabece_report USING btree (id_sicom, estado_nocre) WHERE (fecha_hasta = '2999-12-31 23:59:59'::timestamp without time zone);


--
-- TOC entry 5714 (class 1259 OID 42669)
-- Name: idx_nocrf_vigente; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_nocrf_vigente ON public.no_cab_rubr_fijo USING btree (id_gecon, id_sicom) WHERE (((estado_nocrf)::text = 'ACT'::text) AND (fecha_hasta = '2999-12-31 23:59:59'::timestamp without time zone));


--
-- TOC entry 5724 (class 1259 OID 42670)
-- Name: idx_nocro_busqueda; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_nocro_busqueda ON public.no_cabecera_rol USING btree (id_sicom, id_noest, fecha_final_nocro) WHERE (fecha_hasta = '2999-12-31 23:59:59'::timestamp without time zone);


--
-- TOC entry 5900 (class 1259 OID 49272)
-- Name: idx_nodpr_vigente; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_nodpr_vigente ON public.no_det_prestamo USING btree (id_nocpr, id_sicom) WHERE (fecha_hasta = '2999-12-31 23:59:59'::timestamp without time zone);


--
-- TOC entry 5748 (class 1259 OID 42671)
-- Name: idx_nodre_estructura; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_nodre_estructura ON public.no_detall_report USING btree (id_nocre, id_sicom) WHERE (fecha_hasta = '2999-12-31 23:59:59'::timestamp without time zone);


--
-- TOC entry 5733 (class 1259 OID 57370)
-- Name: idx_nodre_gecon; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_nodre_gecon ON public.no_deta_rol_empl USING btree (id_gecon);


--
-- TOC entry 5734 (class 1259 OID 42672)
-- Name: idx_nodre_lote; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_nodre_lote ON public.no_deta_rol_empl USING btree (id_nocro, id_sicom) WHERE (fecha_hasta = '2999-12-31 23:59:59'::timestamp without time zone);


--
-- TOC entry 5735 (class 1259 OID 57369)
-- Name: idx_nodre_nocro; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_nodre_nocro ON public.no_deta_rol_empl USING btree (id_nocro);


--
-- TOC entry 5736 (class 1259 OID 57371)
-- Name: idx_nodre_nocro_gecon; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_nodre_nocro_gecon ON public.no_deta_rol_empl USING btree (id_nocro, id_gecon);


--
-- TOC entry 5729 (class 1259 OID 42673)
-- Name: idx_nodrf_rubros_vigentes; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_nodrf_rubros_vigentes ON public.no_det_rubr_fijo USING btree (id_nocrf, id_sicom) WHERE (fecha_hasta = '2999-12-31 23:59:59'::timestamp without time zone);


--
-- TOC entry 5916 (class 1259 OID 49364)
-- Name: idx_nodrn_origen; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_nodrn_origen ON public.no_det_resultado_nomina USING btree (origen_nodrn);


--
-- TOC entry 5917 (class 1259 OID 49362)
-- Name: idx_nodrn_resultado; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_nodrn_resultado ON public.no_det_resultado_nomina USING btree (id_norna, id_sicom, fecha_hasta);


--
-- TOC entry 5918 (class 1259 OID 49363)
-- Name: idx_nodrn_rubro; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_nodrn_rubro ON public.no_det_resultado_nomina USING btree (id_norub);


--
-- TOC entry 5741 (class 1259 OID 57375)
-- Name: idx_nodrr_nodre; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_nodrr_nodre ON public.no_deta_rol_rubr USING btree (id_nodre);


--
-- TOC entry 5742 (class 1259 OID 57377)
-- Name: idx_nodrr_nodre_norub; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_nodrr_nodre_norub ON public.no_deta_rol_rubr USING btree (id_nodre, id_norub);


--
-- TOC entry 5743 (class 1259 OID 57376)
-- Name: idx_nodrr_norub; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_nodrr_norub ON public.no_deta_rol_rubr USING btree (id_norub);


--
-- TOC entry 5744 (class 1259 OID 42674)
-- Name: idx_nodrr_volante; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_nodrr_volante ON public.no_deta_rol_rubr USING btree (id_nodre, id_sicom) WHERE (fecha_hasta = '2999-12-31 23:59:59'::timestamp without time zone);


--
-- TOC entry 5752 (class 1259 OID 42675)
-- Name: idx_noeru_operativo; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_noeru_operativo ON public.no_estado_rubro USING btree (id_sicom, permite_calculo_noeru, fecha_hasta);


--
-- TOC entry 5757 (class 1259 OID 42676)
-- Name: idx_nofca_vigente; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_nofca_vigente ON public.no_forma_calculo USING btree (id_sicom, fecha_hasta, codigo_tecnico_nofca);


--
-- TOC entry 5930 (class 1259 OID 49382)
-- Name: idx_nolog_empleado; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_nolog_empleado ON public.no_log_calculo USING btree (id_gecon);


--
-- TOC entry 5931 (class 1259 OID 49381)
-- Name: idx_nolog_proceso; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_nolog_proceso ON public.no_log_calculo USING btree (id_nopro, id_sicom, fecha_hasta);


--
-- TOC entry 5925 (class 1259 OID 49368)
-- Name: idx_nonov_cedula; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_nonov_cedula ON public.no_novedad_importada USING btree (cedula_nonov);


--
-- TOC entry 5926 (class 1259 OID 49367)
-- Name: idx_nonov_proceso; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_nonov_proceso ON public.no_novedad_importada USING btree (id_nopro, id_sicom, fecha_hasta);


--
-- TOC entry 5927 (class 1259 OID 49369)
-- Name: idx_nonov_tipo; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_nonov_tipo ON public.no_novedad_importada USING btree (tipo_nonov);


--
-- TOC entry 5934 (class 1259 OID 49397)
-- Name: idx_nopar_codigo; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_nopar_codigo ON public.no_parametro_nomina USING btree (codigo_nopar, estado_nopar);


--
-- TOC entry 5935 (class 1259 OID 49398)
-- Name: idx_nopar_estado; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_nopar_estado ON public.no_parametro_nomina USING btree (estado_nopar);


--
-- TOC entry 5903 (class 1259 OID 49273)
-- Name: idx_noppr_vigente; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_noppr_vigente ON public.no_pago_prestamo USING btree (id_nodpr, id_sicom) WHERE (fecha_hasta = '2999-12-31 23:59:59'::timestamp without time zone);


--
-- TOC entry 5906 (class 1259 OID 49357)
-- Name: idx_nopro_estado; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_nopro_estado ON public.no_proceso_nomina USING btree (estado_nopro, fecha_hasta);


--
-- TOC entry 5907 (class 1259 OID 49358)
-- Name: idx_nopro_fecha; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_nopro_fecha ON public.no_proceso_nomina USING btree (fecha_ejecucion);


--
-- TOC entry 5908 (class 1259 OID 49356)
-- Name: idx_nopro_periodo; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_nopro_periodo ON public.no_proceso_nomina USING btree (id_sicom, periodo_anio, periodo_mes, fecha_hasta);


--
-- TOC entry 5911 (class 1259 OID 49360)
-- Name: idx_norna_empleado; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_norna_empleado ON public.no_resultado_nomina USING btree (id_gecon, id_sicom, fecha_hasta);


--
-- TOC entry 5912 (class 1259 OID 49361)
-- Name: idx_norna_estado; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_norna_estado ON public.no_resultado_nomina USING btree (estado_norna);


--
-- TOC entry 5913 (class 1259 OID 49359)
-- Name: idx_norna_proceso; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_norna_proceso ON public.no_resultado_nomina USING btree (id_nopro, id_sicom, fecha_hasta);


--
-- TOC entry 5763 (class 1259 OID 42677)
-- Name: idx_norub_fk_logica; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_norub_fk_logica ON public.no_rubro USING btree (id_notru, id_nofca, id_noeru, id_sicom);


--
-- TOC entry 5764 (class 1259 OID 42678)
-- Name: idx_norub_motor; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_norub_motor ON public.no_rubro USING btree (id_sicom, id_noeru, fecha_hasta);


--
-- TOC entry 5771 (class 1259 OID 42679)
-- Name: idx_noruc_carga; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_noruc_carga ON public.no_rubro_contrat USING btree (id_rhtco, id_sicom, fecha_hasta);


--
-- TOC entry 5775 (class 1259 OID 42680)
-- Name: idx_notro_motor; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_notro_motor ON public.no_tipo_rol USING btree (id_sicom, es_nomina_normal, fecha_hasta);


--
-- TOC entry 5781 (class 1259 OID 42681)
-- Name: idx_notru_calculo; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_notru_calculo ON public.no_tipo_rubro USING btree (id_sicom, signo_notru, fecha_hasta);


--
-- TOC entry 5782 (class 1259 OID 42682)
-- Name: idx_notru_ui; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_notru_ui ON public.no_tipo_rubro USING btree (id_sicom, orden_visual_notru, fecha_hasta);


--
-- TOC entry 5786 (class 1259 OID 42683)
-- Name: idx_rhaus_validacion; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_rhaus_validacion ON public.rh_ausentismo USING btree (id_gecon, fecha_inici_rhaus, fecha_final_rhaus, id_sicom) WHERE (((estado_rhaus)::text = 'APR'::text) AND (fecha_hasta = '2999-12-31 23:59:59'::timestamp without time zone));


--
-- TOC entry 5796 (class 1259 OID 42684)
-- Name: idx_rhcar_busqueda; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_rhcar_busqueda ON public.rh_cargo USING btree (nombre_rhcar, id_sicom, id_sisuc, fecha_hasta);


--
-- TOC entry 5791 (class 1259 OID 42685)
-- Name: idx_rhcem_ui; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_rhcem_ui ON public.rh_caract_emplea USING btree (id_sicom, grupo_rhcem, fecha_hasta);


--
-- TOC entry 5806 (class 1259 OID 42686)
-- Name: idx_rhcon_busqueda; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_rhcon_busqueda ON public.rh_condicion USING btree (id_sicom, fecha_hasta);


--
-- TOC entry 5801 (class 1259 OID 42687)
-- Name: idx_rhcsa_busqueda; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_rhcsa_busqueda ON public.rh_causa_salida USING btree (id_sicom, fecha_hasta);


--
-- TOC entry 5816 (class 1259 OID 42688)
-- Name: idx_rhdau_integracion; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_rhdau_integracion ON public.rh_detall_ausent USING btree (id_sicom, es_pagado_rhdau) WHERE ((es_pagado_rhdau = false) AND (fecha_hasta = '2999-12-31 23:59:59'::timestamp without time zone));


--
-- TOC entry 5811 (class 1259 OID 42689)
-- Name: idx_rhdce_valores; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_rhdce_valores ON public.rh_det_cara_empl USING btree (id_rhcem, valor_rhdce, id_sicom);


--
-- TOC entry 5820 (class 1259 OID 42690)
-- Name: idx_rheem_nomina; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_rheem_nomina ON public.rh_estado_emplea USING btree (id_sicom, genera_nomina_rheem, fecha_hasta);


--
-- TOC entry 5825 (class 1259 OID 42691)
-- Name: idx_rheor_busqueda; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_rheor_busqueda ON public.rh_estruc_organi USING btree (nombre_rheor, codigo_rheor, id_sicom, fecha_hasta);


--
-- TOC entry 5826 (class 1259 OID 42692)
-- Name: idx_rheor_jerarquia; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_rheor_jerarquia ON public.rh_estruc_organi USING btree (id_padre_rheor, id_sicom, fecha_hasta);


--
-- TOC entry 5830 (class 1259 OID 42693)
-- Name: idx_rhmau_busqueda; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_rhmau_busqueda ON public.rh_motivo_ausent USING btree (id_sicom, es_justificado_rhmau, fecha_hasta);


--
-- TOC entry 5835 (class 1259 OID 42694)
-- Name: idx_rhseg_calculo; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_rhseg_calculo ON public.rh_seguro USING btree (id_sicom, fecha_hasta, activo_rhseg);


--
-- TOC entry 5840 (class 1259 OID 42695)
-- Name: idx_rhtco_busqueda; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_rhtco_busqueda ON public.rh_tipo_contrato USING btree (id_sicom, fecha_hasta);


--
-- TOC entry 5845 (class 1259 OID 42696)
-- Name: idx_rhtem_pago; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_rhtem_pago ON public.rh_tipo_empleado USING btree (id_sicom, frecuencia_pago_rhtem, fecha_hasta);


--
-- TOC entry 5850 (class 1259 OID 42697)
-- Name: idx_rhtit_busqueda; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_rhtit_busqueda ON public.rh_titulo USING btree (nombre_rhtit, nivel_instruccion_rhtit, id_sicom, fecha_hasta);


--
-- TOC entry 5855 (class 1259 OID 42698)
-- Name: idx_sicam_permiso; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_sicam_permiso ON public.si_campo USING btree (id_sidop, id_sicom) WHERE (fecha_hasta = '2999-12-31 23:59:59'::timestamp without time zone);


--
-- TOC entry 5865 (class 1259 OID 42699)
-- Name: idx_sidop_access; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_sidop_access ON public.si_detall_opcion USING btree (id_siper, id_siopc, fecha_hasta, id_sicom);


--
-- TOC entry 5871 (class 1259 OID 42700)
-- Name: idx_siopc_orden; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_siopc_orden ON public.si_opcion USING btree (id_sicom, id_padre_siopc, orden_siopc);


--
-- TOC entry 5876 (class 1259 OID 42701)
-- Name: idx_siper_busqueda; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_siper_busqueda ON public.si_perfil USING btree (id_sicom, id_sisuc, fecha_hasta);


--
-- TOC entry 5882 (class 1259 OID 42702)
-- Name: idx_sipro_busqueda; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_sipro_busqueda ON public.si_perfil_proces USING btree (nombre_sipro, id_siusu, id_siper, id_sicom) WHERE (fecha_hasta = '2999-12-31 23:59:59'::timestamp without time zone);


--
-- TOC entry 5885 (class 1259 OID 42703)
-- Name: idx_sisuc_busqueda; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_sisuc_busqueda ON public.si_sucursal USING btree (nombre_sisuc, id_sicom, fecha_hasta);


--
-- TOC entry 5891 (class 1259 OID 42704)
-- Name: idx_siusu_auth; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_siusu_auth ON public.si_usuario USING btree (username_siusu, id_sicom, fecha_hasta, estado_siusu);


--
-- TOC entry 5627 (class 1259 OID 49155)
-- Name: idx_unica_asistencia_por_dia; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX idx_unica_asistencia_por_dia ON public.as_asistencia USING btree (id_gecon, fecha_asasi, id_astas) WHERE (fecha_hasta = '2999-12-31 23:59:59'::timestamp without time zone);


--
-- TOC entry 5638 (class 1259 OID 42705)
-- Name: uix_ascph_nombre_vigente; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX uix_ascph_nombre_vigente ON public.as_cab_perf_hora USING btree (nombre_ascph, id_sicom) WHERE (fecha_hasta = '2999-12-31 23:59:59'::timestamp without time zone);


--
-- TOC entry 5643 (class 1259 OID 42706)
-- Name: uix_ascra_fk_reference; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX uix_ascra_fk_reference ON public.as_cab_resu_asis USING btree (id_ascra, id_sicom, fecha_hasta);


--
-- TOC entry 5665 (class 1259 OID 42707)
-- Name: uix_asddp_dia_perfil; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX uix_asddp_dia_perfil ON public.as_deta_dia_perf USING btree (id_ascph, id_gedse, id_sicom) WHERE (fecha_hasta = '2999-12-31 23:59:59'::timestamp without time zone);


--
-- TOC entry 5655 (class 1259 OID 42708)
-- Name: uix_asdpr_empleado_cab; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX uix_asdpr_empleado_cab ON public.as_det_perf_rota USING btree (id_aschr, id_rhemp, id_sicom) WHERE (fecha_hasta = '2999-12-31 23:59:59'::timestamp without time zone);


--
-- TOC entry 5656 (class 1259 OID 42709)
-- Name: uix_asdpr_fk_reference; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX uix_asdpr_fk_reference ON public.as_det_perf_rota USING btree (id_asdpr, id_sicom, fecha_hasta);


--
-- TOC entry 5670 (class 1259 OID 42710)
-- Name: uix_aseas_nombre_vigente; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX uix_aseas_nombre_vigente ON public.as_estado_asisten USING btree (nombre_aseas, id_sicom) WHERE (fecha_hasta = '2999-12-31 23:59:59'::timestamp without time zone);


--
-- TOC entry 5675 (class 1259 OID 42711)
-- Name: uix_astas_nombre_vigente; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX uix_astas_nombre_vigente ON public.as_tipo_asistenc USING btree (nombre_astas, id_sicom) WHERE (fecha_hasta = '2999-12-31 23:59:59'::timestamp without time zone);


--
-- TOC entry 5680 (class 1259 OID 42712)
-- Name: uix_astho_nombre_vigente; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX uix_astho_nombre_vigente ON public.as_tipo_hora USING btree (nombre_astho, id_sicom) WHERE (fecha_hasta = '2999-12-31 23:59:59'::timestamp without time zone);


--
-- TOC entry 5685 (class 1259 OID 42713)
-- Name: uix_gecon_alterno_vigente; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX uix_gecon_alterno_vigente ON public.ge_contacto USING btree (alterno_gecon, id_sicom) WHERE ((alterno_gecon IS NOT NULL) AND (fecha_hasta = '2999-12-31 23:59:59'::timestamp without time zone));


--
-- TOC entry 5686 (class 1259 OID 42714)
-- Name: uix_gecon_fk_reference; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX uix_gecon_fk_reference ON public.ge_contacto USING btree (id_gecon, id_sicom, fecha_hasta);


--
-- TOC entry 5687 (class 1259 OID 49152)
-- Name: uix_gecon_identificacion_vigente; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX uix_gecon_identificacion_vigente ON public.ge_contacto USING btree (identificac_gecon, id_sicom, fecha_hasta);


--
-- TOC entry 5691 (class 1259 OID 42716)
-- Name: uix_gedse_numero_vigente; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX uix_gedse_numero_vigente ON public.ge_dia_semana USING btree (numero_dia_gedse, id_sicom) WHERE (fecha_hasta = '2999-12-31 23:59:59'::timestamp without time zone);


--
-- TOC entry 5696 (class 1259 OID 42717)
-- Name: uix_geeci_nombre_vigente; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX uix_geeci_nombre_vigente ON public.ge_estado_civil USING btree (nombre_geeci, id_sicom) WHERE (fecha_hasta = '2999-12-31 23:59:59'::timestamp without time zone);


--
-- TOC entry 5701 (class 1259 OID 42718)
-- Name: uix_gefpg_nombre_vigente; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX uix_gefpg_nombre_vigente ON public.ge_forma_pago USING btree (nombre_gefpg, id_sicom) WHERE (fecha_hasta = '2999-12-31 23:59:59'::timestamp without time zone);


--
-- TOC entry 5706 (class 1259 OID 42719)
-- Name: uix_gegen_nombre_vigente; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX uix_gegen_nombre_vigente ON public.ge_genero USING btree (nombre_gegen, id_sicom) WHERE (fecha_hasta = '2999-12-31 23:59:59'::timestamp without time zone);


--
-- TOC entry 5722 (class 1259 OID 42720)
-- Name: uix_nocre_fk_reference; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX uix_nocre_fk_reference ON public.no_cabece_report USING btree (id_nocre, id_sicom, fecha_hasta);


--
-- TOC entry 5717 (class 1259 OID 42721)
-- Name: uix_nocrf_fk_reference; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX uix_nocrf_fk_reference ON public.no_cab_rubr_fijo USING btree (id_nocrf, id_sicom, fecha_hasta);


--
-- TOC entry 5727 (class 1259 OID 42722)
-- Name: uix_nocro_fk_reference; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX uix_nocro_fk_reference ON public.no_cabecera_rol USING btree (id_nocro, id_sicom, fecha_hasta);


--
-- TOC entry 5739 (class 1259 OID 42723)
-- Name: uix_nodre_fk_reference; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX uix_nodre_fk_reference ON public.no_deta_rol_empl USING btree (id_nodre, id_sicom, fecha_hasta);


--
-- TOC entry 5755 (class 1259 OID 42724)
-- Name: uix_noeru_nombre_vigente; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX uix_noeru_nombre_vigente ON public.no_estado_rubro USING btree (nombre_noeru, id_sicom) WHERE (fecha_hasta = '2999-12-31 23:59:59'::timestamp without time zone);


--
-- TOC entry 5760 (class 1259 OID 42725)
-- Name: uix_nofca_codigo_vigente; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX uix_nofca_codigo_vigente ON public.no_forma_calculo USING btree (codigo_tecnico_nofca, id_sicom) WHERE (fecha_hasta = '2999-12-31 23:59:59'::timestamp without time zone);


--
-- TOC entry 5767 (class 1259 OID 42726)
-- Name: uix_norub_codigo_vigente; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX uix_norub_codigo_vigente ON public.no_rubro USING btree (codigo_norub, id_sicom) WHERE (fecha_hasta = '2999-12-31 23:59:59'::timestamp without time zone);


--
-- TOC entry 5774 (class 1259 OID 42727)
-- Name: uix_noruc_rubro_contrato; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX uix_noruc_rubro_contrato ON public.no_rubro_contrat USING btree (id_rhtco, id_norub, id_sicom) WHERE (fecha_hasta = '2999-12-31 23:59:59'::timestamp without time zone);


--
-- TOC entry 5778 (class 1259 OID 42728)
-- Name: uix_notro_fk_reference; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX uix_notro_fk_reference ON public.no_tipo_rol USING btree (id_notro, id_sicom, fecha_hasta);


--
-- TOC entry 5779 (class 1259 OID 42729)
-- Name: uix_notro_nombre_vigente; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX uix_notro_nombre_vigente ON public.no_tipo_rol USING btree (nombre_notro, id_sicom) WHERE (fecha_hasta = '2999-12-31 23:59:59'::timestamp without time zone);


--
-- TOC entry 5789 (class 1259 OID 42730)
-- Name: uix_rhaus_fk_reference; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX uix_rhaus_fk_reference ON public.rh_ausentismo USING btree (id_rhaus, id_sicom, fecha_hasta);


--
-- TOC entry 5799 (class 1259 OID 42731)
-- Name: uix_rhcar_nombre_vigente; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX uix_rhcar_nombre_vigente ON public.rh_cargo USING btree (nombre_rhcar, id_sicom) WHERE (fecha_hasta = '2999-12-31 23:59:59'::timestamp without time zone);


--
-- TOC entry 5794 (class 1259 OID 42732)
-- Name: uix_rhcem_nombre_vigente; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX uix_rhcem_nombre_vigente ON public.rh_caract_emplea USING btree (nombre_rhcem, id_sicom) WHERE (fecha_hasta = '2999-12-31 23:59:59'::timestamp without time zone);


--
-- TOC entry 5809 (class 1259 OID 42733)
-- Name: uix_rhcon_nombre_vigente; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX uix_rhcon_nombre_vigente ON public.rh_condicion USING btree (nombre_rhcon, id_sicom) WHERE (fecha_hasta = '2999-12-31 23:59:59'::timestamp without time zone);


--
-- TOC entry 5804 (class 1259 OID 42734)
-- Name: uix_rhcsa_nombre_vigente; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX uix_rhcsa_nombre_vigente ON public.rh_causa_salida USING btree (nombre_rhcsa, id_sicom) WHERE (fecha_hasta = '2999-12-31 23:59:59'::timestamp without time zone);


--
-- TOC entry 5814 (class 1259 OID 42735)
-- Name: uix_rhdce_emple_caract; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX uix_rhdce_emple_caract ON public.rh_det_cara_empl USING btree (id_gecon, id_rhcem, id_sicom) WHERE (fecha_hasta = '2999-12-31 23:59:59'::timestamp without time zone);


--
-- TOC entry 5823 (class 1259 OID 42736)
-- Name: uix_rheem_nombre_vigente; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX uix_rheem_nombre_vigente ON public.rh_estado_emplea USING btree (nombre_rheem, id_sicom) WHERE (fecha_hasta = '2999-12-31 23:59:59'::timestamp without time zone);


--
-- TOC entry 5829 (class 1259 OID 42737)
-- Name: uix_rheor_activo; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX uix_rheor_activo ON public.rh_estruc_organi USING btree (id_rheor, id_sicom) WHERE (fecha_hasta = '2999-12-31 23:59:59'::timestamp without time zone);


--
-- TOC entry 5833 (class 1259 OID 42738)
-- Name: uix_rhmau_nombre_vigente; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX uix_rhmau_nombre_vigente ON public.rh_motivo_ausent USING btree (nombre_rhmau, id_sicom) WHERE (fecha_hasta = '2999-12-31 23:59:59'::timestamp without time zone);


--
-- TOC entry 5838 (class 1259 OID 42739)
-- Name: uix_rhseg_nombre_vigente; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX uix_rhseg_nombre_vigente ON public.rh_seguro USING btree (nombre_rhseg, id_sicom) WHERE (fecha_hasta = '2999-12-31 23:59:59'::timestamp without time zone);


--
-- TOC entry 5843 (class 1259 OID 42740)
-- Name: uix_rhtco_nombre_vigente; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX uix_rhtco_nombre_vigente ON public.rh_tipo_contrato USING btree (nombre_rhtco, id_sicom) WHERE (fecha_hasta = '2999-12-31 23:59:59'::timestamp without time zone);


--
-- TOC entry 5848 (class 1259 OID 42741)
-- Name: uix_rhtem_nombre_vigente; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX uix_rhtem_nombre_vigente ON public.rh_tipo_empleado USING btree (nombre_rhtem, id_sicom) WHERE (fecha_hasta = '2999-12-31 23:59:59'::timestamp without time zone);


--
-- TOC entry 5853 (class 1259 OID 42742)
-- Name: uix_rhtit_nombre_vigente; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX uix_rhtit_nombre_vigente ON public.rh_titulo USING btree (nombre_rhtit, id_sicom) WHERE (fecha_hasta = '2999-12-31 23:59:59'::timestamp without time zone);


--
-- TOC entry 5862 (class 1259 OID 42743)
-- Name: uix_sicom_ruc_vigente; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX uix_sicom_ruc_vigente ON public.si_compania USING btree (ruc_sicom) WHERE (fecha_hasta = '2999-12-31 23:59:59'::timestamp without time zone);


--
-- TOC entry 5868 (class 1259 OID 42744)
-- Name: uix_sidop_permisos; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX uix_sidop_permisos ON public.si_detall_opcion USING btree (id_siper, id_siopc, id_sicom, id_sisuc) WHERE (fecha_hasta = '2999-12-31 23:59:59'::timestamp without time zone);


--
-- TOC entry 5879 (class 1259 OID 42745)
-- Name: uix_siper_nombre_vigente; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX uix_siper_nombre_vigente ON public.si_perfil USING btree (nombre_siper, id_sicom, id_sisuc) WHERE (fecha_hasta = '2999-12-31 23:59:59'::timestamp without time zone);


--
-- TOC entry 5888 (class 1259 OID 42746)
-- Name: uix_sisuc_matriz_unica; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX uix_sisuc_matriz_unica ON public.si_sucursal USING btree (id_sicom) WHERE ((es_matriz_sisuc = true) AND (fecha_hasta = '2999-12-31 23:59:59'::timestamp without time zone));


--
-- TOC entry 5894 (class 1259 OID 42747)
-- Name: uix_siusu_email_vigente; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX uix_siusu_email_vigente ON public.si_usuario USING btree (email_siusu, id_sicom) WHERE (fecha_hasta = '2999-12-31 23:59:59'::timestamp without time zone);


--
-- TOC entry 5895 (class 1259 OID 42748)
-- Name: uix_siusu_username_vigente; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX uix_siusu_username_vigente ON public.si_usuario USING btree (username_siusu, id_sicom) WHERE (fecha_hasta = '2999-12-31 23:59:59'::timestamp without time zone);


--
-- TOC entry 5630 (class 1259 OID 42749)
-- Name: uq_asasi_activo; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX uq_asasi_activo ON public.as_asistencia USING btree (id_asasi, id_sicom) WHERE (fecha_hasta = '2999-12-31 23:59:59'::timestamp without time zone);


--
-- TOC entry 5634 (class 1259 OID 42750)
-- Name: uq_aschr_activo; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX uq_aschr_activo ON public.as_cab_hora_rota USING btree (id_aschr, id_sicom) WHERE (fecha_hasta = '2999-12-31 23:59:59'::timestamp without time zone);


--
-- TOC entry 5639 (class 1259 OID 42751)
-- Name: uq_ascph_activo; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX uq_ascph_activo ON public.as_cab_perf_hora USING btree (id_ascph, id_sicom) WHERE (fecha_hasta = '2999-12-31 23:59:59'::timestamp without time zone);


--
-- TOC entry 5644 (class 1259 OID 42752)
-- Name: uq_ascra_activo; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX uq_ascra_activo ON public.as_cab_resu_asis USING btree (id_ascra, id_sicom) WHERE (fecha_hasta = '2999-12-31 23:59:59'::timestamp without time zone);


--
-- TOC entry 5666 (class 1259 OID 42753)
-- Name: uq_asddp_activo; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX uq_asddp_activo ON public.as_deta_dia_perf USING btree (id_asddp, id_sicom) WHERE (fecha_hasta = '2999-12-31 23:59:59'::timestamp without time zone);


--
-- TOC entry 5651 (class 1259 OID 42754)
-- Name: uq_asdhp_activo; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX uq_asdhp_activo ON public.as_det_hora_perf USING btree (id_asdhp, id_sicom) WHERE (fecha_hasta = '2999-12-31 23:59:59'::timestamp without time zone);


--
-- TOC entry 5657 (class 1259 OID 42755)
-- Name: uq_asdpr_activo; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX uq_asdpr_activo ON public.as_det_perf_rota USING btree (id_asdpr, id_sicom) WHERE (fecha_hasta = '2999-12-31 23:59:59'::timestamp without time zone);


--
-- TOC entry 5661 (class 1259 OID 42756)
-- Name: uq_asdra_activo; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX uq_asdra_activo ON public.as_det_resu_asis USING btree (id_asdra, id_sicom) WHERE (fecha_hasta = '2999-12-31 23:59:59'::timestamp without time zone);


--
-- TOC entry 5671 (class 1259 OID 42757)
-- Name: uq_aseas_activo; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX uq_aseas_activo ON public.as_estado_asisten USING btree (id_aseas, id_sicom) WHERE (fecha_hasta = '2999-12-31 23:59:59'::timestamp without time zone);


--
-- TOC entry 5676 (class 1259 OID 42758)
-- Name: uq_astas_activo; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX uq_astas_activo ON public.as_tipo_asistenc USING btree (id_astas, id_sicom) WHERE (fecha_hasta = '2999-12-31 23:59:59'::timestamp without time zone);


--
-- TOC entry 5681 (class 1259 OID 42759)
-- Name: uq_astho_activo; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX uq_astho_activo ON public.as_tipo_hora USING btree (id_astho, id_sicom) WHERE (fecha_hasta = '2999-12-31 23:59:59'::timestamp without time zone);


--
-- TOC entry 5751 (class 1259 OID 42760)
-- Name: uq_drep_activo; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX uq_drep_activo ON public.no_detall_report USING btree (id_nodre, id_sicom) WHERE (fecha_hasta = '2999-12-31 23:59:59'::timestamp without time zone);


--
-- TOC entry 5692 (class 1259 OID 42761)
-- Name: uq_gedse_id_sicom_activo; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX uq_gedse_id_sicom_activo ON public.ge_dia_semana USING btree (id_gedse, id_sicom) WHERE (fecha_hasta = '2999-12-31 23:59:59'::timestamp without time zone);


--
-- TOC entry 5697 (class 1259 OID 42762)
-- Name: uq_geeci_id_sicom_activo; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX uq_geeci_id_sicom_activo ON public.ge_estado_civil USING btree (id_geeci, id_sicom) WHERE (fecha_hasta = '2999-12-31 23:59:59'::timestamp without time zone);


--
-- TOC entry 5702 (class 1259 OID 42763)
-- Name: uq_gefpg_id_sicom_activo; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX uq_gefpg_id_sicom_activo ON public.ge_forma_pago USING btree (id_gefpg, id_sicom) WHERE (fecha_hasta = '2999-12-31 23:59:59'::timestamp without time zone);


--
-- TOC entry 5707 (class 1259 OID 42764)
-- Name: uq_gegen_id_sicom_activo; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX uq_gegen_id_sicom_activo ON public.ge_genero USING btree (id_gegen, id_sicom) WHERE (fecha_hasta = '2999-12-31 23:59:59'::timestamp without time zone);


--
-- TOC entry 5723 (class 1259 OID 42765)
-- Name: uq_nocre_activo; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX uq_nocre_activo ON public.no_cabece_report USING btree (id_nocre, id_sicom) WHERE (fecha_hasta = '2999-12-31 23:59:59'::timestamp without time zone);


--
-- TOC entry 5718 (class 1259 OID 42766)
-- Name: uq_nocrf_activo; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX uq_nocrf_activo ON public.no_cab_rubr_fijo USING btree (id_nocrf, id_sicom) WHERE (fecha_hasta = '2999-12-31 23:59:59'::timestamp without time zone);


--
-- TOC entry 5728 (class 1259 OID 42767)
-- Name: uq_nocro_activo; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX uq_nocro_activo ON public.no_cabecera_rol USING btree (id_nocro, id_sicom) WHERE (fecha_hasta = '2999-12-31 23:59:59'::timestamp without time zone);


--
-- TOC entry 5740 (class 1259 OID 42768)
-- Name: uq_nodre_activo; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX uq_nodre_activo ON public.no_deta_rol_empl USING btree (id_nodre, id_sicom) WHERE (fecha_hasta = '2999-12-31 23:59:59'::timestamp without time zone);


--
-- TOC entry 5732 (class 1259 OID 42769)
-- Name: uq_nodrf_activo; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX uq_nodrf_activo ON public.no_det_rubr_fijo USING btree (id_nodrf, id_sicom) WHERE (fecha_hasta = '2999-12-31 23:59:59'::timestamp without time zone);


--
-- TOC entry 5747 (class 1259 OID 42770)
-- Name: uq_nodrr_activo; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX uq_nodrr_activo ON public.no_deta_rol_rubr USING btree (id_nodrr, id_sicom) WHERE (fecha_hasta = '2999-12-31 23:59:59'::timestamp without time zone);


--
-- TOC entry 5756 (class 1259 OID 42771)
-- Name: uq_noeru_id_sicom_activo; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX uq_noeru_id_sicom_activo ON public.no_estado_rubro USING btree (id_noeru, id_sicom) WHERE (fecha_hasta = '2999-12-31 23:59:59'::timestamp without time zone);


--
-- TOC entry 5761 (class 1259 OID 42772)
-- Name: uq_nofca_id_sicom_activo; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX uq_nofca_id_sicom_activo ON public.no_forma_calculo USING btree (id_nofca, id_sicom) WHERE (fecha_hasta = '2999-12-31 23:59:59'::timestamp without time zone);


--
-- TOC entry 5768 (class 1259 OID 42773)
-- Name: uq_norub_activo; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX uq_norub_activo ON public.no_rubro USING btree (id_norub, id_sicom) WHERE (fecha_hasta = '2999-12-31 23:59:59'::timestamp without time zone);


--
-- TOC entry 5769 (class 1259 OID 42774)
-- Name: uq_norub_codigo_activo; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX uq_norub_codigo_activo ON public.no_rubro USING btree (codigo_norub, id_sicom) WHERE (fecha_hasta = '2999-12-31 23:59:59'::timestamp without time zone);


--
-- TOC entry 5770 (class 1259 OID 42775)
-- Name: uq_norub_id_sicom_activo; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX uq_norub_id_sicom_activo ON public.no_rubro USING btree (id_norub, id_sicom) WHERE (fecha_hasta = '2999-12-31 23:59:59'::timestamp without time zone);


--
-- TOC entry 5780 (class 1259 OID 42776)
-- Name: uq_notro_id_sicom_activo; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX uq_notro_id_sicom_activo ON public.no_tipo_rol USING btree (id_notro, id_sicom) WHERE (fecha_hasta = '2999-12-31 23:59:59'::timestamp without time zone);


--
-- TOC entry 5785 (class 1259 OID 42777)
-- Name: uq_notru_id_sicom_activo; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX uq_notru_id_sicom_activo ON public.no_tipo_rubro USING btree (id_notru, id_sicom) WHERE (fecha_hasta = '2999-12-31 23:59:59'::timestamp without time zone);


--
-- TOC entry 5790 (class 1259 OID 42778)
-- Name: uq_rhaus_activo; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX uq_rhaus_activo ON public.rh_ausentismo USING btree (id_rhaus, id_sicom) WHERE (fecha_hasta = '2999-12-31 23:59:59'::timestamp without time zone);


--
-- TOC entry 5800 (class 1259 OID 42779)
-- Name: uq_rhcar_id_sicom_activo; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX uq_rhcar_id_sicom_activo ON public.rh_cargo USING btree (id_rhcar, id_sicom) WHERE (fecha_hasta = '2999-12-31 23:59:59'::timestamp without time zone);


--
-- TOC entry 5795 (class 1259 OID 42780)
-- Name: uq_rhcem_id_sicom_activo; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX uq_rhcem_id_sicom_activo ON public.rh_caract_emplea USING btree (id_rhcem, id_sicom) WHERE (fecha_hasta = '2999-12-31 23:59:59'::timestamp without time zone);


--
-- TOC entry 5810 (class 1259 OID 42781)
-- Name: uq_rhcon_id_sicom_activo; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX uq_rhcon_id_sicom_activo ON public.rh_condicion USING btree (id_rhcon, id_sicom) WHERE (fecha_hasta = '2999-12-31 23:59:59'::timestamp without time zone);


--
-- TOC entry 5805 (class 1259 OID 42782)
-- Name: uq_rhcsa_id_sicom_activo; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX uq_rhcsa_id_sicom_activo ON public.rh_causa_salida USING btree (id_rhcsa, id_sicom) WHERE (fecha_hasta = '2999-12-31 23:59:59'::timestamp without time zone);


--
-- TOC entry 5819 (class 1259 OID 42783)
-- Name: uq_rhdau_activo; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX uq_rhdau_activo ON public.rh_detall_ausent USING btree (id_rhdau, id_sicom) WHERE (fecha_hasta = '2999-12-31 23:59:59'::timestamp without time zone);


--
-- TOC entry 5815 (class 1259 OID 42784)
-- Name: uq_rhdce_activo; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX uq_rhdce_activo ON public.rh_det_cara_empl USING btree (id_rhdce, id_sicom) WHERE (fecha_hasta = '2999-12-31 23:59:59'::timestamp without time zone);


--
-- TOC entry 5824 (class 1259 OID 42785)
-- Name: uq_rheem_id_sicom_activo; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX uq_rheem_id_sicom_activo ON public.rh_estado_emplea USING btree (id_rheem, id_sicom) WHERE (fecha_hasta = '2999-12-31 23:59:59'::timestamp without time zone);


--
-- TOC entry 5834 (class 1259 OID 42786)
-- Name: uq_rhmau_activo; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX uq_rhmau_activo ON public.rh_motivo_ausent USING btree (id_rhmau, id_sicom) WHERE (fecha_hasta = '2999-12-31 23:59:59'::timestamp without time zone);


--
-- TOC entry 5839 (class 1259 OID 42787)
-- Name: uq_rhseg_id_sicom_activo; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX uq_rhseg_id_sicom_activo ON public.rh_seguro USING btree (id_rhseg, id_sicom) WHERE (fecha_hasta = '2999-12-31 23:59:59'::timestamp without time zone);


--
-- TOC entry 5844 (class 1259 OID 42788)
-- Name: uq_rhtco_id_sicom_activo; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX uq_rhtco_id_sicom_activo ON public.rh_tipo_contrato USING btree (id_rhtco, id_sicom) WHERE (fecha_hasta = '2999-12-31 23:59:59'::timestamp without time zone);


--
-- TOC entry 5849 (class 1259 OID 42789)
-- Name: uq_rhtem_id_sicom_activo; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX uq_rhtem_id_sicom_activo ON public.rh_tipo_empleado USING btree (id_rhtem, id_sicom) WHERE (fecha_hasta = '2999-12-31 23:59:59'::timestamp without time zone);


--
-- TOC entry 5854 (class 1259 OID 42790)
-- Name: uq_rhtit_id_sicom_activo; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX uq_rhtit_id_sicom_activo ON public.rh_titulo USING btree (id_rhtit, id_sicom) WHERE (fecha_hasta = '2999-12-31 23:59:59'::timestamp without time zone);


--
-- TOC entry 5896 (class 1259 OID 42791)
-- Name: uq_siusu_id_sicom_activo; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX uq_siusu_id_sicom_activo ON public.si_usuario USING btree (id_siusu, id_sicom) WHERE (fecha_hasta = '2999-12-31 23:59:59'::timestamp without time zone);


--
-- TOC entry 5968 (class 2606 OID 42792)
-- Name: as_asistencia fk_asasi_sicom; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.as_asistencia
    ADD CONSTRAINT fk_asasi_sicom FOREIGN KEY (id_sicom) REFERENCES public.si_compania(id_sicom);


--
-- TOC entry 5969 (class 2606 OID 42797)
-- Name: as_asistencia fk_asasi_sisuc; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.as_asistencia
    ADD CONSTRAINT fk_asasi_sisuc FOREIGN KEY (id_sisuc, id_sicom) REFERENCES public.si_sucursal(id_sisuc, id_sicom);


--
-- TOC entry 5970 (class 2606 OID 42802)
-- Name: as_cab_hora_rota fk_aschr_sicom; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.as_cab_hora_rota
    ADD CONSTRAINT fk_aschr_sicom FOREIGN KEY (id_sicom) REFERENCES public.si_compania(id_sicom);


--
-- TOC entry 5971 (class 2606 OID 42807)
-- Name: as_cab_hora_rota fk_aschr_sisuc; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.as_cab_hora_rota
    ADD CONSTRAINT fk_aschr_sisuc FOREIGN KEY (id_sisuc, id_sicom) REFERENCES public.si_sucursal(id_sisuc, id_sicom);


--
-- TOC entry 5972 (class 2606 OID 42812)
-- Name: as_cab_perf_hora fk_ascph_sicom; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.as_cab_perf_hora
    ADD CONSTRAINT fk_ascph_sicom FOREIGN KEY (id_sicom) REFERENCES public.si_compania(id_sicom);


--
-- TOC entry 5973 (class 2606 OID 42817)
-- Name: as_cab_perf_hora fk_ascph_sisuc; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.as_cab_perf_hora
    ADD CONSTRAINT fk_ascph_sisuc FOREIGN KEY (id_sisuc, id_sicom) REFERENCES public.si_sucursal(id_sisuc, id_sicom);


--
-- TOC entry 5974 (class 2606 OID 42822)
-- Name: as_cab_resu_asis fk_ascra_sicom; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.as_cab_resu_asis
    ADD CONSTRAINT fk_ascra_sicom FOREIGN KEY (id_sicom) REFERENCES public.si_compania(id_sicom);


--
-- TOC entry 5975 (class 2606 OID 42827)
-- Name: as_cab_resu_asis fk_ascra_sisuc; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.as_cab_resu_asis
    ADD CONSTRAINT fk_ascra_sisuc FOREIGN KEY (id_sisuc, id_sicom) REFERENCES public.si_sucursal(id_sisuc, id_sicom);


--
-- TOC entry 5984 (class 2606 OID 42832)
-- Name: as_deta_dia_perf fk_asddp_sicom; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.as_deta_dia_perf
    ADD CONSTRAINT fk_asddp_sicom FOREIGN KEY (id_sicom) REFERENCES public.si_compania(id_sicom);


--
-- TOC entry 5985 (class 2606 OID 42837)
-- Name: as_deta_dia_perf fk_asddp_sisuc; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.as_deta_dia_perf
    ADD CONSTRAINT fk_asddp_sisuc FOREIGN KEY (id_sisuc, id_sicom) REFERENCES public.si_sucursal(id_sisuc, id_sicom);


--
-- TOC entry 5976 (class 2606 OID 42842)
-- Name: as_det_empl_rota fk_asder_asdpr; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.as_det_empl_rota
    ADD CONSTRAINT fk_asder_asdpr FOREIGN KEY (id_asdpr, id_sicom, fecha_hasta) REFERENCES public.as_det_perf_rota(id_asdpr, id_sicom, fecha_hasta);


--
-- TOC entry 5977 (class 2606 OID 42847)
-- Name: as_det_empl_rota fk_asder_sicom; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.as_det_empl_rota
    ADD CONSTRAINT fk_asder_sicom FOREIGN KEY (id_sicom) REFERENCES public.si_compania(id_sicom);


--
-- TOC entry 5978 (class 2606 OID 42852)
-- Name: as_det_hora_perf fk_asdhp_sicom; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.as_det_hora_perf
    ADD CONSTRAINT fk_asdhp_sicom FOREIGN KEY (id_sicom) REFERENCES public.si_compania(id_sicom);


--
-- TOC entry 5979 (class 2606 OID 42857)
-- Name: as_det_hora_perf fk_asdhp_sisuc; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.as_det_hora_perf
    ADD CONSTRAINT fk_asdhp_sisuc FOREIGN KEY (id_sisuc, id_sicom) REFERENCES public.si_sucursal(id_sisuc, id_sicom);


--
-- TOC entry 5980 (class 2606 OID 42862)
-- Name: as_det_perf_rota fk_asdpr_sicom; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.as_det_perf_rota
    ADD CONSTRAINT fk_asdpr_sicom FOREIGN KEY (id_sicom) REFERENCES public.si_compania(id_sicom);


--
-- TOC entry 5981 (class 2606 OID 42867)
-- Name: as_det_perf_rota fk_asdpr_sisuc; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.as_det_perf_rota
    ADD CONSTRAINT fk_asdpr_sisuc FOREIGN KEY (id_sisuc, id_sicom) REFERENCES public.si_sucursal(id_sisuc, id_sicom);


--
-- TOC entry 5982 (class 2606 OID 42872)
-- Name: as_det_resu_asis fk_asdra_ascra; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.as_det_resu_asis
    ADD CONSTRAINT fk_asdra_ascra FOREIGN KEY (id_ascra, id_sicom, fecha_hasta) REFERENCES public.as_cab_resu_asis(id_ascra, id_sicom, fecha_hasta);


--
-- TOC entry 5983 (class 2606 OID 42877)
-- Name: as_det_resu_asis fk_asdra_sicom; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.as_det_resu_asis
    ADD CONSTRAINT fk_asdra_sicom FOREIGN KEY (id_sicom, fecha_hasta) REFERENCES public.si_compania(id_sicom, fecha_hasta);


--
-- TOC entry 5986 (class 2606 OID 42882)
-- Name: as_estado_asisten fk_aseas_sicom; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.as_estado_asisten
    ADD CONSTRAINT fk_aseas_sicom FOREIGN KEY (id_sicom) REFERENCES public.si_compania(id_sicom);


--
-- TOC entry 5987 (class 2606 OID 42887)
-- Name: as_estado_asisten fk_aseas_sisuc; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.as_estado_asisten
    ADD CONSTRAINT fk_aseas_sisuc FOREIGN KEY (id_sisuc, id_sicom) REFERENCES public.si_sucursal(id_sisuc, id_sicom);


--
-- TOC entry 5988 (class 2606 OID 42892)
-- Name: as_tipo_asistenc fk_astas_sicom; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.as_tipo_asistenc
    ADD CONSTRAINT fk_astas_sicom FOREIGN KEY (id_sicom) REFERENCES public.si_compania(id_sicom);


--
-- TOC entry 5989 (class 2606 OID 42897)
-- Name: as_tipo_asistenc fk_astas_sisuc; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.as_tipo_asistenc
    ADD CONSTRAINT fk_astas_sisuc FOREIGN KEY (id_sisuc, id_sicom) REFERENCES public.si_sucursal(id_sisuc, id_sicom);


--
-- TOC entry 5990 (class 2606 OID 42902)
-- Name: as_tipo_hora fk_astho_sicom; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.as_tipo_hora
    ADD CONSTRAINT fk_astho_sicom FOREIGN KEY (id_sicom) REFERENCES public.si_compania(id_sicom);


--
-- TOC entry 5991 (class 2606 OID 42907)
-- Name: as_tipo_hora fk_astho_sisuc; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.as_tipo_hora
    ADD CONSTRAINT fk_astho_sisuc FOREIGN KEY (id_sisuc, id_sicom) REFERENCES public.si_sucursal(id_sisuc, id_sicom);


--
-- TOC entry 6018 (class 2606 OID 42912)
-- Name: no_detall_report fk_drep_nocre; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.no_detall_report
    ADD CONSTRAINT fk_drep_nocre FOREIGN KEY (id_nocre, id_sicom, fecha_hasta) REFERENCES public.no_cabece_report(id_nocre, id_sicom, fecha_hasta);


--
-- TOC entry 6019 (class 2606 OID 42917)
-- Name: no_detall_report fk_drep_sicom; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.no_detall_report
    ADD CONSTRAINT fk_drep_sicom FOREIGN KEY (id_sicom) REFERENCES public.si_compania(id_sicom);


--
-- TOC entry 5992 (class 2606 OID 42922)
-- Name: ge_contacto fk_gecon_sicom; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.ge_contacto
    ADD CONSTRAINT fk_gecon_sicom FOREIGN KEY (id_sicom) REFERENCES public.si_compania(id_sicom);


--
-- TOC entry 5993 (class 2606 OID 42927)
-- Name: ge_contacto fk_gecon_sisuc; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.ge_contacto
    ADD CONSTRAINT fk_gecon_sisuc FOREIGN KEY (id_sisuc, id_sicom) REFERENCES public.si_sucursal(id_sisuc, id_sicom);


--
-- TOC entry 5994 (class 2606 OID 42932)
-- Name: ge_dia_semana fk_gedse_sicom; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.ge_dia_semana
    ADD CONSTRAINT fk_gedse_sicom FOREIGN KEY (id_sicom) REFERENCES public.si_compania(id_sicom);


--
-- TOC entry 5995 (class 2606 OID 42937)
-- Name: ge_dia_semana fk_gedse_sisuc; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.ge_dia_semana
    ADD CONSTRAINT fk_gedse_sisuc FOREIGN KEY (id_sisuc, id_sicom) REFERENCES public.si_sucursal(id_sisuc, id_sicom);


--
-- TOC entry 5996 (class 2606 OID 42942)
-- Name: ge_estado_civil fk_geeci_sicom; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.ge_estado_civil
    ADD CONSTRAINT fk_geeci_sicom FOREIGN KEY (id_sicom) REFERENCES public.si_compania(id_sicom);


--
-- TOC entry 5997 (class 2606 OID 42947)
-- Name: ge_estado_civil fk_geeci_sisuc; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.ge_estado_civil
    ADD CONSTRAINT fk_geeci_sisuc FOREIGN KEY (id_sisuc, id_sicom) REFERENCES public.si_sucursal(id_sisuc, id_sicom);


--
-- TOC entry 5998 (class 2606 OID 42952)
-- Name: ge_forma_pago fk_gefpg_sicom; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.ge_forma_pago
    ADD CONSTRAINT fk_gefpg_sicom FOREIGN KEY (id_sicom) REFERENCES public.si_compania(id_sicom);


--
-- TOC entry 5999 (class 2606 OID 42957)
-- Name: ge_forma_pago fk_gefpg_sisuc; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.ge_forma_pago
    ADD CONSTRAINT fk_gefpg_sisuc FOREIGN KEY (id_sisuc, id_sicom) REFERENCES public.si_sucursal(id_sisuc, id_sicom);


--
-- TOC entry 6000 (class 2606 OID 42962)
-- Name: ge_genero fk_gegen_sicom; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.ge_genero
    ADD CONSTRAINT fk_gegen_sicom FOREIGN KEY (id_sicom) REFERENCES public.si_compania(id_sicom);


--
-- TOC entry 6001 (class 2606 OID 42967)
-- Name: ge_genero fk_gegen_sisuc; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.ge_genero
    ADD CONSTRAINT fk_gegen_sisuc FOREIGN KEY (id_sisuc, id_sicom) REFERENCES public.si_sucursal(id_sisuc, id_sicom);


--
-- TOC entry 6002 (class 2606 OID 42972)
-- Name: ge_lugar_geograf fk_gelge_padre; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.ge_lugar_geograf
    ADD CONSTRAINT fk_gelge_padre FOREIGN KEY (id_lugar_id_gelge, id_sicom) REFERENCES public.ge_lugar_geograf(id_gelge, id_sicom);


--
-- TOC entry 6003 (class 2606 OID 42977)
-- Name: ge_lugar_geograf fk_gelge_sicom; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.ge_lugar_geograf
    ADD CONSTRAINT fk_gelge_sicom FOREIGN KEY (id_sicom) REFERENCES public.si_compania(id_sicom);


--
-- TOC entry 6085 (class 2606 OID 49340)
-- Name: no_asiento_nomina fk_noasi_nopro; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.no_asiento_nomina
    ADD CONSTRAINT fk_noasi_nopro FOREIGN KEY (id_nopro, id_sicom, fecha_hasta) REFERENCES public.no_proceso_nomina(id_nopro, id_sicom, fecha_hasta);


--
-- TOC entry 6077 (class 2606 OID 49187)
-- Name: no_cab_prestamo fk_nocpr_sicom; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.no_cab_prestamo
    ADD CONSTRAINT fk_nocpr_sicom FOREIGN KEY (id_sicom) REFERENCES public.si_compania(id_sicom);


--
-- TOC entry 6078 (class 2606 OID 49192)
-- Name: no_cab_prestamo fk_nocpr_sisuc; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.no_cab_prestamo
    ADD CONSTRAINT fk_nocpr_sisuc FOREIGN KEY (id_sisuc, id_sicom) REFERENCES public.si_sucursal(id_sisuc, id_sicom);


--
-- TOC entry 6007 (class 2606 OID 42982)
-- Name: no_cabece_report fk_nocre_sicom; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.no_cabece_report
    ADD CONSTRAINT fk_nocre_sicom FOREIGN KEY (id_sicom) REFERENCES public.si_compania(id_sicom);


--
-- TOC entry 6008 (class 2606 OID 42987)
-- Name: no_cabece_report fk_nocre_sisuc; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.no_cabece_report
    ADD CONSTRAINT fk_nocre_sisuc FOREIGN KEY (id_sisuc, id_sicom) REFERENCES public.si_sucursal(id_sisuc, id_sicom);


--
-- TOC entry 6004 (class 2606 OID 42992)
-- Name: no_cab_rubr_fijo fk_nocrf_gecon; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.no_cab_rubr_fijo
    ADD CONSTRAINT fk_nocrf_gecon FOREIGN KEY (id_gecon, id_sicom, fecha_hasta) REFERENCES public.ge_contacto(id_gecon, id_sicom, fecha_hasta);


--
-- TOC entry 6005 (class 2606 OID 42997)
-- Name: no_cab_rubr_fijo fk_nocrf_sicom; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.no_cab_rubr_fijo
    ADD CONSTRAINT fk_nocrf_sicom FOREIGN KEY (id_sicom) REFERENCES public.si_compania(id_sicom);


--
-- TOC entry 6006 (class 2606 OID 43002)
-- Name: no_cab_rubr_fijo fk_nocrf_sisuc; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.no_cab_rubr_fijo
    ADD CONSTRAINT fk_nocrf_sisuc FOREIGN KEY (id_sisuc, id_sicom) REFERENCES public.si_sucursal(id_sisuc, id_sicom);


--
-- TOC entry 6009 (class 2606 OID 43007)
-- Name: no_cabecera_rol fk_nocro_notro; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.no_cabecera_rol
    ADD CONSTRAINT fk_nocro_notro FOREIGN KEY (id_notro, id_sicom, fecha_hasta) REFERENCES public.no_tipo_rol(id_notro, id_sicom, fecha_hasta);


--
-- TOC entry 6010 (class 2606 OID 43012)
-- Name: no_cabecera_rol fk_nocro_sicom; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.no_cabecera_rol
    ADD CONSTRAINT fk_nocro_sicom FOREIGN KEY (id_sicom) REFERENCES public.si_compania(id_sicom);


--
-- TOC entry 6011 (class 2606 OID 43017)
-- Name: no_cabecera_rol fk_nocro_sisuc; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.no_cabecera_rol
    ADD CONSTRAINT fk_nocro_sisuc FOREIGN KEY (id_sisuc, id_sicom) REFERENCES public.si_sucursal(id_sisuc, id_sicom);


--
-- TOC entry 6079 (class 2606 OID 49231)
-- Name: no_det_prestamo fk_nodpr_nocpr; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.no_det_prestamo
    ADD CONSTRAINT fk_nodpr_nocpr FOREIGN KEY (id_nocpr, id_sicom, fecha_hasta) REFERENCES public.no_cab_prestamo(id_nocpr, id_sicom, fecha_hasta);


--
-- TOC entry 6080 (class 2606 OID 49236)
-- Name: no_det_prestamo fk_nodpr_sicom; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.no_det_prestamo
    ADD CONSTRAINT fk_nodpr_sicom FOREIGN KEY (id_sicom) REFERENCES public.si_compania(id_sicom);


--
-- TOC entry 6081 (class 2606 OID 49241)
-- Name: no_det_prestamo fk_nodpr_sisuc; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.no_det_prestamo
    ADD CONSTRAINT fk_nodpr_sisuc FOREIGN KEY (id_sisuc, id_sicom) REFERENCES public.si_sucursal(id_sisuc, id_sicom);


--
-- TOC entry 6014 (class 2606 OID 43022)
-- Name: no_deta_rol_empl fk_nodre_nocro; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.no_deta_rol_empl
    ADD CONSTRAINT fk_nodre_nocro FOREIGN KEY (id_nocro, id_sicom, fecha_hasta) REFERENCES public.no_cabecera_rol(id_nocro, id_sicom, fecha_hasta);


--
-- TOC entry 6015 (class 2606 OID 43027)
-- Name: no_deta_rol_empl fk_nodre_sicom; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.no_deta_rol_empl
    ADD CONSTRAINT fk_nodre_sicom FOREIGN KEY (id_sicom) REFERENCES public.si_compania(id_sicom);


--
-- TOC entry 6012 (class 2606 OID 43032)
-- Name: no_det_rubr_fijo fk_nodrf_nocrf; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.no_det_rubr_fijo
    ADD CONSTRAINT fk_nodrf_nocrf FOREIGN KEY (id_nocrf, id_sicom, fecha_hasta) REFERENCES public.no_cab_rubr_fijo(id_nocrf, id_sicom, fecha_hasta);


--
-- TOC entry 6013 (class 2606 OID 43037)
-- Name: no_det_rubr_fijo fk_nodrf_sicom; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.no_det_rubr_fijo
    ADD CONSTRAINT fk_nodrf_sicom FOREIGN KEY (id_sicom) REFERENCES public.si_compania(id_sicom);


--
-- TOC entry 6084 (class 2606 OID 49345)
-- Name: no_det_resultado_nomina fk_nodrn_norna; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.no_det_resultado_nomina
    ADD CONSTRAINT fk_nodrn_norna FOREIGN KEY (id_norna, id_sicom, fecha_hasta) REFERENCES public.no_resultado_nomina(id_norna, id_sicom, fecha_hasta);


--
-- TOC entry 6016 (class 2606 OID 43042)
-- Name: no_deta_rol_rubr fk_nodrr_nodre; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.no_deta_rol_rubr
    ADD CONSTRAINT fk_nodrr_nodre FOREIGN KEY (id_nodre, id_sicom, fecha_hasta) REFERENCES public.no_deta_rol_empl(id_nodre, id_sicom, fecha_hasta);


--
-- TOC entry 6017 (class 2606 OID 43047)
-- Name: no_deta_rol_rubr fk_nodrr_sicom; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.no_deta_rol_rubr
    ADD CONSTRAINT fk_nodrr_sicom FOREIGN KEY (id_sicom) REFERENCES public.si_compania(id_sicom);


--
-- TOC entry 6020 (class 2606 OID 43052)
-- Name: no_estado_rubro fk_noeru_sicom; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.no_estado_rubro
    ADD CONSTRAINT fk_noeru_sicom FOREIGN KEY (id_sicom) REFERENCES public.si_compania(id_sicom);


--
-- TOC entry 6021 (class 2606 OID 43057)
-- Name: no_forma_calculo fk_nofca_sicom; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.no_forma_calculo
    ADD CONSTRAINT fk_nofca_sicom FOREIGN KEY (id_sicom) REFERENCES public.si_compania(id_sicom);


--
-- TOC entry 6022 (class 2606 OID 43062)
-- Name: no_forma_calculo fk_nofca_sisuc; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.no_forma_calculo
    ADD CONSTRAINT fk_nofca_sisuc FOREIGN KEY (id_sisuc, id_sicom) REFERENCES public.si_sucursal(id_sisuc, id_sicom);


--
-- TOC entry 6082 (class 2606 OID 49266)
-- Name: no_pago_prestamo fk_noppr_nodpr; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.no_pago_prestamo
    ADD CONSTRAINT fk_noppr_nodpr FOREIGN KEY (id_nodpr, id_sicom, fecha_hasta) REFERENCES public.no_det_prestamo(id_nodpr, id_sicom, fecha_hasta);


--
-- TOC entry 6083 (class 2606 OID 49335)
-- Name: no_resultado_nomina fk_norna_nopro; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.no_resultado_nomina
    ADD CONSTRAINT fk_norna_nopro FOREIGN KEY (id_nopro, id_sicom, fecha_hasta) REFERENCES public.no_proceso_nomina(id_nopro, id_sicom, fecha_hasta);


--
-- TOC entry 6023 (class 2606 OID 43067)
-- Name: no_rubro fk_norub_sicom; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.no_rubro
    ADD CONSTRAINT fk_norub_sicom FOREIGN KEY (id_sicom) REFERENCES public.si_compania(id_sicom);


--
-- TOC entry 6024 (class 2606 OID 43072)
-- Name: no_rubro fk_norub_sisuc; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.no_rubro
    ADD CONSTRAINT fk_norub_sisuc FOREIGN KEY (id_sisuc, id_sicom) REFERENCES public.si_sucursal(id_sisuc, id_sicom);


--
-- TOC entry 6025 (class 2606 OID 43077)
-- Name: no_rubro_contrat fk_noruc_sicom; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.no_rubro_contrat
    ADD CONSTRAINT fk_noruc_sicom FOREIGN KEY (id_sicom) REFERENCES public.si_compania(id_sicom);


--
-- TOC entry 6026 (class 2606 OID 43082)
-- Name: no_rubro_contrat fk_noruc_sisuc; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.no_rubro_contrat
    ADD CONSTRAINT fk_noruc_sisuc FOREIGN KEY (id_sisuc, id_sicom) REFERENCES public.si_sucursal(id_sisuc, id_sicom);


--
-- TOC entry 6027 (class 2606 OID 43087)
-- Name: no_tipo_rol fk_notro_sicom; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.no_tipo_rol
    ADD CONSTRAINT fk_notro_sicom FOREIGN KEY (id_sicom) REFERENCES public.si_compania(id_sicom);


--
-- TOC entry 6028 (class 2606 OID 43092)
-- Name: no_tipo_rol fk_notro_sisuc; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.no_tipo_rol
    ADD CONSTRAINT fk_notro_sisuc FOREIGN KEY (id_sisuc, id_sicom) REFERENCES public.si_sucursal(id_sisuc, id_sicom);


--
-- TOC entry 6029 (class 2606 OID 43097)
-- Name: no_tipo_rubro fk_notru_sicom; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.no_tipo_rubro
    ADD CONSTRAINT fk_notru_sicom FOREIGN KEY (id_sicom) REFERENCES public.si_compania(id_sicom);


--
-- TOC entry 6030 (class 2606 OID 43102)
-- Name: no_tipo_rubro fk_notru_sisuc; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.no_tipo_rubro
    ADD CONSTRAINT fk_notru_sisuc FOREIGN KEY (id_sisuc, id_sicom) REFERENCES public.si_sucursal(id_sisuc, id_sicom);


--
-- TOC entry 6031 (class 2606 OID 43107)
-- Name: rh_ausentismo fk_rhaus_sicom; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.rh_ausentismo
    ADD CONSTRAINT fk_rhaus_sicom FOREIGN KEY (id_sicom) REFERENCES public.si_compania(id_sicom);


--
-- TOC entry 6032 (class 2606 OID 43112)
-- Name: rh_ausentismo fk_rhaus_sisuc; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.rh_ausentismo
    ADD CONSTRAINT fk_rhaus_sisuc FOREIGN KEY (id_sisuc, id_sicom) REFERENCES public.si_sucursal(id_sisuc, id_sicom);


--
-- TOC entry 6035 (class 2606 OID 43117)
-- Name: rh_cargo fk_rhcar_sicom; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.rh_cargo
    ADD CONSTRAINT fk_rhcar_sicom FOREIGN KEY (id_sicom) REFERENCES public.si_compania(id_sicom);


--
-- TOC entry 6036 (class 2606 OID 43122)
-- Name: rh_cargo fk_rhcar_sisuc; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.rh_cargo
    ADD CONSTRAINT fk_rhcar_sisuc FOREIGN KEY (id_sisuc, id_sicom) REFERENCES public.si_sucursal(id_sisuc, id_sicom);


--
-- TOC entry 6033 (class 2606 OID 43127)
-- Name: rh_caract_emplea fk_rhcem_sicom; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.rh_caract_emplea
    ADD CONSTRAINT fk_rhcem_sicom FOREIGN KEY (id_sicom) REFERENCES public.si_compania(id_sicom);


--
-- TOC entry 6034 (class 2606 OID 43132)
-- Name: rh_caract_emplea fk_rhcem_sisuc; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.rh_caract_emplea
    ADD CONSTRAINT fk_rhcem_sisuc FOREIGN KEY (id_sisuc, id_sicom) REFERENCES public.si_sucursal(id_sisuc, id_sicom);


--
-- TOC entry 6039 (class 2606 OID 43137)
-- Name: rh_condicion fk_rhcon_sicom; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.rh_condicion
    ADD CONSTRAINT fk_rhcon_sicom FOREIGN KEY (id_sicom) REFERENCES public.si_compania(id_sicom);


--
-- TOC entry 6040 (class 2606 OID 43142)
-- Name: rh_condicion fk_rhcon_sisuc; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.rh_condicion
    ADD CONSTRAINT fk_rhcon_sisuc FOREIGN KEY (id_sisuc, id_sicom) REFERENCES public.si_sucursal(id_sisuc, id_sicom);


--
-- TOC entry 6037 (class 2606 OID 43147)
-- Name: rh_causa_salida fk_rhcsa_sicom; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.rh_causa_salida
    ADD CONSTRAINT fk_rhcsa_sicom FOREIGN KEY (id_sicom) REFERENCES public.si_compania(id_sicom);


--
-- TOC entry 6038 (class 2606 OID 43152)
-- Name: rh_causa_salida fk_rhcsa_sisuc; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.rh_causa_salida
    ADD CONSTRAINT fk_rhcsa_sisuc FOREIGN KEY (id_sisuc, id_sicom) REFERENCES public.si_sucursal(id_sisuc, id_sicom);


--
-- TOC entry 6043 (class 2606 OID 43162)
-- Name: rh_detall_ausent fk_rhdau_sicom; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.rh_detall_ausent
    ADD CONSTRAINT fk_rhdau_sicom FOREIGN KEY (id_sicom) REFERENCES public.si_compania(id_sicom);


--
-- TOC entry 6041 (class 2606 OID 43167)
-- Name: rh_det_cara_empl fk_rhdce_sicom; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.rh_det_cara_empl
    ADD CONSTRAINT fk_rhdce_sicom FOREIGN KEY (id_sicom) REFERENCES public.si_compania(id_sicom);


--
-- TOC entry 6042 (class 2606 OID 43172)
-- Name: rh_det_cara_empl fk_rhdce_sisuc; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.rh_det_cara_empl
    ADD CONSTRAINT fk_rhdce_sisuc FOREIGN KEY (id_sisuc, id_sicom) REFERENCES public.si_sucursal(id_sisuc, id_sicom);


--
-- TOC entry 6044 (class 2606 OID 43177)
-- Name: rh_estado_emplea fk_rheem_sicom; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.rh_estado_emplea
    ADD CONSTRAINT fk_rheem_sicom FOREIGN KEY (id_sicom) REFERENCES public.si_compania(id_sicom);


--
-- TOC entry 6045 (class 2606 OID 43182)
-- Name: rh_estado_emplea fk_rheem_sisuc; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.rh_estado_emplea
    ADD CONSTRAINT fk_rheem_sisuc FOREIGN KEY (id_sisuc, id_sicom) REFERENCES public.si_sucursal(id_sisuc, id_sicom);


--
-- TOC entry 6046 (class 2606 OID 43187)
-- Name: rh_estruc_organi fk_rheor_sicom; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.rh_estruc_organi
    ADD CONSTRAINT fk_rheor_sicom FOREIGN KEY (id_sicom) REFERENCES public.si_compania(id_sicom);


--
-- TOC entry 6047 (class 2606 OID 43192)
-- Name: rh_estruc_organi fk_rheor_sisuc; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.rh_estruc_organi
    ADD CONSTRAINT fk_rheor_sisuc FOREIGN KEY (id_sisuc, id_sicom) REFERENCES public.si_sucursal(id_sisuc, id_sicom);


--
-- TOC entry 6048 (class 2606 OID 43197)
-- Name: rh_motivo_ausent fk_rhmau_sicom; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.rh_motivo_ausent
    ADD CONSTRAINT fk_rhmau_sicom FOREIGN KEY (id_sicom) REFERENCES public.si_compania(id_sicom);


--
-- TOC entry 6049 (class 2606 OID 43202)
-- Name: rh_motivo_ausent fk_rhmau_sisuc; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.rh_motivo_ausent
    ADD CONSTRAINT fk_rhmau_sisuc FOREIGN KEY (id_sisuc, id_sicom) REFERENCES public.si_sucursal(id_sisuc, id_sicom);


--
-- TOC entry 6050 (class 2606 OID 43207)
-- Name: rh_seguro fk_rhseg_sicom; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.rh_seguro
    ADD CONSTRAINT fk_rhseg_sicom FOREIGN KEY (id_sicom) REFERENCES public.si_compania(id_sicom);


--
-- TOC entry 6051 (class 2606 OID 43212)
-- Name: rh_seguro fk_rhseg_sisuc; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.rh_seguro
    ADD CONSTRAINT fk_rhseg_sisuc FOREIGN KEY (id_sisuc, id_sicom) REFERENCES public.si_sucursal(id_sisuc, id_sicom);


--
-- TOC entry 6052 (class 2606 OID 43217)
-- Name: rh_tipo_contrato fk_rhtco_sicom; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.rh_tipo_contrato
    ADD CONSTRAINT fk_rhtco_sicom FOREIGN KEY (id_sicom) REFERENCES public.si_compania(id_sicom);


--
-- TOC entry 6053 (class 2606 OID 43222)
-- Name: rh_tipo_contrato fk_rhtco_sisuc; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.rh_tipo_contrato
    ADD CONSTRAINT fk_rhtco_sisuc FOREIGN KEY (id_sisuc, id_sicom) REFERENCES public.si_sucursal(id_sisuc, id_sicom);


--
-- TOC entry 6054 (class 2606 OID 43227)
-- Name: rh_tipo_empleado fk_rhtem_sicom; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.rh_tipo_empleado
    ADD CONSTRAINT fk_rhtem_sicom FOREIGN KEY (id_sicom) REFERENCES public.si_compania(id_sicom);


--
-- TOC entry 6055 (class 2606 OID 43232)
-- Name: rh_tipo_empleado fk_rhtem_sisuc; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.rh_tipo_empleado
    ADD CONSTRAINT fk_rhtem_sisuc FOREIGN KEY (id_sisuc, id_sicom) REFERENCES public.si_sucursal(id_sisuc, id_sicom);


--
-- TOC entry 6056 (class 2606 OID 43237)
-- Name: rh_titulo fk_rhtit_sicom; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.rh_titulo
    ADD CONSTRAINT fk_rhtit_sicom FOREIGN KEY (id_sicom) REFERENCES public.si_compania(id_sicom);


--
-- TOC entry 6057 (class 2606 OID 43242)
-- Name: rh_titulo fk_rhtit_sisuc; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.rh_titulo
    ADD CONSTRAINT fk_rhtit_sisuc FOREIGN KEY (id_sisuc, id_sicom) REFERENCES public.si_sucursal(id_sisuc, id_sicom);


--
-- TOC entry 6058 (class 2606 OID 43247)
-- Name: si_campo fk_sicam_sicom; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.si_campo
    ADD CONSTRAINT fk_sicam_sicom FOREIGN KEY (id_sicom) REFERENCES public.si_compania(id_sicom);


--
-- TOC entry 6059 (class 2606 OID 43252)
-- Name: si_campo fk_sicam_sidop; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.si_campo
    ADD CONSTRAINT fk_sicam_sidop FOREIGN KEY (id_sidop, id_sicom) REFERENCES public.si_detall_opcion(id_sidop, id_sicom);


--
-- TOC entry 6060 (class 2606 OID 43257)
-- Name: si_campo fk_sicam_sisuc; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.si_campo
    ADD CONSTRAINT fk_sicam_sisuc FOREIGN KEY (id_sisuc, id_sicom) REFERENCES public.si_sucursal(id_sisuc, id_sicom);


--
-- TOC entry 6061 (class 2606 OID 43262)
-- Name: si_detall_opcion fk_sidop_sicom; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.si_detall_opcion
    ADD CONSTRAINT fk_sidop_sicom FOREIGN KEY (id_sicom) REFERENCES public.si_compania(id_sicom);


--
-- TOC entry 6062 (class 2606 OID 43267)
-- Name: si_detall_opcion fk_sidop_siopc; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.si_detall_opcion
    ADD CONSTRAINT fk_sidop_siopc FOREIGN KEY (id_siopc, id_sicom) REFERENCES public.si_opcion(id_siopc, id_sicom);


--
-- TOC entry 6063 (class 2606 OID 43272)
-- Name: si_detall_opcion fk_sidop_siper; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.si_detall_opcion
    ADD CONSTRAINT fk_sidop_siper FOREIGN KEY (id_siper, id_sicom) REFERENCES public.si_perfil(id_siper, id_sicom);


--
-- TOC entry 6064 (class 2606 OID 43277)
-- Name: si_detall_opcion fk_sidop_sisuc; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.si_detall_opcion
    ADD CONSTRAINT fk_sidop_sisuc FOREIGN KEY (id_sisuc, id_sicom) REFERENCES public.si_sucursal(id_sisuc, id_sicom);


--
-- TOC entry 6065 (class 2606 OID 43282)
-- Name: si_opcion fk_siopc_padre; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.si_opcion
    ADD CONSTRAINT fk_siopc_padre FOREIGN KEY (id_padre_siopc, id_sicom) REFERENCES public.si_opcion(id_siopc, id_sicom);


--
-- TOC entry 6066 (class 2606 OID 43287)
-- Name: si_opcion fk_siopc_sicom; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.si_opcion
    ADD CONSTRAINT fk_siopc_sicom FOREIGN KEY (id_sicom) REFERENCES public.si_compania(id_sicom);


--
-- TOC entry 6067 (class 2606 OID 43292)
-- Name: si_opcion fk_siopc_sisuc; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.si_opcion
    ADD CONSTRAINT fk_siopc_sisuc FOREIGN KEY (id_sisuc, id_sicom) REFERENCES public.si_sucursal(id_sisuc, id_sicom);


--
-- TOC entry 6068 (class 2606 OID 43297)
-- Name: si_perfil fk_siper_sicom; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.si_perfil
    ADD CONSTRAINT fk_siper_sicom FOREIGN KEY (id_sicom, fecha_hasta) REFERENCES public.si_compania(id_sicom, fecha_hasta);


--
-- TOC entry 6069 (class 2606 OID 43302)
-- Name: si_perfil fk_siper_sisuc; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.si_perfil
    ADD CONSTRAINT fk_siper_sisuc FOREIGN KEY (id_sisuc, id_sicom, fecha_hasta) REFERENCES public.si_sucursal(id_sisuc, id_sicom, fecha_hasta);


--
-- TOC entry 6070 (class 2606 OID 43307)
-- Name: si_perfil_proces fk_sipro_sicom; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.si_perfil_proces
    ADD CONSTRAINT fk_sipro_sicom FOREIGN KEY (id_sicom) REFERENCES public.si_compania(id_sicom);


--
-- TOC entry 6071 (class 2606 OID 43312)
-- Name: si_perfil_proces fk_sipro_sisuc; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.si_perfil_proces
    ADD CONSTRAINT fk_sipro_sisuc FOREIGN KEY (id_sisuc, id_sicom) REFERENCES public.si_sucursal(id_sisuc, id_sicom);


--
-- TOC entry 6072 (class 2606 OID 43317)
-- Name: si_sucursal fk_sisuc_gelge; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.si_sucursal
    ADD CONSTRAINT fk_sisuc_gelge FOREIGN KEY (id_gelge, id_sicom, fecha_hasta) REFERENCES public.ge_lugar_geograf(id_gelge, id_sicom, fecha_hasta);


--
-- TOC entry 6073 (class 2606 OID 43322)
-- Name: si_sucursal fk_sisuc_sicom; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.si_sucursal
    ADD CONSTRAINT fk_sisuc_sicom FOREIGN KEY (id_sicom, fecha_hasta) REFERENCES public.si_compania(id_sicom, fecha_hasta);


--
-- TOC entry 6074 (class 2606 OID 43327)
-- Name: si_usuario fk_siusu_sicom; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.si_usuario
    ADD CONSTRAINT fk_siusu_sicom FOREIGN KEY (id_sicom) REFERENCES public.si_compania(id_sicom);


--
-- TOC entry 6075 (class 2606 OID 43332)
-- Name: si_usuario fk_siusu_siper; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.si_usuario
    ADD CONSTRAINT fk_siusu_siper FOREIGN KEY (id_siper, id_sicom) REFERENCES public.si_perfil(id_siper, id_sicom);


--
-- TOC entry 6076 (class 2606 OID 43337)
-- Name: si_usuario fk_siusu_sisuc; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.si_usuario
    ADD CONSTRAINT fk_siusu_sisuc FOREIGN KEY (id_sisuc, id_sicom) REFERENCES public.si_sucursal(id_sisuc, id_sicom);


--
-- TOC entry 6392 (class 0 OID 0)
-- Dependencies: 5
-- Name: SCHEMA public; Type: ACL; Schema: -; Owner: -
--

GRANT USAGE ON SCHEMA public TO postgres;


-- Completed on 2026-07-21 16:29:54

--
-- PostgreSQL database dump complete
--

\unrestrict gwgkVv0X2mD5ETtHqRNqvUSwYgEj8UgFcvSMprd2Ci1j1ebJ8MTwUzxoM7y9Yu4

