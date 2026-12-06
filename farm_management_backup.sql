--
-- PostgreSQL database dump
--

\restrict 84eindznOpyVv8pyVpybSNKSzu1qskEtK4JFfq9g3USUkBzfp4BwBiayaZmK2bV

-- Dumped from database version 15.18 (Debian 15.18-1.pgdg13+1)
-- Dumped by pg_dump version 15.18 (Debian 15.18-1.pgdg13+1)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

--
-- Name: inventory_transactions_referencetype_enum; Type: TYPE; Schema: public; Owner: postgres
--

CREATE TYPE public.inventory_transactions_referencetype_enum AS ENUM (
    'TREATMENT',
    'MANUAL_IN',
    'MANUAL_ADJUST',
    'MANUAL_OUT'
);


ALTER TYPE public.inventory_transactions_referencetype_enum OWNER TO postgres;

--
-- Name: inventory_transactions_type_enum; Type: TYPE; Schema: public; Owner: postgres
--

CREATE TYPE public.inventory_transactions_type_enum AS ENUM (
    'IN',
    'OUT',
    'ADJUSTMENT'
);


ALTER TYPE public.inventory_transactions_type_enum OWNER TO postgres;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: clients; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.clients (
    id integer NOT NULL,
    name character varying NOT NULL,
    phone character varying,
    address character varying,
    "createdAt" timestamp without time zone DEFAULT now() NOT NULL,
    "updatedAt" timestamp without time zone DEFAULT now() NOT NULL
);


ALTER TABLE public.clients OWNER TO postgres;

--
-- Name: clients_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.clients_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.clients_id_seq OWNER TO postgres;

--
-- Name: clients_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.clients_id_seq OWNED BY public.clients.id;


--
-- Name: equipment; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.equipment (
    id integer NOT NULL,
    name character varying(200) NOT NULL,
    type character varying(50) NOT NULL,
    model character varying(100),
    "serialNumber" character varying(100),
    "verificationDate" date NOT NULL,
    notes text,
    "createdAt" timestamp without time zone DEFAULT now() NOT NULL,
    "updatedAt" timestamp without time zone DEFAULT now() NOT NULL
);


ALTER TABLE public.equipment OWNER TO postgres;

--
-- Name: equipment_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.equipment_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.equipment_id_seq OWNER TO postgres;

--
-- Name: equipment_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.equipment_id_seq OWNED BY public.equipment.id;


--
-- Name: inventory; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.inventory (
    id integer NOT NULL,
    name character varying(200) NOT NULL,
    type character varying(50) NOT NULL,
    unit character varying(20) NOT NULL,
    notes text,
    "createdAt" timestamp without time zone DEFAULT now() NOT NULL,
    "updatedAt" timestamp without time zone DEFAULT now() NOT NULL
);


ALTER TABLE public.inventory OWNER TO postgres;

--
-- Name: inventory_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.inventory_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.inventory_id_seq OWNER TO postgres;

--
-- Name: inventory_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.inventory_id_seq OWNED BY public.inventory.id;


--
-- Name: inventory_transactions; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.inventory_transactions (
    id integer NOT NULL,
    "productId" integer NOT NULL,
    type public.inventory_transactions_type_enum NOT NULL,
    quantity numeric(10,3) NOT NULL,
    "balanceAfter" numeric(10,3) NOT NULL,
    "referenceType" public.inventory_transactions_referencetype_enum,
    "referenceId" integer,
    description text,
    "createdAt" timestamp without time zone DEFAULT now() NOT NULL
);


ALTER TABLE public.inventory_transactions OWNER TO postgres;

--
-- Name: inventory_transactions_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.inventory_transactions_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.inventory_transactions_id_seq OWNER TO postgres;

--
-- Name: inventory_transactions_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.inventory_transactions_id_seq OWNED BY public.inventory_transactions.id;


--
-- Name: maintenance_records; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.maintenance_records (
    id integer NOT NULL,
    "vehicleId" integer NOT NULL,
    "vehicleName" character varying(200) NOT NULL,
    date date NOT NULL,
    hours numeric(8,1),
    description text NOT NULL,
    notes text,
    "createdAt" timestamp without time zone DEFAULT now() NOT NULL,
    completed boolean DEFAULT false NOT NULL,
    "actualDate" date
);


ALTER TABLE public.maintenance_records OWNER TO postgres;

--
-- Name: maintenance_records_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.maintenance_records_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.maintenance_records_id_seq OWNER TO postgres;

--
-- Name: maintenance_records_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.maintenance_records_id_seq OWNED BY public.maintenance_records.id;


--
-- Name: products; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.products (
    id integer NOT NULL,
    name character varying NOT NULL,
    unit character varying NOT NULL,
    "createdAt" timestamp without time zone DEFAULT now() NOT NULL,
    "updatedAt" timestamp without time zone DEFAULT now() NOT NULL
);


ALTER TABLE public.products OWNER TO postgres;

--
-- Name: products_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.products_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.products_id_seq OWNER TO postgres;

--
-- Name: products_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.products_id_seq OWNED BY public.products.id;


--
-- Name: shipment_items; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.shipment_items (
    id integer NOT NULL,
    "shipmentId" integer NOT NULL,
    "productId" integer NOT NULL,
    quantity numeric(10,2) NOT NULL,
    "returnQuantity" numeric(10,2),
    "createdAt" timestamp without time zone DEFAULT now() NOT NULL,
    "updatedAt" timestamp without time zone DEFAULT now() NOT NULL,
    "pricePerUnit" numeric(10,2) DEFAULT '0'::numeric NOT NULL
);


ALTER TABLE public.shipment_items OWNER TO postgres;

--
-- Name: shipment_items_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.shipment_items_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.shipment_items_id_seq OWNER TO postgres;

--
-- Name: shipment_items_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.shipment_items_id_seq OWNED BY public.shipment_items.id;


--
-- Name: shipments; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.shipments (
    id integer NOT NULL,
    "clientId" integer NOT NULL,
    date date NOT NULL,
    notes text,
    "createdAt" timestamp without time zone DEFAULT now() NOT NULL,
    "updatedAt" timestamp without time zone DEFAULT now() NOT NULL
);


ALTER TABLE public.shipments OWNER TO postgres;

--
-- Name: shipments_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.shipments_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.shipments_id_seq OWNER TO postgres;

--
-- Name: shipments_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.shipments_id_seq OWNED BY public.shipments.id;


--
-- Name: treatment_products; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.treatment_products (
    id integer NOT NULL,
    "productId" integer NOT NULL,
    "ratePerHa" numeric(10,2) NOT NULL,
    unit character varying(10) DEFAULT 'л/га'::character varying NOT NULL,
    "treatmentId" integer NOT NULL
);


ALTER TABLE public.treatment_products OWNER TO postgres;

--
-- Name: treatment_products_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.treatment_products_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.treatment_products_id_seq OWNER TO postgres;

--
-- Name: treatment_products_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.treatment_products_id_seq OWNED BY public.treatment_products.id;


--
-- Name: treatments; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.treatments (
    id integer NOT NULL,
    culture character varying(100) NOT NULL,
    area numeric(10,2) NOT NULL,
    completed boolean DEFAULT false NOT NULL,
    "dueDate" date,
    "actualDate" date,
    "isTankMix" boolean DEFAULT false NOT NULL,
    "hasCompatibilityIssues" boolean DEFAULT false NOT NULL,
    "compatibilityWarnings" text,
    notes text,
    "createdAt" timestamp without time zone DEFAULT now() NOT NULL
);


ALTER TABLE public.treatments OWNER TO postgres;

--
-- Name: treatments_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.treatments_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.treatments_id_seq OWNER TO postgres;

--
-- Name: treatments_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.treatments_id_seq OWNED BY public.treatments.id;


--
-- Name: vehicles; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.vehicles (
    id integer NOT NULL,
    name character varying(200) NOT NULL,
    type character varying(50) NOT NULL,
    model character varying(100),
    year integer,
    vin character varying(100),
    "insuranceDate" date,
    "roadLegalUntil" date,
    notes text,
    "createdAt" timestamp without time zone DEFAULT now() NOT NULL,
    "updatedAt" timestamp without time zone DEFAULT now() NOT NULL
);


ALTER TABLE public.vehicles OWNER TO postgres;

--
-- Name: vehicles_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.vehicles_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.vehicles_id_seq OWNER TO postgres;

--
-- Name: vehicles_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.vehicles_id_seq OWNED BY public.vehicles.id;


--
-- Name: clients id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.clients ALTER COLUMN id SET DEFAULT nextval('public.clients_id_seq'::regclass);


--
-- Name: equipment id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.equipment ALTER COLUMN id SET DEFAULT nextval('public.equipment_id_seq'::regclass);


--
-- Name: inventory id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.inventory ALTER COLUMN id SET DEFAULT nextval('public.inventory_id_seq'::regclass);


--
-- Name: inventory_transactions id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.inventory_transactions ALTER COLUMN id SET DEFAULT nextval('public.inventory_transactions_id_seq'::regclass);


--
-- Name: maintenance_records id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.maintenance_records ALTER COLUMN id SET DEFAULT nextval('public.maintenance_records_id_seq'::regclass);


--
-- Name: products id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.products ALTER COLUMN id SET DEFAULT nextval('public.products_id_seq'::regclass);


--
-- Name: shipment_items id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.shipment_items ALTER COLUMN id SET DEFAULT nextval('public.shipment_items_id_seq'::regclass);


--
-- Name: shipments id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.shipments ALTER COLUMN id SET DEFAULT nextval('public.shipments_id_seq'::regclass);


--
-- Name: treatment_products id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.treatment_products ALTER COLUMN id SET DEFAULT nextval('public.treatment_products_id_seq'::regclass);


--
-- Name: treatments id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.treatments ALTER COLUMN id SET DEFAULT nextval('public.treatments_id_seq'::regclass);


--
-- Name: vehicles id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.vehicles ALTER COLUMN id SET DEFAULT nextval('public.vehicles_id_seq'::regclass);


--
-- Data for Name: clients; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.clients (id, name, phone, address, "createdAt", "updatedAt") FROM stdin;
3	Новобелицкий рынок	+375 (25) 762 77 22	Гомель, улица Ильича, 78	2026-08-05 11:36:01.17121	2026-08-05 11:37:09.818635
4	Прудковский рынок	+375 (29) 144 27 01	 Гомель, улица Каменщикова, 3	2026-08-05 11:39:29.195238	2026-08-05 11:55:09.606836
7	Центральный Рынок	\N	Гомель, ул. Карповича, 28	2026-08-06 08:11:37.476697	2026-08-06 08:31:41.390492
9	Давыдовский рынок	\N	Гомель, Речицкий просп., 40/1	2026-08-06 08:32:09.467397	2026-08-06 08:33:00.881074
8	Сельмашевский рынок	\N	Гомель, улица Бориса Царикова, 1	2026-08-06 08:17:23.721165	2026-08-06 08:34:41.258875
6	ЧП "Ан марше"	+375296663077	\N	2026-08-06 06:56:29.902112	2026-08-06 08:49:51.764141
10	Клинический Кардиологический Центр	\N	г. Гомель, ул.Медицинская, 4	2026-08-12 06:16:42.214244	2026-08-12 13:25:06.662803
13	ЧП "Контакт"	\N	Гомель, ул. Советская, 30	2026-08-23 09:57:04.606397	2026-08-25 08:21:12.302148
11	ОАО "Гомельхлебпром"	\N	Гомель	2026-08-23 09:55:59.559798	2026-08-25 08:23:07.070722
5	ООО «Мувегрупп»	+375291260877	Гомель	2026-08-05 15:01:21.127838	2026-08-25 08:23:20.090037
14	ОАО "Гомельдрев"	\N	Гомель	2026-08-23 10:09:45.594928	2026-08-25 08:23:34.905738
12	ЧП "ТЛМ-Мельком"	\N	Гомель, ул. Барыкина, 155	2026-08-23 09:56:40.34004	2026-08-25 08:25:13.724031
15	Варуева О. д.Уза	\N	\N	2026-09-13 04:23:28.739555	2026-09-13 04:23:28.739555
16	д.Красное Знамя	\N	\N	2026-09-13 04:23:56.945691	2026-09-13 04:23:56.945691
\.


--
-- Data for Name: equipment; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.equipment (id, name, type, model, "serialNumber", "verificationDate", notes, "createdAt", "updatedAt") FROM stdin;
1	Мегеон	ph-метр	Мегеон 17001		2027-05-07		2026-05-16 04:58:20.790439	2026-05-16 04:58:20.790439
3	MASSA-K ПЛАТФОРМА	весы		2622	2006-05-13	Складские	2026-05-16 04:58:20.800304	2026-05-16 04:58:20.800304
4	MASSA-K	весы	MK-15.2-T11	1802	2027-03-01	Новобелицкий рынок	2026-05-16 04:58:20.804749	2026-08-07 06:04:33.11851
5	MASSA-K	весы	MK-15.2-TB21	64214	2027-07-01	Центральный рынок	2026-05-16 04:58:20.808954	2026-08-07 06:04:40.477768
6	MASSA-K	весы	MK-15.2-TH11	03731	2026-11-30	Сельмашевский рынок	2026-05-16 04:58:20.813412	2026-11-01 09:55:35.767647
2	MASSA-K	весы	MK-15.2-T11	00121	2027-02-28	Резерв	2026-05-16 04:58:20.795831	2026-11-29 14:54:14.824034
26	МАССА К	весы	МК-15.2 ТН11	03858	2027-02-28		2026-11-29 14:57:40.936458	2026-11-29 14:57:40.936458
\.


--
-- Data for Name: inventory; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.inventory (id, name, type, unit, notes, "createdAt", "updatedAt") FROM stdin;
357	Актелик	инсектицид	л	500 г/л пиримифос-метил	2026-05-16 07:06:15.966178	2026-05-16 07:06:15.966178
358	Агровиталь	инсектицид	л	600 г/л имидаклоприд	2026-05-16 07:06:15.976318	2026-05-16 07:06:15.976318
359	Табу	инсектицид	л	500 г/л имидаклоприд	2026-05-16 07:06:15.979624	2026-05-16 07:06:15.979624
360	Цепеллин	инсектицид	л	100 г/л альфа-циперметрин	2026-05-16 07:06:15.982954	2026-05-16 07:06:15.982954
361	Сектор	инсектицид	л	500 г/л хлорпирифос, 50 г/л циперметрин	2026-05-16 07:06:15.985801	2026-05-16 07:06:15.985801
363	Борей Нео	инсектицид	л	125 г/л альфа-циперметрин, 100 г/л имидаклоприд, 50 г/л клотианидин	2026-05-16 07:06:15.992467	2026-05-16 07:06:15.992467
364	Молния Дуо	инсектицид	л	106 г/л лямбда-цигалотрин, 141 г/л тиаметоксам	2026-05-16 07:06:15.995637	2026-05-16 07:06:15.995637
365	Ломбардо	инсектицид	л	50 г/л лямбда-цигалотрин	2026-05-16 07:06:15.998844	2026-05-16 07:06:15.998844
366	Фаскорд	инсектицид	л	100 г/л альфа-циперметрин	2026-05-16 07:06:16.002686	2026-05-16 07:06:16.002686
367	Агролан	инсектицид	кг	200 г/кг ацетамиприд	2026-05-16 07:06:16.00613	2026-05-16 07:06:16.00613
368	Волиам Тарго	инсектицид	л	18 г/л абамектин, 45 г/л хлорантранилипрол	2026-05-16 07:06:16.009476	2026-05-16 07:06:16.009476
369	Интрада	фунгицид	л	250 г/л азоксистробин	2026-05-16 07:06:16.012608	2026-05-16 07:06:16.012608
370	Квадрис	фунгицид	л	250 г/л азоксистробин	2026-05-16 07:06:16.015651	2026-05-16 07:06:16.015651
371	Пропульс	фунгицид	л	125 г/л флуопирам, 125 г/л протиоконазол	2026-05-16 07:06:16.019293	2026-05-16 07:06:16.019293
372	Браво	фунгицид	л	500 г/л хлороталонил	2026-05-16 07:06:16.022281	2026-05-16 07:06:16.022281
373	Инфинито	фунгицид	л	62,5 г/л флуопиколид, 625 г/л пропамокарб гидрохлорид	2026-05-16 07:06:16.025173	2026-05-16 07:06:16.025173
374	Орондис Ультра	фунгицид	л	250 г/л мандипропамид, 30 г/л оксатиапипролин	2026-05-16 07:06:16.028196	2026-05-16 07:06:16.028196
375	Белис	фунгицид	кг	252 г/кг боскалид, 128 г/кг пираклостробин	2026-05-16 07:06:16.031033	2026-05-16 07:06:16.031033
376	Раёк	фунгицид	л	250 г/л дифеноконазол	2026-05-16 07:06:16.033921	2026-05-16 07:06:16.033921
377	Акробат МЦ	фунгицид	кг	90 г/кг диметоморф, 600 г/кг манкоцеб	2026-05-16 07:06:16.037076	2026-05-16 07:06:16.037076
378	Карамба	фунгицид	л	60 г/л метконазол	2026-05-16 07:06:16.040293	2026-05-16 07:06:16.040293
379	Бетанал 22	фунгицид	л	160 г/л фенмедифам, 160 г/л десмедифам	2026-05-16 07:06:16.0435	2026-05-16 07:06:16.0435
380	Трайдекс	фунгицид	кг	750 г/кг манкоцеб	2026-05-16 07:06:16.046664	2026-05-16 07:06:16.046664
381	Антракол	фунгицид	кг	700 г/кг пропинеб	2026-05-16 07:06:16.049907	2026-05-16 07:06:16.049907
382	Фазор	регулятор роста	кг	800 г/кг малеинового гидразида (калиевая соль)	2026-05-16 07:06:16.053031	2026-05-16 07:06:16.053031
383	Хорус	фунгицид	кг	750 г/кг ципродинил	2026-05-16 07:06:16.056029	2026-05-16 07:06:16.056029
384	Ридомил Голд	фунгицид	кг	640 г/л манкоцеб, 40 г/кг мефеноксам	2026-05-16 07:06:16.059049	2026-05-16 07:06:16.059049
385	Луна Транквилити	фунгицид	л	125 г/л флуопирам, 375 г/л пириметанил	2026-05-16 07:06:16.062356	2026-05-16 07:06:16.062356
388	Топаз	фунгицид	л	100 г/л пенконазол	2026-05-16 07:06:16.071239	2026-05-16 07:06:16.071239
389	Авант	инсектицид	л	150 г/л индоксакарб	2026-05-16 07:06:16.074451	2026-05-16 07:06:16.074451
390	Миравис	фунгицид	л	200 г/л пидифлуметофен	2026-05-16 07:06:16.077208	2026-05-16 07:06:16.077208
394	Экосил	регулятор роста	л	50 г/л тритерпеновая кислота	2026-05-16 07:06:16.089187	2026-05-16 07:06:16.089187
397	Текнофит pH	адъювант	л	 20% поли-гидрокси-карбокислота	2026-05-16 07:06:16.097778	2026-05-16 07:06:16.097778
398	Бор	удобрение	л	\N	2026-05-16 07:06:16.100696	2026-05-16 07:06:16.100696
400	Свитч	фунгицид	кг	375 г/кг ципродинил, 250 г/кг флудиоксонил	2026-05-16 07:06:16.106126	2026-05-16 07:06:16.106126
401	Луна Экспириенс	фунгицид	л	200 г/л флуопирам, 200 г/л тебуконазол	2026-05-16 07:06:16.109028	2026-05-16 07:06:16.109028
402	Эфория	инсектицид	л	141 г/л тиаметоксам, 106 г/л лямбда-цигалотрин 	2026-05-16 07:06:16.112232	2026-05-16 07:06:16.112232
403	Дискор	фунгицид	л	250 г/л дифеноконазол	2026-05-16 07:06:16.115295	2026-05-16 07:06:16.115295
404	Скорошанс	фунгицид	л	250 г/л дифеноконазол	2026-05-16 07:06:16.118331	2026-05-16 07:06:16.118331
399	Азофос	фунгицид	кг	65% аммоний-медь-фосфат	2026-05-16 07:06:16.103458	2026-05-16 07:43:03.838215
386	Сатир	гербицид	кг	500 г/кг римсульфурон, 250 г/кг тифенсульфурон-метил	2026-05-16 07:06:16.065377	2026-05-17 09:30:32.571846
387	Эскудо	гербицид	кг	500 г/кг римсульфурон	2026-05-16 07:06:16.068549	2026-05-17 09:30:54.529617
362	Кораген	инсектицид	л	500 г/л хлорпирифос, 50 г/л циперметрин\\n	2026-05-16 07:06:15.988833	2026-05-17 10:04:39.755438
405	AMINOMAX 10	регулятор роста	л	Свободные аминокислоты: 10,0%. Общий азот (N): 3,2% (полностью в органической форме). Кислотность (pH 1% раствора): 4,1.	2026-05-16 07:06:16.121244	2026-06-25 11:22:47.835953
395	Folcrop Protec AI	регулятор роста	л	Медь (Cu): 1,75%. Железо (Fe): 2,0%. Марганец (Mn): 0,75%. Цинк (Zn): 0,5%.	2026-05-16 07:06:16.09212	2026-06-25 11:23:48.131454
391	Folcrop Set+	регулятор роста	л	Фосфор (P₂O₅): 9,34%  Калий (K₂O): 12,41%  Свободные аминокислоты: 6,67% Экстракты морских водорослей: 10,9%  Бор (B): 1,33% и Молибден (Mo): 0,13% Азот (N): 2,53%. 	2026-05-16 07:06:16.080364	2026-06-25 11:24:15.116571
393	Frutibooster+	регулятор роста	л	Свободные аминокислоты: 11,55% (w/v)  Экстракты морских водорослей: 9,4% (w/v)  Азот (N): 3,46% и Калий (K₂O): 1,96% Бор (B): 1,15% и Молибден (Mo): 0,11% 	2026-05-16 07:06:16.086402	2026-06-25 11:24:56.139187
396	Radix TIM Forte+	регулятор роста	л	Свободные аминокислоты: 4,37% – 5,7% Фосфор (P₂O₅): 9,2% – 11,1%  Азот (N): 3,1% – 3,77%  Калий (K₂O): 3,28% – 4,1%. Цинк (Zn): 0,4% – 0,44% 	2026-05-16 07:06:16.095005	2026-06-25 11:25:42.335133
407	Текамин Макс	регулятор роста	л	Свободные L-аминокислоты растительного происхождения: около 14,4% (в некоторых источниках указывается содержание до 30% от общей массы).\\nОбщий азот (N): 7,0%.	2026-05-16 07:06:16.127572	2026-05-16 07:06:16.127572
408	Магний сернокислый	удобрение	кг	16–17% магний (MgO), 13% сера (S)	2026-05-16 07:06:16.130925	2026-05-16 07:06:16.130925
409	Монокалий фосфат	удобрение	кг	 50-52% фосфор (P₂O₅), 33-34% калий (K₂O)	2026-05-16 07:06:16.133887	2026-05-16 07:06:16.133887
410	Сульфат калия	удобрение	кг	50% калий (K₂O), 17–18% сера (S)	2026-05-16 07:06:16.13691	2026-05-16 07:06:16.13691
411	Нитрат кальция	удобрение	кг	15% азот, 26–27% кальций (CaO)	2026-05-16 07:06:16.139838	2026-05-16 07:06:16.139838
414	Касуген	биопрепарат	л	20 г/л касугамицин	2026-05-16 07:06:16.149213	2026-05-16 07:06:16.149213
415	МайсТер Пауэр	гербицид	л	31.5 г/л форамсульфурон, 1 г/л йодосульфурон-метил-натрий, 10 г/л тиенкарбазон-метил, 15 г/л ципросульфамид\\n	2026-05-16 07:06:16.152196	2026-05-16 07:06:16.152196
416	Пирамин Турбо	гербицид	л	520 г/л хлоридазон	2026-05-16 07:06:16.154892	2026-05-16 07:06:16.154892
417	Гезагард	гербицид	л	500 г/л прометрин	2026-05-16 07:06:16.157693	2026-05-16 07:06:16.157693
418	Дуал Голд	гербицид	л	960 г/л s-метолахлор	2026-05-16 07:06:16.160514	2026-05-16 07:06:16.160514
419	Султан	гербицид	л	500 г/л метазахлор	2026-05-16 07:06:16.163305	2026-05-16 07:06:16.163305
420	Бутизан	гербицид	л	500 г/л метазахлор	2026-05-16 07:06:16.166341	2026-05-16 07:06:16.166341
421	Боксер	гербицид	л	800 г/л просульфокарб	2026-05-16 07:06:16.16945	2026-05-16 07:06:16.16945
422	Стомп Профессионал	гербицид	л	455 г/л пендиметалин	2026-05-16 07:06:16.172521	2026-05-16 07:06:16.172521
423	Баста	десикант	л	150 г/л глюфосинат аммония	2026-05-16 07:06:16.175622	2026-05-16 07:06:16.175622
424	Реглон Форте	десикант	л	200 г/л дикват (ион)  (в форме дикват дибромида 400 г/л).	2026-05-16 07:06:16.179219	2026-05-16 07:06:16.179219
425	Митрон	гербицид	л	700 г/л метамитрон	2026-05-16 07:06:16.182326	2026-05-16 07:06:16.182326
427	Бельведер Форте	гербицид	л	100 г/л фенмедифам, 100 г/л десмедифам, 200 г/л этофумезат	2026-05-16 07:06:16.188069	2026-05-16 07:06:16.188069
428	Сармат	гербицид	л	500 г/л прометрин	2026-05-16 07:06:16.190947	2026-05-16 07:06:16.190947
429	Нуфлон	гербицид	л	450 г/л линурон	2026-05-16 07:06:16.19358	2026-05-16 07:06:16.19358
430	Базагран	гербицид	л	480 г/л бентазон	2026-05-16 07:06:16.196366	2026-05-16 07:06:16.196366
413	Актара	инсектицид	кг	250 г/кг тиаметоксам	2026-05-16 07:06:16.146082	2026-05-17 08:47:29.341456
432	Шанситек	инсектицид	л	18 г/л абамектин	2026-05-17 08:48:55.271847	2026-05-17 08:48:55.271847
431	Альверде	инсектицид	л	240 г/л метафлумизон	2026-05-17 08:46:59.108735	2026-05-17 08:49:35.343675
433	Вирий	инсектицид	л	245 г/л тиаклоприд	2026-05-17 10:48:36.390498	2026-05-17 10:48:36.390498
434	Фитоверм	биопрепарат	л	Аверсектин С	2026-05-17 10:50:33.246176	2026-05-17 10:50:33.246176
435	Фитолавин	биопрепарат	л	Фитобактериомицин	2026-05-17 10:51:35.62586	2026-05-17 10:51:35.62586
436	Химера	гербицид	л	125 г/л хизалофоп-П-этил в концентрации 	2026-05-17 10:52:57.983772	2026-05-17 10:52:57.983772
437	Тиамакс	инсектицид	л	240 г/л тиаметоксам	2026-05-17 10:54:39.886526	2026-05-17 10:54:39.886526
438	Спрут Экстра	гербицид	л	 540 г/л глифосат	2026-05-17 10:55:54.908023	2026-05-17 10:55:54.908023
439	Квикстеп	гербицид	л	130 г/л клетодим, 80 г/л галоксифоп-Р-метил	2026-05-17 10:57:57.025888	2026-05-17 10:57:57.025888
440	Акзифор	гербицид	л	240 г/л оксифлуорфен	2026-05-17 10:59:03.062567	2026-05-17 10:59:03.062567
441	Примадонна	гербицид	л	200 г/л 2,4-Д кислота в виде сложного 2-этилгексилового эфира, 3.7 г/л флорасулам	2026-05-17 11:00:42.814751	2026-05-17 11:00:42.814751
442	Бетанал максПро	гербицид	л	75 г/л этофумезат, 60 г/л фенмедифам, 47 г/л десмедифам, 27 г/л ленацил	2026-05-17 11:02:35.795879	2026-05-17 11:02:35.795879
443	Балерина	гербицид	л	410 г/л 2,4-Д кислота в виде сложного 2-этилгексилового эфира, 7.4 г/л флорасулам	2026-05-17 11:04:13.385115	2026-05-17 11:04:13.385115
444	Миура	гербицид	л	125 г/л хизалофоп-П-этил в концентрации	2026-05-17 11:05:13.316125	2026-05-17 11:05:13.316125
445	Фюзилад Форте	гербицид	л	150 г/л флуазифоп-П-бутил в концентрации	2026-05-17 11:06:26.476123	2026-05-17 11:06:26.476123
446	Голден Ринг	гербицид	л	150 г/л дикват	2026-05-17 11:08:41.941609	2026-05-17 11:08:41.941609
447	Рейсер	гербицид	л	250 г/л флурохлоридон	2026-05-17 11:10:56.257512	2026-05-17 11:10:56.257512
448	Даш	адъювант	л	этоксилат изодецилового спирта	2026-05-17 11:12:12.009013	2026-05-17 11:12:12.009013
449	Ширма	фунгицид	л	500 г/л флуазинам	2026-05-17 11:32:18.684446	2026-05-17 11:32:18.684446
450	Таргет Супер	гербицид	л	51.6 г/л Хизалофоп-П-этил в концентрации	2026-05-21 11:42:18.428354	2026-05-21 11:42:18.428354
452	Тотал 480	гербицид	л	480 г/л глифосад	2026-05-22 13:27:36.167577	2026-05-22 13:27:36.167577
453	Молбузин	гербицид	кг	750 г/кг метрибузин	2026-05-31 11:19:06.399473	2026-05-31 11:19:06.399473
454	Forcrop Golden 10-14-4	регулятор роста	л	Азот (N) — 10,4%. Фосфор (P₂O₅) — 14,3%. Калий (K₂O) — 3,9%. Свободные аминокислоты — 10,66%. Микроэлементы: Марганец (Mn) — 0,98%, Цинк (Zn) — 0,68%, Магний (MgO) — 0,39%, Бор (B) — 0,14%	2026-06-25 11:20:17.67689	2026-06-25 11:21:53.15554
392	Folcrop Titan	регулятор роста	л	Свободные аминокислоты: 17,16% Органическое вещество: 47,38%. Азот (N): 6,0%. Оксид кальция (CaO): 4,09%. Бор (B): 0,26%. Триоксид серы (SO₃): 2,31%	2026-05-16 07:06:16.083321	2026-06-25 11:22:29.847934
412	Folcrop Amin	регулятор роста	л	Свободные аминокислоты (14.0% – 16.6%). Азот (N) (4.4% – 5.2%). Железо (Fe) (2.0% – 2.4%). Цинк (Zn) (1.0% – 1.19%)	2026-05-16 07:06:16.142844	2026-06-25 11:23:19.94448
406	Leafdrip (Урожай)	удобрение	кг	Азот (N): 10% Фосфор (P₂O₅): 8% Калий (K₂O): 42% Магний (MgO): 1% Микроэлементы (ME): бор, медь, железо, марганец, молибден, цинк	2026-05-16 07:06:16.124275	2026-06-25 11:24:35.943972
455	Folcrop Stim	регулятор роста	л	Свободные аминокислоты растительного происхождения — 10,1%. Азот (N) — 8,1%.Органическое вещество — 3,9%. Стимуляторы роста (включая NATCA/AATC) — 0,39%	2026-06-25 11:26:49.829085	2026-06-25 11:26:49.829085
456	Кондор	гербицид	кг	\N	2026-06-26 08:03:36.915565	2026-06-26 08:03:36.915565
457	Метамил	фунгицид	кг	\N	2026-06-30 08:14:09.803165	2026-06-30 08:14:09.803165
458	PICO-800	адъювант	л	\N	2026-07-02 07:31:00.746418	2026-07-02 07:31:00.746418
459	Бандуро	гербицид	л	600 г/л аклонифен	2026-07-02 08:24:02.937344	2026-07-02 08:24:02.937344
461	Эмбарго	гербицид	л	метазахлор 400 г/л	2026-09-04 08:45:18.481881	2026-09-04 08:45:18.481881
462	Фланобин	фунгицид	л	азоксистробин 200 г/л, флуазинам 250 г/л	2026-09-04 08:49:34.745715	2026-09-04 08:49:34.745715
463	Феразим	фунгицид	л	500 г/л карбендазим	2026-09-29 09:04:38.612788	2026-09-29 09:04:38.612788
\.


--
-- Data for Name: inventory_transactions; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.inventory_transactions (id, "productId", type, quantity, "balanceAfter", "referenceType", "referenceId", description, "createdAt") FROM stdin;
1	365	OUT	1.500	-1.500	TREATMENT	41	Создание обработки #41: груша, 2 га, норма 0.75 л/га	2026-05-16 13:59:43.812184
2	365	OUT	0.045	-1.545	TREATMENT	49	Создание обработки #49: другое, 0.15 га, норма 0.3 л/га	2026-05-16 13:59:43.817429
3	381	OUT	4.000	-4.000	TREATMENT	41	Создание обработки #41: груша, 2 га, норма 2 кг/га	2026-05-16 13:59:43.822573
4	422	OUT	4.500	-4.500	TREATMENT	42	Создание обработки #42: другое, 1.5 га, норма 3 л/га	2026-05-16 13:59:43.826253
5	422	OUT	6.000	-10.500	TREATMENT	51	Создание обработки #51: лук, 4 га, норма 1.5 л/га	2026-05-16 13:59:43.829523
6	417	OUT	3.000	-3.000	TREATMENT	43	Создание обработки #43: морковь, 1.5 га, норма 2 л/га	2026-05-16 13:59:43.833604
7	416	OUT	3.750	-3.750	TREATMENT	44	Создание обработки #44: свекла, 1.5 га, норма 2.5 л/га	2026-05-16 13:59:43.838445
8	416	OUT	1.600	-5.350	TREATMENT	60	Создание обработки #60: лук, 4 га, норма 0.4 л/га	2026-05-16 13:59:43.842362
9	418	OUT	2.250	-2.250	TREATMENT	44	Создание обработки #44: свекла, 1.5 га, норма 1.5 л/га	2026-05-16 13:59:43.846637
10	420	OUT	0.300	-0.300	TREATMENT	45	Создание обработки #45: другое, 0.15 га, норма 2 л/га	2026-05-16 13:59:43.851695
11	402	OUT	1.200	-1.200	TREATMENT	46	Создание обработки #46: груша, 3 га, норма 0.4 л/га	2026-05-16 13:59:43.856111
13	402	OUT	0.225	-7.825	TREATMENT	57	Создание обработки #57: свекла, 1.5 га, норма 0.15 л/га	2026-05-16 13:59:43.863188
14	402	OUT	0.225	-8.050	TREATMENT	58	Создание обработки #58: капуста, 1.5 га, норма 0.15 л/га	2026-05-16 13:59:43.866527
15	403	OUT	3.200	-3.200	TREATMENT	47	Создание обработки #47: груша, 16 га, норма 0.2 л/га	2026-05-16 13:59:43.871142
16	380	OUT	24.000	-24.000	TREATMENT	47	Создание обработки #47: груша, 16 га, норма 1.5 кг/га	2026-05-16 13:59:43.875184
17	424	OUT	6.800	-6.800	TREATMENT	50	Создание обработки #50: лук, 4 га, норма 1.7 л/га	2026-05-16 13:59:43.879269
18	421	OUT	2.000	-2.000	TREATMENT	50	Создание обработки #50: лук, 4 га, норма 0.5 л/га	2026-05-16 13:59:43.883716
19	421	OUT	2.000	-4.000	TREATMENT	51	Создание обработки #51: лук, 4 га, норма 0.5 л/га	2026-05-16 13:59:43.887665
20	427	OUT	1.200	-1.200	TREATMENT	52	Создание обработки #52: свекла, 1.5 га, норма 0.8 л/га	2026-05-16 13:59:43.89165
21	425	OUT	1.800	-1.800	TREATMENT	52	Создание обработки #52: свекла, 1.5 га, норма 1.2 л/га	2026-05-16 13:59:43.897391
22	425	OUT	0.750	-2.550	TREATMENT	59	Создание обработки #59: морковь, 1.5 га, норма 0.5 л/га	2026-05-16 13:59:43.901775
23	428	OUT	1.800	-1.800	TREATMENT	53	Создание обработки #53: морковь, 1.5 га, норма 1.2 л/га	2026-05-16 13:59:43.905659
24	399	OUT	225.000	-225.000	TREATMENT	54	Создание обработки #54: груша, 22.5 га, норма 10 кг/га	2026-05-16 13:59:43.909487
25	399	OUT	50.000	-275.000	TREATMENT	55	Создание обработки #55: черешня, 5 га, норма 10 кг/га	2026-05-16 13:59:43.913221
26	399	OUT	4.000	-279.000	TREATMENT	56	Создание обработки #56: слива, 0.4 га, норма 10 кг/га	2026-05-16 13:59:43.916759
27	429	OUT	0.525	-0.525	TREATMENT	59	Создание обработки #59: морковь, 1.5 га, норма 0.35 л/га	2026-05-16 13:59:43.920814
28	430	OUT	0.400	-0.400	TREATMENT	60	Создание обработки #60: лук, 4 га, норма 0.1 л/га	2026-05-16 13:59:43.924878
29	430	IN	0.800	0.400	MANUAL_IN	\N	Ручной приход: +0.8 л	2026-05-16 14:13:07.048288
49	369	IN	35.000	35.000	MANUAL_IN	\N	Ручной приход: +35 л	2026-05-17 08:55:44.338015
12	402	OUT	6.400	-7.600	TREATMENT	47	Создание обработки #47: груша, 16 га, норма 0.4 л/га	2026-05-16 13:59:43.859725
32	430	OUT	0.400	0.000	TREATMENT	77	Создание обработки #77: Базагран - лук, 4 га, норма 0.1 л/га	2026-05-16 14:14:44.114735
33	402	IN	20.000	11.950	MANUAL_IN	\N	Ручной приход: +20 л	2026-05-17 08:44:15.194883
34	360	IN	20.000	20.000	MANUAL_IN	\N	Ручной приход: +20 л	2026-05-17 08:44:30.545149
35	361	IN	20.000	20.000	MANUAL_IN	\N	Ручной приход: +20 л	2026-05-17 08:44:41.616945
36	363	IN	5.000	5.000	MANUAL_IN	\N	Ручной приход: +5 л	2026-05-17 08:45:09.434348
37	364	IN	10.000	10.000	MANUAL_IN	\N	Ручной приход: +10 л	2026-05-17 08:45:22.83766
38	431	IN	2.000	2.000	MANUAL_IN	\N	Начальный остаток при создании: 2 л	2026-05-17 08:46:59.138607
39	413	IN	1.000	1.000	MANUAL_IN	\N	Ручной приход: +1 кг	2026-05-17 08:47:36.870349
40	432	IN	10.000	10.000	MANUAL_IN	\N	Начальный остаток при создании: 10 л	2026-05-17 08:48:55.278234
41	366	IN	2.500	2.500	MANUAL_IN	\N	Ручной приход: +2.5 л	2026-05-17 08:49:50.075547
42	368	IN	2.000	2.000	MANUAL_IN	\N	Ручной приход: +2 л	2026-05-17 08:50:04.564706
43	367	IN	3.000	3.000	MANUAL_IN	\N	Ручной приход: +3 кг	2026-05-17 08:50:23.32948
44	389	IN	5.000	5.000	MANUAL_IN	\N	Ручной приход: +5 л	2026-05-17 08:50:36.675792
45	370	IN	6.000	6.000	MANUAL_IN	\N	Ручной приход: +6 л	2026-05-17 08:54:11.135853
46	385	IN	20.000	20.000	MANUAL_IN	\N	Ручной приход: +20 л	2026-05-17 08:54:23.394457
47	403	IN	15.000	11.800	MANUAL_IN	\N	Ручной приход: +15 л	2026-05-17 08:55:10.204138
48	404	IN	20.000	20.000	MANUAL_IN	\N	Ручной приход: +20 л	2026-05-17 08:55:29.813003
50	372	IN	25.000	25.000	MANUAL_IN	\N	Ручной приход: +25 л	2026-05-17 08:55:53.103007
51	375	IN	16.000	16.000	MANUAL_IN	\N	Ручной приход: +16 кг	2026-05-17 08:56:11.879282
52	378	IN	10.000	10.000	MANUAL_IN	\N	Ручной приход: +10 л	2026-05-17 08:56:34.181851
53	373	IN	5.000	5.000	MANUAL_IN	\N	Ручной приход: +5 л	2026-05-17 08:56:49.341941
54	376	IN	27.000	27.000	MANUAL_IN	\N	Ручной приход: +27 л	2026-05-17 08:58:12.575099
55	395	IN	1.000	1.000	MANUAL_IN	\N	Ручной приход: +1 л	2026-05-17 08:58:58.802827
56	412	IN	2.000	2.000	MANUAL_IN	\N	Ручной приход: +2 л	2026-05-17 08:59:12.983739
57	391	IN	1.000	1.000	MANUAL_IN	\N	Ручной приход: +1 л	2026-05-17 08:59:22.754455
58	393	IN	1.000	1.000	MANUAL_IN	\N	Ручной приход: +1 л	2026-05-17 08:59:39.671215
59	392	IN	5.000	5.000	MANUAL_IN	\N	Ручной приход: +5 л	2026-05-17 08:59:48.913469
60	388	IN	3.000	3.000	MANUAL_IN	\N	Ручной приход: +3 л	2026-05-17 09:00:11.363813
61	390	IN	1.000	1.000	MANUAL_IN	\N	Ручной приход: +1 л	2026-05-17 09:00:22.519874
62	396	IN	1.000	1.000	MANUAL_IN	\N	Ручной приход: +1 л	2026-05-17 09:00:35.08286
63	410	IN	100.000	100.000	MANUAL_IN	\N	Ручной приход: +100 кг	2026-05-17 09:01:07.392071
64	411	IN	100.000	100.000	MANUAL_IN	\N	Ручной приход: +100 кг	2026-05-17 09:01:19.940254
65	408	IN	60.000	60.000	MANUAL_IN	\N	Ручной приход: +60 кг	2026-05-17 09:01:29.418723
66	412	IN	8.000	10.000	MANUAL_IN	\N	Ручной приход: +8 л	2026-05-17 09:01:54.236586
67	394	IN	10.000	10.000	MANUAL_IN	\N	Ручной приход: +10 л	2026-05-17 09:02:19.07952
68	407	IN	15.000	15.000	MANUAL_IN	\N	Ручной приход: +15 л	2026-05-17 09:02:40.775721
69	397	IN	10.000	10.000	MANUAL_IN	\N	Ручной приход: +10 л	2026-05-17 09:02:55.412148
70	398	IN	30.000	30.000	MANUAL_IN	\N	Ручной приход: +30 л	2026-05-17 09:03:45.281136
71	405	IN	8.000	8.000	MANUAL_IN	\N	Ручной приход: +8 л	2026-05-17 09:03:59.781086
72	406	IN	50.000	50.000	MANUAL_IN	\N	Ручной приход: +50 кг	2026-05-17 09:04:14.48723
73	409	IN	60.000	60.000	MANUAL_IN	\N	Ручной приход: +60 кг	2026-05-17 09:04:25.973537
115	436	IN	3.000	3.000	MANUAL_IN	\N	Начальный остаток при создании: 3 л	2026-05-17 10:52:58.005207
74	416	IN	7.000	7.050	MANUAL_IN	\N	Ручной приход: +7 л	2026-05-17 09:11:26.395143
75	416	OUT	7.000	0.050	MANUAL_ADJUST	\N	Корректировка остатка: 7.05 → 0.05 л	2026-05-17 09:13:17.52527
79	402	OUT	4.000	7.950	TREATMENT	79	Создание обработки #79: Эфория - яблоко, 10 га, норма 0.4 л/га	2026-05-17 09:25:26.06857
76	422	IN	17.500	7.000	MANUAL_IN	\N	Ручной приход: +17.5 л	2026-05-17 09:13:36.98302
77	422	OUT	7.000	0.000	TREATMENT	78	Создание обработки #78: Стомп Профессионал - другое, 2 га, норма 3.5 л/га	2026-05-17 09:14:07.203229
78	385	OUT	10.000	10.000	TREATMENT	79	Создание обработки #79: Луна Транквилити - яблоко, 10 га, норма 1 л/га	2026-05-17 09:25:26.054713
80	407	OUT	15.000	0.000	TREATMENT	79	Создание обработки #79: Текамин Макс - яблоко, 10 га, норма 1.5 л/га	2026-05-17 09:25:26.088086
81	399	IN	300.000	21.000	MANUAL_IN	\N	Ручной приход: +300 кг	2026-05-17 09:28:57.99687
82	381	IN	34.000	30.000	MANUAL_IN	\N	Ручной приход: +34 кг	2026-05-17 09:29:39.600268
83	386	IN	1.000	1.000	MANUAL_IN	\N	Ручной приход: +1 кг	2026-05-17 09:30:42.424658
84	387	IN	0.300	0.300	MANUAL_IN	\N	Ручной приход: +0.3 кг	2026-05-17 09:31:23.371224
85	400	IN	1.000	1.000	MANUAL_IN	\N	Ручной приход: +1 кг	2026-05-17 09:31:59.844486
86	374	IN	12.000	12.000	MANUAL_IN	\N	Ручной приход: +12 л	2026-05-17 09:32:16.025059
87	401	IN	5.000	5.000	MANUAL_IN	\N	Ручной приход: +5 л	2026-05-17 09:32:31.292098
88	377	IN	20.000	20.000	MANUAL_IN	\N	Ручной приход: +20 кг	2026-05-17 09:32:51.971067
89	379	IN	10.000	10.000	MANUAL_IN	\N	Ручной приход: +10 л	2026-05-17 09:33:09.686297
90	371	IN	5.000	5.000	MANUAL_IN	\N	Ручной приход: +5 л	2026-05-17 09:33:19.545614
91	425	IN	10.000	7.450	MANUAL_IN	\N	Ручной приход: +10 л	2026-05-17 09:34:17.775542
92	383	IN	1.000	1.000	MANUAL_IN	\N	Ручной приход: +1 кг	2026-05-17 09:34:28.740083
93	419	IN	5.000	5.000	MANUAL_IN	\N	Ручной приход: +5 л	2026-05-17 09:34:48.478092
94	384	IN	5.000	5.000	MANUAL_IN	\N	Ручной приход: +5 кг	2026-05-17 09:34:59.899747
95	424	IN	11.500	4.700	MANUAL_IN	\N	Ручной приход: +11.5 л	2026-05-17 09:35:15.753382
96	380	IN	24.000	0.000	MANUAL_IN	\N	Ручной приход: +24 кг	2026-05-17 09:37:03.290718
97	421	IN	4.000	0.000	MANUAL_IN	\N	Ручной приход: +4 л	2026-05-17 09:37:15.900667
98	429	IN	15.000	14.475	MANUAL_IN	\N	Ручной приход: +15 л	2026-05-17 09:37:40.011828
99	365	IN	5.000	3.455	MANUAL_IN	\N	Ручной приход: +5 л	2026-05-17 09:38:57.982675
100	428	IN	1.800	0.000	MANUAL_IN	\N	Ручной приход: +1.8 л	2026-05-17 09:39:46.902577
101	418	IN	2.250	0.000	MANUAL_IN	\N	Ручной приход: +2.25 л	2026-05-17 09:39:58.826118
102	427	IN	1.200	0.000	MANUAL_IN	\N	Ручной приход: +1.2 л	2026-05-17 09:40:10.805495
103	417	IN	3.000	0.000	MANUAL_IN	\N	Ручной приход: +3 л	2026-05-17 09:40:15.397397
104	357	IN	15.000	15.000	MANUAL_IN	\N	Ручной приход: +15 л	2026-05-17 09:42:14.030773
105	382	IN	45.000	45.000	MANUAL_IN	\N	Ручной приход: +45 кг	2026-05-17 09:51:25.542765
106	362	IN	8.800	8.800	MANUAL_IN	\N	Ручной приход: +8.8 л	2026-05-17 10:04:52.805456
107	420	IN	0.300	0.000	MANUAL_IN	\N	Ручной приход: +0.3 л	2026-05-17 10:05:07.741662
108	359	IN	2.000	2.000	MANUAL_IN	\N	Ручной приход: +2 л	2026-05-17 10:46:52.148704
109	423	IN	18.000	18.000	MANUAL_IN	\N	Ручной приход: +18 л	2026-05-17 10:47:01.357794
110	414	IN	8.000	8.000	MANUAL_IN	\N	Ручной приход: +8 л	2026-05-17 10:47:12.878108
111	433	IN	3.000	3.000	MANUAL_IN	\N	Начальный остаток при создании: 3 л	2026-05-17 10:48:36.398013
112	434	IN	3.500	3.500	MANUAL_IN	\N	Начальный остаток при создании: 3.5 л	2026-05-17 10:50:33.252913
113	435	IN	5.000	5.000	MANUAL_IN	\N	Начальный остаток при создании: 5 л	2026-05-17 10:51:35.648346
114	383	IN	2.000	3.000	MANUAL_IN	\N	Ручной приход: +2 кг	2026-05-17 10:52:01.275251
116	437	IN	10.000	10.000	MANUAL_IN	\N	Начальный остаток при создании: 10 л	2026-05-17 10:54:39.89215
117	438	IN	10.000	10.000	MANUAL_IN	\N	Начальный остаток при создании: 10 л	2026-05-17 10:55:54.91414
118	421	IN	24.000	24.000	MANUAL_IN	\N	Ручной приход: +24 л	2026-05-17 10:56:20.440238
119	424	IN	7.300	12.000	MANUAL_ADJUST	\N	Корректировка остатка: 4.7 → 12 л	2026-05-17 10:56:45.24393
120	415	IN	20.000	20.000	MANUAL_IN	\N	Ручной приход: +20 л	2026-05-17 10:57:00.209927
121	439	IN	8.000	8.000	MANUAL_IN	\N	Начальный остаток при создании: 8 л	2026-05-17 10:57:57.032172
122	440	IN	7.000	7.000	MANUAL_IN	\N	Начальный остаток при создании: 7 л	2026-05-17 10:59:03.083858
123	441	IN	5.000	5.000	MANUAL_IN	\N	Начальный остаток при создании: 5 л	2026-05-17 11:00:42.834468
124	418	IN	9.000	9.000	MANUAL_IN	\N	Ручной приход: +9 л	2026-05-17 11:00:53.73086
125	422	IN	5.000	5.000	MANUAL_IN	\N	Ручной приход: +5 л	2026-05-17 11:01:04.323461
126	442	IN	12.500	12.500	MANUAL_IN	\N	Начальный остаток при создании: 12.5 л	2026-05-17 11:02:35.802043
127	443	IN	5.000	5.000	MANUAL_IN	\N	Начальный остаток при создании: 5 л	2026-05-17 11:04:13.391119
128	430	IN	10.000	10.000	MANUAL_IN	\N	Ручной приход: +10 л	2026-05-17 11:04:25.198698
129	444	IN	1.000	1.000	MANUAL_IN	\N	Начальный остаток при создании: 1 л	2026-05-17 11:05:13.337718
130	445	IN	5.000	5.000	MANUAL_IN	\N	Начальный остаток при создании: 5 л	2026-05-17 11:06:26.483238
131	446	IN	3.000	3.000	MANUAL_IN	\N	Начальный остаток при создании: 3 л	2026-05-17 11:08:41.948114
132	389	IN	1.000	6.000	MANUAL_IN	\N	Ручной приход: +1 л	2026-05-17 11:08:52.913169
133	384	IN	10.000	15.000	MANUAL_IN	\N	Ручной приход: +10 кг	2026-05-17 11:09:15.637877
134	416	IN	40.000	40.050	MANUAL_IN	\N	Ручной приход: +40 л	2026-05-17 11:09:28.849947
135	419	OUT	2.000	3.000	MANUAL_ADJUST	\N	Корректировка остатка: 5 → 3 л	2026-05-17 11:09:46.505956
136	447	IN	5.000	5.000	MANUAL_IN	\N	Начальный остаток при создании: 5 л	2026-05-17 11:10:56.279078
137	428	IN	15.000	15.000	MANUAL_IN	\N	Ручной приход: +15 л	2026-05-17 11:11:07.755947
138	448	IN	3.500	3.500	MANUAL_IN	\N	Начальный остаток при создании: 3.5 л	2026-05-17 11:12:12.0301
140	427	IN	10.000	10.000	MANUAL_IN	\N	Ручной приход: +10 л	2026-05-17 11:30:48.339614
141	380	IN	10.000	10.000	MANUAL_IN	\N	Ручной приход: +10 кг	2026-05-17 11:31:17.050499
142	449	IN	10.000	10.000	MANUAL_IN	\N	Начальный остаток при создании: 10 л	2026-05-17 11:32:18.704485
167	369	OUT	8.000	27.000	TREATMENT	92	Создание обработки #92: Интрада - груша, 16 га, норма 0.5 л/га	2026-05-27 08:21:36.214805
144	403	OUT	0.080	11.720	TREATMENT	80	Создание обработки #80: Дискор - слива, 0.4 га, норма 0.2 л/га	2026-05-19 09:11:54.033103
168	381	OUT	24.000	6.000	TREATMENT	92	Создание обработки #92: Антракол - груша, 16 га, норма 1.5 кг/га	2026-05-27 08:21:36.235155
147	362	OUT	0.300	8.500	TREATMENT	82	Создание обработки #82: Кораген - капуста, 1.5 га, норма 0.2 л/га	2026-05-20 05:01:30.669398
148	438	OUT	10.000	0.000	TREATMENT	83	Создание обработки #83: Спрут Экстра - другое, 2 га, норма 5 л/га	2026-05-21 07:02:09.980604
150	422	IN	9.950	10.000	MANUAL_IN	\N	Ручной приход: +9.95 л	2026-05-21 11:40:44.54402
149	422	OUT	4.950	0.050	TREATMENT	84	Создание обработки #84: Стомп Профессионал - другое, 1.5 га, норма 3.3 л/га	2026-05-21 09:10:34.781533
151	450	IN	20.000	20.000	MANUAL_IN	\N	Начальный остаток при создании: 20 л	2026-05-21 11:42:18.46177
30	416	IN	7.000	1.650	MANUAL_IN	\N	Ручной приход: +7 л	2026-05-16 14:13:42.283947
152	416	OUT	1.600	38.450	TREATMENT	85	Создание обработки #85: Пирамин Турбо - лук, 4 га, норма 0.4 л/га	2026-05-21 12:59:36.70713
145	402	OUT	1.400	6.390	TREATMENT	81	Создание обработки #81: Эфория - черешня, 3.5 га, норма 0.4 л/га	2026-05-19 09:16:03.153752
153	430	OUT	0.600	9.400	TREATMENT	85	Создание обработки #85: Базагран - лук, 4 га, норма 0.15 л/га	2026-05-21 12:59:36.744873
154	385	OUT	0.400	9.600	TREATMENT	86	Создание обработки #86: Луна Транквилити - яблоко, 2 га, норма 0.2 л/га	2026-05-22 09:33:07.719966
155	385	IN	0.400	10.000	MANUAL_IN	\N	Удаление обработки #86: Луна Транквилити - яблоко, 2 га, норма 0.2 л/га	2026-05-22 09:35:36.502818
157	452	IN	40.000	40.000	MANUAL_IN	\N	Начальный остаток при создании: 40 л	2026-05-22 13:27:36.18594
158	452	OUT	20.000	20.000	TREATMENT	87	Создание обработки #87: Тотал 480 - другое, 4 га, норма 5 л/га	2026-05-22 13:28:28.36334
159	422	OUT	9.990	0.010	TREATMENT	88	Создание обработки #88: Стомп Профессионал - другое, 3 га, норма 3.33 л/га	2026-05-23 10:19:21.155936
143	402	OUT	0.160	7.790	TREATMENT	80	Создание обработки #80: Эфория - слива, 0.4 га, норма 0.4 л/га	2026-05-19 09:11:53.999876
160	422	IN	9.990	10.000	MANUAL_IN	\N	Удаление обработки #88: Стомп Профессионал - другое, 3 га, норма 3.33 л/га	2026-05-23 11:21:25.428
170	397	OUT	8.000	2.000	TREATMENT	92	Создание обработки #92: Текнофит pH - груша, 16 га, норма 0.5 л/га	2026-05-27 08:21:36.273096
165	402	OUT	1.600	4.790	TREATMENT	91	Создание обработки #91: Эфория - яблоко, 4 га, норма 0.4 л/га	2026-05-27 06:34:00.340657
162	445	IN	20.000	25.000	MANUAL_IN	\N	Ручной приход: +20 л	2026-05-26 09:12:30.929129
163	445	OUT	8.000	17.000	TREATMENT	90	Создание обработки #90: Фюзилад Форте - лук, 4 га, норма 2 л/га	2026-05-26 09:13:09.286915
164	385	OUT	4.000	6.000	TREATMENT	91	Создание обработки #91: Луна Транквилити - яблоко, 4 га, норма 1 л/га	2026-05-27 06:34:00.319763
161	422	OUT	6.600	3.400	TREATMENT	89	Создание обработки #89: Стомп Профессионал - другое, 2 га, норма 3.3 л/га	2026-05-23 11:21:56.101306
31	416	OUT	1.600	0.050	TREATMENT	77	Создание обработки #77: Пирамин Турбо - лук, 4 га, норма 0.4 л/га	2026-05-16 14:14:44.088133
146	403	OUT	0.700	11.020	TREATMENT	81	Создание обработки #81: Дискор - черешня, 3.5 га, норма 0.2 л/га	2026-05-19 09:16:03.185001
166	405	OUT	2.000	6.000	TREATMENT	91	Создание обработки #91: AMINOMAX 10 - яблоко, 4 га, норма 0.5 л/га	2026-05-27 06:34:00.381654
171	438	IN	20.000	20.000	MANUAL_IN	\N	Ручной приход: +20 л	2026-05-28 05:00:03.013214
172	453	IN	10.000	10.000	MANUAL_IN	\N	Начальный остаток при создании: 10 кг	2026-05-31 11:19:06.50368
173	405	OUT	6.000	0.000	TREATMENT	93	Создание обработки #93: AMINOMAX 10 - груша, 12 га, норма 0.5 л/га	2026-05-31 11:21:30.642972
174	405	IN	6.000	6.000	MANUAL_IN	\N	Удаление обработки #93: AMINOMAX 10 - груша, 12 га, норма 0.5 л/га	2026-05-31 11:22:31.047837
175	405	OUT	6.000	0.000	TREATMENT	94	Создание обработки #94: AMINOMAX 10 - груша, 12 га, норма 0.5 л/га	2026-05-31 11:23:55.895207
176	405	IN	36.000	36.000	MANUAL_IN	\N	Ручной приход: +36 л	2026-06-02 08:46:17.546613
177	430	OUT	0.600	8.800	TREATMENT	95	Создание обработки #95: Базагран - лук, 4 га, норма 0.15 л/га	2026-06-02 09:50:26.762303
178	440	OUT	0.200	6.800	TREATMENT	95	Создание обработки #95: Акзифор - лук, 4 га, норма 0.05 л/га	2026-06-02 09:50:26.78437
211	405	OUT	2.000	27.010	TREATMENT	103	Создание обработки #103: AMINOMAX 10 - лук, 4 га, норма 0.5 л/га	2026-06-05 06:29:22.478432
180	440	OUT	0.200	6.600	TREATMENT	96	Создание обработки #96: Акзифор - лук, 4 га, норма 0.05 л/га	2026-06-02 10:02:18.288365
181	430	IN	0.600	8.800	MANUAL_IN	\N	Удаление обработки #96: Базагран - лук, 4 га, норма 0.15 л/га	2026-06-02 10:02:34.881796
182	440	IN	0.200	6.800	MANUAL_IN	\N	Удаление обработки #96: Акзифор - лук, 4 га, норма 0.05 л/га	2026-06-02 10:02:34.901374
169	389	OUT	4.800	1.200	TREATMENT	92	Создание обработки #92: Авант - груша, 16 га, норма 0.3 л/га	2026-05-27 08:21:36.253261
183	389	OUT	1.200	0.000	MANUAL_ADJUST	\N	Корректировка остатка: 1.2 → 0 л	2026-06-02 10:05:56.042391
184	366	OUT	0.225	2.275	TREATMENT	97	Создание обработки #97: Фаскорд - капуста, 1.5 га, норма 0.15 л/га	2026-06-02 10:50:21.392238
185	397	OUT	0.150	1.850	TREATMENT	97	Создание обработки #97: Текнофит pH - капуста, 1.5 га, норма 0.1 л/га	2026-06-02 10:50:21.407633
186	405	OUT	0.990	35.010	TREATMENT	97	Создание обработки #97: AMINOMAX 10 - капуста, 1.5 га, норма 0.66 л/га	2026-06-02 10:50:21.422807
187	431	OUT	1.500	0.500	TREATMENT	97	Создание обработки #97: Альверде - капуста, 1.5 га, норма 1 л/га	2026-06-02 10:50:21.438647
188	450	OUT	4.500	15.500	TREATMENT	98	Создание обработки #98: Таргет Супер - свекла, 1.5 га, норма 3 л/га	2026-06-03 06:39:30.080665
189	376	OUT	2.000	25.000	TREATMENT	99	Создание обработки #99: Раёк - яблоко, 10 га, норма 0.2 л/га	2026-06-03 06:55:41.120235
210	362	OUT	2.400	6.100	TREATMENT	102	Создание обработки #102: Кораген - яблоко, 12 га, норма 0.2 л/га	2026-06-04 06:33:18.735204
191	362	OUT	2.000	6.500	TREATMENT	99	Создание обработки #99: Кораген - яблоко, 10 га, норма 0.2 л/га	2026-06-03 06:55:41.158918
192	411	OUT	40.000	60.000	TREATMENT	99	Создание обработки #99: Нитрат кальция - яблоко, 10 га, норма 4 кг/га	2026-06-03 06:55:41.175896
193	453	OUT	4.995	5.005	TREATMENT	100	Создание обработки #100: Молбузин - картофель, 6.66 га, норма 0.75 кг/га	2026-06-03 14:02:59.564991
194	376	IN	2.000	27.000	MANUAL_IN	\N	Удаление обработки #99: Раёк - яблоко, 10 га, норма 0.2 л/га	2026-06-04 04:45:36.373046
195	405	IN	5.000	35.010	MANUAL_IN	\N	Удаление обработки #99: AMINOMAX 10 - яблоко, 10 га, норма 0.5 л/га	2026-06-04 04:45:36.39398
196	362	IN	2.000	8.500	MANUAL_IN	\N	Удаление обработки #99: Кораген - яблоко, 10 га, норма 0.2 л/га	2026-06-04 04:45:36.415912
197	411	IN	40.000	100.000	MANUAL_IN	\N	Удаление обработки #99: Нитрат кальция - яблоко, 10 га, норма 4 кг/га	2026-06-04 04:45:36.435249
198	397	IN	10.000	11.850	MANUAL_IN	\N	Ручной приход: +10 л	2026-06-04 04:48:52.890384
199	376	OUT	2.000	25.000	TREATMENT	101	Создание обработки #101: Раёк - яблоко, 10 га, норма 0.2 л/га	2026-06-04 04:52:55.377313
200	397	OUT	5.000	6.850	TREATMENT	101	Создание обработки #101: Текнофит pH - яблоко, 10 га, норма 0.5 л/га	2026-06-04 04:52:55.392316
220	397	OUT	8.000	7.700	TREATMENT	107	Создание обработки #107: Текнофит pH - груша, 16 га, норма 0.5 л/га	2026-06-06 13:50:08.225969
213	405	OUT	0.500	26.510	TREATMENT	105	Создание обработки #105: AMINOMAX 10 - капуста, 1 га, норма 0.5 л/га	2026-06-05 13:48:21.588183
202	362	OUT	2.000	6.500	TREATMENT	101	Создание обработки #101: Кораген - яблоко, 10 га, норма 0.2 л/га	2026-06-04 04:52:55.431156
203	376	IN	2.000	27.000	MANUAL_IN	\N	Удаление обработки #101: Раёк - яблоко, 10 га, норма 0.2 л/га	2026-06-04 06:25:24.171305
204	397	IN	5.000	11.850	MANUAL_IN	\N	Удаление обработки #101: Текнофит pH - яблоко, 10 га, норма 0.5 л/га	2026-06-04 06:25:24.191725
205	405	IN	5.000	35.010	MANUAL_IN	\N	Удаление обработки #101: AMINOMAX 10 - яблоко, 10 га, норма 0.5 л/га	2026-06-04 06:25:24.203745
216	417	IN	5.000	5.000	MANUAL_IN	\N	Ручной приход: +5 л	2026-06-06 13:40:38.352937
217	397	IN	10.000	15.700	MANUAL_IN	\N	Ручной приход: +10 л	2026-06-06 13:48:34.773438
206	362	IN	2.000	8.500	MANUAL_IN	\N	Удаление обработки #101: Кораген - яблоко, 10 га, норма 0.2 л/га	2026-06-04 06:25:24.226841
207	376	OUT	2.400	24.600	TREATMENT	102	Создание обработки #102: Раёк - яблоко, 12 га, норма 0.2 л/га	2026-06-04 06:33:18.672921
208	397	OUT	6.000	5.850	TREATMENT	102	Создание обработки #102: Текнофит pH - яблоко, 12 га, норма 0.5 л/га	2026-06-04 06:33:18.690402
214	368	OUT	0.990	1.010	TREATMENT	106	Создание обработки #106: Волиам Тарго - капуста, 1.5 га, норма 0.66 л/га	2026-06-05 14:01:00.335569
212	452	OUT	6.000	14.000	TREATMENT	104	Создание обработки #104: Тотал 480 - другое, 2 га, норма 3 л/га	2026-06-05 09:28:05.486226
201	405	OUT	5.000	30.010	TREATMENT	101	Создание обработки #101: AMINOMAX 10 - яблоко, 10 га, норма 0.5 л/га	2026-06-04 04:52:55.409078
209	405	OUT	6.000	29.010	TREATMENT	102	Создание обработки #102: AMINOMAX 10 - яблоко, 12 га, норма 0.5 л/га	2026-06-04 06:33:18.706114
221	405	OUT	8.000	18.510	TREATMENT	107	Создание обработки #107: AMINOMAX 10 - груша, 16 га, норма 0.5 л/га	2026-06-06 13:50:08.259899
219	375	OUT	12.800	3.200	TREATMENT	107	Создание обработки #107: Белис - груша, 16 га, норма 0.8 кг/га	2026-06-06 13:50:08.194505
218	364	OUT	4.800	5.200	TREATMENT	107	Создание обработки #107: Молния Дуо - груша, 16 га, норма 0.3 л/га	2026-06-06 13:50:08.163003
179	430	OUT	0.600	8.200	TREATMENT	96	Создание обработки #96: Базагран - лук, 4 га, норма 0.15 л/га	2026-06-02 10:02:18.244239
190	405	OUT	5.000	30.010	TREATMENT	99	Создание обработки #99: AMINOMAX 10 - яблоко, 10 га, норма 0.5 л/га	2026-06-03 06:55:41.136989
222	417	OUT	2.000	3.000	TREATMENT	108	Создание обработки #108: Гезагард - морковь, 1 га, норма 2 л/га	2026-06-06 13:53:43.899315
223	447	OUT	0.500	4.500	TREATMENT	108	Создание обработки #108: Рейсер - морковь, 1 га, норма 0.5 л/га	2026-06-06 13:53:43.915169
224	368	IN	0.990	2.000	MANUAL_IN	\N	Удаление обработки #106: Волиам Тарго - капуста, 1.5 га, норма 0.66 л/га	2026-06-09 12:53:48.188649
225	397	IN	0.150	7.850	MANUAL_IN	\N	Удаление обработки #106: Текнофит pH - капуста, 1.5 га, норма 0.1 л/га	2026-06-09 12:53:48.233857
226	357	OUT	0.990	14.010	TREATMENT	109	Создание обработки #109: Актелик - капуста, 1.5 га, норма 0.66 л/га	2026-06-09 12:56:03.408094
227	368	OUT	0.750	1.250	TREATMENT	109	Создание обработки #109: Волиам Тарго - капуста, 1.5 га, норма 0.5 л/га	2026-06-09 12:56:03.425952
265	364	OUT	0.120	5.080	TREATMENT	121	Создание обработки #121: Молния Дуо - слива, 0.4 га, норма 0.3 л/га	2026-06-23 14:58:11.7051
230	402	OUT	0.225	4.565	TREATMENT	111	Создание обработки #111: Эфория - капуста, 1.5 га, норма 0.15 л/га	2026-06-12 08:17:51.74964
231	362	OUT	0.300	5.800	TREATMENT	111	Создание обработки #111: Кораген - капуста, 1.5 га, норма 0.2 л/га	2026-06-12 08:17:51.801863
268	387	OUT	0.086	0.214	TREATMENT	122	Создание обработки #122: Эскудо - томаты, 4.3 га, норма 0.02 кг/га	2026-06-24 14:39:37.964438
255	357	OUT	1.000	13.010	TREATMENT	118	Создание обработки #118: Актелик - груша, 2 га, норма 0.5 л/га	2026-06-20 09:45:47.671912
234	418	OUT	2.250	6.750	TREATMENT	113	Создание обработки #113: Дуал Голд - свекла, 1.5 га, норма 1.5 л/га	2026-06-18 08:02:13.82671
235	417	OUT	1.200	1.800	TREATMENT	114	Создание обработки #114: Гезагард - морковь, 1.2 га, норма 1 л/га	2026-06-18 12:48:25.26944
236	447	OUT	0.120	4.380	TREATMENT	114	Создание обработки #114: Рейсер - морковь, 1.2 га, норма 0.1 л/га	2026-06-18 12:48:25.287401
237	453	OUT	0.180	4.825	TREATMENT	114	Создание обработки #114: Молбузин - морковь, 1.2 га, норма 0.15 л/га	2026-06-18 12:48:25.306424
238	417	IN	1.200	3.000	MANUAL_IN	\N	Удаление обработки #114: Гезагард - морковь, 1.2 га, норма 1 л/га	2026-06-18 12:48:43.593012
239	447	IN	0.120	4.500	MANUAL_IN	\N	Удаление обработки #114: Рейсер - морковь, 1.2 га, норма 0.1 л/га	2026-06-18 12:48:43.607014
240	453	IN	0.180	5.005	MANUAL_IN	\N	Удаление обработки #114: Молбузин - морковь, 1.2 га, норма 0.15 л/га	2026-06-18 12:48:43.621291
241	417	OUT	1.300	1.700	TREATMENT	115	Создание обработки #115: Гезагард - морковь, 1.3 га, норма 1 л/га	2026-06-18 12:49:15.666934
242	447	OUT	0.130	4.370	TREATMENT	115	Создание обработки #115: Рейсер - морковь, 1.3 га, норма 0.1 л/га	2026-06-18 12:49:15.682487
243	453	OUT	0.195	4.810	TREATMENT	115	Создание обработки #115: Молбузин - морковь, 1.3 га, норма 0.15 л/га	2026-06-18 12:49:15.698993
244	417	IN	1.300	3.000	MANUAL_IN	\N	Удаление обработки #115: Гезагард - морковь, 1.3 га, норма 1 л/га	2026-06-18 12:49:31.005904
245	447	IN	0.130	4.500	MANUAL_IN	\N	Удаление обработки #115: Рейсер - морковь, 1.3 га, норма 0.1 л/га	2026-06-18 12:49:31.029285
246	453	IN	0.195	5.005	MANUAL_IN	\N	Удаление обработки #115: Молбузин - морковь, 1.3 га, норма 0.15 л/га	2026-06-18 12:49:31.0463
256	432	OUT	2.000	8.000	TREATMENT	118	Создание обработки #118: Шанситек - груша, 2 га, норма 1 л/га	2026-06-20 09:45:47.687349
257	425	OUT	2.250	5.200	TREATMENT	119	Создание обработки #119: Митрон - яблоко, 1.5 га, норма 1.5 л/га	2026-06-20 09:51:04.556629
248	418	OUT	2.250	4.500	TREATMENT	116	Создание обработки #116: Дуал Голд - морковь, 1.5 га, норма 1.5 л/га	2026-06-19 09:07:54.042626
249	416	IN	3.000	35.450	MANUAL_IN	\N	Удаление обработки #116: Пирамин Турбо - морковь, 1.5 га, норма 2 л/га	2026-06-19 13:16:41.725802
228	430	OUT	0.600	8.200	TREATMENT	110	Создание обработки #110: Базагран - лук, 4 га, норма 0.15 л/га	2026-06-11 11:00:23.161071
263	430	OUT	0.600	7.600	TREATMENT	120	Создание обработки #120: Базагран - лук, 4 га, норма 0.15 л/га	2026-06-20 11:01:39.741678
250	418	IN	2.250	6.750	MANUAL_IN	\N	Удаление обработки #116: Дуал Голд - морковь, 1.5 га, норма 1.5 л/га	2026-06-19 13:16:41.802932
251	417	OUT	1.500	1.500	TREATMENT	117	Создание обработки #117: Гезагард - морковь, 1.5 га, норма 1 л/га	2026-06-19 13:17:54.57091
252	447	OUT	0.150	4.350	TREATMENT	117	Создание обработки #117: Рейсер - морковь, 1.5 га, норма 0.1 л/га	2026-06-19 13:17:54.58825
253	453	OUT	0.225	4.780	TREATMENT	117	Создание обработки #117: Молбузин - морковь, 1.5 га, норма 0.15 л/га	2026-06-19 13:17:54.604837
254	385	IN	20.000	26.000	MANUAL_IN	\N	Ручной приход: +20 л	2026-06-20 08:01:47.700127
258	442	OUT	3.000	9.500	TREATMENT	119	Создание обработки #119: Бетанал максПро - яблоко, 1.5 га, норма 2 л/га	2026-06-20 09:51:04.573098
259	425	IN	2.250	7.450	MANUAL_IN	\N	Удаление обработки #119: Митрон - яблоко, 1.5 га, норма 1.5 л/га	2026-06-20 09:51:34.293387
260	442	IN	3.000	12.500	MANUAL_IN	\N	Удаление обработки #119: Бетанал максПро - яблоко, 1.5 га, норма 2 л/га	2026-06-20 09:51:34.309527
261	425	OUT	2.250	5.200	TREATMENT	119	Создание обработки #119: Митрон - свекла, 1.5 га, норма 1.5 л/га	2026-06-20 09:51:34.343304
262	442	OUT	3.000	9.500	TREATMENT	119	Создание обработки #119: Бетанал максПро - свекла, 1.5 га, норма 2 л/га	2026-06-20 09:51:34.358598
233	416	OUT	3.000	35.450	TREATMENT	113	Создание обработки #113: Пирамин Турбо - свекла, 1.5 га, норма 2 л/га	2026-06-18 08:02:13.781971
264	440	OUT	0.600	5.800	TREATMENT	120	Создание обработки #120: Акзифор - лук, 4 га, норма 0.15 л/га	2026-06-20 11:01:39.778286
247	416	OUT	3.000	32.450	TREATMENT	116	Создание обработки #116: Пирамин Турбо - морковь, 1.5 га, норма 2 л/га	2026-06-19 09:07:53.994809
266	375	OUT	0.320	2.880	TREATMENT	121	Создание обработки #121: Белис - слива, 0.4 га, норма 0.8 кг/га	2026-06-23 14:58:11.723654
267	405	OUT	0.200	16.310	TREATMENT	121	Создание обработки #121: AMINOMAX 10 - слива, 0.4 га, норма 0.5 л/га	2026-06-23 14:58:11.752667
232	405	OUT	2.000	16.510	TREATMENT	112	Создание обработки #112: AMINOMAX 10 - лук, 4 га, норма 0.5 л/га	2026-06-16 09:31:47.736997
229	440	OUT	0.400	6.400	TREATMENT	110	Создание обработки #110: Акзифор - лук, 4 га, норма 0.1 л/га	2026-06-11 11:00:23.195779
314	448	OUT	0.750	0.170	TREATMENT	132	Создание обработки #132: Даш - капуста, 1.5 га, норма 0.5 л/га	2026-07-02 08:38:01.211469
298	439	OUT	0.900	7.100	TREATMENT	126	Создание обработки #126: Квикстеп - свекла, 1.5 га, норма 0.6 л/га	2026-07-02 07:46:50.131394
271	454	IN	20.000	20.000	MANUAL_IN	\N	Начальный остаток при создании: 20 л	2026-06-25 11:20:17.737499
272	455	IN	24.000	24.000	MANUAL_IN	\N	Начальный остаток при создании: 24 л	2026-06-25 11:26:49.839092
273	456	IN	0.060	0.060	MANUAL_IN	\N	Начальный остаток при создании: 0.06 кг	2026-06-26 08:03:36.937572
274	425	OUT	1.500	3.700	TREATMENT	123	Создание обработки #123: Митрон - свекла, 1.5 га, норма 1 л/га	2026-06-26 08:18:05.699552
275	427	OUT	1.200	8.800	TREATMENT	123	Создание обработки #123: Бельведер Форте - свекла, 1.5 га, норма 0.8 л/га	2026-06-26 08:18:05.717647
276	456	OUT	0.045	0.015	TREATMENT	123	Создание обработки #123: Кондор - свекла, 1.5 га, норма 0.03 кг/га	2026-06-26 08:18:05.730752
277	397	OUT	7.850	0.000	MANUAL_ADJUST	\N	Корректировка остатка: 7.85 → 0 л	2026-06-27 06:16:47.875729
215	397	OUT	0.150	5.700	TREATMENT	106	Создание обработки #106: Текнофит pH - капуста, 1.5 га, норма 0.1 л/га	2026-06-05 14:01:00.352847
302	403	OUT	2.400	8.620	TREATMENT	127	Создание обработки #127: Дискор - яблоко, 12 га, норма 0.2 л/га	2026-07-02 08:01:35.758862
279	440	OUT	0.800	5.000	TREATMENT	124	Создание обработки #124: Акзифор - лук, 4 га, норма 0.2 л/га	2026-06-27 11:46:58.001673
280	457	IN	10.000	10.000	MANUAL_IN	\N	Начальный остаток при создании: 10 кг	2026-06-30 08:14:09.860594
281	457	IN	20.000	30.000	MANUAL_IN	\N	Ручной приход: +20 кг	2026-07-01 04:59:25.206413
282	458	IN	10.000	10.000	MANUAL_IN	\N	Начальный остаток при создании: 10 л	2026-07-02 07:31:00.765158
283	417	OUT	1.500	0.000	TREATMENT	125	Создание обработки #125: Гезагард - морковь, 1 га, норма 1.5 л/га	2026-07-02 07:32:43.123254
270	453	OUT	3.010	1.770	TREATMENT	122	Создание обработки #122: Молбузин - томаты, 4.3 га, норма 0.7 кг/га	2026-06-24 14:39:38.008041
285	453	OUT	0.250	1.520	TREATMENT	125	Создание обработки #125: Молбузин - морковь, 1 га, норма 0.25 кг/га	2026-07-02 07:32:43.166545
313	402	OUT	0.450	4.115	TREATMENT	132	Создание обработки #132: Эфория - капуста, 1.5 га, норма 0.3 л/га	2026-07-02 08:38:01.16585
286	458	OUT	0.300	9.700	TREATMENT	125	Создание обработки #125: PICO-800 - морковь, 1 га, норма 0.3 л/га	2026-07-02 07:32:43.189275
287	456	IN	0.540	0.555	MANUAL_IN	\N	Ручной приход: +0.54 кг	2026-07-02 07:46:07.002609
299	456	OUT	0.045	0.510	TREATMENT	126	Создание обработки #126: Кондор - свекла, 1.5 га, норма 0.03 кг/га	2026-07-02 07:46:50.142165
290	439	OUT	0.900	7.100	TREATMENT	126	Создание обработки #126: Квикстеп - свекла, 1.5 га, норма 0.6 л/га	2026-07-02 07:46:31.063654
291	456	OUT	0.045	0.510	TREATMENT	126	Создание обработки #126: Кондор - свекла, 1.5 га, норма 0.03 кг/га	2026-07-02 07:46:31.075597
292	425	IN	1.470	3.700	MANUAL_IN	\N	Удаление обработки #126: Митрон - свекла, 1.5 га, норма 0.98 л/га	2026-07-02 07:46:49.991522
300	364	OUT	4.800	0.280	TREATMENT	127	Создание обработки #127: Молния Дуо - яблоко, 12 га, норма 0.4 л/га	2026-07-02 08:01:35.713949
293	427	IN	1.200	8.800	MANUAL_IN	\N	Удаление обработки #126: Бельведер Форте - свекла, 1.5 га, норма 0.8 л/га	2026-07-02 07:46:50.00967
301	385	OUT	14.400	11.600	TREATMENT	127	Создание обработки #127: Луна Транквилити - яблоко, 12 га, норма 1.2 л/га	2026-07-02 08:01:35.739975
294	439	IN	0.900	8.000	MANUAL_IN	\N	Удаление обработки #126: Квикстеп - свекла, 1.5 га, норма 0.6 л/га	2026-07-02 07:46:50.027937
295	456	IN	0.045	0.555	MANUAL_IN	\N	Удаление обработки #126: Кондор - свекла, 1.5 га, норма 0.03 кг/га	2026-07-02 07:46:50.039833
296	425	OUT	1.500	2.200	TREATMENT	126	Создание обработки #126: Митрон - свекла, 1.5 га, норма 1 л/га	2026-07-02 07:46:50.093045
288	425	OUT	1.470	2.230	TREATMENT	126	Создание обработки #126: Митрон - свекла, 1.5 га, норма 0.98 л/га	2026-07-02 07:46:31.031267
289	427	OUT	1.200	7.600	TREATMENT	126	Создание обработки #126: Бельведер Форте - свекла, 1.5 га, норма 0.8 л/га	2026-07-02 07:46:31.048818
297	427	OUT	1.200	7.600	TREATMENT	126	Создание обработки #126: Бельведер Форте - свекла, 1.5 га, норма 0.8 л/га	2026-07-02 07:46:50.111148
278	430	OUT	0.600	7.000	TREATMENT	124	Создание обработки #124: Базагран - лук, 4 га, норма 0.15 л/га	2026-06-27 11:46:57.966136
303	378	OUT	10.000	0.000	TREATMENT	128	Создание обработки #128: Карамба - груша, 8 га, норма 1.25 л/га	2026-07-02 08:13:22.849198
304	404	OUT	1.600	18.400	TREATMENT	128	Создание обработки #128: Скорошанс - груша, 8 га, норма 0.2 л/га	2026-07-02 08:13:22.86983
305	404	OUT	3.200	15.200	TREATMENT	129	Создание обработки #129: Скорошанс - груша, 8 га, норма 0.4 л/га	2026-07-02 08:15:30.085134
306	437	OUT	1.200	8.800	TREATMENT	129	Создание обработки #129: Тиамакс - груша, 8 га, норма 0.15 л/га	2026-07-02 08:15:30.101297
307	367	OUT	0.129	2.871	TREATMENT	130	Создание обработки #130: Агролан - томаты, 4.3 га, норма 0.03 л/га	2026-07-02 08:22:13.684403
308	457	OUT	10.750	19.250	TREATMENT	130	Создание обработки #130: Метамил - томаты, 4.3 га, норма 2.5 кг/га	2026-07-02 08:22:13.70165
309	458	OUT	1.290	8.410	TREATMENT	130	Создание обработки #130: PICO-800 - томаты, 4.3 га, норма 0.3 л/га	2026-07-02 08:22:13.719792
310	459	IN	5.000	5.000	MANUAL_IN	\N	Начальный остаток при создании: 5 л	2026-07-02 08:24:02.946698
311	421	OUT	2.000	22.000	TREATMENT	131	Создание обработки #131: Боксер - лук, 4 га, норма 0.5 л/га	2026-07-02 08:24:31.147463
312	459	OUT	2.000	3.000	TREATMENT	131	Создание обработки #131: Бандуро - лук, 4 га, норма 0.5 л/га	2026-07-02 08:24:31.163984
284	447	OUT	0.200	4.150	TREATMENT	125	Создание обработки #125: Рейсер - морковь, 1 га, норма 0.2 л/га	2026-07-02 07:32:43.142593
269	448	OUT	2.580	0.920	TREATMENT	122	Создание обработки #122: Даш - томаты, 4.3 га, норма 0.6 л/га	2026-06-24 14:39:37.979711
315	413	OUT	0.300	0.700	TREATMENT	133	Создание обработки #133: Актара - капуста, 1 га, норма 0.3 кг/га	2026-07-02 09:03:17.726247
316	458	OUT	0.300	8.110	TREATMENT	133	Создание обработки #133: PICO-800 - капуста, 1 га, норма 0.3 л/га	2026-07-02 09:03:17.742601
317	385	IN	20.000	31.600	MANUAL_IN	\N	Ручной приход: +20 л	2026-07-02 10:57:33.808299
318	378	IN	10.000	10.000	MANUAL_IN	\N	Удаление обработки #128: Карамба - груша, 8 га, норма 1.25 л/га	2026-07-02 10:58:52.960374
319	404	IN	1.600	16.800	MANUAL_IN	\N	Удаление обработки #128: Скорошанс - груша, 8 га, норма 0.2 л/га	2026-07-02 10:58:52.974234
320	433	IN	3.040	6.040	MANUAL_IN	\N	Удаление обработки #128: Вирий - груша, 8 га, норма 0.38 л/га	2026-07-02 10:58:52.988742
321	404	IN	3.200	20.000	MANUAL_IN	\N	Удаление обработки #129: Скорошанс - груша, 8 га, норма 0.4 л/га	2026-07-02 10:58:54.515993
322	437	IN	1.200	10.000	MANUAL_IN	\N	Удаление обработки #129: Тиамакс - груша, 8 га, норма 0.15 л/га	2026-07-02 10:58:54.530161
335	405	OUT	1.500	14.810	TREATMENT	137	Создание обработки #137: AMINOMAX 10 - морковь, 1.5 га, норма 1 л/га	2026-07-02 11:15:04.972918
324	404	OUT	2.400	17.600	TREATMENT	134	Создание обработки #134: Скорошанс - груша, 12 га, норма 0.2 л/га	2026-07-02 11:01:25.25041
325	433	OUT	3.000	3.040	TREATMENT	134	Создание обработки #134: Вирий - груша, 12 га, норма 0.25 л/га	2026-07-02 11:01:25.264733
326	385	OUT	4.800	12.400	TREATMENT	135	Создание обработки #135: Луна Транквилити - груша, 4 га, норма 1.2 л/га	2026-07-02 11:02:12.414443
327	404	OUT	0.800	16.800	TREATMENT	135	Создание обработки #135: Скорошанс - груша, 4 га, норма 0.2 л/га	2026-07-02 11:02:12.436072
328	437	OUT	0.600	9.400	TREATMENT	135	Создание обработки #135: Тиамакс - груша, 4 га, норма 0.15 л/га	2026-07-02 11:02:12.451721
329	417	IN	1.500	1.500	MANUAL_IN	\N	Удаление обработки #125: Гезагард - морковь, 1 га, норма 1.5 л/га	2026-07-02 11:11:03.031434
330	447	IN	0.200	4.350	MANUAL_IN	\N	Удаление обработки #125: Рейсер - морковь, 1 га, норма 0.2 л/га	2026-07-02 11:11:03.045428
323	385	OUT	14.400	17.200	TREATMENT	134	Создание обработки #134: Луна Транквилити - груша, 12 га, норма 1.2 л/га	2026-07-02 11:01:25.230525
332	458	IN	0.300	8.410	MANUAL_IN	\N	Удаление обработки #125: PICO-800 - морковь, 1 га, норма 0.3 л/га	2026-07-02 11:11:03.086062
333	429	OUT	1.200	13.275	TREATMENT	136	Создание обработки #136: Нуфлон - морковь, 1 га, норма 1.2 л/га	2026-07-02 11:12:46.410889
334	439	OUT	0.800	6.300	TREATMENT	136	Создание обработки #136: Квикстеп - морковь, 1 га, норма 0.8 л/га	2026-07-02 11:12:46.42397
338	405	OUT	2.000	14.810	TREATMENT	138	Создание обработки #138: AMINOMAX 10 - лук, 4 га, норма 0.5 л/га	2026-07-04 07:00:36.836376
336	408	OUT	4.500	55.500	TREATMENT	137	Создание обработки #137: Магний сернокислый - морковь, 1.5 га, норма 3 кг/га	2026-07-02 11:15:05.0216
337	405	IN	2.000	16.810	MANUAL_IN	\N	Удаление обработки #112: AMINOMAX 10 - лук, 4 га, норма 0.5 л/га	2026-07-04 06:59:30.314384
345	457	OUT	8.000	11.250	TREATMENT	139	Создание обработки #139: Метамил - лук, 4 га, норма 2 кг/га	2026-07-04 09:55:05.185373
346	458	OUT	1.200	7.210	TREATMENT	139	Создание обработки #139: PICO-800 - лук, 4 га, норма 0.3 л/га	2026-07-04 09:55:05.199562
347	419	OUT	2.000	1.000	TREATMENT	140	Создание обработки #140: Султан - капуста, 1 га, норма 2 л/га	2026-07-05 07:20:18.677096
339	457	OUT	10.000	9.250	TREATMENT	138	Создание обработки #138: Метамил - лук, 4 га, норма 2.5 кг/га	2026-07-04 07:00:36.889554
340	458	OUT	1.200	7.210	TREATMENT	138	Создание обработки #138: PICO-800 - лук, 4 га, норма 0.3 л/га	2026-07-04 07:00:36.909176
341	405	IN	2.000	16.810	MANUAL_IN	\N	Удаление обработки #138: AMINOMAX 10 - лук, 4 га, норма 0.5 л/га	2026-07-04 09:53:38.856921
348	419	OUT	1.000	0.000	MANUAL_ADJUST	\N	Корректировка остатка: 1 → 0 л	2026-07-05 10:30:43.44316
344	405	OUT	2.000	14.810	TREATMENT	139	Создание обработки #139: AMINOMAX 10 - лук, 4 га, норма 0.5 л/га	2026-07-04 09:55:05.125058
342	457	IN	10.000	19.250	MANUAL_IN	\N	Удаление обработки #138: Метамил - лук, 4 га, норма 2.5 кг/га	2026-07-04 09:53:38.915096
343	458	IN	1.200	8.410	MANUAL_IN	\N	Удаление обработки #138: PICO-800 - лук, 4 га, норма 0.3 л/га	2026-07-04 09:53:38.931978
351	405	OUT	0.750	15.560	TREATMENT	141	Создание обработки #141: AMINOMAX 10 - морковь, 1.5 га, норма 0.5 л/га	2026-07-09 06:36:58.059552
349	405	IN	1.500	16.310	MANUAL_IN	\N	Удаление обработки #137: AMINOMAX 10 - морковь, 1.5 га, норма 1 л/га	2026-07-09 06:35:36.860277
352	408	OUT	4.500	55.500	TREATMENT	141	Создание обработки #141: Магний сернокислый - морковь, 1.5 га, норма 3 кг/га	2026-07-09 06:36:58.142379
353	445	OUT	3.000	14.000	TREATMENT	142	Создание обработки #142: Фюзилад Форте - свекла, 1.5 га, норма 2 л/га	2026-07-09 08:00:19.345524
354	387	OUT	0.087	0.127	TREATMENT	143	Создание обработки #143: Эскудо - томаты, 4.33 га, норма 0.02 кг/га	2026-07-10 07:17:36.141127
350	408	IN	4.500	60.000	MANUAL_IN	\N	Удаление обработки #137: Магний сернокислый - морковь, 1.5 га, норма 3 кг/га	2026-07-09 06:35:37.06869
358	453	IN	1.299	1.770	MANUAL_IN	\N	Удаление обработки #143: Молбузин - томаты, 4.33 га, норма 0.3 кг/га	2026-07-10 11:02:09.649636
356	458	OUT	1.299	5.911	TREATMENT	143	Создание обработки #143: PICO-800 - томаты, 4.33 га, норма 0.3 л/га	2026-07-10 07:17:36.203189
357	387	IN	0.087	0.214	MANUAL_IN	\N	Удаление обработки #143: Эскудо - томаты, 4.33 га, норма 0.02 кг/га	2026-07-10 11:02:09.59905
355	453	OUT	1.299	0.471	TREATMENT	143	Создание обработки #143: Молбузин - томаты, 4.33 га, норма 0.3 кг/га	2026-07-10 07:17:36.164693
360	387	OUT	0.090	0.124	TREATMENT	144	Создание обработки #144: Эскудо - томаты, 4.5 га, норма 0.02 кг/га	2026-07-10 11:03:15.489186
387	384	OUT	10.000	5.000	TREATMENT	149	Создание обработки #149: Ридомил Голд - лук, 4 га, норма 2.5 кг/га	2026-07-25 11:29:17.859754
376	404	IN	0.800	17.600	MANUAL_IN	\N	Удаление обработки #135: Скорошанс - груша, 4 га, норма 0.2 л/га	2026-07-25 11:26:44.564472
377	437	IN	0.600	10.000	MANUAL_IN	\N	Удаление обработки #135: Тиамакс - груша, 4 га, норма 0.15 л/га	2026-07-25 11:26:44.581812
378	385	IN	14.400	31.600	MANUAL_IN	\N	Удаление обработки #134: Луна Транквилити - груша, 12 га, норма 1.2 л/га	2026-07-25 11:26:47.0277
363	387	IN	0.090	0.214	MANUAL_IN	\N	Удаление обработки #144: Эскудо - томаты, 4.5 га, норма 0.02 кг/га	2026-07-10 11:03:25.660611
379	404	IN	2.400	20.000	MANUAL_IN	\N	Удаление обработки #134: Скорошанс - груша, 12 га, норма 0.2 л/га	2026-07-25 11:26:47.055322
380	433	IN	3.000	6.040	MANUAL_IN	\N	Удаление обработки #134: Вирий - груша, 12 га, норма 0.25 л/га	2026-07-25 11:26:47.073386
381	385	OUT	19.200	12.400	TREATMENT	148	Создание обработки #148: Луна Транквилити - груша, 16 га, норма 1.2 л/га	2026-07-25 11:27:38.20563
386	458	IN	1.000	5.860	MANUAL_IN	\N	Удаление обработки #147: PICO-800 - лук, 4 га, норма 0.25 л/га	2026-07-25 11:28:36.031121
366	387	OUT	0.090	0.124	TREATMENT	144	Создание обработки #144: Эскудо - томаты, 4.5 га, норма 0.02 кг/га	2026-07-10 11:03:25.936148
361	453	OUT	1.350	0.420	TREATMENT	144	Создание обработки #144: Молбузин - томаты, 4.5 га, норма 0.3 кг/га	2026-07-10 11:03:15.506829
364	453	IN	1.350	1.770	MANUAL_IN	\N	Удаление обработки #144: Молбузин - томаты, 4.5 га, норма 0.3 кг/га	2026-07-10 11:03:25.679184
367	453	OUT	1.350	0.420	TREATMENT	144	Создание обработки #144: Молбузин - томаты, 4.5 га, норма 0.3 кг/га	2026-07-10 11:03:25.953613
404	458	OUT	1.000	3.860	TREATMENT	154	Создание обработки #154: PICO-800 - лук, 4 га, норма 0.25 л/га	2026-08-02 08:38:44.617753
382	404	OUT	3.200	16.800	TREATMENT	148	Создание обработки #148: Скорошанс - груша, 16 га, норма 0.2 л/га	2026-07-25 11:27:38.237778
383	437	OUT	5.600	4.400	TREATMENT	148	Создание обработки #148: Тиамакс - груша, 16 га, норма 0.35 л/га	2026-07-25 11:27:38.253924
384	384	IN	8.000	15.000	MANUAL_IN	\N	Удаление обработки #147: Ридомил Голд - лук, 4 га, норма 2 кг/га	2026-07-25 11:28:35.955547
369	445	OUT	2.000	12.000	TREATMENT	145	Создание обработки #145: Фюзилад Форте - морковь, 1 га, норма 2 л/га	2026-07-12 08:10:40.175179
370	438	OUT	10.000	10.000	TREATMENT	146	Создание обработки #146: Спрут Экстра - другое, 2 га, норма 5 л/га	2026-07-12 09:08:44.433642
371	438	OUT	10.000	0.000	MANUAL_ADJUST	\N	Корректировка остатка: 10 → 0 л	2026-07-12 09:09:26.571657
372	384	OUT	8.000	7.000	TREATMENT	147	Создание обработки #147: Ридомил Голд - лук, 4 га, норма 2 кг/га	2026-07-25 08:18:45.423965
388	405	OUT	2.000	13.560	TREATMENT	149	Создание обработки #149: AMINOMAX 10 - лук, 4 га, норма 0.5 л/га	2026-07-25 11:29:17.876281
403	405	OUT	2.000	11.560	TREATMENT	154	Создание обработки #154: AMINOMAX 10 - лук, 4 га, норма 0.5 л/га	2026-08-02 08:38:44.524407
331	453	IN	0.250	1.770	MANUAL_IN	\N	Удаление обработки #125: Молбузин - морковь, 1 га, норма 0.25 кг/га	2026-07-02 11:11:03.06232
362	458	OUT	1.350	5.860	TREATMENT	144	Создание обработки #144: PICO-800 - томаты, 4.5 га, норма 0.3 л/га	2026-07-10 11:03:15.549863
365	458	IN	1.350	7.210	MANUAL_IN	\N	Удаление обработки #144: PICO-800 - томаты, 4.5 га, норма 0.3 л/га	2026-07-10 11:03:25.725946
392	370	OUT	2.000	4.000	TREATMENT	150	Создание обработки #150: Квадрис - яблоко, 1 га, норма 2 л/га	2026-07-25 12:34:26.025292
393	370	IN	2.000	6.000	MANUAL_IN	\N	Удаление обработки #150: Квадрис - яблоко, 1 га, норма 2 л/га	2026-07-25 12:34:51.019325
394	398	OUT	2.250	27.750	TREATMENT	151	Создание обработки #151: Бор - свекла, 1.5 га, норма 1.5 л/га	2026-07-26 09:38:25.469236
395	422	IN	10.000	13.400	MANUAL_IN	\N	Ручной приход: +10 л	2026-07-30 08:06:39.355388
396	452	OUT	10.000	4.000	MANUAL_ADJUST	\N	Корректировка остатка: 14 → 4 л	2026-07-30 08:07:18.883176
397	452	IN	10.000	14.000	MANUAL_IN	\N	Ручной приход: +10 л	2026-07-30 13:30:59.539264
368	458	OUT	1.350	5.860	TREATMENT	144	Создание обработки #144: PICO-800 - томаты, 4.5 га, норма 0.3 л/га	2026-07-10 11:03:26.00555
374	458	OUT	1.000	4.860	TREATMENT	147	Создание обработки #147: PICO-800 - лук, 4 га, норма 0.25 л/га	2026-07-25 08:18:45.532263
375	385	IN	4.800	17.200	MANUAL_IN	\N	Удаление обработки #135: Луна Транквилити - груша, 4 га, норма 1.2 л/га	2026-07-25 11:26:44.528865
389	458	OUT	1.000	4.860	TREATMENT	149	Создание обработки #149: PICO-800 - лук, 4 га, норма 0.25 л/га	2026-07-25 11:29:17.947367
373	405	OUT	2.000	13.560	TREATMENT	147	Создание обработки #147: AMINOMAX 10 - лук, 4 га, норма 0.5 л/га	2026-07-25 08:18:45.448765
398	452	IN	10.000	24.000	MANUAL_IN	\N	Ручной приход: +10 л	2026-07-30 13:32:09.283877
399	452	OUT	20.000	4.000	TREATMENT	152	Создание обработки #152: Тотал 480 - другое, 4 га, норма 5 л/га	2026-07-30 13:32:24.650522
400	411	OUT	12.000	88.000	TREATMENT	153	Создание обработки #153: Нитрат кальция - лук, 4 га, норма 3 кг/га	2026-07-31 09:04:36.652736
401	369	OUT	4.000	23.000	TREATMENT	154	Создание обработки #154: Интрада - лук, 4 га, норма 1 л/га	2026-08-02 08:38:44.488438
402	376	OUT	1.600	23.000	TREATMENT	154	Создание обработки #154: Раёк - лук, 4 га, норма 0.4 л/га	2026-08-02 08:38:44.507654
385	405	IN	2.000	15.560	MANUAL_IN	\N	Удаление обработки #147: AMINOMAX 10 - лук, 4 га, норма 0.5 л/га	2026-07-25 11:28:35.971476
405	411	OUT	36.000	52.000	TREATMENT	155	Создание обработки #155: Нитрат кальция - яблоко, 12 га, норма 3 кг/га	2026-08-02 08:40:31.340774
406	398	OUT	4.500	23.250	TREATMENT	156	Создание обработки #156: Бор - свекла, 1.5 га, норма 3 л/га	2026-08-04 09:44:35.194074
407	398	IN	4.500	27.750	MANUAL_IN	\N	Удаление обработки #156: Бор - свекла, 1.5 га, норма 3 л/га	2026-08-04 09:44:50.217473
408	398	OUT	4.500	23.250	TREATMENT	157	Создание обработки #157: Бор - свекла, 1.5 га, норма 3 л/га	2026-08-04 09:45:41.440911
409	398	IN	4.500	27.750	MANUAL_IN	\N	Удаление обработки #157: Бор - свекла, 1.5 га, норма 3 л/га	2026-08-04 09:46:05.457357
410	398	OUT	2.250	25.500	TREATMENT	158	Создание обработки #158: Бор - свекла, 1.5 га, норма 1.5 л/га	2026-08-04 09:46:19.577472
411	398	IN	2.250	27.750	MANUAL_IN	\N	Удаление обработки #158: Бор - свекла, 1.5 га, норма 1.5 л/га	2026-08-04 09:46:49.624553
412	398	OUT	4.500	23.250	TREATMENT	158	Создание обработки #158: Бор - свекла, 1.5 га, норма 3 л/га	2026-08-04 09:46:49.670653
413	398	IN	4.500	27.750	MANUAL_IN	\N	Удаление обработки #158: Бор - свекла, 1.5 га, норма 3 л/га	2026-08-04 09:47:17.414549
414	398	OUT	2.250	25.500	TREATMENT	158	Создание обработки #158: Бор - свекла, 1.5 га, норма 1.5 л/га	2026-08-04 09:47:17.46167
415	369	OUT	1.500	21.500	TREATMENT	159	Создание обработки #159: Интрада - свекла, 1.5 га, норма 1 л/га	2026-08-05 06:37:04.278616
416	376	OUT	0.600	22.400	TREATMENT	159	Создание обработки #159: Раёк - свекла, 1.5 га, норма 0.4 л/га	2026-08-05 06:37:04.297077
440	421	OUT	2.200	19.300	TREATMENT	168	Создание обработки #168: Боксер - лук, 2.2 га, норма 1 л/га	2026-08-25 13:24:32.688992
418	405	IN	0.750	12.310	MANUAL_IN	\N	Удаление обработки #141: AMINOMAX 10 - морковь, 1.5 га, норма 0.5 л/га	2026-08-06 13:48:41.578088
419	408	IN	4.500	60.000	MANUAL_IN	\N	Удаление обработки #141: Магний сернокислый - морковь, 1.5 га, норма 3 кг/га	2026-08-06 13:48:41.724214
420	411	IN	36.000	88.000	MANUAL_IN	\N	Удаление обработки #155: Нитрат кальция - яблоко, 12 га, норма 3 кг/га	2026-08-08 08:18:47.573458
421	417	OUT	1.500	0.000	TREATMENT	160	Создание обработки #160: Гезагард - морковь, 1 га, норма 1.5 л/га	2026-08-08 13:47:02.764808
422	421	OUT	0.500	21.500	TREATMENT	160	Создание обработки #160: Боксер - морковь, 1 га, норма 0.5 л/га	2026-08-08 13:47:02.782737
423	453	OUT	0.400	0.020	TREATMENT	160	Создание обработки #160: Молбузин - морковь, 1 га, норма 0.4 кг/га	2026-08-08 13:47:02.801089
424	411	OUT	60.000	28.000	TREATMENT	161	Создание обработки #161: Нитрат кальция - яблоко, 12 га, норма 5 кг/га	2026-08-11 13:17:43.134585
425	409	OUT	10.000	50.000	TREATMENT	162	Создание обработки #162: Монокалий фосфат - груша, 2 га, норма 5 кг/га	2026-08-11 13:20:09.436808
426	357	OUT	0.750	12.260	TREATMENT	163	Создание обработки #163: Актелик - капуста, 1.5 га, норма 0.5 л/га	2026-08-14 11:54:05.896765
359	458	IN	1.299	7.210	MANUAL_IN	\N	Удаление обработки #143: PICO-800 - томаты, 4.33 га, норма 0.3 л/га	2026-07-10 11:02:09.713927
428	455	OUT	0.990	23.010	TREATMENT	163	Создание обработки #163: Folcrop Stim - капуста, 1.5 га, норма 0.66 л/га	2026-08-14 11:54:05.970301
429	458	OUT	0.450	3.035	TREATMENT	163	Создание обработки #163: PICO-800 - капуста, 1.5 га, норма 0.3 л/га	2026-08-14 11:54:05.9877
427	402	OUT	0.450	3.665	TREATMENT	163	Создание обработки #163: Эфория - капуста, 1.5 га, норма 0.3 л/га	2026-08-14 11:54:05.913418
430	410	OUT	7.500	92.500	TREATMENT	164	Создание обработки #164: Сульфат калия - капуста, 1.5 га, норма 5 кг/га	2026-08-14 11:56:57.409843
431	371	OUT	1.500	3.500	TREATMENT	165	Создание обработки #165: Пропульс - свекла, 1.5 га, норма 1 л/га	2026-08-15 06:13:21.318215
432	422	OUT	3.740	9.660	TREATMENT	166	Создание обработки #166: Стомп Профессионал - лук, 2.2 га, норма 1.7 л/га	2026-08-22 07:56:01.017493
433	422	IN	3.740	13.400	MANUAL_IN	\N	Удаление обработки #166: Стомп Профессионал - лук, 2.2 га, норма 1.7 л/га	2026-08-23 06:44:42.362222
434	422	OUT	3.740	9.660	TREATMENT	166	Создание обработки #166: Стомп Профессионал - лук, 2.2 га, норма 1.7 л/га	2026-08-23 06:44:42.499371
435	445	IN	2.000	14.000	MANUAL_IN	\N	Удаление обработки #145: Фюзилад Форте - морковь, 1 га, норма 2 л/га	2026-08-23 06:45:12.916088
436	445	OUT	2.000	12.000	TREATMENT	145	Создание обработки #145: Фюзилад Форте - морковь, 1 га, норма 2 л/га	2026-08-23 06:45:13.027753
437	424	OUT	5.000	7.000	TREATMENT	167	Создание обработки #167: Реглон Форте - лук, 2 га, норма 2.5 л/га	2026-08-23 11:38:59.892089
438	424	IN	5.000	12.000	MANUAL_IN	\N	Удаление обработки #167: Реглон Форте - лук, 2 га, норма 2.5 л/га	2026-08-25 07:45:50.391407
439	424	OUT	5.000	7.000	TREATMENT	167	Создание обработки #167: Реглон Форте - лук, 2 га, норма 2.5 л/га	2026-08-25 07:45:50.461795
441	459	OUT	0.660	2.340	TREATMENT	168	Создание обработки #168: Бандуро - лук, 2.2 га, норма 0.3 л/га	2026-08-25 13:24:32.716608
442	421	OUT	2.200	17.100	TREATMENT	169	Создание обработки #169: Боксер - лук, 2.2 га, норма 1 л/га	2026-08-25 13:25:42.323155
443	459	OUT	0.880	1.460	TREATMENT	169	Создание обработки #169: Бандуро - лук, 2.2 га, норма 0.4 л/га	2026-08-25 13:25:42.340937
444	421	IN	2.200	19.300	MANUAL_IN	\N	Удаление обработки #168: Боксер - лук, 2.2 га, норма 1 л/га	2026-08-25 13:25:51.716074
445	459	IN	0.660	2.120	MANUAL_IN	\N	Удаление обработки #168: Бандуро - лук, 2.2 га, норма 0.3 л/га	2026-08-25 13:25:51.74634
446	421	OUT	2.200	17.100	TREATMENT	168	Создание обработки #168: Боксер - лук, 2.2 га, норма 1 л/га	2026-08-25 13:25:51.809013
447	459	OUT	0.660	1.460	TREATMENT	168	Создание обработки #168: Бандуро - лук, 2.2 га, норма 0.3 л/га	2026-08-25 13:25:51.832919
448	421	OUT	3.300	13.800	TREATMENT	170	Создание обработки #170: Боксер - яблоко, 2.2 га, норма 1.5 л/га	2026-08-25 13:26:52.514418
417	458	OUT	0.375	3.485	TREATMENT	159	Создание обработки #159: PICO-800 - свекла, 1.5 га, норма 0.25 л/га	2026-08-05 06:37:04.309686
450	421	IN	2.200	16.000	MANUAL_IN	\N	Удаление обработки #169: Боксер - лук, 2.2 га, норма 1 л/га	2026-08-25 13:27:57.712345
451	459	IN	0.880	1.240	MANUAL_IN	\N	Удаление обработки #169: Бандуро - лук, 2.2 га, норма 0.4 л/га	2026-08-25 13:27:57.733901
452	424	OUT	3.300	3.700	TREATMENT	171	Создание обработки #171: Реглон Форте - лук, 2.2 га, норма 1.5 л/га	2026-08-25 13:31:53.4181
453	421	IN	3.300	19.300	MANUAL_IN	\N	Удаление обработки #170: Боксер - яблоко, 2.2 га, норма 1.5 л/га	2026-08-26 07:08:50.516535
454	459	IN	1.100	2.340	MANUAL_IN	\N	Удаление обработки #170: Бандуро - яблоко, 2.2 га, норма 0.5 л/га	2026-08-26 07:08:50.560644
456	459	OUT	1.100	1.240	TREATMENT	170	Создание обработки #170: Бандуро - лук, 2.2 га, норма 0.5 л/га	2026-08-26 07:08:50.688186
460	459	OUT	1.100	1.240	TREATMENT	170	Создание обработки #170: Бандуро - лук, 2.2 га, норма 0.5 л/га	2026-08-26 07:09:39.047033
455	421	OUT	3.300	16.000	TREATMENT	170	Создание обработки #170: Боксер - лук, 2.2 га, норма 1.5 л/га	2026-08-26 07:08:50.651554
471	440	OUT	0.110	4.890	TREATMENT	174	Создание обработки #174: Акзифор - лук, 2.2 га, норма 0.05 л/га	2026-09-04 08:20:59.489451
472	446	IN	10.000	13.000	MANUAL_ADJUST	\N	Корректировка остатка: 3 → 13 л	2026-09-04 08:43:35.236157
473	461	IN	5.000	5.000	MANUAL_IN	\N	Начальный остаток при создании: 5 л	2026-09-04 08:45:18.500974
457	421	IN	3.300	19.300	MANUAL_IN	\N	Удаление обработки #170: Боксер - лук, 2.2 га, норма 1.5 л/га	2026-08-26 07:09:38.888465
458	459	IN	1.100	2.340	MANUAL_IN	\N	Удаление обработки #170: Бандуро - лук, 2.2 га, норма 0.5 л/га	2026-08-26 07:09:38.923739
474	403	IN	1.380	10.000	MANUAL_ADJUST	\N	Инвентаризация	2026-09-04 08:47:05.358307
475	404	OUT	1.800	15.000	MANUAL_ADJUST	\N	Корректировка остатка: 16.8 → 15 л	2026-09-04 08:47:30.57174
476	445	IN	6.500	18.500	MANUAL_ADJUST	\N	Корректировка остатка: 12 → 18.5 л	2026-09-04 08:48:06.886685
459	421	OUT	3.300	16.000	TREATMENT	170	Создание обработки #170: Боксер - лук, 2.2 га, норма 1.5 л/га	2026-08-26 07:09:39.01144
477	462	IN	10.000	10.000	MANUAL_IN	\N	Начальный остаток при создании: 10 л	2026-09-04 08:49:34.754874
478	401	IN	5.000	10.000	MANUAL_ADJUST	\N	Корректировка остатка: 5 → 10 л	2026-09-04 08:51:05.338848
479	385	OUT	2.400	10.000	MANUAL_ADJUST	\N	Корректировка остатка: 12.4 → 10 л	2026-09-04 08:52:59.599098
461	357	OUT	0.750	11.510	TREATMENT	172	Создание обработки #172: Актелик - капуста, 1.5 га, норма 0.5 л/га	2026-08-27 10:45:52.712387
462	362	OUT	0.300	5.500	TREATMENT	172	Создание обработки #172: Кораген - капуста, 1.5 га, норма 0.2 л/га	2026-08-27 10:45:52.740834
463	455	OUT	0.750	22.260	TREATMENT	172	Создание обработки #172: Folcrop Stim - капуста, 1.5 га, норма 0.5 л/га	2026-08-27 10:45:52.75922
467	421	IN	3.300	19.300	MANUAL_IN	\N	Удаление обработки #170: Боксер - лук, 2.2 га, норма 1.5 л/га	2026-08-28 04:59:35.653475
468	459	IN	1.100	2.340	MANUAL_IN	\N	Удаление обработки #170: Бандуро - лук, 2.2 га, норма 0.5 л/га	2026-08-28 04:59:35.678216
480	462	OUT	3.225	6.775	TREATMENT	175	Создание обработки #175: Фланобин - яблоко, 4.3 га, норма 0.75 л/га	2026-09-05 05:05:42.957192
466	430	OUT	0.220	6.780	TREATMENT	173	Создание обработки #173: Базагран - лук, 2.2 га, норма 0.1 л/га	2026-08-28 04:59:30.093445
488	430	OUT	0.220	6.560	TREATMENT	177	Создание обработки #177: Базагран - лук, 2.2 га, норма 0.1 л/га	2026-09-25 08:44:44.171585
469	421	IN	2.200	21.500	MANUAL_IN	\N	Удаление обработки #168: Боксер - лук, 2.2 га, норма 1 л/га	2026-08-28 04:59:49.519029
470	459	IN	0.660	3.000	MANUAL_IN	\N	Удаление обработки #168: Бандуро - лук, 2.2 га, норма 0.3 л/га	2026-08-28 04:59:49.547289
449	459	OUT	1.100	0.360	TREATMENT	170	Создание обработки #170: Бандуро - яблоко, 2.2 га, норма 0.5 л/га	2026-08-25 13:26:52.533226
481	462	IN	3.225	10.000	MANUAL_IN	\N	Удаление обработки #175: Фланобин - яблоко, 4.3 га, норма 0.75 л/га	2026-09-05 05:06:08.332438
482	462	OUT	3.225	6.775	TREATMENT	175	Создание обработки #175: Фланобин - томаты, 4.3 га, норма 0.75 л/га	2026-09-05 05:06:08.392649
483	440	IN	0.110	5.000	MANUAL_IN	\N	Удаление обработки #174: Акзифор - лук, 2.2 га, норма 0.05 л/га	2026-09-10 07:42:22.779779
484	457	OUT	2.000	9.250	TREATMENT	176	Создание обработки #176: Метамил - яблоко, 2 га, норма 1 л/га	2026-09-19 08:56:13.854336
485	457	IN	2.000	11.250	MANUAL_IN	\N	Удаление обработки #176: Метамил - яблоко, 2 га, норма 1 л/га	2026-09-19 08:56:22.263402
486	411	IN	60.000	88.000	MANUAL_IN	\N	Удаление обработки #161: Нитрат кальция - яблоко, 12 га, норма 5 кг/га	2026-09-22 07:33:01.747665
465	416	OUT	0.880	34.570	TREATMENT	173	Создание обработки #173: Пирамин Турбо - лук, 2.2 га, норма 0.4 л/га	2026-08-28 04:59:30.007581
487	416	OUT	0.880	33.690	TREATMENT	177	Создание обработки #177: Пирамин Турбо - лук, 2.2 га, норма 0.4 л/га	2026-09-25 08:44:44.083481
492	402	IN	0.450	3.665	MANUAL_IN	\N	Удаление обработки #178: Эфория - капуста, 1.5 га, норма 0.3 л/га	2026-09-26 06:34:58.223738
490	455	OUT	0.750	21.510	TREATMENT	178	Создание обработки #178: Folcrop Stim - капуста, 1.5 га, норма 0.5 л/га	2026-09-25 08:46:59.730582
491	458	OUT	0.375	2.285	TREATMENT	178	Создание обработки #178: PICO-800 - капуста, 1.5 га, норма 0.25 л/га	2026-09-25 08:46:59.750857
494	458	IN	0.375	2.660	MANUAL_IN	\N	Удаление обработки #178: PICO-800 - капуста, 1.5 га, норма 0.25 л/га	2026-09-26 06:34:58.300563
489	402	OUT	0.450	3.215	TREATMENT	178	Создание обработки #178: Эфория - капуста, 1.5 га, норма 0.3 л/га	2026-09-25 08:46:59.672692
493	455	IN	0.750	22.260	MANUAL_IN	\N	Удаление обработки #178: Folcrop Stim - капуста, 1.5 га, норма 0.5 л/га	2026-09-26 06:34:58.2829
495	363	OUT	0.150	4.850	TREATMENT	179	Создание обработки #179: Борей Нео - капуста, 1.5 га, норма 0.1 л/га	2026-09-26 06:35:16.959907
496	363	IN	0.150	5.000	MANUAL_IN	\N	Удаление обработки #179: Борей Нео - капуста, 1.5 га, норма 0.1 л/га	2026-09-26 06:35:25.901541
497	363	OUT	0.150	4.850	TREATMENT	180	Создание обработки #180: Борей Нео - капуста, 1.5 га, норма 0.1 л/га	2026-09-26 06:36:06.312917
498	455	OUT	0.750	21.510	TREATMENT	180	Создание обработки #180: Folcrop Stim - капуста, 1.5 га, норма 0.5 л/га	2026-09-26 06:36:06.333174
500	440	OUT	0.220	4.780	TREATMENT	181	Создание обработки #181: Акзифор - лук, 2.2 га, норма 0.1 л/га	2026-09-27 09:08:23.712395
501	463	IN	10.000	10.000	MANUAL_IN	\N	Начальный остаток при создании: 10 л	2026-09-29 09:04:38.633048
502	370	OUT	2.200	3.800	TREATMENT	182	Создание обработки #182: Квадрис - лук, 2.2 га, норма 1 л/га	2026-09-29 09:05:30.23327
504	463	OUT	1.100	8.900	TREATMENT	182	Создание обработки #182: Феразим - лук, 2.2 га, норма 0.5 л/га	2026-09-29 09:05:30.325399
505	363	IN	0.150	5.000	MANUAL_IN	\N	Удаление обработки #180: Борей Нео - капуста, 1.5 га, норма 0.1 л/га	2026-10-06 07:41:19.106208
506	455	IN	0.750	22.260	MANUAL_IN	\N	Удаление обработки #180: Folcrop Stim - капуста, 1.5 га, норма 0.5 л/га	2026-10-06 07:41:19.210333
464	458	OUT	0.375	2.660	TREATMENT	172	Создание обработки #172: PICO-800 - капуста, 1.5 га, норма 0.25 л/га	2026-08-27 10:45:52.781293
499	458	OUT	0.375	2.285	TREATMENT	180	Создание обработки #180: PICO-800 - капуста, 1.5 га, норма 0.25 л/га	2026-09-26 06:36:06.351005
503	458	OUT	0.440	1.845	TREATMENT	182	Создание обработки #182: PICO-800 - лук, 2.2 га, норма 0.2 л/га	2026-09-29 09:05:30.250697
507	458	IN	0.375	2.220	MANUAL_IN	\N	Удаление обработки #180: PICO-800 - капуста, 1.5 га, норма 0.25 л/га	2026-10-06 07:41:19.246339
508	376	OUT	2.000	20.400	TREATMENT	183	Создание обработки #183: Раёк - яблоко, 2 га, норма 1 л/га	2026-12-03 09:02:27.026406
509	376	OUT	2.000	18.400	TREATMENT	184	Создание обработки #184: Раёк - яблоко, 2 га, норма 1 л/га	2026-12-03 09:04:32.262643
510	376	IN	2.000	20.400	MANUAL_IN	\N	Удаление обработки #184: Раёк - яблоко, 2 га, норма 1 л/га	2026-12-03 09:04:40.154343
\.


--
-- Data for Name: maintenance_records; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.maintenance_records (id, "vehicleId", "vehicleName", date, hours, description, notes, "createdAt", completed, "actualDate") FROM stdin;
7	12	МТЗ 80 [ГТ 9230]	2026-09-19	\N	Замена: стекло заднее МТЗ 80	Артикул: 80-6708211-А	2026-09-19 08:49:18.466602	f	\N
5	6	ГАЗ 377030 [AA 2655-3]	2026-04-01	\N	-Замена топливных форсунок\n-Замена ТНВД	\N	2026-05-17 11:50:33.139475	t	2026-09-19
4	12	МТЗ 80 [ГТ 9230]	2026-03-10	\N	-Замена рулевой колонки\n-Замена рулевого цилиндра	\N	2026-05-17 11:49:34.951744	t	2026-09-19
11	8	МТЗ 82.1 [ГТ 0495]	2026-09-22	\N	Замена: выключатель массы 2х-контактный	Артикул: 1212.3737-04	2026-09-22 08:18:40.828526	t	2026-09-23
12	10	Амкадор [EB-3 8139]	2026-10-04	\N	Замена: стекло двери верхнее	Артикул: У7810.7-9.01.15.101-01	2026-10-04 07:02:33.979813	f	\N
13	10	Амкадор [EB-3 8139]	2026-12-03	\N	Установка: Амартизатор капота	Артикул: 11.6308010-15	2026-12-03 08:05:40.381776	f	\N
\.


--
-- Data for Name: products; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.products (id, name, unit, "createdAt", "updatedAt") FROM stdin;
2	Груша	кг	2026-08-05 08:09:21.725659	2026-08-05 08:09:21.725659
4	Яблоко	кг	2026-08-05 09:29:50.275304	2026-08-05 09:29:50.275304
5	Картофель	кг	2026-08-05 09:30:23.906104	2026-08-05 09:30:23.906104
6	Огурец	кг	2026-08-05 09:30:45.232262	2026-08-05 09:30:45.232262
1	Томат	кг	2026-08-05 08:09:16.939253	2026-08-05 09:30:56.598925
7	Свёкла	кг	2026-08-05 09:31:29.758778	2026-08-05 09:31:29.758778
8	Морковь	кг	2026-08-05 09:31:52.751158	2026-08-05 09:31:52.751158
9	Белокочанная капуста	кг	2026-08-05 09:32:08.393935	2026-08-05 09:32:08.393935
10	Слива	кг	2026-08-05 11:54:38.372136	2026-08-05 11:54:38.372136
11	Кабачок	кг	2026-08-05 11:56:20.530655	2026-08-05 11:56:20.530655
12	Лук	кг	2026-08-05 15:06:19.468852	2026-08-05 15:06:19.468852
13	Укроп	кг	2026-08-16 06:36:14.954016	2026-08-16 06:36:14.954016
14	Чеснок	кг	2026-08-19 09:41:12.971309	2026-08-19 09:41:12.971309
15	Брокколи	кг	2026-09-23 04:53:57.736414	2026-09-23 04:53:57.736414
16	Тыква	кг	2026-09-30 10:24:55.249831	2026-10-04 07:29:19.646278
17	Квашеная капуста	кг	2026-11-29 04:39:51.921458	2026-11-29 04:39:51.921458
18	Петрушка	кг	2026-11-29 10:46:29.238008	2026-11-29 10:46:29.238008
19	Пастернак	кг	2026-11-29 10:46:40.85813	2026-11-29 10:46:40.85813
\.


--
-- Data for Name: shipment_items; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.shipment_items (id, "shipmentId", "productId", quantity, "returnQuantity", "createdAt", "updatedAt", "pricePerUnit") FROM stdin;
91	19	12	834.00	\N	2026-08-06 06:42:01.121299	2026-08-06 06:42:01.121299	0.88
92	20	12	1358.00	\N	2026-08-06 06:42:48.137872	2026-08-06 06:42:48.137872	0.88
94	17	9	4366.00	\N	2026-08-06 06:43:29.180047	2026-08-06 06:43:29.180047	1.10
95	21	9	3540.00	\N	2026-08-06 06:44:22.036398	2026-08-06 06:44:22.036398	1.10
96	22	9	5227.00	\N	2026-08-06 06:45:17.919602	2026-08-06 06:45:17.919602	1.10
97	23	12	2023.00	\N	2026-08-06 06:47:36.652254	2026-08-06 06:47:36.652254	0.88
98	23	7	1087.00	\N	2026-08-06 06:47:36.652254	2026-08-06 06:47:36.652254	0.61
99	24	9	66.50	33.00	2026-08-06 06:51:12.145236	2026-08-06 06:51:12.145236	1.30
100	24	4	51.00	31.70	2026-08-06 06:51:12.145236	2026-08-06 06:51:12.145236	1.00
101	24	2	62.00	47.00	2026-08-06 06:51:12.145236	2026-08-06 06:51:12.145236	5.50
102	24	6	43.30	17.35	2026-08-06 06:51:12.145236	2026-08-06 06:51:12.145236	3.00
103	24	11	84.00	64.00	2026-08-06 06:51:12.145236	2026-08-06 06:51:12.145236	1.00
104	24	8	41.00	10.00	2026-08-06 06:51:12.145236	2026-08-06 06:51:12.145236	1.50
105	24	5	30.00	29.50	2026-08-06 06:51:12.145236	2026-08-06 06:51:12.145236	0.70
106	24	7	24.50	9.40	2026-08-06 06:51:12.145236	2026-08-06 06:51:12.145236	2.00
107	24	1	230.50	170.50	2026-08-06 06:51:12.145236	2026-08-06 06:51:12.145236	4.00
108	24	5	57.50	55.00	2026-08-06 06:51:12.145236	2026-08-06 06:51:12.145236	1.70
109	25	9	78.00	65.50	2026-08-06 06:55:39.764544	2026-08-06 06:55:39.764544	1.30
110	25	4	50.50	25.45	2026-08-06 06:55:39.764544	2026-08-06 06:55:39.764544	1.00
111	25	2	62.50	45.00	2026-08-06 06:55:39.764544	2026-08-06 06:55:39.764544	5.50
112	25	6	51.10	31.40	2026-08-06 06:55:39.764544	2026-08-06 06:55:39.764544	3.00
113	25	11	95.00	77.00	2026-08-06 06:55:39.764544	2026-08-06 06:55:39.764544	1.00
114	25	8	33.00	33.00	2026-08-06 06:55:39.764544	2026-08-06 06:55:39.764544	1.50
115	25	5	45.00	37.50	2026-08-06 06:55:39.764544	2026-08-06 06:55:39.764544	1.70
116	25	5	40.00	33.50	2026-08-06 06:55:39.764544	2026-08-06 06:55:39.764544	0.70
117	25	7	18.50	12.35	2026-08-06 06:55:39.764544	2026-08-06 06:55:39.764544	2.00
118	25	1	233.50	99.00	2026-08-06 06:55:39.764544	2026-08-06 06:55:39.764544	4.00
119	26	2	500.00	\N	2026-08-06 06:57:32.58149	2026-08-06 06:57:32.58149	4.07
120	27	9	68.50	47.00	2026-08-06 07:08:57.304502	2026-08-06 07:08:57.304502	1.30
121	27	4	41.00	22.00	2026-08-06 07:08:57.304502	2026-08-06 07:08:57.304502	1.00
122	27	2	15.20	6.00	2026-08-06 07:08:57.304502	2026-08-06 07:08:57.304502	5.50
123	27	6	42.50	36.75	2026-08-06 07:08:57.304502	2026-08-06 07:08:57.304502	3.00
124	27	11	95.00	70.00	2026-08-06 07:08:57.304502	2026-08-06 07:08:57.304502	1.00
125	27	8	29.00	12.00	2026-08-06 07:08:57.304502	2026-08-06 07:08:57.304502	1.50
126	27	1	252.90	161.00	2026-08-06 07:08:57.304502	2026-08-06 07:08:57.304502	4.00
127	27	5	39.00	30.00	2026-08-06 07:08:57.304502	2026-08-06 07:08:57.304502	0.70
128	27	5	68.70	61.00	2026-08-06 07:08:57.304502	2026-08-06 07:08:57.304502	1.70
129	27	10	18.60	1.00	2026-08-06 07:08:57.304502	2026-08-06 07:08:57.304502	3.50
130	27	7	21.20	7.50	2026-08-06 07:08:57.304502	2026-08-06 07:08:57.304502	2.00
131	28	9	59.50	28.00	2026-08-06 07:14:20.567613	2026-08-06 07:14:20.567613	1.30
132	28	4	42.00	21.50	2026-08-06 07:14:20.567613	2026-08-06 07:14:20.567613	1.00
133	28	2	25.20	16.00	2026-08-06 07:14:20.567613	2026-08-06 07:14:20.567613	5.50
134	28	6	42.40	35.95	2026-08-06 07:14:20.567613	2026-08-06 07:14:20.567613	3.00
45	7	9	59.00	40.00	2026-08-05 14:07:19.023904	2026-08-05 14:07:19.023904	1.30
46	7	4	35.50	33.00	2026-08-05 14:07:19.023904	2026-08-05 14:07:19.023904	1.00
47	7	2	45.00	30.50	2026-08-05 14:07:19.023904	2026-08-05 14:07:19.023904	5.50
48	7	6	46.90	45.45	2026-08-05 14:07:19.023904	2026-08-05 14:07:19.023904	3.00
49	7	11	74.50	59.50	2026-08-05 14:07:19.023904	2026-08-05 14:07:19.023904	1.00
50	7	8	32.90	29.00	2026-08-05 14:07:19.023904	2026-08-05 14:07:19.023904	1.50
51	7	5	35.50	22.00	2026-08-05 14:07:19.023904	2026-08-05 14:07:19.023904	0.70
52	7	5	37.50	17.50	2026-08-05 14:07:19.023904	2026-08-05 14:07:19.023904	1.70
53	7	7	22.40	19.50	2026-08-05 14:07:19.023904	2026-08-05 14:07:19.023904	2.00
54	7	1	181.50	122.50	2026-08-05 14:07:19.023904	2026-08-05 14:07:19.023904	4.00
55	8	9	61.50	23.00	2026-08-05 14:56:30.689609	2026-08-05 14:56:30.689609	1.30
56	8	4	46.00	41.00	2026-08-05 14:56:30.689609	2026-08-05 14:56:30.689609	1.00
57	8	2	47.00	26.00	2026-08-05 14:56:30.689609	2026-08-05 14:56:30.689609	5.50
58	8	6	55.35	38.15	2026-08-05 14:56:30.689609	2026-08-05 14:56:30.689609	3.00
59	8	11	79.50	55.80	2026-08-05 14:56:30.689609	2026-08-05 14:56:30.689609	1.00
60	8	8	39.00	26.50	2026-08-05 14:56:30.689609	2026-08-05 14:56:30.689609	1.50
61	8	5	40.00	31.50	2026-08-05 14:56:30.689609	2026-08-05 14:56:30.689609	0.70
62	8	5	55.00	51.50	2026-08-05 14:56:30.689609	2026-08-05 14:56:30.689609	1.70
63	8	7	15.60	8.50	2026-08-05 14:56:30.689609	2026-08-05 14:56:30.689609	2.00
64	8	1	228.00	166.00	2026-08-05 14:56:30.689609	2026-08-05 14:56:30.689609	4.00
66	10	9	2097.00	\N	2026-08-05 15:08:47.441128	2026-08-05 15:08:47.441128	0.60
67	10	12	2685.00	\N	2026-08-05 15:08:47.441128	2026-08-05 15:08:47.441128	0.88
68	11	9	2029.00	\N	2026-08-05 15:10:42.690541	2026-08-05 15:10:42.690541	0.61
69	11	8	1529.00	\N	2026-08-05 15:10:42.690541	2026-08-05 15:10:42.690541	0.50
70	12	7	2179.00	\N	2026-08-05 15:12:37.788649	2026-08-05 15:12:37.788649	0.61
71	13	9	2025.00	\N	2026-08-05 15:14:15.027293	2026-08-05 15:14:15.027293	0.61
72	13	8	446.00	\N	2026-08-05 15:14:15.027293	2026-08-05 15:14:15.027293	0.50
135	28	11	59.50	36.00	2026-08-06 07:14:20.567613	2026-08-06 07:14:20.567613	1.00
136	28	8	20.50	17.50	2026-08-06 07:14:20.567613	2026-08-06 07:14:20.567613	1.50
137	28	5	37.50	24.00	2026-08-06 07:14:20.567613	2026-08-06 07:14:20.567613	0.70
138	28	5	48.00	45.50	2026-08-06 07:14:20.567613	2026-08-06 07:14:20.567613	1.70
139	28	10	14.10	0.45	2026-08-06 07:14:20.567613	2026-08-06 07:14:20.567613	3.50
140	28	7	20.70	7.50	2026-08-06 07:14:20.567613	2026-08-06 07:14:20.567613	2.00
141	29	9	83.00	45.00	2026-08-06 07:21:49.30431	2026-08-06 07:21:49.30431	1.30
80	15	12	600.00	\N	2026-08-06 06:27:25.706836	2026-08-06 06:27:25.706836	0.88
142	29	4	49.00	41.00	2026-08-06 07:21:49.30431	2026-08-06 07:21:49.30431	1.00
143	29	2	39.00	17.90	2026-08-06 07:21:49.30431	2026-08-06 07:21:49.30431	5.50
144	29	6	74.90	43.45	2026-08-06 07:21:49.30431	2026-08-06 07:21:49.30431	3.50
145	29	11	123.00	100.50	2026-08-06 07:21:49.30431	2026-08-06 07:21:49.30431	1.00
146	29	8	36.00	12.00	2026-08-06 07:21:49.30431	2026-08-06 07:21:49.30431	1.50
147	29	1	208.70	129.45	2026-08-06 07:21:49.30431	2026-08-06 07:21:49.30431	5.00
88	16	12	1608.00	\N	2026-08-06 06:37:13.34095	2026-08-06 06:37:13.34095	0.88
89	14	9	2081.00	\N	2026-08-06 06:39:08.161381	2026-08-06 06:39:08.161381	1.00
148	29	5	76.50	36.00	2026-08-06 07:21:49.30431	2026-08-06 07:21:49.30431	0.70
149	29	1	20.00	4.75	2026-08-06 07:21:49.30431	2026-08-06 07:21:49.30431	2.50
150	29	10	51.10	2.80	2026-08-06 07:21:49.30431	2026-08-06 07:21:49.30431	3.50
151	30	9	89.00	56.50	2026-08-06 07:28:54.568916	2026-08-06 07:28:54.568916	1.30
152	30	4	59.50	44.50	2026-08-06 07:28:54.568916	2026-08-06 07:28:54.568916	1.00
153	30	2	35.00	25.20	2026-08-06 07:28:54.568916	2026-08-06 07:28:54.568916	5.50
154	30	6	35.00	25.20	2026-08-06 07:28:54.568916	2026-08-06 07:28:54.568916	3.50
155	30	11	89.00	62.50	2026-08-06 07:28:54.568916	2026-08-06 07:28:54.568916	1.00
156	30	8	23.20	20.50	2026-08-06 07:28:54.568916	2026-08-06 07:28:54.568916	1.50
157	30	5	81.50	48.00	2026-08-06 07:28:54.568916	2026-08-06 07:28:54.568916	1.70
158	30	1	232.00	165.50	2026-08-06 07:28:54.568916	2026-08-06 07:28:54.568916	5.00
159	30	10	37.00	1.60	2026-08-06 07:28:54.568916	2026-08-06 07:28:54.568916	3.50
160	31	5	256.30	77.50	2026-08-06 08:16:15.414611	2026-08-06 08:16:15.414611	1.70
161	31	11	49.50	12.70	2026-08-06 08:16:15.414611	2026-08-06 08:16:15.414611	1.00
162	31	11	196.50	86.90	2026-08-06 08:16:15.414611	2026-08-06 08:16:15.414611	1.00
163	31	10	98.50	9.20	2026-08-06 08:16:15.414611	2026-08-06 08:16:15.414611	3.50
164	31	2	61.30	27.60	2026-08-06 08:16:15.414611	2026-08-06 08:16:15.414611	5.50
165	31	6	254.20	52.00	2026-08-06 08:16:15.414611	2026-08-06 08:16:15.414611	3.50
166	31	9	336.10	202.90	2026-08-06 08:16:15.414611	2026-08-06 08:16:15.414611	1.30
167	31	4	41.10	19.70	2026-08-06 08:16:15.414611	2026-08-06 08:16:15.414611	1.00
168	31	7	39.00	15.10	2026-08-06 08:16:15.414611	2026-08-06 08:16:15.414611	0.80
169	31	7	126.70	64.90	2026-08-06 08:16:15.414611	2026-08-06 08:16:15.414611	1.50
170	31	1	591.70	124.30	2026-08-06 08:16:15.414611	2026-08-06 08:16:15.414611	5.00
171	31	8	79.00	44.50	2026-08-06 08:16:15.414611	2026-08-06 08:16:15.414611	1.50
172	32	9	205.60	128.20	2026-08-06 08:21:03.014939	2026-08-06 08:21:03.014939	1.30
173	32	11	133.20	124.60	2026-08-06 08:21:03.014939	2026-08-06 08:21:03.014939	1.00
174	32	2	53.50	35.60	2026-08-06 08:21:03.014939	2026-08-06 08:21:03.014939	5.50
175	32	10	38.40	8.50	2026-08-06 08:21:03.014939	2026-08-06 08:21:03.014939	3.50
176	32	5	182.30	106.20	2026-08-06 08:21:03.014939	2026-08-06 08:21:03.014939	1.70
177	32	7	11.90	9.00	2026-08-06 08:21:03.014939	2026-08-06 08:21:03.014939	0.80
178	32	7	41.50	22.80	2026-08-06 08:21:03.014939	2026-08-06 08:21:03.014939	1.50
179	32	11	117.80	47.40	2026-08-06 08:21:03.014939	2026-08-06 08:21:03.014939	1.00
180	32	6	209.00	78.20	2026-08-06 08:21:03.014939	2026-08-06 08:21:03.014939	3.50
181	32	1	364.00	142.90	2026-08-06 08:21:03.014939	2026-08-06 08:21:03.014939	5.00
182	32	4	48.90	27.30	2026-08-06 08:21:03.014939	2026-08-06 08:21:03.014939	1.00
183	32	8	44.50	29.30	2026-08-06 08:21:03.014939	2026-08-06 08:21:03.014939	1.50
184	33	1	615.20	189.80	2026-08-06 08:36:01.98796	2026-08-06 08:36:01.98796	5.00
185	33	9	201.30	74.50	2026-08-06 08:36:01.98796	2026-08-06 08:36:01.98796	1.30
186	33	6	200.70	13.20	2026-08-06 08:36:01.98796	2026-08-06 08:36:01.98796	3.50
187	33	2	139.50	91.30	2026-08-06 08:36:01.98796	2026-08-06 08:36:01.98796	5.50
188	33	7	39.80	27.00	2026-08-06 08:36:01.98796	2026-08-06 08:36:01.98796	0.80
189	33	5	154.50	97.20	2026-08-06 08:36:01.98796	2026-08-06 08:36:01.98796	1.70
190	33	7	20.00	2.60	2026-08-06 08:36:01.98796	2026-08-06 08:36:01.98796	1.50
191	33	11	338.10	171.30	2026-08-06 08:36:01.98796	2026-08-06 08:36:01.98796	1.00
192	33	4	151.20	126.40	2026-08-06 08:36:01.98796	2026-08-06 08:36:01.98796	1.00
193	33	8	114.00	59.50	2026-08-06 08:36:01.98796	2026-08-06 08:36:01.98796	1.50
194	33	10	72.20	2.80	2026-08-06 08:36:01.98796	2026-08-06 08:36:01.98796	3.50
195	33	6	13.40	4.00	2026-08-06 08:36:01.98796	2026-08-06 08:36:01.98796	2.00
764	86	5	300.00	\N	2026-08-20 11:44:30.374075	2026-08-20 11:44:30.374075	1.90
197	34	9	93.50	87.00	2026-08-07 07:11:19.670071	2026-08-07 07:11:19.670071	1.30
198	34	4	33.00	22.00	2026-08-07 07:11:19.670071	2026-08-07 07:11:19.670071	1.00
199	34	2	46.50	39.00	2026-08-07 07:11:19.670071	2026-08-07 07:11:19.670071	5.50
200	34	6	52.90	36.90	2026-08-07 07:11:19.670071	2026-08-07 07:11:19.670071	3.00
201	34	11	57.00	55.50	2026-08-07 07:11:19.670071	2026-08-07 07:11:19.670071	1.00
202	34	8	29.00	23.50	2026-08-07 07:11:19.670071	2026-08-07 07:11:19.670071	1.50
203	34	7	19.50	14.50	2026-08-07 07:11:19.670071	2026-08-07 07:11:19.670071	2.00
204	34	5	39.00	38.50	2026-08-07 07:11:19.670071	2026-08-07 07:11:19.670071	0.70
205	34	5	59.00	58.50	2026-08-07 07:11:19.670071	2026-08-07 07:11:19.670071	1.70
206	34	1	232.00	95.00	2026-08-07 07:11:19.670071	2026-08-07 07:11:19.670071	3.00
207	34	10	41.30	21.60	2026-08-07 07:11:19.670071	2026-08-07 07:11:19.670071	3.50
208	35	9	71.50	55.40	2026-08-07 07:16:01.055343	2026-08-07 07:16:01.055343	1.30
209	35	4	34.50	31.50	2026-08-07 07:16:01.055343	2026-08-07 07:16:01.055343	1.00
210	35	2	60.50	51.50	2026-08-07 07:16:01.055343	2026-08-07 07:16:01.055343	5.50
211	35	6	45.20	31.00	2026-08-07 07:16:01.055343	2026-08-07 07:16:01.055343	3.00
212	35	11	66.50	56.00	2026-08-07 07:16:01.055343	2026-08-07 07:16:01.055343	1.00
213	35	8	26.50	23.00	2026-08-07 07:16:01.055343	2026-08-07 07:16:01.055343	1.50
214	35	5	31.50	29.60	2026-08-07 07:16:01.055343	2026-08-07 07:16:01.055343	0.70
215	35	5	44.50	44.00	2026-08-07 07:16:01.055343	2026-08-07 07:16:01.055343	1.70
216	35	7	24.00	16.00	2026-08-07 07:16:01.055343	2026-08-07 07:16:01.055343	2.00
217	35	1	220.50	168.00	2026-08-07 07:16:01.055343	2026-08-07 07:16:01.055343	3.00
218	35	10	44.00	20.00	2026-08-07 07:16:01.055343	2026-08-07 07:16:01.055343	3.50
223	9	2	1069.00	\N	2026-08-07 12:12:00.119484	2026-08-07 12:12:00.119484	3.63
224	36	2	983.00	\N	2026-08-07 12:12:27.366716	2026-08-07 12:12:27.366716	3.63
226	38	9	87.00	67.00	2026-08-08 05:06:24.080721	2026-08-08 05:06:24.080721	1.30
227	38	4	21.40	20.30	2026-08-08 05:06:24.080721	2026-08-08 05:06:24.080721	1.00
228	38	2	53.50	34.00	2026-08-08 05:06:24.080721	2026-08-08 05:06:24.080721	5.50
229	38	6	49.80	43.90	2026-08-08 05:06:24.080721	2026-08-08 05:06:24.080721	3.00
230	38	11	53.00	36.00	2026-08-08 05:06:24.080721	2026-08-08 05:06:24.080721	1.00
231	38	8	23.50	21.80	2026-08-08 05:06:24.080721	2026-08-08 05:06:24.080721	1.50
232	38	7	14.50	9.30	2026-08-08 05:06:24.080721	2026-08-08 05:06:24.080721	2.00
233	38	5	38.50	37.50	2026-08-08 05:06:24.080721	2026-08-08 05:06:24.080721	0.70
234	38	5	58.50	38.50	2026-08-08 05:06:24.080721	2026-08-08 05:06:24.080721	1.70
235	38	1	221.50	83.50	2026-08-08 05:06:24.080721	2026-08-08 05:06:24.080721	3.00
236	38	10	41.20	9.75	2026-08-08 05:06:24.080721	2026-08-08 05:06:24.080721	3.50
237	39	9	67.50	24.50	2026-08-08 05:13:33.504598	2026-08-08 05:13:33.504598	1.30
238	39	4	31.50	25.00	2026-08-08 05:13:33.504598	2026-08-08 05:13:33.504598	1.00
239	39	2	51.50	20.50	2026-08-08 05:13:33.504598	2026-08-08 05:13:33.504598	5.50
240	39	11	56.00	38.15	2026-08-08 05:13:33.504598	2026-08-08 05:13:33.504598	1.00
241	39	8	23.00	17.40	2026-08-08 05:13:33.504598	2026-08-08 05:13:33.504598	1.50
242	39	7	16.00	6.35	2026-08-08 05:13:33.504598	2026-08-08 05:13:33.504598	2.00
243	39	5	29.60	23.30	2026-08-08 05:13:33.504598	2026-08-08 05:13:33.504598	0.70
244	39	5	44.00	41.50	2026-08-08 05:13:33.504598	2026-08-08 05:13:33.504598	1.70
245	39	1	239.00	103.00	2026-08-08 05:13:33.504598	2026-08-08 05:13:33.504598	3.00
246	39	10	34.80	2.00	2026-08-08 05:13:33.504598	2026-08-08 05:13:33.504598	3.50
247	40	9	48.40	11.50	2026-08-08 12:30:28.627626	2026-08-08 12:30:28.627626	1.30
248	40	4	44.00	21.50	2026-08-08 12:30:28.627626	2026-08-08 12:30:28.627626	1.00
249	40	2	61.00	44.50	2026-08-08 12:30:28.627626	2026-08-08 12:30:28.627626	5.50
250	40	11	77.00	35.50	2026-08-08 12:30:28.627626	2026-08-08 12:30:28.627626	1.00
251	40	8	34.00	10.00	2026-08-08 12:30:28.627626	2026-08-08 12:30:28.627626	1.50
252	40	5	33.00	24.50	2026-08-08 12:30:28.627626	2026-08-08 12:30:28.627626	0.70
253	40	5	18.00	\N	2026-08-08 12:30:28.627626	2026-08-08 12:30:28.627626	1.70
254	40	1	135.50	71.35	2026-08-08 12:30:28.627626	2026-08-08 12:30:28.627626	5.00
255	41	9	83.00	51.00	2026-08-08 12:38:29.771699	2026-08-08 12:38:29.771699	1.70
256	41	4	30.00	14.50	2026-08-08 12:38:29.771699	2026-08-08 12:38:29.771699	1.00
257	41	2	49.50	37.50	2026-08-08 12:38:29.771699	2026-08-08 12:38:29.771699	5.50
258	41	6	33.60	30.00	2026-08-08 12:38:29.771699	2026-08-08 12:38:29.771699	3.50
259	41	11	84.50	75.00	2026-08-08 12:38:29.771699	2026-08-08 12:38:29.771699	1.00
260	41	8	33.50	23.00	2026-08-08 12:38:29.771699	2026-08-08 12:38:29.771699	1.50
261	41	1	91.50	51.50	2026-08-08 12:38:29.771699	2026-08-08 12:38:29.771699	5.00
262	41	10	3.00	\N	2026-08-08 12:38:29.771699	2026-08-08 12:38:29.771699	2.00
263	42	9	77.00	33.50	2026-08-08 12:47:00.931798	2026-08-08 12:47:00.931798	0.90
264	42	7	14.00	3.50	2026-08-08 12:47:00.931798	2026-08-08 12:47:00.931798	1.50
265	42	4	45.50	30.00	2026-08-08 12:47:00.931798	2026-08-08 12:47:00.931798	1.50
266	42	2	69.00	61.00	2026-08-08 12:47:00.931798	2026-08-08 12:47:00.931798	5.50
267	42	6	75.35	61.10	2026-08-08 12:47:00.931798	2026-08-08 12:47:00.931798	3.50
268	42	11	125.50	85.50	2026-08-08 12:47:00.931798	2026-08-08 12:47:00.931798	1.00
269	42	8	32.65	19.00	2026-08-08 12:47:00.931798	2026-08-08 12:47:00.931798	1.50
270	42	5	39.00	33.00	2026-08-08 12:47:00.931798	2026-08-08 12:47:00.931798	0.70
271	42	5	31.00	18.00	2026-08-08 12:47:00.931798	2026-08-08 12:47:00.931798	1.70
272	42	1	196.50	142.00	2026-08-08 12:47:00.931798	2026-08-08 12:47:00.931798	5.00
273	43	9	101.50	77.50	2026-08-08 12:53:01.040646	2026-08-08 12:53:01.040646	1.30
274	43	10	6.15	5.80	2026-08-08 12:53:01.040646	2026-08-08 12:53:01.040646	3.50
275	43	4	44.00	22.60	2026-08-08 12:53:01.040646	2026-08-08 12:53:01.040646	1.00
276	43	2	51.00	49.50	2026-08-08 12:53:01.040646	2026-08-08 12:53:01.040646	5.50
277	43	6	77.10	52.25	2026-08-08 12:53:01.040646	2026-08-08 12:53:01.040646	3.50
278	43	11	87.00	59.00	2026-08-08 12:53:01.040646	2026-08-08 12:53:01.040646	1.00
279	43	5	50.00	39.00	2026-08-08 12:53:01.040646	2026-08-08 12:53:01.040646	0.70
280	43	5	28.50	17.00	2026-08-08 12:53:01.040646	2026-08-08 12:53:01.040646	1.70
281	43	1	152.50	67.00	2026-08-08 12:53:01.040646	2026-08-08 12:53:01.040646	5.00
282	44	9	74.50	71.50	2026-08-08 15:07:30.076466	2026-08-08 15:07:30.076466	1.30
283	44	4	27.60	16.00	2026-08-08 15:07:30.076466	2026-08-08 15:07:30.076466	1.00
284	44	2	50.50	34.50	2026-08-08 15:07:30.076466	2026-08-08 15:07:30.076466	5.50
285	44	6	79.10	39.85	2026-08-08 15:07:30.076466	2026-08-08 15:07:30.076466	1.50
286	44	11	36.00	23.00	2026-08-08 15:07:30.076466	2026-08-08 15:07:30.076466	1.00
287	44	8	34.90	31.20	2026-08-08 15:07:30.076466	2026-08-08 15:07:30.076466	1.50
288	44	7	28.00	23.50	2026-08-08 15:07:30.076466	2026-08-08 15:07:30.076466	2.00
289	44	5	37.50	37.00	2026-08-08 15:07:30.076466	2026-08-08 15:07:30.076466	0.50
290	44	5	99.00	31.00	2026-08-08 15:07:30.076466	2026-08-08 15:07:30.076466	1.00
291	44	10	8.20	0.45	2026-08-08 15:07:30.076466	2026-08-08 15:07:30.076466	3.50
292	44	1	298.00	49.00	2026-08-08 15:07:30.076466	2026-08-08 15:07:30.076466	2.00
293	44	1	141.50	40.00	2026-08-08 15:07:30.076466	2026-08-08 15:07:30.076466	3.00
294	45	9	82.50	51.55	2026-08-08 15:17:21.891991	2026-08-08 15:17:21.891991	1.30
295	45	4	40.50	28.90	2026-08-08 15:17:21.891991	2026-08-08 15:17:21.891991	1.00
296	45	2	56.50	20.25	2026-08-08 15:17:21.891991	2026-08-08 15:17:21.891991	5.50
297	45	6	70.50	11.90	2026-08-08 15:17:21.891991	2026-08-08 15:17:21.891991	1.50
298	45	11	48.50	27.95	2026-08-08 15:17:21.891991	2026-08-08 15:17:21.891991	1.00
299	45	8	33.40	20.00	2026-08-08 15:17:21.891991	2026-08-08 15:17:21.891991	1.50
300	45	7	23.30	11.10	2026-08-08 15:17:21.891991	2026-08-08 15:17:21.891991	2.00
301	45	5	23.30	\N	2026-08-08 15:17:21.891991	2026-08-08 15:17:21.891991	0.50
302	45	5	84.00	42.50	2026-08-08 15:17:21.891991	2026-08-08 15:17:21.891991	1.00
303	45	1	298.00	46.00	2026-08-08 15:17:21.891991	2026-08-08 15:17:21.891991	2.00
304	45	1	101.50	17.00	2026-08-08 15:17:21.891991	2026-08-08 15:17:21.891991	3.00
305	37	2	1956.00	\N	2026-08-08 15:20:10.206887	2026-08-08 15:20:10.206887	3.63
306	37	2	969.00	\N	2026-08-08 15:20:10.206887	2026-08-08 15:20:10.206887	3.63
307	46	9	67.00	55.50	2026-08-11 07:05:24.751947	2026-08-11 07:05:24.751947	1.30
308	46	4	28.50	20.50	2026-08-11 07:05:24.751947	2026-08-11 07:05:24.751947	1.00
309	46	2	52.00	27.00	2026-08-11 07:05:24.751947	2026-08-11 07:05:24.751947	5.50
310	46	6	78.30	23.50	2026-08-11 07:05:24.751947	2026-08-11 07:05:24.751947	1.50
311	46	11	29.00	14.00	2026-08-11 07:05:24.751947	2026-08-11 07:05:24.751947	1.00
312	46	8	31.20	31.00	2026-08-11 07:05:24.751947	2026-08-11 07:05:24.751947	1.50
313	46	7	23.50	23.50	2026-08-11 07:05:24.751947	2026-08-11 07:05:24.751947	2.00
314	46	5	37.00	36.50	2026-08-11 07:05:24.751947	2026-08-11 07:05:24.751947	0.50
315	46	5	90.50	48.00	2026-08-11 07:05:24.751947	2026-08-11 07:05:24.751947	1.00
316	46	1	424.00	67.00	2026-08-11 07:05:24.751947	2026-08-11 07:05:24.751947	2.00
317	46	1	130.50	90.50	2026-08-11 07:05:24.751947	2026-08-11 07:05:24.751947	3.00
318	47	9	61.60	39.00	2026-08-11 07:08:11.729395	2026-08-11 07:08:11.729395	1.30
319	47	4	26.20	21.90	2026-08-11 07:08:11.729395	2026-08-11 07:08:11.729395	1.00
320	47	2	53.60	24.50	2026-08-11 07:08:11.729395	2026-08-11 07:08:11.729395	5.50
321	47	6	109.00	19.50	2026-08-11 07:08:11.729395	2026-08-11 07:08:11.729395	1.50
322	47	11	22.00	21.50	2026-08-11 07:08:11.729395	2026-08-11 07:08:11.729395	1.00
323	47	8	36.90	27.10	2026-08-11 07:08:11.729395	2026-08-11 07:08:11.729395	1.50
324	47	7	11.10	6.30	2026-08-11 07:08:11.729395	2026-08-11 07:08:11.729395	2.00
325	47	5	24.50	16.00	2026-08-11 07:08:11.729395	2026-08-11 07:08:11.729395	0.50
326	47	5	62.50	11.00	2026-08-11 07:08:11.729395	2026-08-11 07:08:11.729395	1.00
327	47	1	440.50	63.50	2026-08-11 07:08:11.729395	2026-08-11 07:08:11.729395	2.00
328	47	1	213.20	130.30	2026-08-11 07:08:11.729395	2026-08-11 07:08:11.729395	3.00
765	86	12	50.00	\N	2026-08-20 11:44:30.374075	2026-08-20 11:44:30.374075	1.50
766	86	8	1000.00	\N	2026-08-20 11:44:30.374075	2026-08-20 11:44:30.374075	1.50
767	86	9	150.00	\N	2026-08-20 11:44:30.374075	2026-08-20 11:44:30.374075	1.50
814	93	1	645.50	250.50	2026-08-23 07:36:58.411285	2026-08-23 07:36:58.411285	2.00
815	93	1	101.30	27.50	2026-08-23 07:36:58.411285	2026-08-23 07:36:58.411285	2.50
816	93	9	38.00	32.00	2026-08-23 07:36:58.411285	2026-08-23 07:36:58.411285	1.30
817	93	2	101.40	67.10	2026-08-23 07:36:58.411285	2026-08-23 07:36:58.411285	2.00
818	93	8	22.00	11.50	2026-08-23 07:36:58.411285	2026-08-23 07:36:58.411285	1.50
338	48	8	27.00	18.50	2026-08-12 05:56:16.593748	2026-08-12 05:56:16.593748	1.50
339	48	11	22.00	21.60	2026-08-12 05:56:16.593748	2026-08-12 05:56:16.593748	1.00
340	48	6	98.60	26.75	2026-08-12 05:56:16.593748	2026-08-12 05:56:16.593748	1.50
341	48	2	34.50	9.15	2026-08-12 05:56:16.593748	2026-08-12 05:56:16.593748	5.50
342	48	4	14.00	11.50	2026-08-12 05:56:16.593748	2026-08-12 05:56:16.593748	1.00
343	48	9	48.30	15.50	2026-08-12 05:56:16.593748	2026-08-12 05:56:16.593748	1.30
344	48	1	618.00	323.00	2026-08-12 05:56:16.593748	2026-08-12 05:56:16.593748	2.00
345	48	5	78.00	45.50	2026-08-12 05:56:16.593748	2026-08-12 05:56:16.593748	1.00
346	48	5	24.00	9.50	2026-08-12 05:56:16.593748	2026-08-12 05:56:16.593748	0.50
347	49	9	73.00	57.50	2026-08-12 06:00:38.099181	2026-08-12 06:00:38.099181	1.30
348	49	4	34.50	28.25	2026-08-12 06:00:38.099181	2026-08-12 06:00:38.099181	1.00
349	49	2	49.00	28.25	2026-08-12 06:00:38.099181	2026-08-12 06:00:38.099181	3.30
350	49	6	129.00	46.45	2026-08-12 06:00:38.099181	2026-08-12 06:00:38.099181	1.50
351	49	11	27.00	18.00	2026-08-12 06:00:38.099181	2026-08-12 06:00:38.099181	1.00
352	49	5	30.00	30.00	2026-08-12 06:00:38.099181	2026-08-12 06:00:38.099181	0.50
353	49	5	68.50	34.50	2026-08-12 06:00:38.099181	2026-08-12 06:00:38.099181	1.00
354	49	1	577.00	169.50	2026-08-12 06:00:38.099181	2026-08-12 06:00:38.099181	2.00
768	87	1	630.00	251.60	2026-08-21 08:42:14.281909	2026-08-21 08:42:14.281909	2.00
356	51	5	500.00	\N	2026-08-12 06:17:55.242496	2026-08-12 06:17:55.242496	1.73
769	87	1	99.40	47.80	2026-08-21 08:42:14.281909	2026-08-21 08:42:14.281909	3.00
770	87	9	39.00	7.50	2026-08-21 08:42:14.281909	2026-08-21 08:42:14.281909	1.30
771	87	2	76.00	8.20	2026-08-21 08:42:14.281909	2026-08-21 08:42:14.281909	2.00
772	87	8	43.50	25.60	2026-08-21 08:42:14.281909	2026-08-21 08:42:14.281909	1.50
773	87	7	36.90	13.50	2026-08-21 08:42:14.281909	2026-08-21 08:42:14.281909	2.00
774	87	5	57.50	10.00	2026-08-21 08:42:14.281909	2026-08-21 08:42:14.281909	1.00
775	87	4	28.00	12.00	2026-08-21 08:42:14.281909	2026-08-21 08:42:14.281909	1.10
776	87	13	3.80	0.40	2026-08-21 08:42:14.281909	2026-08-21 08:42:14.281909	8.00
819	93	7	21.40	18.50	2026-08-23 07:36:58.411285	2026-08-23 07:36:58.411285	2.00
820	93	5	71.00	38.50	2026-08-23 07:36:58.411285	2026-08-23 07:36:58.411285	1.00
821	93	4	48.60	19.30	2026-08-23 07:36:58.411285	2026-08-23 07:36:58.411285	1.10
822	93	1	190.50	47.00	2026-08-23 07:36:58.411285	2026-08-23 07:36:58.411285	1.50
823	93	2	39.50	12.50	2026-08-23 07:36:58.411285	2026-08-23 07:36:58.411285	5.50
857	95	1	5.00	\N	2026-08-23 10:07:31.710804	2026-08-23 10:07:31.710804	2.00
858	95	6	7.00	\N	2026-08-23 10:07:31.710804	2026-08-23 10:07:31.710804	2.00
859	95	5	43.50	\N	2026-08-23 10:07:31.710804	2026-08-23 10:07:31.710804	1.36
860	95	12	19.00	\N	2026-08-23 10:07:31.710804	2026-08-23 10:07:31.710804	1.50
875	102	5	42.00	\N	2026-08-23 10:15:32.994314	2026-08-23 10:15:32.994314	1.50
876	102	6	19.00	\N	2026-08-23 10:15:32.994314	2026-08-23 10:15:32.994314	3.00
883	105	1	35.00	\N	2026-08-23 10:50:18.124623	2026-08-23 10:50:18.124623	2.50
884	105	5	212.00	\N	2026-08-23 10:50:18.124623	2026-08-23 10:50:18.124623	1.50
885	105	9	28.50	\N	2026-08-23 10:50:18.124623	2026-08-23 10:50:18.124623	0.99
386	60	1	80.00	\N	2026-08-12 06:47:50.784375	2026-08-12 06:47:50.784375	2.20
387	60	6	80.00	\N	2026-08-12 06:47:50.784375	2026-08-12 06:47:50.784375	3.10
897	108	8	18.50	\N	2026-08-23 11:44:03.979958	2026-08-23 11:44:03.979958	1.50
898	108	7	19.00	\N	2026-08-23 11:44:03.979958	2026-08-23 11:44:03.979958	1.50
899	108	9	31.00	\N	2026-08-23 11:44:03.979958	2026-08-23 11:44:03.979958	1.30
391	59	5	500.00	\N	2026-08-12 06:48:52.977707	2026-08-12 06:48:52.977707	1.90
392	59	9	150.00	\N	2026-08-12 06:48:52.977707	2026-08-12 06:48:52.977707	1.50
393	59	12	50.00	\N	2026-08-12 06:48:52.977707	2026-08-12 06:48:52.977707	1.50
394	58	12	80.00	\N	2026-08-12 06:49:55.713651	2026-08-12 06:49:55.713651	1.50
395	58	8	100.00	\N	2026-08-12 06:49:55.713651	2026-08-12 06:49:55.713651	1.50
396	58	5	600.00	\N	2026-08-12 06:49:55.713651	2026-08-12 06:49:55.713651	1.90
397	58	9	200.00	\N	2026-08-12 06:49:55.713651	2026-08-12 06:49:55.713651	1.50
398	58	7	80.00	\N	2026-08-12 06:49:55.713651	2026-08-12 06:49:55.713651	1.50
399	57	8	150.00	\N	2026-08-12 07:04:00.359465	2026-08-12 07:04:00.359465	1.50
400	57	5	400.00	\N	2026-08-12 07:04:00.359465	2026-08-12 07:04:00.359465	1.90
401	57	9	150.00	\N	2026-08-12 07:04:00.359465	2026-08-12 07:04:00.359465	1.50
402	57	7	150.00	\N	2026-08-12 07:04:00.359465	2026-08-12 07:04:00.359465	1.50
403	57	12	80.00	\N	2026-08-12 07:04:00.359465	2026-08-12 07:04:00.359465	1.50
404	56	12	80.00	\N	2026-08-12 07:04:41.39685	2026-08-12 07:04:41.39685	1.50
405	56	9	150.00	\N	2026-08-12 07:04:41.39685	2026-08-12 07:04:41.39685	1.50
406	56	5	600.00	\N	2026-08-12 07:04:41.39685	2026-08-12 07:04:41.39685	1.90
407	55	9	250.00	\N	2026-08-12 07:05:00.586849	2026-08-12 07:05:00.586849	1.50
408	55	8	200.00	\N	2026-08-12 07:05:00.586849	2026-08-12 07:05:00.586849	1.50
409	54	7	150.00	\N	2026-08-12 07:05:14.316	2026-08-12 07:05:14.316	1.50
410	53	9	100.00	\N	2026-08-12 07:05:38.257395	2026-08-12 07:05:38.257395	1.50
411	53	8	60.00	\N	2026-08-12 07:05:38.257395	2026-08-12 07:05:38.257395	1.50
412	53	7	100.00	\N	2026-08-12 07:05:38.257395	2026-08-12 07:05:38.257395	1.50
900	108	6	13.00	\N	2026-08-23 11:44:03.979958	2026-08-23 11:44:03.979958	3.30
901	108	1	10.00	\N	2026-08-23 11:44:03.979958	2026-08-23 11:44:03.979958	3.50
902	108	5	128.00	\N	2026-08-23 11:44:03.979958	2026-08-23 11:44:03.979958	1.50
418	52	7	100.00	\N	2026-08-12 07:06:19.511956	2026-08-12 07:06:19.511956	1.50
419	52	12	80.00	\N	2026-08-12 07:06:19.511956	2026-08-12 07:06:19.511956	1.50
420	52	8	100.00	\N	2026-08-12 07:06:19.511956	2026-08-12 07:06:19.511956	1.10
421	52	5	500.00	\N	2026-08-12 07:06:19.511956	2026-08-12 07:06:19.511956	1.90
422	52	9	120.00	\N	2026-08-12 07:06:19.511956	2026-08-12 07:06:19.511956	1.50
423	61	5	600.00	\N	2026-08-12 07:11:21.934848	2026-08-12 07:11:21.934848	1.90
424	61	9	150.00	\N	2026-08-12 07:11:21.934848	2026-08-12 07:11:21.934848	1.50
425	61	12	80.00	\N	2026-08-12 07:11:21.934848	2026-08-12 07:11:21.934848	1.50
426	61	7	80.00	\N	2026-08-12 07:11:21.934848	2026-08-12 07:11:21.934848	1.50
427	61	6	80.00	\N	2026-08-12 07:11:21.934848	2026-08-12 07:11:21.934848	2.20
428	61	1	80.00	\N	2026-08-12 07:11:21.934848	2026-08-12 07:11:21.934848	3.10
429	61	8	150.00	\N	2026-08-12 07:11:21.934848	2026-08-12 07:11:21.934848	1.50
430	62	5	142.50	56.30	2026-08-12 07:34:34.598064	2026-08-12 07:34:34.598064	1.70
431	62	11	169.60	81.00	2026-08-12 07:34:34.598064	2026-08-12 07:34:34.598064	1.00
432	62	9	255.40	126.60	2026-08-12 07:34:34.598064	2026-08-12 07:34:34.598064	1.30
433	62	8	61.30	25.40	2026-08-12 07:34:34.598064	2026-08-12 07:34:34.598064	1.50
434	62	7	93.20	41.60	2026-08-12 07:34:34.598064	2026-08-12 07:34:34.598064	2.00
435	62	4	33.10	6.10	2026-08-12 07:34:34.598064	2026-08-12 07:34:34.598064	1.00
436	62	2	161.50	50.00	2026-08-12 07:34:34.598064	2026-08-12 07:34:34.598064	5.50
437	62	1	586.40	298.00	2026-08-12 07:34:34.598064	2026-08-12 07:34:34.598064	4.00
438	62	6	133.70	16.20	2026-08-12 07:34:34.598064	2026-08-12 07:34:34.598064	3.00
439	62	7	12.50	2.50	2026-08-12 07:34:34.598064	2026-08-12 07:34:34.598064	0.80
440	62	1	826.10	187.50	2026-08-12 07:34:34.598064	2026-08-12 07:34:34.598064	3.00
441	62	10	33.70	11.80	2026-08-12 07:34:34.598064	2026-08-12 07:34:34.598064	3.50
442	62	5	121.30	\N	2026-08-12 07:34:34.598064	2026-08-12 07:34:34.598064	1.00
443	62	1	599.70	85.20	2026-08-12 07:34:34.598064	2026-08-12 07:34:34.598064	2.00
444	62	6	183.30	32.40	2026-08-12 07:34:34.598064	2026-08-12 07:34:34.598064	1.50
445	63	8	43.60	26.00	2026-08-12 07:39:26.461461	2026-08-12 07:39:26.461461	1.50
446	63	7	51.80	37.00	2026-08-12 07:39:26.461461	2026-08-12 07:39:26.461461	2.00
447	63	9	236.70	105.60	2026-08-12 07:39:26.461461	2026-08-12 07:39:26.461461	1.30
448	63	5	101.00	100.00	2026-08-12 07:39:26.461461	2026-08-12 07:39:26.461461	1.70
449	63	11	160.80	113.20	2026-08-12 07:39:26.461461	2026-08-12 07:39:26.461461	1.00
450	63	6	155.30	67.40	2026-08-12 07:39:26.461461	2026-08-12 07:39:26.461461	3.00
451	63	1	460.50	386.70	2026-08-12 07:39:26.461461	2026-08-12 07:39:26.461461	4.00
452	63	4	36.20	30.70	2026-08-12 07:39:26.461461	2026-08-12 07:39:26.461461	1.00
453	63	2	32.70	9.70	2026-08-12 07:39:26.461461	2026-08-12 07:39:26.461461	3.00
454	63	5	122.00	68.70	2026-08-12 07:39:26.461461	2026-08-12 07:39:26.461461	1.50
455	63	1	548.70	396.80	2026-08-12 07:39:26.461461	2026-08-12 07:39:26.461461	3.00
456	63	10	30.00	1.40	2026-08-12 07:39:26.461461	2026-08-12 07:39:26.461461	3.50
457	63	6	101.00	25.00	2026-08-12 07:39:26.461461	2026-08-12 07:39:26.461461	1.50
458	63	5	107.00	44.50	2026-08-12 07:39:26.461461	2026-08-12 07:39:26.461461	1.00
459	63	1	328.00	160.20	2026-08-12 07:39:26.461461	2026-08-12 07:39:26.461461	2.00
460	50	2	1785.00	\N	2026-08-13 09:48:06.843539	2026-08-13 09:48:06.843539	3.63
461	64	2	1311.00	\N	2026-08-13 09:52:11.342791	2026-08-13 09:52:11.342791	3.63
462	65	1	604.50	181.50	2026-08-13 10:06:12.313913	2026-08-13 10:06:12.313913	2.00
463	65	6	30.60	13.60	2026-08-13 10:06:12.313913	2026-08-13 10:06:12.313913	1.50
464	65	9	55.50	46.50	2026-08-13 10:06:12.313913	2026-08-13 10:06:12.313913	1.30
465	65	2	76.50	31.00	2026-08-13 10:06:12.313913	2026-08-13 10:06:12.313913	3.30
466	65	4	28.25	28.25	2026-08-13 10:06:12.313913	2026-08-13 10:06:12.313913	1.00
467	65	11	14.50	7.50	2026-08-13 10:06:12.313913	2026-08-13 10:06:12.313913	1.00
468	65	8	21.00	19.00	2026-08-13 10:06:12.313913	2026-08-13 10:06:12.313913	1.50
469	65	5	30.00	21.50	2026-08-13 10:06:12.313913	2026-08-13 10:06:12.313913	0.50
470	65	5	77.00	48.90	2026-08-13 10:06:12.313913	2026-08-13 10:06:12.313913	1.00
471	65	10	37.15	20.75	2026-08-13 10:06:12.313913	2026-08-13 10:06:12.313913	3.50
472	66	1	504.00	217.00	2026-08-13 10:09:14.600055	2026-08-13 10:09:14.600055	2.00
473	66	6	66.50	29.10	2026-08-13 10:09:14.600055	2026-08-13 10:09:14.600055	1.50
474	66	9	44.00	13.50	2026-08-13 10:09:14.600055	2026-08-13 10:09:14.600055	1.30
475	66	2	75.50	17.20	2026-08-13 10:09:14.600055	2026-08-13 10:09:14.600055	1.50
476	66	4	16.50	12.00	2026-08-13 10:09:14.600055	2026-08-13 10:09:14.600055	1.00
477	66	11	16.70	6.00	2026-08-13 10:09:14.600055	2026-08-13 10:09:14.600055	1.00
478	66	8	15.50	15.50	2026-08-13 10:09:14.600055	2026-08-13 10:09:14.600055	1.50
479	66	5	24.50	\N	2026-08-13 10:09:14.600055	2026-08-13 10:09:14.600055	0.50
480	66	5	45.50	17.50	2026-08-13 10:09:14.600055	2026-08-13 10:09:14.600055	1.00
481	66	10	42.80	2.50	2026-08-13 10:09:14.600055	2026-08-13 10:09:14.600055	3.50
777	88	1	606.00	165.00	2026-08-21 08:46:12.689041	2026-08-21 08:46:12.689041	2.00
778	88	1	102.30	33.80	2026-08-21 08:46:12.689041	2026-08-21 08:46:12.689041	2.50
496	67	11	212.40	135.10	2026-08-13 11:45:32.007176	2026-08-13 11:45:32.007176	1.00
497	67	7	100.50	66.00	2026-08-13 11:45:32.007176	2026-08-13 11:45:32.007176	2.00
498	67	9	120.00	75.40	2026-08-13 11:45:32.007176	2026-08-13 11:45:32.007176	1.30
499	67	6	120.00	52.60	2026-08-13 11:45:32.007176	2026-08-13 11:45:32.007176	3.00
500	67	1	255.00	150.20	2026-08-13 11:45:32.007176	2026-08-13 11:45:32.007176	4.00
501	67	2	207.70	58.40	2026-08-13 11:45:32.007176	2026-08-13 11:45:32.007176	5.50
502	67	6	265.90	8.40	2026-08-13 11:45:32.007176	2026-08-13 11:45:32.007176	1.50
503	67	4	170.90	122.70	2026-08-13 11:45:32.007176	2026-08-13 11:45:32.007176	1.00
504	67	5	97.30	80.20	2026-08-13 11:45:32.007176	2026-08-13 11:45:32.007176	1.70
505	67	1	362.60	79.50	2026-08-13 11:45:32.007176	2026-08-13 11:45:32.007176	2.00
506	67	5	80.20	51.30	2026-08-13 11:45:32.007176	2026-08-13 11:45:32.007176	1.00
507	67	6	4.00	\N	2026-08-13 11:45:32.007176	2026-08-13 11:45:32.007176	2.00
508	67	1	525.10	190.10	2026-08-13 11:45:32.007176	2026-08-13 11:45:32.007176	3.00
509	67	10	40.90	9.60	2026-08-13 11:45:32.007176	2026-08-13 11:45:32.007176	3.50
510	68	1	622.00	248.50	2026-08-14 07:20:03.722021	2026-08-14 07:20:03.722021	2.00
511	68	9	46.50	37.50	2026-08-14 07:20:03.722021	2026-08-14 07:20:03.722021	1.30
512	68	2	84.50	73.40	2026-08-14 07:20:03.722021	2026-08-14 07:20:03.722021	3.30
513	68	4	14.00	11.80	2026-08-14 07:20:03.722021	2026-08-14 07:20:03.722021	1.00
514	68	8	21.00	12.00	2026-08-14 07:20:03.722021	2026-08-14 07:20:03.722021	1.50
515	68	10	20.00	13.80	2026-08-14 07:20:03.722021	2026-08-14 07:20:03.722021	3.50
516	68	12	37.50	5.80	2026-08-14 07:20:03.722021	2026-08-14 07:20:03.722021	1.50
517	68	5	90.50	43.00	2026-08-14 07:20:03.722021	2026-08-14 07:20:03.722021	1.00
518	68	6	11.00	10.90	2026-08-14 07:20:03.722021	2026-08-14 07:20:03.722021	1.50
544	69	4	12.00	11.80	2026-08-14 07:29:06.601788	2026-08-14 07:29:06.601788	1.00
545	69	6	23.40	14.15	2026-08-14 07:29:06.601788	2026-08-14 07:29:06.601788	1.50
546	69	2	85.00	36.15	2026-08-14 07:29:06.601788	2026-08-14 07:29:06.601788	1.50
547	69	9	40.00	8.00	2026-08-14 07:29:06.601788	2026-08-14 07:29:06.601788	1.30
548	69	1	624.00	316.50	2026-08-14 07:29:06.601788	2026-08-14 07:29:06.601788	2.00
549	69	10	37.90	16.45	2026-08-14 07:29:06.601788	2026-08-14 07:29:06.601788	3.50
550	69	5	77.00	53.00	2026-08-14 07:29:06.601788	2026-08-14 07:29:06.601788	1.00
551	69	12	33.50	5.00	2026-08-14 07:29:06.601788	2026-08-14 07:29:06.601788	1.50
552	69	7	9.00	0.50	2026-08-14 07:29:06.601788	2026-08-14 07:29:06.601788	2.00
553	69	8	20.50	2.60	2026-08-14 07:29:06.601788	2026-08-14 07:29:06.601788	1.50
554	70	1	601.50	367.00	2026-08-15 06:34:45.972718	2026-08-15 06:34:45.972718	2.00
555	70	9	46.50	13.50	2026-08-15 06:34:45.972718	2026-08-15 06:34:45.972718	1.30
556	70	2	114.60	33.00	2026-08-15 06:34:45.972718	2026-08-15 06:34:45.972718	1.50
557	70	8	18.50	9.00	2026-08-15 06:34:45.972718	2026-08-15 06:34:45.972718	1.50
558	70	12	15.50	2.70	2026-08-15 06:34:45.972718	2026-08-15 06:34:45.972718	1.50
559	70	1	122.00	61.00	2026-08-15 06:34:45.972718	2026-08-15 06:34:45.972718	3.00
560	70	10	15.65	3.30	2026-08-15 06:34:45.972718	2026-08-15 06:34:45.972718	3.50
561	70	11	35.00	5.50	2026-08-15 06:34:45.972718	2026-08-15 06:34:45.972718	1.00
562	71	1	589.50	269.50	2026-08-15 06:39:56.42786	2026-08-15 06:39:56.42786	2.00
563	71	9	35.00	24.70	2026-08-15 06:39:56.42786	2026-08-15 06:39:56.42786	1.30
564	71	2	70.00	54.90	2026-08-15 06:39:56.42786	2026-08-15 06:39:56.42786	3.00
565	71	8	22.50	21.90	2026-08-15 06:39:56.42786	2026-08-15 06:39:56.42786	1.50
566	71	11	19.00	2.70	2026-08-15 06:39:56.42786	2026-08-15 06:39:56.42786	1.00
567	71	5	65.50	41.50	2026-08-15 06:39:56.42786	2026-08-15 06:39:56.42786	1.00
568	71	1	207.50	135.50	2026-08-15 06:39:56.42786	2026-08-15 06:39:56.42786	3.00
569	71	10	13.45	0.80	2026-08-15 06:39:56.42786	2026-08-15 06:39:56.42786	3.50
779	88	9	41.00	21.50	2026-08-21 08:46:12.689041	2026-08-21 08:46:12.689041	1.30
780	88	2	78.60	12.10	2026-08-21 08:46:12.689041	2026-08-21 08:46:12.689041	2.00
781	88	8	31.00	27.00	2026-08-21 08:46:12.689041	2026-08-21 08:46:12.689041	1.50
782	88	7	12.50	5.00	2026-08-21 08:46:12.689041	2026-08-21 08:46:12.689041	2.00
783	88	5	85.00	39.00	2026-08-21 08:46:12.689041	2026-08-21 08:46:12.689041	1.00
784	88	4	8.80	4.50	2026-08-21 08:46:12.689041	2026-08-21 08:46:12.689041	1.10
785	88	13	4.80	0.50	2026-08-21 08:46:12.689041	2026-08-21 08:46:12.689041	8.00
579	72	8	28.00	12.00	2026-08-16 06:36:55.94842	2026-08-16 06:36:55.94842	1.50
580	72	11	16.00	2.65	2026-08-16 06:36:55.94842	2026-08-16 06:36:55.94842	1.00
581	72	5	71.40	10.50	2026-08-16 06:36:55.94842	2026-08-16 06:36:55.94842	1.00
582	72	1	125.50	74.60	2026-08-16 06:36:55.94842	2026-08-16 06:36:55.94842	3.00
583	72	10	9.60	0.75	2026-08-16 06:36:55.94842	2026-08-16 06:36:55.94842	3.50
584	72	1	593.00	209.50	2026-08-16 06:36:55.94842	2026-08-16 06:36:55.94842	2.00
585	72	9	21.50	8.00	2026-08-16 06:36:55.94842	2026-08-16 06:36:55.94842	1.30
586	72	2	109.00	34.00	2026-08-16 06:36:55.94842	2026-08-16 06:36:55.94842	1.50
587	72	6	36.00	8.25	2026-08-16 06:36:55.94842	2026-08-16 06:36:55.94842	2.00
588	72	13	3.35	0.45	2026-08-16 06:36:55.94842	2026-08-16 06:36:55.94842	7.97
589	73	1	598.50	176.50	2026-08-16 06:42:33.105531	2026-08-16 06:42:33.105531	2.00
590	73	9	58.50	36.50	2026-08-16 06:42:33.105531	2026-08-16 06:42:33.105531	1.30
591	73	2	47.50	31.50	2026-08-16 06:42:33.105531	2026-08-16 06:42:33.105531	1.50
592	73	8	32.90	26.00	2026-08-16 06:42:33.105531	2026-08-16 06:42:33.105531	1.50
593	73	6	30.50	6.35	2026-08-16 06:42:33.105531	2026-08-16 06:42:33.105531	2.00
594	73	5	62.50	30.50	2026-08-16 06:42:33.105531	2026-08-16 06:42:33.105531	1.00
595	73	1	213.50	86.30	2026-08-16 06:42:33.105531	2026-08-16 06:42:33.105531	3.00
596	73	10	12.40	0.65	2026-08-16 06:42:33.105531	2026-08-16 06:42:33.105531	3.50
597	73	13	3.45	0.40	2026-08-16 06:42:33.105531	2026-08-16 06:42:33.105531	8.00
598	74	2	986.50	\N	2026-08-17 09:24:51.384637	2026-08-17 09:24:51.384637	3.63
599	75	1	501.00	96.00	2026-08-17 09:39:18.495066	2026-08-17 09:39:18.495066	2.00
600	75	9	34.50	14.50	2026-08-17 09:39:18.495066	2026-08-17 09:39:18.495066	1.30
601	75	2	97.00	11.40	2026-08-17 09:39:18.495066	2026-08-17 09:39:18.495066	2.00
602	75	8	29.50	7.65	2026-08-17 09:39:18.495066	2026-08-17 09:39:18.495066	1.30
603	75	7	33.00	20.50	2026-08-17 09:39:18.495066	2026-08-17 09:39:18.495066	2.00
604	75	5	79.00	58.50	2026-08-17 09:39:18.495066	2026-08-17 09:39:18.495066	1.00
605	75	1	90.10	44.80	2026-08-17 09:39:18.495066	2026-08-17 09:39:18.495066	3.00
606	75	13	8.25	0.95	2026-08-17 09:39:18.495066	2026-08-17 09:39:18.495066	8.00
607	75	12	37.70	5.50	2026-08-17 09:39:18.495066	2026-08-17 09:39:18.495066	1.50
608	76	1	581.00	253.00	2026-08-17 09:41:47.298768	2026-08-17 09:41:47.298768	2.00
609	76	9	34.00	19.00	2026-08-17 09:41:47.298768	2026-08-17 09:41:47.298768	1.30
610	76	2	101.00	15.10	2026-08-17 09:41:47.298768	2026-08-17 09:41:47.298768	2.00
611	76	8	26.00	13.00	2026-08-17 09:41:47.298768	2026-08-17 09:41:47.298768	1.50
612	76	7	18.00	3.50	2026-08-17 09:41:47.298768	2026-08-17 09:41:47.298768	2.00
613	76	5	76.00	43.00	2026-08-17 09:41:47.298768	2026-08-17 09:41:47.298768	1.00
614	76	1	70.45	35.85	2026-08-17 09:41:47.298768	2026-08-17 09:41:47.298768	3.00
615	76	13	12.00	2.65	2026-08-17 09:41:47.298768	2026-08-17 09:41:47.298768	8.00
616	76	12	38.00	5.40	2026-08-17 09:41:47.298768	2026-08-17 09:41:47.298768	1.50
617	77	2	300.00	\N	2026-08-19 09:17:48.967917	2026-08-19 09:17:48.967917	3.00
618	78	1	630.50	319.00	2026-08-19 09:24:35.33187	2026-08-19 09:24:35.33187	2.00
619	78	9	46.00	10.50	2026-08-19 09:24:35.33187	2026-08-19 09:24:35.33187	1.30
620	78	1	106.50	44.00	2026-08-19 09:24:35.33187	2026-08-19 09:24:35.33187	3.00
621	78	2	86.90	10.05	2026-08-19 09:24:35.33187	2026-08-19 09:24:35.33187	2.00
622	78	8	20.50	2.50	2026-08-19 09:24:35.33187	2026-08-19 09:24:35.33187	1.50
623	78	7	18.50	2.50	2026-08-19 09:24:35.33187	2026-08-19 09:24:35.33187	2.00
624	78	5	72.00	50.00	2026-08-19 09:24:35.33187	2026-08-19 09:24:35.33187	1.00
625	78	12	39.00	6.50	2026-08-19 09:24:35.33187	2026-08-19 09:24:35.33187	1.50
626	78	4	82.50	18.00	2026-08-19 09:24:35.33187	2026-08-19 09:24:35.33187	1.10
627	78	6	34.50	7.40	2026-08-19 09:24:35.33187	2026-08-19 09:24:35.33187	2.00
628	79	1	630.50	219.50	2026-08-19 09:28:42.458664	2026-08-19 09:28:42.458664	2.00
629	79	1	106.00	58.80	2026-08-19 09:28:42.458664	2026-08-19 09:28:42.458664	3.00
630	79	9	52.00	39.00	2026-08-19 09:28:42.458664	2026-08-19 09:28:42.458664	1.30
631	79	2	55.50	36.70	2026-08-19 09:28:42.458664	2026-08-19 09:28:42.458664	2.00
632	79	8	20.00	16.40	2026-08-19 09:28:42.458664	2026-08-19 09:28:42.458664	1.50
633	79	7	18.30	18.20	2026-08-19 09:28:42.458664	2026-08-19 09:28:42.458664	2.00
634	79	5	88.00	67.00	2026-08-19 09:28:42.458664	2026-08-19 09:28:42.458664	1.00
635	79	12	32.50	5.40	2026-08-19 09:28:42.458664	2026-08-19 09:28:42.458664	1.50
636	79	4	83.50	16.00	2026-08-19 09:28:42.458664	2026-08-19 09:28:42.458664	1.10
637	79	6	28.50	17.20	2026-08-19 09:28:42.458664	2026-08-19 09:28:42.458664	2.00
824	92	8	20.50	10.00	2026-08-23 07:37:45.932022	2026-08-23 07:37:45.932022	1.50
825	92	2	107.50	6.20	2026-08-23 07:37:45.932022	2026-08-23 07:37:45.932022	2.00
826	92	9	47.00	22.50	2026-08-23 07:37:45.932022	2026-08-23 07:37:45.932022	1.30
827	92	1	106.70	33.20	2026-08-23 07:37:45.932022	2026-08-23 07:37:45.932022	3.00
828	92	1	685.50	341.50	2026-08-23 07:37:45.932022	2026-08-23 07:37:45.932022	2.00
829	92	4	52.00	43.50	2026-08-23 07:37:45.932022	2026-08-23 07:37:45.932022	1.10
830	92	5	58.50	30.00	2026-08-23 07:37:45.932022	2026-08-23 07:37:45.932022	1.00
831	92	7	36.60	22.50	2026-08-23 07:37:45.932022	2026-08-23 07:37:45.932022	2.00
845	97	5	42.50	\N	2026-08-23 10:03:17.128658	2026-08-23 10:03:17.128658	1.50
861	99	1	60.00	\N	2026-08-23 10:12:00.326632	2026-08-23 10:12:00.326632	3.00
862	99	6	30.00	\N	2026-08-23 10:12:00.326632	2026-08-23 10:12:00.326632	3.30
863	99	5	300.00	\N	2026-08-23 10:12:00.326632	2026-08-23 10:12:00.326632	1.50
864	99	9	100.00	\N	2026-08-23 10:12:00.326632	2026-08-23 10:12:00.326632	1.10
865	99	7	100.00	\N	2026-08-23 10:12:00.326632	2026-08-23 10:12:00.326632	1.50
866	99	8	100.00	\N	2026-08-23 10:12:00.326632	2026-08-23 10:12:00.326632	1.50
653	80	5	410.50	6.20	2026-08-19 09:41:48.058645	2026-08-19 09:41:48.058645	1.00
654	80	7	86.50	37.30	2026-08-19 09:41:48.058645	2026-08-19 09:41:48.058645	2.00
655	80	9	128.60	35.90	2026-08-19 09:41:48.058645	2026-08-19 09:41:48.058645	1.30
656	80	4	33.00	18.50	2026-08-19 09:41:48.058645	2026-08-19 09:41:48.058645	1.00
657	80	13	15.20	2.40	2026-08-19 09:41:48.058645	2026-08-19 09:41:48.058645	8.00
658	80	2	141.50	54.30	2026-08-19 09:41:48.058645	2026-08-19 09:41:48.058645	5.50
659	80	6	205.00	42.10	2026-08-19 09:41:48.058645	2026-08-19 09:41:48.058645	1.50
660	80	1	2958.80	473.70	2026-08-19 09:41:48.058645	2026-08-19 09:41:48.058645	2.00
661	80	8	53.80	19.90	2026-08-19 09:41:48.058645	2026-08-19 09:41:48.058645	1.50
662	80	6	60.50	8.10	2026-08-19 09:41:48.058645	2026-08-19 09:41:48.058645	2.00
663	80	2	77.40	30.80	2026-08-19 09:41:48.058645	2026-08-19 09:41:48.058645	1.50
867	99	12	100.00	\N	2026-08-23 10:12:00.326632	2026-08-23 10:12:00.326632	1.50
664	80	12	143.50	20.80	2026-08-19 09:41:48.058645	2026-08-19 09:41:48.058645	1.50
665	80	10	90.40	6.40	2026-08-19 09:41:48.058645	2026-08-19 09:41:48.058645	3.50
666	80	1	544.10	155.30	2026-08-19 09:41:48.058645	2026-08-19 09:41:48.058645	3.00
667	80	11	99.60	18.30	2026-08-19 09:41:48.058645	2026-08-19 09:41:48.058645	1.00
668	80	14	7.10	0.30	2026-08-19 09:41:48.058645	2026-08-19 09:41:48.058645	12.00
669	81	8	48.50	39.90	2026-08-19 09:45:29.120267	2026-08-19 09:45:29.120267	1.50
670	81	9	235.10	77.90	2026-08-19 09:45:29.120267	2026-08-19 09:45:29.120267	1.30
671	81	5	148.00	38.50	2026-08-19 09:45:29.120267	2026-08-19 09:45:29.120267	1.00
672	81	2	40.60	7.00	2026-08-19 09:45:29.120267	2026-08-19 09:45:29.120267	5.50
673	81	4	32.60	29.40	2026-08-19 09:45:29.120267	2026-08-19 09:45:29.120267	1.00
674	81	6	153.70	48.20	2026-08-19 09:45:29.120267	2026-08-19 09:45:29.120267	1.50
675	81	11	100.40	46.60	2026-08-19 09:45:29.120267	2026-08-19 09:45:29.120267	1.00
676	81	1	1363.50	384.30	2026-08-19 09:45:29.120267	2026-08-19 09:45:29.120267	2.00
677	81	7	57.80	39.80	2026-08-19 09:45:29.120267	2026-08-19 09:45:29.120267	2.00
678	81	1	239.20	147.50	2026-08-19 09:45:29.120267	2026-08-19 09:45:29.120267	3.00
679	81	10	46.30	9.40	2026-08-19 09:45:29.120267	2026-08-19 09:45:29.120267	3.50
680	81	14	7.30	0.30	2026-08-19 09:45:29.120267	2026-08-19 09:45:29.120267	12.00
681	81	12	75.00	25.40	2026-08-19 09:45:29.120267	2026-08-19 09:45:29.120267	1.50
682	81	2	38.00	28.60	2026-08-19 09:45:29.120267	2026-08-19 09:45:29.120267	1.50
683	81	13	5.00	0.30	2026-08-19 09:45:29.120267	2026-08-19 09:45:29.120267	8.00
684	82	1	587.00	359.50	2026-08-20 10:10:09.074213	2026-08-20 10:10:09.074213	2.00
685	82	1	99.70	64.00	2026-08-20 10:10:09.074213	2026-08-20 10:10:09.074213	3.00
686	82	9	42.50	15.50	2026-08-20 10:10:09.074213	2026-08-20 10:10:09.074213	1.30
687	82	2	81.90	10.90	2026-08-20 10:10:09.074213	2026-08-20 10:10:09.074213	2.00
688	82	8	60.50	46.00	2026-08-20 10:10:09.074213	2026-08-20 10:10:09.074213	1.50
689	82	7	19.00	3.10	2026-08-20 10:10:09.074213	2026-08-20 10:10:09.074213	2.00
690	82	5	50.00	12.00	2026-08-20 10:10:09.074213	2026-08-20 10:10:09.074213	1.00
691	82	12	19.50	2.50	2026-08-20 10:10:09.074213	2026-08-20 10:10:09.074213	1.50
692	82	4	76.00	36.00	2026-08-20 10:10:09.074213	2026-08-20 10:10:09.074213	1.10
693	82	6	35.00	5.50	2026-08-20 10:10:09.074213	2026-08-20 10:10:09.074213	2.00
787	90	1	582.50	281.50	2026-08-22 06:56:43.211797	2026-08-22 06:56:43.211797	2.00
788	90	1	105.40	64.80	2026-08-22 06:56:43.211797	2026-08-22 06:56:43.211797	2.50
789	90	9	35.50	25.50	2026-08-22 06:56:43.211797	2026-08-22 06:56:43.211797	1.30
790	90	2	55.90	29.55	2026-08-22 06:56:43.211797	2026-08-22 06:56:43.211797	2.00
791	90	8	27.00	24.50	2026-08-22 06:56:43.211797	2026-08-22 06:56:43.211797	1.50
792	90	7	22.00	21.40	2026-08-22 06:56:43.211797	2026-08-22 06:56:43.211797	2.00
793	90	5	84.00	29.50	2026-08-22 06:56:43.211797	2026-08-22 06:56:43.211797	1.00
794	90	13	4.60	0.65	2026-08-22 06:56:43.211797	2026-08-22 06:56:43.211797	8.00
795	90	2	38.00	24.50	2026-08-22 06:56:43.211797	2026-08-22 06:56:43.211797	5.50
705	83	7	18.20	12.50	2026-08-20 10:15:39.257175	2026-08-20 10:15:39.257175	2.00
706	83	1	284.10	55.50	2026-08-20 10:15:39.257175	2026-08-20 10:15:39.257175	1.50
707	83	5	67.00	39.00	2026-08-20 10:15:39.257175	2026-08-20 10:15:39.257175	1.00
708	83	12	16.70	2.50	2026-08-20 10:15:39.257175	2026-08-20 10:15:39.257175	1.50
709	83	6	18.00	2.50	2026-08-20 10:15:39.257175	2026-08-20 10:15:39.257175	2.00
710	83	4	31.50	11.30	2026-08-20 10:15:39.257175	2026-08-20 10:15:39.257175	1.10
711	83	9	37.20	25.00	2026-08-20 10:15:39.257175	2026-08-20 10:15:39.257175	1.30
712	83	1	93.70	66.20	2026-08-20 10:15:39.257175	2026-08-20 10:15:39.257175	3.00
713	83	1	402.00	237.00	2026-08-20 10:15:39.257175	2026-08-20 10:15:39.257175	2.00
714	83	8	16.40	9.90	2026-08-20 10:15:39.257175	2026-08-20 10:15:39.257175	1.50
715	83	2	35.40	15.70	2026-08-20 10:15:39.257175	2026-08-20 10:15:39.257175	2.00
832	94	1	80.00	\N	2026-08-23 09:58:16.898662	2026-08-23 09:58:16.898662	3.10
833	94	6	80.00	\N	2026-08-23 09:58:16.898662	2026-08-23 09:58:16.898662	2.20
846	98	12	20.00	\N	2026-08-23 10:05:08.353671	2026-08-23 10:05:08.353671	1.50
847	98	8	19.00	\N	2026-08-23 10:05:08.353671	2026-08-23 10:05:08.353671	1.10
848	98	9	33.00	\N	2026-08-23 10:05:08.353671	2026-08-23 10:05:08.353671	1.10
849	98	2	20.00	\N	2026-08-23 10:05:08.353671	2026-08-23 10:05:08.353671	4.40
868	100	12	20.00	\N	2026-08-23 10:13:05.762839	2026-08-23 10:13:05.762839	1.50
869	100	8	19.00	\N	2026-08-23 10:13:05.762839	2026-08-23 10:13:05.762839	1.50
870	100	9	30.00	\N	2026-08-23 10:13:05.762839	2026-08-23 10:13:05.762839	1.30
877	103	1	30.00	\N	2026-08-23 10:17:19.804705	2026-08-23 10:17:19.804705	3.00
878	103	6	10.00	\N	2026-08-23 10:17:19.804705	2026-08-23 10:17:19.804705	3.30
879	103	5	300.00	\N	2026-08-23 10:17:19.804705	2026-08-23 10:17:19.804705	1.50
880	103	9	60.00	\N	2026-08-23 10:17:19.804705	2026-08-23 10:17:19.804705	1.10
881	103	12	100.00	\N	2026-08-23 10:17:19.804705	2026-08-23 10:17:19.804705	1.50
886	106	5	40.00	\N	2026-08-23 10:56:03.119947	2026-08-23 10:56:03.119947	1.50
887	106	12	30.00	\N	2026-08-23 10:56:03.119947	2026-08-23 10:56:03.119947	1.50
888	106	8	19.00	\N	2026-08-23 10:56:03.119947	2026-08-23 10:56:03.119947	1.10
889	106	6	17.00	\N	2026-08-23 10:56:03.119947	2026-08-23 10:56:03.119947	3.30
890	106	1	39.00	\N	2026-08-23 10:56:03.119947	2026-08-23 10:56:03.119947	4.00
891	106	2	19.00	\N	2026-08-23 10:56:03.119947	2026-08-23 10:56:03.119947	4.40
903	109	1	18.00	\N	2026-08-23 11:45:04.797073	2026-08-23 11:45:04.797073	4.00
904	109	6	9.00	\N	2026-08-23 11:45:04.797073	2026-08-23 11:45:04.797073	3.30
951	114	1	629.00	98.50	2026-08-26 07:29:58.653081	2026-08-26 07:29:58.653081	2.00
952	114	1	105.00	16.50	2026-08-26 07:29:58.653081	2026-08-26 07:29:58.653081	2.50
953	114	9	43.50	32.50	2026-08-26 07:29:58.653081	2026-08-26 07:29:58.653081	1.30
746	84	1	212.20	29.50	2026-08-20 10:39:03.41061	2026-08-20 10:39:03.41061	3.00
747	84	1	1104.00	209.00	2026-08-20 10:39:03.41061	2026-08-20 10:39:03.41061	2.00
748	84	6	145.90	24.90	2026-08-20 10:39:03.41061	2026-08-20 10:39:03.41061	1.50
749	84	9	135.90	28.50	2026-08-20 10:39:03.41061	2026-08-20 10:39:03.41061	1.30
750	84	8	111.30	36.40	2026-08-20 10:39:03.41061	2026-08-20 10:39:03.41061	1.50
751	84	14	6.60	0.30	2026-08-20 10:39:03.41061	2026-08-20 10:39:03.41061	12.00
752	84	2	36.50	6.20	2026-08-20 10:39:03.41061	2026-08-20 10:39:03.41061	1.50
753	84	7	81.00	52.00	2026-08-20 10:39:03.41061	2026-08-20 10:39:03.41061	2.00
754	84	4	114.10	107.00	2026-08-20 10:39:03.41061	2026-08-20 10:39:03.41061	0.50
755	84	11	143.40	41.90	2026-08-20 10:39:03.41061	2026-08-20 10:39:03.41061	1.00
954	114	2	104.40	83.40	2026-08-26 07:29:58.653081	2026-08-26 07:29:58.653081	2.00
955	114	8	14.50	7.50	2026-08-26 07:29:58.653081	2026-08-26 07:29:58.653081	1.50
956	114	7	32.50	28.00	2026-08-26 07:29:58.653081	2026-08-26 07:29:58.653081	2.00
957	114	5	88.00	52.60	2026-08-26 07:29:58.653081	2026-08-26 07:29:58.653081	0.50
958	114	4	38.50	35.50	2026-08-26 07:29:58.653081	2026-08-26 07:29:58.653081	1.10
959	114	12	19.00	2.50	2026-08-26 07:29:58.653081	2026-08-26 07:29:58.653081	1.50
756	84	5	204.70	67.10	2026-08-20 10:39:03.41061	2026-08-20 10:39:03.41061	1.00
757	84	10	62.10	9.60	2026-08-20 10:39:03.41061	2026-08-20 10:39:03.41061	3.50
758	84	13	5.30	0.30	2026-08-20 10:39:03.41061	2026-08-20 10:39:03.41061	8.00
759	84	12	76.00	10.40	2026-08-20 10:39:03.41061	2026-08-20 10:39:03.41061	1.50
760	84	2	164.70	33.80	2026-08-20 10:39:03.41061	2026-08-20 10:39:03.41061	5.50
761	84	1	176.00	20.80	2026-08-20 10:39:03.41061	2026-08-20 10:39:03.41061	2.00
762	84	2	27.00	1.40	2026-08-20 10:39:03.41061	2026-08-20 10:39:03.41061	2.00
796	91	1	720.00	381.50	2026-08-22 07:02:20.93275	2026-08-22 07:02:20.93275	2.00
797	91	1	103.10	49.50	2026-08-22 07:02:20.93275	2026-08-22 07:02:20.93275	3.00
798	91	9	40.00	23.00	2026-08-22 07:02:20.93275	2026-08-22 07:02:20.93275	1.30
799	91	2	86.00	3.20	2026-08-22 07:02:20.93275	2026-08-22 07:02:20.93275	2.00
800	91	8	23.00	7.50	2026-08-22 07:02:20.93275	2026-08-22 07:02:20.93275	1.50
801	91	7	28.50	10.70	2026-08-22 07:02:20.93275	2026-08-22 07:02:20.93275	2.00
802	91	5	78.00	58.50	2026-08-22 07:02:20.93275	2026-08-22 07:02:20.93275	1.00
803	91	13	5.80	0.45	2026-08-22 07:02:20.93275	2026-08-22 07:02:20.93275	8.00
804	91	4	9.50	3.50	2026-08-22 07:02:20.93275	2026-08-22 07:02:20.93275	1.10
850	96	6	10.00	\N	2026-08-23 10:06:30.920854	2026-08-23 10:06:30.920854	2.00
851	96	5	218.00	\N	2026-08-23 10:06:30.920854	2026-08-23 10:06:30.920854	1.50
852	96	9	32.00	\N	2026-08-23 10:06:30.920854	2026-08-23 10:06:30.920854	1.00
853	96	7	10.00	\N	2026-08-23 10:06:30.920854	2026-08-23 10:06:30.920854	1.50
854	96	8	18.00	\N	2026-08-23 10:06:30.920854	2026-08-23 10:06:30.920854	1.50
855	96	12	38.50	\N	2026-08-23 10:06:30.920854	2026-08-23 10:06:30.920854	1.50
856	96	1	38.50	\N	2026-08-23 10:06:30.920854	2026-08-23 10:06:30.920854	2.00
871	101	5	215.00	\N	2026-08-23 10:14:32.736899	2026-08-23 10:14:32.736899	1.50
872	101	9	59.00	\N	2026-08-23 10:14:32.736899	2026-08-23 10:14:32.736899	0.99
873	101	6	10.00	\N	2026-08-23 10:14:32.736899	2026-08-23 10:14:32.736899	2.00
874	101	1	25.00	\N	2026-08-23 10:14:32.736899	2026-08-23 10:14:32.736899	2.00
882	104	7	62.00	\N	2026-08-23 10:17:43.458887	2026-08-23 10:17:43.458887	1.50
892	107	1	45.00	\N	2026-08-23 11:41:43.692136	2026-08-23 11:41:43.692136	4.00
893	107	6	20.00	\N	2026-08-23 11:41:43.692136	2026-08-23 11:41:43.692136	3.30
894	107	9	100.00	\N	2026-08-23 11:41:43.692136	2026-08-23 11:41:43.692136	1.30
895	107	8	100.00	\N	2026-08-23 11:41:43.692136	2026-08-23 11:41:43.692136	1.50
896	107	5	200.00	\N	2026-08-23 11:41:43.692136	2026-08-23 11:41:43.692136	1.50
905	110	1	697.50	391.00	2026-08-25 07:13:04.491874	2026-08-25 07:13:04.491874	2.00
906	110	1	106.20	40.40	2026-08-25 07:13:04.491874	2026-08-25 07:13:04.491874	3.00
907	110	9	53.00	34.50	2026-08-25 07:13:04.491874	2026-08-25 07:13:04.491874	1.30
908	110	2	141.75	20.00	2026-08-25 07:13:04.491874	2026-08-25 07:13:04.491874	2.00
909	110	8	29.50	13.50	2026-08-25 07:13:04.491874	2026-08-25 07:13:04.491874	1.50
910	110	7	20.00	15.65	2026-08-25 07:13:04.491874	2026-08-25 07:13:04.491874	2.00
911	110	5	53.50	24.50	2026-08-25 07:13:04.491874	2026-08-25 07:13:04.491874	1.00
912	110	4	43.50	26.35	2026-08-25 07:13:04.491874	2026-08-25 07:13:04.491874	1.10
913	110	10	41.90	1.90	2026-08-25 07:13:04.491874	2026-08-25 07:13:04.491874	3.50
914	110	12	34.50	5.35	2026-08-25 07:13:04.491874	2026-08-25 07:13:04.491874	1.50
927	111	2	106.20	92.30	2026-08-25 07:22:05.953599	2026-08-25 07:22:05.953599	2.00
928	111	1	106.00	17.50	2026-08-25 07:22:05.953599	2026-08-25 07:22:05.953599	2.50
929	111	1	584.00	122.00	2026-08-25 07:22:05.953599	2026-08-25 07:22:05.953599	2.00
930	111	8	18.00	8.00	2026-08-25 07:22:05.953599	2026-08-25 07:22:05.953599	1.50
931	111	7	18.50	15.50	2026-08-25 07:22:05.953599	2026-08-25 07:22:05.953599	2.00
932	111	5	62.00	21.00	2026-08-25 07:22:05.953599	2026-08-25 07:22:05.953599	1.00
933	111	4	29.50	22.70	2026-08-25 07:22:05.953599	2026-08-25 07:22:05.953599	1.10
934	111	12	37.50	7.50	2026-08-25 07:22:05.953599	2026-08-25 07:22:05.953599	1.50
935	111	10	31.80	2.25	2026-08-25 07:22:05.953599	2026-08-25 07:22:05.953599	3.50
936	111	2	28.90	12.90	2026-08-25 07:22:05.953599	2026-08-25 07:22:05.953599	5.50
937	111	6	19.00	2.50	2026-08-25 07:22:05.953599	2026-08-25 07:22:05.953599	2.50
938	111	9	29.00	21.00	2026-08-25 07:22:05.953599	2026-08-25 07:22:05.953599	1.30
940	113	1	623.50	249.50	2026-08-26 07:27:01.41247	2026-08-26 07:27:01.41247	2.00
941	113	1	104.40	68.20	2026-08-26 07:27:01.41247	2026-08-26 07:27:01.41247	3.00
942	113	9	43.00	14.00	2026-08-26 07:27:01.41247	2026-08-26 07:27:01.41247	1.30
943	113	2	107.00	26.50	2026-08-26 07:27:01.41247	2026-08-26 07:27:01.41247	2.00
944	113	8	8.00	8.00	2026-08-26 07:27:01.41247	2026-08-26 07:27:01.41247	1.50
945	113	7	32.00	16.00	2026-08-26 07:27:01.41247	2026-08-26 07:27:01.41247	2.00
946	113	5	87.50	\N	2026-08-26 07:27:01.41247	2026-08-26 07:27:01.41247	0.50
947	113	4	44.50	43.20	2026-08-26 07:27:01.41247	2026-08-26 07:27:01.41247	1.10
948	113	12	19.50	2.60	2026-08-26 07:27:01.41247	2026-08-26 07:27:01.41247	1.50
949	113	10	37.80	3.50	2026-08-26 07:27:01.41247	2026-08-26 07:27:01.41247	3.50
950	113	13	4.90	0.60	2026-08-26 07:27:01.41247	2026-08-26 07:27:01.41247	8.00
960	114	2	36.70	32.50	2026-08-26 07:29:58.653081	2026-08-26 07:29:58.653081	5.50
961	114	10	39.50	10.80	2026-08-26 07:29:58.653081	2026-08-26 07:29:58.653081	3.50
962	114	13	5.50	0.50	2026-08-26 07:29:58.653081	2026-08-26 07:29:58.653081	8.00
963	115	9	132.50	42.00	2026-08-26 07:33:51.628642	2026-08-26 07:33:51.628642	1.30
964	115	5	321.00	11.90	2026-08-26 07:33:51.628642	2026-08-26 07:33:51.628642	1.00
965	115	8	52.80	14.70	2026-08-26 07:33:51.628642	2026-08-26 07:33:51.628642	1.50
966	115	7	91.80	38.70	2026-08-26 07:33:51.628642	2026-08-26 07:33:51.628642	2.00
967	115	2	81.10	14.70	2026-08-26 07:33:51.628642	2026-08-26 07:33:51.628642	2.00
968	115	4	174.10	48.90	2026-08-26 07:33:51.628642	2026-08-26 07:33:51.628642	1.10
969	115	6	114.50	18.30	2026-08-26 07:33:51.628642	2026-08-26 07:33:51.628642	2.00
970	115	1	575.50	151.80	2026-08-26 07:33:51.628642	2026-08-26 07:33:51.628642	3.00
971	115	1	3413.80	699.00	2026-08-26 07:33:51.628642	2026-08-26 07:33:51.628642	2.00
972	115	10	49.20	2.20	2026-08-26 07:33:51.628642	2026-08-26 07:33:51.628642	3.50
973	115	2	23.00	2.60	2026-08-26 07:33:51.628642	2026-08-26 07:33:51.628642	1.50
974	115	12	132.10	19.50	2026-08-26 07:33:51.628642	2026-08-26 07:33:51.628642	1.50
975	115	2	160.20	53.60	2026-08-26 07:33:51.628642	2026-08-26 07:33:51.628642	5.50
976	115	13	16.80	1.40	2026-08-26 07:33:51.628642	2026-08-26 07:33:51.628642	8.00
977	115	6	19.20	2.60	2026-08-26 07:33:51.628642	2026-08-26 07:33:51.628642	2.50
978	116	9	267.60	121.70	2026-08-26 07:38:21.785148	2026-08-26 07:38:21.785148	1.30
979	116	5	246.20	90.70	2026-08-26 07:38:21.785148	2026-08-26 07:38:21.785148	1.00
980	116	2	25.30	9.40	2026-08-26 07:38:21.785148	2026-08-26 07:38:21.785148	2.00
981	116	2	40.00	34.00	2026-08-26 07:38:21.785148	2026-08-26 07:38:21.785148	5.50
982	116	4	111.00	59.00	2026-08-26 07:38:21.785148	2026-08-26 07:38:21.785148	1.10
983	116	6	88.50	21.50	2026-08-26 07:38:21.785148	2026-08-26 07:38:21.785148	2.00
984	116	1	2075.00	744.40	2026-08-26 07:38:21.785148	2026-08-26 07:38:21.785148	2.00
985	116	1	222.70	88.90	2026-08-26 07:38:21.785148	2026-08-26 07:38:21.785148	3.00
986	116	8	45.30	26.00	2026-08-26 07:38:21.785148	2026-08-26 07:38:21.785148	1.50
987	116	7	105.90	71.30	2026-08-26 07:38:21.785148	2026-08-26 07:38:21.785148	2.00
988	116	12	120.30	36.20	2026-08-26 07:38:21.785148	2026-08-26 07:38:21.785148	1.50
989	116	11	14.70	4.00	2026-08-26 07:38:21.785148	2026-08-26 07:38:21.785148	1.00
990	116	6	19.50	9.80	2026-08-26 07:38:21.785148	2026-08-26 07:38:21.785148	2.50
991	116	10	49.70	35.00	2026-08-26 07:38:21.785148	2026-08-26 07:38:21.785148	3.50
992	116	4	10.20	8.70	2026-08-26 07:38:21.785148	2026-08-26 07:38:21.785148	1.00
993	116	2	15.70	10.20	2026-08-26 07:38:21.785148	2026-08-26 07:38:21.785148	1.50
994	116	13	14.90	1.40	2026-08-26 07:38:21.785148	2026-08-26 07:38:21.785148	8.00
995	117	5	600.00	\N	2026-08-26 07:41:02.146615	2026-08-26 07:41:02.146615	1.90
996	117	9	250.00	\N	2026-08-26 07:41:02.146615	2026-08-26 07:41:02.146615	1.50
997	117	8	180.00	\N	2026-08-26 07:41:02.146615	2026-08-26 07:41:02.146615	1.50
998	117	7	120.00	\N	2026-08-26 07:41:02.146615	2026-08-26 07:41:02.146615	1.50
999	117	12	90.00	\N	2026-08-26 07:41:02.146615	2026-08-26 07:41:02.146615	1.50
1000	118	1	40.00	\N	2026-08-26 07:45:21.582655	2026-08-26 07:45:21.582655	2.00
1001	118	9	60.00	\N	2026-08-26 07:45:21.582655	2026-08-26 07:45:21.582655	0.99
1002	118	8	18.00	\N	2026-08-26 07:45:21.582655	2026-08-26 07:45:21.582655	1.50
1003	119	5	43.00	\N	2026-08-26 07:47:05.401221	2026-08-26 07:47:05.401221	1.50
1004	119	7	19.00	\N	2026-08-26 07:47:05.401221	2026-08-26 07:47:05.401221	1.50
1005	119	1	10.00	\N	2026-08-26 07:47:05.401221	2026-08-26 07:47:05.401221	2.00
1006	120	2	70.00	\N	2026-08-26 07:47:34.194656	2026-08-26 07:47:34.194656	3.00
1007	121	8	18.00	\N	2026-08-26 07:48:39.89949	2026-08-26 07:48:39.89949	1.50
1008	121	12	37.50	\N	2026-08-26 07:48:39.89949	2026-08-26 07:48:39.89949	1.50
1009	121	5	21.50	\N	2026-08-26 07:48:39.89949	2026-08-26 07:48:39.89949	1.50
1011	122	7	90.50	49.80	2026-08-27 09:41:09.345561	2026-08-27 09:41:09.345561	2.00
1012	122	4	143.00	59.30	2026-08-27 09:41:09.345561	2026-08-27 09:41:09.345561	1.10
1013	122	9	178.40	55.00	2026-08-27 09:41:09.345561	2026-08-27 09:41:09.345561	1.30
1014	122	6	65.60	10.70	2026-08-27 09:41:09.345561	2026-08-27 09:41:09.345561	2.00
1015	122	2	293.80	67.60	2026-08-27 09:41:09.345561	2026-08-27 09:41:09.345561	2.00
1016	122	8	77.70	41.10	2026-08-27 09:41:09.345561	2026-08-27 09:41:09.345561	1.50
1017	122	12	198.70	64.90	2026-08-27 09:41:09.345561	2026-08-27 09:41:09.345561	1.50
1018	122	1	1396.80	367.90	2026-08-27 09:41:09.345561	2026-08-27 09:41:09.345561	2.00
1019	122	1	231.80	67.80	2026-08-27 09:41:09.345561	2026-08-27 09:41:09.345561	3.00
1020	122	2	135.50	53.80	2026-08-27 09:41:09.345561	2026-08-27 09:41:09.345561	5.50
1021	122	10	51.20	9.80	2026-08-27 09:41:09.345561	2026-08-27 09:41:09.345561	3.50
1022	122	5	116.00	19.20	2026-08-27 09:41:09.345561	2026-08-27 09:41:09.345561	1.00
1023	122	11	11.90	2.60	2026-08-27 09:41:09.345561	2026-08-27 09:41:09.345561	1.00
1024	122	13	11.20	1.60	2026-08-27 09:41:09.345561	2026-08-27 09:41:09.345561	8.00
1025	123	1	592.00	339.50	2026-08-27 09:45:18.976809	2026-08-27 09:45:18.976809	2.00
1026	123	1	62.80	15.10	2026-08-27 09:45:18.976809	2026-08-27 09:45:18.976809	3.00
1027	123	9	38.90	11.50	2026-08-27 09:45:18.976809	2026-08-27 09:45:18.976809	1.30
1028	123	2	105.70	61.60	2026-08-27 09:45:18.976809	2026-08-27 09:45:18.976809	2.00
1029	123	8	26.00	15.50	2026-08-27 09:45:18.976809	2026-08-27 09:45:18.976809	1.50
1030	123	7	31.60	20.80	2026-08-27 09:45:18.976809	2026-08-27 09:45:18.976809	2.00
1031	123	5	86.50	\N	2026-08-27 09:45:18.976809	2026-08-27 09:45:18.976809	0.50
1032	123	4	43.20	37.00	2026-08-27 09:45:18.976809	2026-08-27 09:45:18.976809	1.10
1033	123	12	41.20	6.50	2026-08-27 09:45:18.976809	2026-08-27 09:45:18.976809	1.50
1034	124	1	439.00	68.00	2026-08-27 09:50:50.656885	2026-08-27 09:50:50.656885	1.50
1035	124	1	99.50	14.00	2026-08-27 09:50:50.656885	2026-08-27 09:50:50.656885	2.00
1036	124	1	204.50	146.00	2026-08-27 09:50:50.656885	2026-08-27 09:50:50.656885	2.50
1037	124	9	54.50	45.20	2026-08-27 09:50:50.656885	2026-08-27 09:50:50.656885	1.30
1038	124	2	72.20	53.50	2026-08-27 09:50:50.656885	2026-08-27 09:50:50.656885	2.00
1039	124	8	27.00	16.80	2026-08-27 09:50:50.656885	2026-08-27 09:50:50.656885	1.50
1040	124	7	28.00	23.70	2026-08-27 09:50:50.656885	2026-08-27 09:50:50.656885	2.00
1041	124	5	52.60	48.20	2026-08-27 09:50:50.656885	2026-08-27 09:50:50.656885	0.50
1042	124	4	32.00	32.00	2026-08-27 09:50:50.656885	2026-08-27 09:50:50.656885	1.10
1043	124	12	39.40	35.70	2026-08-27 09:50:50.656885	2026-08-27 09:50:50.656885	1.50
1044	124	10	9.60	0.90	2026-08-27 09:50:50.656885	2026-08-27 09:50:50.656885	3.50
1045	124	2	32.50	18.90	2026-08-27 09:50:50.656885	2026-08-27 09:50:50.656885	5.50
1046	125	1	579.00	382.00	2026-08-29 07:02:36.220775	2026-08-29 07:02:36.220775	2.00
1047	125	1	29.60	9.00	2026-08-29 07:02:36.220775	2026-08-29 07:02:36.220775	3.00
1048	125	9	37.20	21.50	2026-08-29 07:02:36.220775	2026-08-29 07:02:36.220775	1.30
1049	125	2	151.90	107.90	2026-08-29 07:02:36.220775	2026-08-29 07:02:36.220775	2.00
1050	125	8	34.50	18.00	2026-08-29 07:02:36.220775	2026-08-29 07:02:36.220775	1.50
1051	125	7	40.40	26.50	2026-08-29 07:02:36.220775	2026-08-29 07:02:36.220775	2.00
1052	125	5	96.50	22.00	2026-08-29 07:02:36.220775	2026-08-29 07:02:36.220775	0.50
1053	125	12	70.10	15.80	2026-08-29 07:02:36.220775	2026-08-29 07:02:36.220775	1.50
1054	125	4	37.00	31.50	2026-08-29 07:02:36.220775	2026-08-29 07:02:36.220775	1.10
1058	126	1	138.00	59.30	2026-08-29 07:07:11.729073	2026-08-29 07:07:11.729073	2.50
1059	126	9	45.20	27.50	2026-08-29 07:07:11.729073	2026-08-29 07:07:11.729073	1.30
1060	126	1	611.00	266.00	2026-08-29 07:07:11.729073	2026-08-29 07:07:11.729073	2.00
1061	126	2	57.50	50.50	2026-08-29 07:07:11.729073	2026-08-29 07:07:11.729073	2.00
1062	126	8	16.80	14.00	2026-08-29 07:07:11.729073	2026-08-29 07:07:11.729073	1.50
1063	126	7	23.70	14.50	2026-08-29 07:07:11.729073	2026-08-29 07:07:11.729073	2.00
1064	126	5	65.40	\N	2026-08-29 07:07:11.729073	2026-08-29 07:07:11.729073	0.50
1065	126	4	31.90	28.50	2026-08-29 07:07:11.729073	2026-08-29 07:07:11.729073	1.10
1066	126	12	35.70	7.00	2026-08-29 07:07:11.729073	2026-08-29 07:07:11.729073	1.50
1067	126	2	34.90	22.30	2026-08-29 07:07:11.729073	2026-08-29 07:07:11.729073	5.50
1068	127	1	605.00	434.00	2026-08-29 07:12:56.610098	2026-08-29 07:12:56.610098	2.00
1069	127	1	102.50	42.60	2026-08-29 07:12:56.610098	2026-08-29 07:12:56.610098	3.00
1070	127	9	37.00	17.95	2026-08-29 07:12:56.610098	2026-08-29 07:12:56.610098	1.30
1071	127	2	110.90	70.00	2026-08-29 07:12:56.610098	2026-08-29 07:12:56.610098	1.00
1072	127	8	34.50	25.40	2026-08-29 07:12:56.610098	2026-08-29 07:12:56.610098	1.50
1073	127	7	44.50	32.00	2026-08-29 07:12:56.610098	2026-08-29 07:12:56.610098	2.00
1074	127	5	22.00	\N	2026-08-29 07:12:56.610098	2026-08-29 07:12:56.610098	0.50
1075	127	12	86.80	22.10	2026-08-29 07:12:56.610098	2026-08-29 07:12:56.610098	1.50
1076	127	4	31.50	25.00	2026-08-29 07:12:56.610098	2026-08-29 07:12:56.610098	1.10
1077	127	4	53.00	23.60	2026-08-29 07:12:56.610098	2026-08-29 07:12:56.610098	2.00
1078	127	13	7.20	0.55	2026-08-29 07:12:56.610098	2026-08-29 07:12:56.610098	8.00
1079	128	1	552.00	184.00	2026-08-29 07:19:44.854816	2026-08-29 07:19:44.854816	2.00
1080	128	1	129.90	53.60	2026-08-29 07:19:44.854816	2026-08-29 07:19:44.854816	2.50
1081	128	9	42.50	25.50	2026-08-29 07:19:44.854816	2026-08-29 07:19:44.854816	1.30
1082	128	2	50.50	37.65	2026-08-29 07:19:44.854816	2026-08-29 07:19:44.854816	1.00
1083	128	8	33.00	29.50	2026-08-29 07:19:44.854816	2026-08-29 07:19:44.854816	1.50
1084	128	7	33.00	32.50	2026-08-29 07:19:44.854816	2026-08-29 07:19:44.854816	2.00
1085	128	5	60.00	5.00	2026-08-29 07:19:44.854816	2026-08-29 07:19:44.854816	1.00
1086	128	4	28.50	26.00	2026-08-29 07:19:44.854816	2026-08-29 07:19:44.854816	1.10
1087	128	12	60.00	45.50	2026-08-29 07:19:44.854816	2026-08-29 07:19:44.854816	1.50
1088	128	2	39.30	30.50	2026-08-29 07:19:44.854816	2026-08-29 07:19:44.854816	5.50
1089	128	4	53.00	45.20	2026-08-29 07:19:44.854816	2026-08-29 07:19:44.854816	2.00
1090	128	13	6.00	2.75	2026-08-29 07:19:44.854816	2026-08-29 07:19:44.854816	8.00
1091	112	2	250.00	\N	2026-08-29 07:30:35.667775	2026-08-29 07:30:35.667775	3.08
1092	89	2	1490.50	\N	2026-08-29 07:31:33.714005	2026-08-29 07:31:33.714005	3.08
1093	85	2	1525.00	\N	2026-08-29 07:33:40.141157	2026-08-29 07:33:40.141157	3.08
1094	129	5	180.00	\N	2026-08-29 07:36:51.040702	2026-08-29 07:36:51.040702	1.50
1095	129	8	19.00	\N	2026-08-29 07:36:51.040702	2026-08-29 07:36:51.040702	1.50
1096	129	12	38.50	\N	2026-08-29 07:36:51.040702	2026-08-29 07:36:51.040702	1.50
1097	129	9	64.50	\N	2026-08-29 07:36:51.040702	2026-08-29 07:36:51.040702	0.99
1098	129	1	29.00	\N	2026-08-29 07:36:51.040702	2026-08-29 07:36:51.040702	2.00
1099	130	2	200.00	\N	2026-08-29 07:40:43.540118	2026-08-29 07:40:43.540118	3.00
1100	131	1	25.00	\N	2026-08-29 07:43:11.905656	2026-08-29 07:43:11.905656	3.00
1101	131	12	100.00	\N	2026-08-29 07:43:11.905656	2026-08-29 07:43:11.905656	1.50
1102	131	5	200.00	\N	2026-08-29 07:43:11.905656	2026-08-29 07:43:11.905656	1.50
1103	132	5	203.50	\N	2026-08-29 07:45:39.858173	2026-08-29 07:45:39.858173	1.50
1104	132	9	61.50	\N	2026-08-29 07:45:39.858173	2026-08-29 07:45:39.858173	0.99
1105	132	7	10.00	\N	2026-08-29 07:45:39.858173	2026-08-29 07:45:39.858173	1.50
1111	133	6	25.00	\N	2026-08-29 07:49:18.777884	2026-08-29 07:49:18.777884	3.50
1112	133	5	200.00	\N	2026-08-29 07:49:18.777884	2026-08-29 07:49:18.777884	1.50
1113	133	9	100.00	\N	2026-08-29 07:49:18.777884	2026-08-29 07:49:18.777884	1.30
1114	133	7	100.00	\N	2026-08-29 07:49:18.777884	2026-08-29 07:49:18.777884	1.50
1115	133	1	40.00	\N	2026-08-29 07:49:18.777884	2026-08-29 07:49:18.777884	4.00
1116	133	8	60.00	\N	2026-08-29 07:49:18.777884	2026-08-29 07:49:18.777884	1.50
1117	134	5	43.00	\N	2026-08-30 06:52:23.058243	2026-08-30 06:52:23.058243	1.50
1118	134	7	20.00	\N	2026-08-30 06:52:23.058243	2026-08-30 06:52:23.058243	1.36
1119	134	9	34.00	\N	2026-08-30 06:52:23.058243	2026-08-30 06:52:23.058243	1.10
1120	134	12	20.00	\N	2026-08-30 06:52:23.058243	2026-08-30 06:52:23.058243	0.90
1121	134	8	17.00	\N	2026-08-30 06:52:23.058243	2026-08-30 06:52:23.058243	1.10
1122	135	1	463.50	255.50	2026-08-30 06:57:17.910462	2026-08-30 06:57:17.910462	2.00
1123	135	1	99.40	45.55	2026-08-30 06:57:17.910462	2026-08-30 06:57:17.910462	3.00
1124	135	9	47.80	30.00	2026-08-30 06:57:17.910462	2026-08-30 06:57:17.910462	1.30
1125	135	2	99.00	27.60	2026-08-30 06:57:17.910462	2026-08-30 06:57:17.910462	2.00
1126	135	8	25.40	17.45	2026-08-30 06:57:17.910462	2026-08-30 06:57:17.910462	1.50
1127	135	7	32.00	23.00	2026-08-30 06:57:17.910462	2026-08-30 06:57:17.910462	2.00
1128	135	5	68.50	1.30	2026-08-30 06:57:17.910462	2026-08-30 06:57:17.910462	1.00
1129	135	4	19.50	19.50	2026-08-30 06:57:17.910462	2026-08-30 06:57:17.910462	1.10
1130	135	12	68.70	35.00	2026-08-30 06:57:17.910462	2026-08-30 06:57:17.910462	1.50
1131	135	4	55.50	44.50	2026-08-30 06:57:17.910462	2026-08-30 06:57:17.910462	2.00
1132	136	1	571.50	148.90	2026-08-30 07:01:30.33555	2026-08-30 07:01:30.33555	2.00
1133	136	1	104.00	25.10	2026-08-30 07:01:30.33555	2026-08-30 07:01:30.33555	2.50
1134	136	9	37.00	33.50	2026-08-30 07:01:30.33555	2026-08-30 07:01:30.33555	1.30
1135	136	2	99.00	75.30	2026-08-30 07:01:30.33555	2026-08-30 07:01:30.33555	2.00
1136	136	8	29.50	22.50	2026-08-30 07:01:30.33555	2026-08-30 07:01:30.33555	1.50
1137	136	7	32.50	27.80	2026-08-30 07:01:30.33555	2026-08-30 07:01:30.33555	2.00
1138	136	5	76.00	37.50	2026-08-30 07:01:30.33555	2026-08-30 07:01:30.33555	1.00
1139	136	4	26.00	23.50	2026-08-30 07:01:30.33555	2026-08-30 07:01:30.33555	1.10
1140	136	12	45.50	18.80	2026-08-30 07:01:30.33555	2026-08-30 07:01:30.33555	1.50
1141	136	4	45.20	34.50	2026-08-30 07:01:30.33555	2026-08-30 07:01:30.33555	2.00
1142	136	2	30.50	11.50	2026-08-30 07:01:30.33555	2026-08-30 07:01:30.33555	5.50
1143	136	13	2.40	0.30	2026-08-30 07:01:30.33555	2026-08-30 07:01:30.33555	5.00
1144	137	9	60.00	\N	2026-08-30 07:06:32.304634	2026-08-30 07:06:32.304634	0.99
1145	137	6	8.00	\N	2026-08-30 07:06:32.304634	2026-08-30 07:06:32.304634	3.30
1146	138	1	30.00	\N	2026-08-30 07:08:38.551854	2026-08-30 07:08:38.551854	4.00
1147	138	6	20.00	\N	2026-08-30 07:08:38.551854	2026-08-30 07:08:38.551854	3.50
1148	138	9	50.00	\N	2026-08-30 07:08:38.551854	2026-08-30 07:08:38.551854	1.30
1149	138	8	50.00	\N	2026-08-30 07:08:38.551854	2026-08-30 07:08:38.551854	1.50
1150	138	7	100.00	\N	2026-08-30 07:08:38.551854	2026-08-30 07:08:38.551854	1.36
1151	138	5	200.00	\N	2026-08-30 07:08:38.551854	2026-08-30 07:08:38.551854	1.50
1152	139	12	22.50	\N	2026-08-30 07:09:33.036338	2026-08-30 07:09:33.036338	1.50
1153	139	6	10.00	\N	2026-08-30 07:09:33.036338	2026-08-30 07:09:33.036338	3.50
1154	139	5	39.00	\N	2026-08-30 07:09:33.036338	2026-08-30 07:09:33.036338	1.50
1155	140	1	50.00	\N	2026-08-30 07:11:47.291128	2026-08-30 07:11:47.291128	5.00
1156	140	6	25.00	\N	2026-08-30 07:11:47.291128	2026-08-30 07:11:47.291128	3.50
1157	140	9	100.00	\N	2026-08-30 07:11:47.291128	2026-08-30 07:11:47.291128	1.30
1158	140	7	150.00	\N	2026-08-30 07:11:47.291128	2026-08-30 07:11:47.291128	0.80
1159	140	8	50.00	\N	2026-08-30 07:11:47.291128	2026-08-30 07:11:47.291128	2.50
1163	141	2	1545.00	\N	2026-08-31 08:13:54.602778	2026-08-31 08:13:54.602778	3.08
1164	142	2	1774.00	\N	2026-09-01 06:59:08.075001	2026-09-01 06:59:08.075001	3.08
1165	143	1	486.00	240.00	2026-09-01 07:36:44.511116	2026-09-01 07:36:44.511116	2.00
1166	143	1	101.80	47.70	2026-09-01 07:36:44.511116	2026-09-01 07:36:44.511116	3.00
1167	143	9	28.50	18.60	2026-09-01 07:36:44.511116	2026-09-01 07:36:44.511116	1.30
1168	143	2	98.50	19.40	2026-09-01 07:36:44.511116	2026-09-01 07:36:44.511116	1.50
1169	143	8	14.70	6.50	2026-09-01 07:36:44.511116	2026-09-01 07:36:44.511116	1.50
1170	143	7	40.00	32.00	2026-09-01 07:36:44.511116	2026-09-01 07:36:44.511116	2.00
1171	143	5	71.00	14.50	2026-09-01 07:36:44.511116	2026-09-01 07:36:44.511116	1.00
1172	143	4	44.50	29.60	2026-09-01 07:36:44.511116	2026-09-01 07:36:44.511116	2.00
1173	143	12	65.00	46.50	2026-09-01 07:36:44.511116	2026-09-01 07:36:44.511116	1.50
1194	144	2	100.00	27.00	2026-09-01 07:41:18.227387	2026-09-01 07:41:18.227387	1.50
1195	144	9	33.50	22.50	2026-09-01 07:41:18.227387	2026-09-01 07:41:18.227387	1.30
1196	144	1	131.70	27.20	2026-09-01 07:41:18.227387	2026-09-01 07:41:18.227387	2.50
1197	144	1	430.00	78.00	2026-09-01 07:41:18.227387	2026-09-01 07:41:18.227387	1.20
1198	144	8	22.50	22.00	2026-09-01 07:41:18.227387	2026-09-01 07:41:18.227387	1.50
1199	144	7	27.80	27.70	2026-09-01 07:41:18.227387	2026-09-01 07:41:18.227387	2.00
1200	144	6	54.00	19.00	2026-09-01 07:41:18.227387	2026-09-01 07:41:18.227387	2.50
1201	144	2	18.50	17.40	2026-09-01 07:41:18.227387	2026-09-01 07:41:18.227387	5.50
1202	144	4	33.50	22.00	2026-09-01 07:41:18.227387	2026-09-01 07:41:18.227387	1.10
1203	144	5	60.50	34.40	2026-09-01 07:41:18.227387	2026-09-01 07:41:18.227387	1.00
1204	145	1	497.50	285.00	2026-09-02 08:08:27.66168	2026-09-02 08:08:27.66168	2.00
1205	145	1	103.80	48.50	2026-09-02 08:08:27.66168	2026-09-02 08:08:27.66168	2.50
1206	145	9	18.50	3.50	2026-09-02 08:08:27.66168	2026-09-02 08:08:27.66168	1.30
1207	145	2	94.50	60.80	2026-09-02 08:08:27.66168	2026-09-02 08:08:27.66168	1.50
1208	145	8	19.50	14.30	2026-09-02 08:08:27.66168	2026-09-02 08:08:27.66168	1.50
1209	145	7	16.50	13.50	2026-09-02 08:08:27.66168	2026-09-02 08:08:27.66168	2.00
1210	145	5	75.00	11.00	2026-09-02 08:08:27.66168	2026-09-02 08:08:27.66168	1.00
1211	145	4	69.50	25.10	2026-09-02 08:08:27.66168	2026-09-02 08:08:27.66168	1.50
1212	145	6	13.60	2.60	2026-09-02 08:08:27.66168	2026-09-02 08:08:27.66168	2.00
1213	145	13	2.75	0.35	2026-09-02 08:08:27.66168	2026-09-02 08:08:27.66168	8.00
1214	146	1	523.50	109.00	2026-09-02 08:17:51.127262	2026-09-02 08:17:51.127262	2.00
1215	146	1	140.00	50.55	2026-09-02 08:17:51.127262	2026-09-02 08:17:51.127262	2.50
1216	146	9	25.10	25.50	2026-09-02 08:17:51.127262	2026-09-02 08:17:51.127262	1.30
1217	146	2	98.50	96.50	2026-09-02 08:17:51.127262	2026-09-02 08:17:51.127262	1.50
1218	146	8	19.00	10.00	2026-09-02 08:17:51.127262	2026-09-02 08:17:51.127262	1.50
1219	146	7	15.00	7.00	2026-09-02 08:17:51.127262	2026-09-02 08:17:51.127262	2.00
1220	146	5	115.10	23.00	2026-09-02 08:17:51.127262	2026-09-02 08:17:51.127262	1.00
1221	146	4	66.50	66.50	2026-09-02 08:17:51.127262	2026-09-02 08:17:51.127262	1.50
1222	146	12	19.20	19.20	2026-09-02 08:17:51.127262	2026-09-02 08:17:51.127262	0.00
1223	146	2	37.00	35.00	2026-09-02 08:17:51.127262	2026-09-02 08:17:51.127262	5.00
1224	146	13	3.40	0.60	2026-09-02 08:17:51.127262	2026-09-02 08:17:51.127262	8.00
1239	147	8	67.30	36.50	2026-09-02 08:24:49.734735	2026-09-02 08:24:49.734735	1.50
1240	147	2	40.00	28.00	2026-09-02 08:24:49.734735	2026-09-02 08:24:49.734735	2.00
1241	147	4	154.90	54.00	2026-09-02 08:24:49.734735	2026-09-02 08:24:49.734735	1.10
1242	147	2	254.90	70.20	2026-09-02 08:24:49.734735	2026-09-02 08:24:49.734735	5.50
1243	147	9	129.70	67.80	2026-09-02 08:24:49.734735	2026-09-02 08:24:49.734735	1.30
1244	147	12	148.10	39.40	2026-09-02 08:24:49.734735	2026-09-02 08:24:49.734735	1.50
1245	147	5	350.10	1.50	2026-09-02 08:24:49.734735	2026-09-02 08:24:49.734735	1.00
1246	147	13	16.80	1.20	2026-09-02 08:24:49.734735	2026-09-02 08:24:49.734735	8.00
1247	147	10	61.90	4.80	2026-09-02 08:24:49.734735	2026-09-02 08:24:49.734735	3.50
1248	147	1	3135.00	647.70	2026-09-02 08:24:49.734735	2026-09-02 08:24:49.734735	2.00
1249	147	1	535.00	125.70	2026-09-02 08:24:49.734735	2026-09-02 08:24:49.734735	3.00
1250	147	7	58.50	19.00	2026-09-02 08:24:49.734735	2026-09-02 08:24:49.734735	2.00
1251	147	4	30.50	9.20	2026-09-02 08:24:49.734735	2026-09-02 08:24:49.734735	2.00
1252	148	9	245.80	54.70	2026-09-02 08:27:57.190882	2026-09-02 08:27:57.190882	1.30
1253	148	12	118.00	59.70	2026-09-02 08:27:57.190882	2026-09-02 08:27:57.190882	1.50
1254	148	4	87.30	38.00	2026-09-02 08:27:57.190882	2026-09-02 08:27:57.190882	1.10
1255	148	13	11.70	1.50	2026-09-02 08:27:57.190882	2026-09-02 08:27:57.190882	8.00
1256	148	1	1902.80	788.10	2026-09-02 08:27:57.190882	2026-09-02 08:27:57.190882	2.00
1257	148	1	200.80	107.10	2026-09-02 08:27:57.190882	2026-09-02 08:27:57.190882	3.00
1258	148	8	68.00	48.20	2026-09-02 08:27:57.190882	2026-09-02 08:27:57.190882	1.50
1259	148	7	72.90	41.60	2026-09-02 08:27:57.190882	2026-09-02 08:27:57.190882	2.00
1260	148	5	135.00	30.00	2026-09-02 08:27:57.190882	2026-09-02 08:27:57.190882	1.00
1261	148	6	5.40	2.60	2026-09-02 08:27:57.190882	2026-09-02 08:27:57.190882	2.50
1262	148	2	65.00	17.50	2026-09-02 08:27:57.190882	2026-09-02 08:27:57.190882	5.50
1263	148	10	34.50	3.70	2026-09-02 08:27:57.190882	2026-09-02 08:27:57.190882	3.50
1264	149	2	2613.00	\N	2026-09-02 08:40:07.204265	2026-09-02 08:40:07.204265	3.08
1265	150	1	464.00	143.50	2026-09-03 07:46:58.534795	2026-09-03 07:46:58.534795	1.50
1266	150	1	124.50	52.50	2026-09-03 07:46:58.534795	2026-09-03 07:46:58.534795	2.50
1267	150	9	25.50	17.50	2026-09-03 07:46:58.534795	2026-09-03 07:46:58.534795	1.30
1268	150	2	96.50	81.70	2026-09-03 07:46:58.534795	2026-09-03 07:46:58.534795	1.50
1269	150	8	28.00	13.50	2026-09-03 07:46:58.534795	2026-09-03 07:46:58.534795	1.50
1270	150	7	23.50	23.50	2026-09-03 07:46:58.534795	2026-09-03 07:46:58.534795	2.00
1271	150	5	86.00	66.70	2026-09-03 07:46:58.534795	2026-09-03 07:46:58.534795	1.00
1272	150	4	65.50	35.90	2026-09-03 07:46:58.534795	2026-09-03 07:46:58.534795	1.50
1273	150	12	16.00	4.00	2026-09-03 07:46:58.534795	2026-09-03 07:46:58.534795	1.50
1274	150	2	35.00	33.00	2026-09-03 07:46:58.534795	2026-09-03 07:46:58.534795	5.00
1275	151	1	453.00	316.00	2026-09-03 07:50:34.498034	2026-09-03 07:50:34.498034	2.00
1276	151	1	129.30	62.90	2026-09-03 07:50:34.498034	2026-09-03 07:50:34.498034	2.50
1277	151	12	8.00	2.60	2026-09-03 07:50:34.498034	2026-09-03 07:50:34.498034	1.50
1278	151	2	71.00	37.50	2026-09-03 07:50:34.498034	2026-09-03 07:50:34.498034	1.50
1279	151	8	13.50	8.50	2026-09-03 07:50:34.498034	2026-09-03 07:50:34.498034	1.50
1280	151	7	14.30	4.00	2026-09-03 07:50:34.498034	2026-09-03 07:50:34.498034	2.00
1281	151	5	78.00	2.00	2026-09-03 07:50:34.498034	2026-09-03 07:50:34.498034	1.00
1282	151	4	44.90	9.00	2026-09-03 07:50:34.498034	2026-09-03 07:50:34.498034	1.50
1283	152	1	456.50	323.50	2026-09-05 07:30:43.491183	2026-09-05 07:30:43.491183	2.00
1284	152	1	67.00	27.50	2026-09-05 07:30:43.491183	2026-09-05 07:30:43.491183	2.50
1285	152	12	37.70	21.40	2026-09-05 07:30:43.491183	2026-09-05 07:30:43.491183	1.50
1286	152	2	52.00	27.95	2026-09-05 07:30:43.491183	2026-09-05 07:30:43.491183	1.50
1287	152	8	29.00	14.45	2026-09-05 07:30:43.491183	2026-09-05 07:30:43.491183	1.50
1288	152	7	21.50	2.60	2026-09-05 07:30:43.491183	2026-09-05 07:30:43.491183	1.50
1289	152	5	95.50	59.00	2026-09-05 07:30:43.491183	2026-09-05 07:30:43.491183	1.00
1290	152	4	48.50	25.50	2026-09-05 07:30:43.491183	2026-09-05 07:30:43.491183	1.50
1291	152	13	5.00	0.75	2026-09-05 07:30:43.491183	2026-09-05 07:30:43.491183	8.00
1292	152	6	17.20	5.65	2026-09-05 07:30:43.491183	2026-09-05 07:30:43.491183	2.50
1293	152	10	31.55	4.90	2026-09-05 07:30:43.491183	2026-09-05 07:30:43.491183	3.50
1307	153	1	103.50	17.00	2026-09-05 07:37:02.406402	2026-09-05 07:37:02.406402	2.50
1308	153	1	369.50	177.50	2026-09-05 07:37:02.406402	2026-09-05 07:37:02.406402	2.00
1309	153	12	38.00	9.00	2026-09-05 07:37:02.406402	2026-09-05 07:37:02.406402	1.50
1310	153	2	114.00	72.80	2026-09-05 07:37:02.406402	2026-09-05 07:37:02.406402	1.50
1311	153	8	27.00	21.50	2026-09-05 07:37:02.406402	2026-09-05 07:37:02.406402	1.50
1312	153	7	23.50	23.50	2026-09-05 07:37:02.406402	2026-09-05 07:37:02.406402	1.50
1313	153	5	112.30	93.50	2026-09-05 07:37:02.406402	2026-09-05 07:37:02.406402	1.00
1314	153	4	61.00	39.50	2026-09-05 07:37:02.406402	2026-09-05 07:37:02.406402	1.50
1315	153	13	4.80	1.00	2026-09-05 07:37:02.406402	2026-09-05 07:37:02.406402	8.00
1316	153	6	15.20	5.20	2026-09-05 07:37:02.406402	2026-09-05 07:37:02.406402	2.50
1317	153	2	32.40	32.40	2026-09-05 07:37:02.406402	2026-09-05 07:37:02.406402	5.00
1318	153	10	35.00	2.70	2026-09-05 07:37:02.406402	2026-09-05 07:37:02.406402	3.50
1319	153	9	17.50	17.50	2026-09-05 07:37:02.406402	2026-09-05 07:37:02.406402	1.30
1320	154	1	460.50	378.50	2026-09-05 07:38:58.964616	2026-09-05 07:38:58.964616	2.00
1321	154	1	140.50	81.20	2026-09-05 07:38:58.964616	2026-09-05 07:38:58.964616	2.50
1322	154	12	18.70	2.60	2026-09-05 07:38:58.964616	2026-09-05 07:38:58.964616	1.50
1323	154	2	99.00	41.50	2026-09-05 07:38:58.964616	2026-09-05 07:38:58.964616	1.50
1324	154	8	22.40	15.50	2026-09-05 07:38:58.964616	2026-09-05 07:38:58.964616	1.50
1325	154	7	18.00	5.50	2026-09-05 07:38:58.964616	2026-09-05 07:38:58.964616	1.50
1326	154	5	59.00	\N	2026-09-05 07:38:58.964616	2026-09-05 07:38:58.964616	1.00
1327	154	4	49.00	22.80	2026-09-05 07:38:58.964616	2026-09-05 07:38:58.964616	1.50
1328	154	10	43.50	6.40	2026-09-05 07:38:58.964616	2026-09-05 07:38:58.964616	3.50
1329	155	1	438.50	228.00	2026-09-05 07:41:23.196887	2026-09-05 07:41:23.196887	2.00
1330	155	1	135.50	56.30	2026-09-05 07:41:23.196887	2026-09-05 07:41:23.196887	2.50
1331	155	12	6.50	2.60	2026-09-05 07:41:23.196887	2026-09-05 07:41:23.196887	1.50
1332	155	2	64.40	58.50	2026-09-05 07:41:23.196887	2026-09-05 07:41:23.196887	1.50
1333	155	8	21.50	14.90	2026-09-05 07:41:23.196887	2026-09-05 07:41:23.196887	1.50
1334	155	7	23.50	18.00	2026-09-05 07:41:23.196887	2026-09-05 07:41:23.196887	1.50
1335	155	5	93.50	63.50	2026-09-05 07:41:23.196887	2026-09-05 07:41:23.196887	1.00
1336	155	4	55.00	49.50	2026-09-05 07:41:23.196887	2026-09-05 07:41:23.196887	1.50
1337	155	2	32.40	19.30	2026-09-05 07:41:23.196887	2026-09-05 07:41:23.196887	5.00
1338	155	10	45.30	4.20	2026-09-05 07:41:23.196887	2026-09-05 07:41:23.196887	3.50
1339	155	9	17.50	12.60	2026-09-05 07:41:23.196887	2026-09-05 07:41:23.196887	1.30
1340	156	7	111.60	65.90	2026-09-05 07:44:40.178942	2026-09-05 07:44:40.178942	2.00
1341	156	8	51.00	39.00	2026-09-05 07:44:40.178942	2026-09-05 07:44:40.178942	1.50
1342	156	9	186.40	95.70	2026-09-05 07:44:40.178942	2026-09-05 07:44:40.178942	1.30
1343	156	12	220.60	129.00	2026-09-05 07:44:40.178942	2026-09-05 07:44:40.178942	1.50
1344	156	2	295.00	132.20	2026-09-05 07:44:40.178942	2026-09-05 07:44:40.178942	5.50
1345	156	2	352.20	135.80	2026-09-05 07:44:40.178942	2026-09-05 07:44:40.178942	2.00
1346	156	1	1575.40	438.70	2026-09-05 07:44:40.178942	2026-09-05 07:44:40.178942	2.00
1347	156	10	22.60	1.90	2026-09-05 07:44:40.178942	2026-09-05 07:44:40.178942	3.50
1348	156	5	205.60	79.60	2026-09-05 07:44:40.178942	2026-09-05 07:44:40.178942	1.00
1349	156	4	76.80	51.10	2026-09-05 07:44:40.178942	2026-09-05 07:44:40.178942	1.10
1350	156	1	351.60	109.10	2026-09-05 07:44:40.178942	2026-09-05 07:44:40.178942	3.00
1351	156	13	3.60	0.40	2026-09-05 07:44:40.178942	2026-09-05 07:44:40.178942	8.00
1352	157	1	523.00	414.00	2026-09-06 06:51:00.800325	2026-09-06 06:51:00.800325	2.00
1353	157	1	93.80	57.00	2026-09-06 06:51:00.800325	2026-09-06 06:51:00.800325	2.50
1354	157	2	38.00	10.50	2026-09-06 06:51:00.800325	2026-09-06 06:51:00.800325	5.50
1355	157	2	32.00	8.00	2026-09-06 06:51:00.800325	2026-09-06 06:51:00.800325	1.50
1356	157	8	30.50	21.50	2026-09-06 06:51:00.800325	2026-09-06 06:51:00.800325	1.50
1357	157	7	20.50	4.00	2026-09-06 06:51:00.800325	2026-09-06 06:51:00.800325	1.50
1358	157	5	89.00	4.00	2026-09-06 06:51:00.800325	2026-09-06 06:51:00.800325	1.00
1359	157	4	98.70	54.00	2026-09-06 06:51:00.800325	2026-09-06 06:51:00.800325	1.50
1360	157	10	54.30	12.20	2026-09-06 06:51:00.800325	2026-09-06 06:51:00.800325	3.50
1361	158	1	669.50	426.50	2026-09-06 06:54:57.505147	2026-09-06 06:54:57.505147	2.00
1362	158	1	132.60	39.30	2026-09-06 06:54:57.505147	2026-09-06 06:54:57.505147	2.50
1363	158	2	71.00	71.00	2026-09-06 06:54:57.505147	2026-09-06 06:54:57.505147	1.50
1364	158	8	29.90	22.00	2026-09-06 06:54:57.505147	2026-09-06 06:54:57.505147	1.50
1365	158	7	18.00	18.00	2026-09-06 06:54:57.505147	2026-09-06 06:54:57.505147	1.50
1366	158	4	95.00	48.00	2026-09-06 06:54:57.505147	2026-09-06 06:54:57.505147	1.50
1367	158	2	34.80	22.50	2026-09-06 06:54:57.505147	2026-09-06 06:54:57.505147	5.00
1368	158	10	39.40	7.20	2026-09-06 06:54:57.505147	2026-09-06 06:54:57.505147	3.50
1369	158	9	12.65	12.65	2026-09-06 06:54:57.505147	2026-09-06 06:54:57.505147	1.30
1370	159	1	412.50	266.60	2026-09-08 07:10:27.2965	2026-09-08 07:10:27.2965	2.00
1371	159	1	84.50	13.60	2026-09-08 07:10:27.2965	2026-09-08 07:10:27.2965	2.50
1372	159	2	97.50	63.00	2026-09-08 07:10:27.2965	2026-09-08 07:10:27.2965	1.50
1373	159	8	18.50	16.00	2026-09-08 07:10:27.2965	2026-09-08 07:10:27.2965	1.50
1374	159	7	18.00	3.30	2026-09-08 07:10:27.2965	2026-09-08 07:10:27.2965	1.50
1375	159	5	91.50	22.50	2026-09-08 07:10:27.2965	2026-09-08 07:10:27.2965	1.00
1376	159	4	62.00	22.00	2026-09-08 07:10:27.2965	2026-09-08 07:10:27.2965	1.50
1377	159	2	45.50	32.00	2026-09-08 07:10:27.2965	2026-09-08 07:10:27.2965	5.50
1378	159	10	45.70	2.60	2026-09-08 07:10:27.2965	2026-09-08 07:10:27.2965	3.50
1379	159	9	24.20	8.90	2026-09-08 07:10:27.2965	2026-09-08 07:10:27.2965	1.30
1380	159	14	6.60	0.40	2026-09-08 07:10:27.2965	2026-09-08 07:10:27.2965	10.00
1381	160	1	558.40	298.50	2026-09-08 07:15:30.436341	2026-09-08 07:15:30.436341	2.00
1382	160	1	144.40	23.80	2026-09-08 07:15:30.436341	2026-09-08 07:15:30.436341	2.50
1383	160	2	71.00	63.90	2026-09-08 07:15:30.436341	2026-09-08 07:15:30.436341	1.50
1384	160	8	22.00	18.50	2026-09-08 07:15:30.436341	2026-09-08 07:15:30.436341	1.50
1385	160	7	18.00	15.50	2026-09-08 07:15:30.436341	2026-09-08 07:15:30.436341	1.50
1386	160	5	87.00	78.50	2026-09-08 07:15:30.436341	2026-09-08 07:15:30.436341	1.00
1387	160	4	70.50	45.00	2026-09-08 07:15:30.436341	2026-09-08 07:15:30.436341	1.50
1388	160	2	52.00	43.30	2026-09-08 07:15:30.436341	2026-09-08 07:15:30.436341	5.00
1389	160	10	35.70	2.00	2026-09-08 07:15:30.436341	2026-09-08 07:15:30.436341	3.50
1390	160	9	30.00	5.00	2026-09-08 07:15:30.436341	2026-09-08 07:15:30.436341	1.30
1391	160	14	14.50	0.90	2026-09-08 07:15:30.436341	2026-09-08 07:15:30.436341	10.00
1392	161	1	518.00	146.90	2026-09-09 06:47:32.34171	2026-09-09 06:47:32.34171	1.50
1393	161	1	100.00	15.75	2026-09-09 06:47:32.34171	2026-09-09 06:47:32.34171	2.50
1394	161	2	60.50	34.00	2026-09-09 06:47:32.34171	2026-09-09 06:47:32.34171	1.50
1395	161	8	15.00	12.40	2026-09-09 06:47:32.34171	2026-09-09 06:47:32.34171	1.50
1396	161	7	18.50	16.00	2026-09-09 06:47:32.34171	2026-09-09 06:47:32.34171	1.50
1397	161	5	79.00	37.90	2026-09-09 06:47:32.34171	2026-09-09 06:47:32.34171	1.00
1398	161	4	47.00	39.70	2026-09-09 06:47:32.34171	2026-09-09 06:47:32.34171	1.50
1399	161	9	39.35	19.50	2026-09-09 06:47:32.34171	2026-09-09 06:47:32.34171	1.30
1400	161	2	43.50	39.30	2026-09-09 06:47:32.34171	2026-09-09 06:47:32.34171	5.00
1401	161	12	17.70	4.00	2026-09-09 06:47:32.34171	2026-09-09 06:47:32.34171	1.50
1402	161	10	77.70	3.25	2026-09-09 06:47:32.34171	2026-09-09 06:47:32.34171	3.50
1409	162	1	401.50	232.50	2026-09-09 06:51:53.819549	2026-09-09 06:51:53.819549	2.00
1410	162	1	78.50	12.00	2026-09-09 06:51:53.819549	2026-09-09 06:51:53.819549	2.50
1411	162	2	57.50	32.50	2026-09-09 06:51:53.819549	2026-09-09 06:51:53.819549	1.50
1412	162	4	56.00	46.80	2026-09-09 06:51:53.819549	2026-09-09 06:51:53.819549	1.50
1413	162	7	35.50	19.50	2026-09-09 06:51:53.819549	2026-09-09 06:51:53.819549	1.50
1414	162	12	34.50	8.00	2026-09-09 06:51:53.819549	2026-09-09 06:51:53.819549	1.50
1415	162	9	31.00	13.60	2026-09-09 06:51:53.819549	2026-09-09 06:51:53.819549	1.30
1416	162	2	40.00	9.00	2026-09-09 06:51:53.819549	2026-09-09 06:51:53.819549	3.00
1417	162	8	7.00	2.60	2026-09-09 06:51:53.819549	2026-09-09 06:51:53.819549	1.50
1418	162	5	92.00	3.00	2026-09-09 06:51:53.819549	2026-09-09 06:51:53.819549	1.00
1419	162	10	86.40	6.15	2026-09-09 06:51:53.819549	2026-09-09 06:51:53.819549	3.50
1420	163	5	392.00	13.10	2026-09-09 07:46:23.93695	2026-09-09 07:46:23.93695	1.00
1421	163	7	64.20	28.30	2026-09-09 07:46:23.93695	2026-09-09 07:46:23.93695	2.00
1422	163	12	79.20	31.00	2026-09-09 07:46:23.93695	2026-09-09 07:46:23.93695	1.50
1423	163	4	187.20	61.70	2026-09-09 07:46:23.93695	2026-09-09 07:46:23.93695	1.50
1424	163	2	156.50	61.60	2026-09-09 07:46:23.93695	2026-09-09 07:46:23.93695	5.50
1425	163	1	1886.80	497.20	2026-09-09 07:46:23.93695	2026-09-09 07:46:23.93695	2.00
1426	163	1	1090.90	213.40	2026-09-09 07:46:23.93695	2026-09-09 07:46:23.93695	2.50
1427	163	13	11.60	1.60	2026-09-09 07:46:23.93695	2026-09-09 07:46:23.93695	8.00
1428	163	9	137.30	18.00	2026-09-09 07:46:23.93695	2026-09-09 07:46:23.93695	1.30
1429	163	8	27.30	13.20	2026-09-09 07:46:23.93695	2026-09-09 07:46:23.93695	1.50
1430	163	4	24.40	2.60	2026-09-09 07:46:23.93695	2026-09-09 07:46:23.93695	0.80
1431	163	10	208.80	6.70	2026-09-09 07:46:23.93695	2026-09-09 07:46:23.93695	3.50
1432	163	14	10.10	0.30	2026-09-09 07:46:23.93695	2026-09-09 07:46:23.93695	10.00
1433	164	9	170.80	22.40	2026-09-09 07:51:01.183981	2026-09-09 07:51:01.183981	1.30
1434	164	5	229.00	86.40	2026-09-09 07:51:01.183981	2026-09-09 07:51:01.183981	1.00
1435	164	7	100.70	65.70	2026-09-09 07:51:01.183981	2026-09-09 07:51:01.183981	1.50
1436	164	12	112.70	83.00	2026-09-09 07:51:01.183981	2026-09-09 07:51:01.183981	1.50
1437	164	2	61.00	18.20	2026-09-09 07:51:01.183981	2026-09-09 07:51:01.183981	5.50
1438	164	4	88.00	54.00	2026-09-09 07:51:01.183981	2026-09-09 07:51:01.183981	1.50
1439	164	1	1245.20	588.50	2026-09-09 07:51:01.183981	2026-09-09 07:51:01.183981	2.00
1440	164	1	307.70	122.90	2026-09-09 07:51:01.183981	2026-09-09 07:51:01.183981	2.50
1441	164	13	9.70	1.20	2026-09-09 07:51:01.183981	2026-09-09 07:51:01.183981	8.00
1442	164	8	56.80	36.70	2026-09-09 07:51:01.183981	2026-09-09 07:51:01.183981	1.50
1443	164	4	21.10	2.60	2026-09-09 07:51:01.183981	2026-09-09 07:51:01.183981	1.10
1444	165	1	338.00	220.00	2026-09-10 06:32:23.966366	2026-09-10 06:32:23.966366	2.00
1445	165	1	139.00	73.50	2026-09-10 06:32:23.966366	2026-09-10 06:32:23.966366	2.50
1446	165	2	30.00	13.50	2026-09-10 06:32:23.966366	2026-09-10 06:32:23.966366	1.50
1447	165	4	46.80	29.50	2026-09-10 06:32:23.966366	2026-09-10 06:32:23.966366	1.50
1448	165	7	37.00	22.50	2026-09-10 06:32:23.966366	2026-09-10 06:32:23.966366	1.50
1449	165	12	21.00	2.50	2026-09-10 06:32:23.966366	2026-09-10 06:32:23.966366	1.50
1450	165	9	27.40	12.50	2026-09-10 06:32:23.966366	2026-09-10 06:32:23.966366	1.30
1451	165	2	40.30	20.90	2026-09-10 06:32:23.966366	2026-09-10 06:32:23.966366	5.50
1452	165	5	91.50	54.50	2026-09-10 06:32:23.966366	2026-09-10 06:32:23.966366	1.00
1453	165	10	99.10	22.30	2026-09-10 06:32:23.966366	2026-09-10 06:32:23.966366	3.50
1463	166	5	106.50	83.90	2026-09-10 06:37:58.269745	2026-09-10 06:37:58.269745	1.00
1464	166	2	33.00	28.50	2026-09-10 06:37:58.269745	2026-09-10 06:37:58.269745	5.00
1465	166	9	17.70	15.00	2026-09-10 06:37:58.269745	2026-09-10 06:37:58.269745	1.30
1466	166	12	20.00	2.60	2026-09-10 06:37:58.269745	2026-09-10 06:37:58.269745	1.50
1467	166	7	16.00	14.50	2026-09-10 06:37:58.269745	2026-09-10 06:37:58.269745	1.50
1468	166	1	305.50	83.50	2026-09-10 06:37:58.269745	2026-09-10 06:37:58.269745	1.50
1469	166	1	100.00	22.70	2026-09-10 06:37:58.269745	2026-09-10 06:37:58.269745	2.50
1470	166	2	39.50	15.00	2026-09-10 06:37:58.269745	2026-09-10 06:37:58.269745	1.50
1471	166	4	39.40	15.50	2026-09-10 06:37:58.269745	2026-09-10 06:37:58.269745	1.50
1472	166	10	83.10	23.60	2026-09-10 06:37:58.269745	2026-09-10 06:37:58.269745	3.50
1473	166	8	11.50	11.50	2026-09-10 06:37:58.269745	2026-09-10 06:37:58.269745	1.50
1476	168	2	1205.00	\N	2026-09-10 06:46:22.355593	2026-09-10 06:46:22.355593	3.08
1491	169	8	51.90	11.20	2026-09-10 06:56:36.664145	2026-09-10 06:56:36.664145	1.50
1492	169	5	120.30	33.60	2026-09-10 06:56:36.664145	2026-09-10 06:56:36.664145	1.00
1493	169	4	104.00	58.30	2026-09-10 06:56:36.664145	2026-09-10 06:56:36.664145	1.50
1494	169	2	123.20	48.60	2026-09-10 06:56:36.664145	2026-09-10 06:56:36.664145	5.50
1495	169	9	192.00	33.70	2026-09-10 06:56:36.664145	2026-09-10 06:56:36.664145	1.30
1496	169	1	1108.50	327.90	2026-09-10 06:56:36.664145	2026-09-10 06:56:36.664145	2.00
1497	169	1	410.60	101.60	2026-09-10 06:56:36.664145	2026-09-10 06:56:36.664145	2.50
1498	169	7	110.80	56.70	2026-09-10 06:56:36.664145	2026-09-10 06:56:36.664145	2.00
1499	169	12	193.00	28.60	2026-09-10 06:56:36.664145	2026-09-10 06:56:36.664145	1.50
1500	169	4	44.60	7.80	2026-09-10 06:56:36.664145	2026-09-10 06:56:36.664145	1.10
1501	169	2	79.00	10.60	2026-09-10 06:56:36.664145	2026-09-10 06:56:36.664145	2.00
1502	169	10	219.60	18.50	2026-09-10 06:56:36.664145	2026-09-10 06:56:36.664145	3.50
1503	169	2	238.00	132.80	2026-09-10 06:56:36.664145	2026-09-10 06:56:36.664145	1.50
1504	169	14	11.30	0.30	2026-09-10 06:56:36.664145	2026-09-10 06:56:36.664145	10.00
1505	170	1	388.50	242.50	2026-09-12 07:31:34.42797	2026-09-12 07:31:34.42797	2.00
1506	170	1	93.00	44.80	2026-09-12 07:31:34.42797	2026-09-12 07:31:34.42797	2.50
1507	170	2	71.00	56.00	2026-09-12 07:31:34.42797	2026-09-12 07:31:34.42797	1.50
1508	170	4	24.50	22.50	2026-09-12 07:31:34.42797	2026-09-12 07:31:34.42797	1.50
1509	170	7	20.00	4.50	2026-09-12 07:31:34.42797	2026-09-12 07:31:34.42797	1.50
1510	170	12	19.40	2.50	2026-09-12 07:31:34.42797	2026-09-12 07:31:34.42797	1.50
1511	170	9	29.50	8.50	2026-09-12 07:31:34.42797	2026-09-12 07:31:34.42797	1.30
1512	170	2	36.50	15.00	2026-09-12 07:31:34.42797	2026-09-12 07:31:34.42797	5.50
1513	170	5	54.50	9.50	2026-09-12 07:31:34.42797	2026-09-12 07:31:34.42797	1.00
1514	170	10	54.00	2.80	2026-09-12 07:31:34.42797	2026-09-12 07:31:34.42797	3.50
1515	170	8	20.20	6.50	2026-09-12 07:31:34.42797	2026-09-12 07:31:34.42797	1.50
1528	172	1	431.50	345.50	2026-09-12 07:40:36.459592	2026-09-12 07:40:36.459592	2.00
1529	172	1	93.20	45.75	2026-09-12 07:40:36.459592	2026-09-12 07:40:36.459592	2.50
1530	172	2	56.00	18.20	2026-09-12 07:40:36.459592	2026-09-12 07:40:36.459592	1.50
1531	172	4	39.70	28.50	2026-09-12 07:40:36.459592	2026-09-12 07:40:36.459592	1.50
1532	172	7	22.50	8.50	2026-09-12 07:40:36.459592	2026-09-12 07:40:36.459592	1.50
1533	172	12	37.00	6.50	2026-09-12 07:40:36.459592	2026-09-12 07:40:36.459592	1.50
1534	172	8	28.50	17.50	2026-09-12 07:40:36.459592	2026-09-12 07:40:36.459592	1.50
1535	172	9	24.00	8.50	2026-09-12 07:40:36.459592	2026-09-12 07:40:36.459592	1.30
1536	172	2	30.50	20.50	2026-09-12 07:40:36.459592	2026-09-12 07:40:36.459592	5.50
1537	172	5	76.50	15.40	2026-09-12 07:40:36.459592	2026-09-12 07:40:36.459592	1.00
1538	172	10	73.30	7.00	2026-09-12 07:40:36.459592	2026-09-12 07:40:36.459592	3.50
1539	173	1	383.50	290.50	2026-09-12 07:47:24.15019	2026-09-12 07:47:24.15019	2.00
1540	173	1	200.50	127.95	2026-09-12 07:47:24.15019	2026-09-12 07:47:24.15019	2.50
1541	173	2	32.00	16.00	2026-09-12 07:47:24.15019	2026-09-12 07:47:24.15019	1.50
1542	173	4	37.75	30.00	2026-09-12 07:47:24.15019	2026-09-12 07:47:24.15019	1.50
1543	173	7	11.10	11.10	2026-09-12 07:47:24.15019	2026-09-12 07:47:24.15019	1.50
1544	173	12	44.00	16.00	2026-09-12 07:47:24.15019	2026-09-12 07:47:24.15019	1.50
1545	173	8	12.40	7.00	2026-09-12 07:47:24.15019	2026-09-12 07:47:24.15019	1.50
1546	173	9	22.20	8.00	2026-09-12 07:47:24.15019	2026-09-12 07:47:24.15019	1.30
1547	173	2	36.40	16.10	2026-09-12 07:47:24.15019	2026-09-12 07:47:24.15019	5.50
1548	173	5	50.70	11.50	2026-09-12 07:47:24.15019	2026-09-12 07:47:24.15019	1.00
1549	173	10	97.30	27.20	2026-09-12 07:47:24.15019	2026-09-12 07:47:24.15019	3.50
1550	171	10	67.00	13.90	2026-09-12 07:48:24.047056	2026-09-12 07:48:24.047056	3.50
1551	171	5	83.00	50.70	2026-09-12 07:48:24.047056	2026-09-12 07:48:24.047056	1.00
1552	171	2	36.40	19.10	2026-09-12 07:48:24.047056	2026-09-12 07:48:24.047056	5.00
1553	171	9	29.00	8.10	2026-09-12 07:48:24.047056	2026-09-12 07:48:24.047056	1.30
1554	171	8	19.50	12.40	2026-09-12 07:48:24.047056	2026-09-12 07:48:24.047056	1.50
1555	171	12	20.30	6.00	2026-09-12 07:48:24.047056	2026-09-12 07:48:24.047056	1.50
1556	171	7	14.50	11.10	2026-09-12 07:48:24.047056	2026-09-12 07:48:24.047056	1.50
1557	171	4	24.00	19.00	2026-09-12 07:48:24.047056	2026-09-12 07:48:24.047056	1.50
1558	171	2	33.50	32.00	2026-09-12 07:48:24.047056	2026-09-12 07:48:24.047056	1.50
1559	171	1	42.30	6.80	2026-09-12 07:48:24.047056	2026-09-12 07:48:24.047056	2.50
1560	171	1	165.50	113.50	2026-09-12 07:48:24.047056	2026-09-12 07:48:24.047056	2.00
1561	171	1	179.00	78.00	2026-09-12 07:48:24.047056	2026-09-12 07:48:24.047056	1.50
1562	174	9	34.00	\N	2026-09-12 08:50:23.322421	2026-09-12 08:50:23.322421	0.99
1563	174	7	20.00	\N	2026-09-12 08:50:23.322421	2026-09-12 08:50:23.322421	1.50
1564	174	1	4.00	\N	2026-09-12 08:50:23.322421	2026-09-12 08:50:23.322421	2.00
1565	175	5	22.00	\N	2026-09-12 08:52:17.949751	2026-09-12 08:52:17.949751	1.50
1566	175	8	19.00	\N	2026-09-12 08:52:17.949751	2026-09-12 08:52:17.949751	1.10
1567	175	12	19.00	\N	2026-09-12 08:52:17.949751	2026-09-12 08:52:17.949751	1.50
1568	175	1	10.00	\N	2026-09-12 08:52:17.949751	2026-09-12 08:52:17.949751	2.00
1569	176	1	3.00	\N	2026-09-12 08:55:16.155056	2026-09-12 08:55:16.155056	20.00
1570	176	9	100.00	\N	2026-09-12 08:55:16.155056	2026-09-12 08:55:16.155056	1.10
1571	176	8	50.00	\N	2026-09-12 08:55:16.155056	2026-09-12 08:55:16.155056	1.50
1572	176	7	50.00	\N	2026-09-12 08:55:16.155056	2026-09-12 08:55:16.155056	1.50
1573	176	12	100.00	\N	2026-09-12 08:55:16.155056	2026-09-12 08:55:16.155056	1.50
1574	176	5	300.00	\N	2026-09-12 08:55:16.155056	2026-09-12 08:55:16.155056	1.50
1575	177	1	80.00	\N	2026-09-12 08:56:19.551241	2026-09-12 08:56:19.551241	2.20
1576	177	6	80.00	\N	2026-09-12 08:56:19.551241	2026-09-12 08:56:19.551241	3.10
1577	178	5	137.50	\N	2026-09-12 08:58:40.481493	2026-09-12 08:58:40.481493	1.50
1578	178	12	39.00	\N	2026-09-12 08:58:40.481493	2026-09-12 08:58:40.481493	1.50
1579	178	8	20.00	\N	2026-09-12 08:58:40.481493	2026-09-12 08:58:40.481493	1.10
1580	178	9	33.00	\N	2026-09-12 08:58:40.481493	2026-09-12 08:58:40.481493	0.99
1581	178	7	10.00	\N	2026-09-12 08:58:40.481493	2026-09-12 08:58:40.481493	1.50
1582	178	1	70.00	\N	2026-09-12 08:58:40.481493	2026-09-12 08:58:40.481493	2.00
1583	179	9	32.50	\N	2026-09-13 04:26:47.305575	2026-09-13 04:26:47.305575	0.99
1584	179	12	20.00	\N	2026-09-13 04:26:47.305575	2026-09-13 04:26:47.305575	1.32
1585	179	8	5.00	\N	2026-09-13 04:26:47.305575	2026-09-13 04:26:47.305575	1.10
1586	179	1	20.00	\N	2026-09-13 04:26:47.305575	2026-09-13 04:26:47.305575	2.00
1587	179	4	15.50	\N	2026-09-13 04:26:47.305575	2026-09-13 04:26:47.305575	1.32
1588	179	2	7.60	\N	2026-09-13 04:26:47.305575	2026-09-13 04:26:47.305575	4.40
1591	180	8	18.00	\N	2026-09-13 04:28:21.741215	2026-09-13 04:28:21.741215	1.50
1592	180	5	86.00	\N	2026-09-13 04:28:21.741215	2026-09-13 04:28:21.741215	1.50
1593	180	12	20.00	\N	2026-09-13 04:28:21.741215	2026-09-13 04:28:21.741215	1.50
1594	181	9	33.00	\N	2026-09-13 04:30:45.029096	2026-09-13 04:30:45.029096	0.99
1595	181	12	19.50	\N	2026-09-13 04:30:45.029096	2026-09-13 04:30:45.029096	1.32
1596	181	8	5.00	\N	2026-09-13 04:30:45.029096	2026-09-13 04:30:45.029096	1.10
1597	181	4	16.00	\N	2026-09-13 04:30:45.029096	2026-09-13 04:30:45.029096	1.32
1598	181	2	6.50	\N	2026-09-13 04:30:45.029096	2026-09-13 04:30:45.029096	4.40
1599	181	1	18.50	\N	2026-09-13 04:30:45.029096	2026-09-13 04:30:45.029096	2.00
1600	181	5	7.50	\N	2026-09-13 04:30:45.029096	2026-09-13 04:30:45.029096	1.21
1601	182	5	400.00	\N	2026-09-13 04:32:31.082226	2026-09-13 04:32:31.082226	1.50
1602	182	7	100.00	\N	2026-09-13 04:32:31.082226	2026-09-13 04:32:31.082226	1.50
1603	182	12	70.00	\N	2026-09-13 04:32:31.082226	2026-09-13 04:32:31.082226	1.50
1604	182	9	120.00	\N	2026-09-13 04:32:31.082226	2026-09-13 04:32:31.082226	1.50
1605	182	6	80.00	\N	2026-09-13 04:32:31.082226	2026-09-13 04:32:31.082226	3.08
1606	182	1	50.00	\N	2026-09-13 04:32:31.082226	2026-09-13 04:32:31.082226	2.20
1607	183	5	24.00	\N	2026-09-13 04:34:06.170528	2026-09-13 04:34:06.170528	1.50
1608	183	12	18.50	\N	2026-09-13 04:34:06.170528	2026-09-13 04:34:06.170528	1.50
1609	183	1	7.00	\N	2026-09-13 04:34:06.170528	2026-09-13 04:34:06.170528	2.00
1610	183	2	20.00	\N	2026-09-13 04:34:06.170528	2026-09-13 04:34:06.170528	3.85
1611	183	4	17.00	\N	2026-09-13 04:34:06.170528	2026-09-13 04:34:06.170528	1.32
1612	184	1	30.00	\N	2026-09-13 04:37:18.134488	2026-09-13 04:37:18.134488	2.00
1613	184	9	100.00	\N	2026-09-13 04:37:18.134488	2026-09-13 04:37:18.134488	1.10
1614	184	8	50.00	\N	2026-09-13 04:37:18.134488	2026-09-13 04:37:18.134488	1.50
1615	184	7	50.00	\N	2026-09-13 04:37:18.134488	2026-09-13 04:37:18.134488	1.50
1616	184	5	200.00	\N	2026-09-13 04:37:18.134488	2026-09-13 04:37:18.134488	1.36
1617	185	2	200.00	\N	2026-09-13 04:38:19.098127	2026-09-13 04:38:19.098127	2.20
1618	186	1	57.50	\N	2026-09-13 04:40:09.900609	2026-09-13 04:40:09.900609	2.00
1619	186	5	130.50	\N	2026-09-13 04:40:09.900609	2026-09-13 04:40:09.900609	1.50
1620	186	12	39.50	\N	2026-09-13 04:40:09.900609	2026-09-13 04:40:09.900609	1.50
1621	186	9	66.00	\N	2026-09-13 04:40:09.900609	2026-09-13 04:40:09.900609	0.99
1622	186	8	20.00	\N	2026-09-13 04:40:09.900609	2026-09-13 04:40:09.900609	1.10
1623	187	1	50.00	\N	2026-09-13 04:41:31.715258	2026-09-13 04:41:31.715258	2.20
1624	187	6	18.00	\N	2026-09-13 04:41:31.715258	2026-09-13 04:41:31.715258	3.08
1625	188	2	500.00	\N	2026-09-13 04:43:16.143793	2026-09-13 04:43:16.143793	2.20
1626	189	1	463.00	325.50	2026-09-13 04:48:18.533251	2026-09-13 04:48:18.533251	2.00
1627	189	1	205.70	59.50	2026-09-13 04:48:18.533251	2026-09-13 04:48:18.533251	2.50
1628	189	2	72.00	68.00	2026-09-13 04:48:18.533251	2026-09-13 04:48:18.533251	1.50
1629	189	4	65.00	44.00	2026-09-13 04:48:18.533251	2026-09-13 04:48:18.533251	1.50
1630	189	7	31.50	23.10	2026-09-13 04:48:18.533251	2026-09-13 04:48:18.533251	1.50
1631	189	12	10.50	5.00	2026-09-13 04:48:18.533251	2026-09-13 04:48:18.533251	1.50
1632	189	8	26.00	24.50	2026-09-13 04:48:18.533251	2026-09-13 04:48:18.533251	1.50
1633	189	9	24.50	11.65	2026-09-13 04:48:18.533251	2026-09-13 04:48:18.533251	1.30
1634	189	2	49.60	34.75	2026-09-13 04:48:18.533251	2026-09-13 04:48:18.533251	5.50
1635	189	5	150.50	36.50	2026-09-13 04:48:18.533251	2026-09-13 04:48:18.533251	1.00
1636	189	10	74.40	15.60	2026-09-13 04:48:18.533251	2026-09-13 04:48:18.533251	3.50
1637	190	1	470.50	374.50	2026-09-13 04:54:40.47927	2026-09-13 04:54:40.47927	2.00
1638	190	1	100.90	35.65	2026-09-13 04:54:40.47927	2026-09-13 04:54:40.47927	2.50
1639	190	2	92.70	91.50	2026-09-13 04:54:40.47927	2026-09-13 04:54:40.47927	1.50
1640	190	4	62.50	47.95	2026-09-13 04:54:40.47927	2026-09-13 04:54:40.47927	1.50
1641	190	7	28.50	25.25	2026-09-13 04:54:40.47927	2026-09-13 04:54:40.47927	1.50
1642	190	12	21.50	20.35	2026-09-13 04:54:40.47927	2026-09-13 04:54:40.47927	1.50
1643	190	8	34.50	18.60	2026-09-13 04:54:40.47927	2026-09-13 04:54:40.47927	1.50
1644	190	9	24.00	13.50	2026-09-13 04:54:40.47927	2026-09-13 04:54:40.47927	1.30
1645	190	2	36.50	23.50	2026-09-13 04:54:40.47927	2026-09-13 04:54:40.47927	5.50
1646	190	5	113.90	88.00	2026-09-13 04:54:40.47927	2026-09-13 04:54:40.47927	1.00
1647	190	10	54.80	8.25	2026-09-13 04:54:40.47927	2026-09-13 04:54:40.47927	3.50
1648	191	1	359.00	226.00	2026-09-15 09:10:12.790038	2026-09-15 09:10:12.790038	2.00
1649	191	1	147.50	47.00	2026-09-15 09:10:12.790038	2026-09-15 09:10:12.790038	2.50
1650	191	2	91.50	58.50	2026-09-15 09:10:12.790038	2026-09-15 09:10:12.790038	1.50
1651	191	4	45.30	35.90	2026-09-15 09:10:12.790038	2026-09-15 09:10:12.790038	1.50
1652	191	7	22.50	8.50	2026-09-15 09:10:12.790038	2026-09-15 09:10:12.790038	1.50
1653	191	12	20.30	9.80	2026-09-15 09:10:12.790038	2026-09-15 09:10:12.790038	1.50
1654	191	8	16.00	8.00	2026-09-15 09:10:12.790038	2026-09-15 09:10:12.790038	1.50
1655	191	9	31.00	28.50	2026-09-15 09:10:12.790038	2026-09-15 09:10:12.790038	1.30
1656	191	2	19.00	14.50	2026-09-15 09:10:12.790038	2026-09-15 09:10:12.790038	5.50
1657	191	5	88.00	53.50	2026-09-15 09:10:12.790038	2026-09-15 09:10:12.790038	1.00
1658	167	2	2027.00	\N	2026-09-15 09:47:29.115644	2026-09-15 09:47:29.115644	2.42
1659	192	2	1225.00	\N	2026-09-15 09:49:08.927591	2026-09-15 09:49:08.927591	2.42
1660	193	2	3275.00	\N	2026-09-15 09:49:44.577325	2026-09-15 09:49:44.577325	2.42
1661	194	9	139.40	38.90	2026-09-16 08:52:31.457352	2026-09-16 08:52:31.457352	1.30
1662	194	8	69.20	27.40	2026-09-16 08:52:31.457352	2026-09-16 08:52:31.457352	1.50
1663	194	7	87.70	18.10	2026-09-16 08:52:31.457352	2026-09-16 08:52:31.457352	1.50
1664	194	5	506.80	5.30	2026-09-16 08:52:31.457352	2026-09-16 08:52:31.457352	1.00
1665	194	12	61.70	24.90	2026-09-16 08:52:31.457352	2026-09-16 08:52:31.457352	1.50
1666	194	10	357.20	15.70	2026-09-16 08:52:31.457352	2026-09-16 08:52:31.457352	3.50
1667	194	1	1650.30	453.60	2026-09-16 08:52:31.457352	2026-09-16 08:52:31.457352	2.00
1668	194	1	1121.70	328.80	2026-09-16 08:52:31.457352	2026-09-16 08:52:31.457352	2.50
1669	194	4	166.70	69.10	2026-09-16 08:52:31.457352	2026-09-16 08:52:31.457352	1.50
1670	194	2	192.00	37.20	2026-09-16 08:52:31.457352	2026-09-16 08:52:31.457352	5.00
1671	195	9	347.50	131.80	2026-09-16 08:55:38.149598	2026-09-16 08:55:38.149598	1.30
1672	195	8	59.30	48.20	2026-09-16 08:55:38.149598	2026-09-16 08:55:38.149598	1.50
1673	195	5	265.60	46.30	2026-09-16 08:55:38.149598	2026-09-16 08:55:38.149598	1.00
1674	195	4	168.30	122.90	2026-09-16 08:55:38.149598	2026-09-16 08:55:38.149598	1.50
1675	195	2	82.30	34.00	2026-09-16 08:55:38.149598	2026-09-16 08:55:38.149598	5.50
1676	195	1	1142.90	535.80	2026-09-16 08:55:38.149598	2026-09-16 08:55:38.149598	2.00
1677	195	1	328.30	214.60	2026-09-16 08:55:38.149598	2026-09-16 08:55:38.149598	2.50
1678	195	7	87.10	58.10	2026-09-16 08:55:38.149598	2026-09-16 08:55:38.149598	1.50
1679	195	12	114.60	73.30	2026-09-16 08:55:38.149598	2026-09-16 08:55:38.149598	1.50
1680	195	10	86.60	2.60	2026-09-16 08:55:38.149598	2026-09-16 08:55:38.149598	3.50
1681	196	1	606.00	370.00	2026-09-16 08:59:06.360883	2026-09-16 08:59:06.360883	1.50
1682	196	1	105.50	17.00	2026-09-16 08:59:06.360883	2026-09-16 08:59:06.360883	2.50
1683	196	2	58.00	28.00	2026-09-16 08:59:06.360883	2026-09-16 08:59:06.360883	1.50
1684	196	4	43.50	17.00	2026-09-16 08:59:06.360883	2026-09-16 08:59:06.360883	1.50
1685	196	7	8.50	8.50	2026-09-16 08:59:06.360883	2026-09-16 08:59:06.360883	1.50
1686	196	8	20.50	9.50	2026-09-16 08:59:06.360883	2026-09-16 08:59:06.360883	1.50
1687	196	12	19.50	2.50	2026-09-16 08:59:06.360883	2026-09-16 08:59:06.360883	1.50
1688	196	9	35.50	30.50	2026-09-16 08:59:06.360883	2026-09-16 08:59:06.360883	1.30
1689	196	2	39.00	23.50	2026-09-16 08:59:06.360883	2026-09-16 08:59:06.360883	5.50
1690	196	5	93.00	55.00	2026-09-16 08:59:06.360883	2026-09-16 08:59:06.360883	1.00
1691	197	1	488.50	379.50	2026-09-16 09:01:29.588986	2026-09-16 09:01:29.588986	2.00
1692	197	1	97.50	31.50	2026-09-16 09:01:29.588986	2026-09-16 09:01:29.588986	2.50
1693	197	2	23.00	23.00	2026-09-16 09:01:29.588986	2026-09-16 09:01:29.588986	1.50
1694	197	4	52.00	22.00	2026-09-16 09:01:29.588986	2026-09-16 09:01:29.588986	1.50
1695	197	8	39.00	35.00	2026-09-16 09:01:29.588986	2026-09-16 09:01:29.588986	1.50
1696	197	12	20.50	3.10	2026-09-16 09:01:29.588986	2026-09-16 09:01:29.588986	1.50
1697	197	9	19.50	4.00	2026-09-16 09:01:29.588986	2026-09-16 09:01:29.588986	1.30
1698	197	2	31.50	8.00	2026-09-16 09:01:29.588986	2026-09-16 09:01:29.588986	5.50
1699	197	5	93.00	57.00	2026-09-16 09:01:29.588986	2026-09-16 09:01:29.588986	1.00
1705	198	2	46.00	45.70	2026-09-17 10:17:30.777655	2026-09-17 10:17:30.777655	1.50
1706	198	1	205.70	108.95	2026-09-17 10:17:30.777655	2026-09-17 10:17:30.777655	2.50
1707	198	7	27.70	16.75	2026-09-17 10:17:30.777655	2026-09-17 10:17:30.777655	1.50
1708	198	1	348.00	245.60	2026-09-17 10:17:30.777655	2026-09-17 10:17:30.777655	1.50
1709	198	4	45.50	41.00	2026-09-17 10:17:30.777655	2026-09-17 10:17:30.777655	1.50
1710	198	8	25.50	24.30	2026-09-17 10:17:30.777655	2026-09-17 10:17:30.777655	1.50
1711	198	12	40.00	35.00	2026-09-17 10:17:30.777655	2026-09-17 10:17:30.777655	1.50
1712	198	9	30.50	10.00	2026-09-17 10:17:30.777655	2026-09-17 10:17:30.777655	1.30
1713	198	2	37.00	30.40	2026-09-17 10:17:30.777655	2026-09-17 10:17:30.777655	5.50
1714	198	5	55.00	35.00	2026-09-17 10:17:30.777655	2026-09-17 10:17:30.777655	1.00
1715	199	1	369.00	280.00	2026-09-17 10:20:45.853637	2026-09-17 10:20:45.853637	2.00
1716	199	1	73.90	43.40	2026-09-17 10:20:45.853637	2026-09-17 10:20:45.853637	2.50
1717	199	2	23.00	10.00	2026-09-17 10:20:45.853637	2026-09-17 10:20:45.853637	1.50
1718	199	4	49.50	16.00	2026-09-17 10:20:45.853637	2026-09-17 10:20:45.853637	1.50
1719	199	7	19.50	7.50	2026-09-17 10:20:45.853637	2026-09-17 10:20:45.853637	1.50
1720	199	8	35.00	25.30	2026-09-17 10:20:45.853637	2026-09-17 10:20:45.853637	1.50
1721	199	12	38.50	15.25	2026-09-17 10:20:45.853637	2026-09-17 10:20:45.853637	1.50
1722	199	9	22.00	1.70	2026-09-17 10:20:45.853637	2026-09-17 10:20:45.853637	1.30
1723	199	2	31.00	17.80	2026-09-17 10:20:45.853637	2026-09-17 10:20:45.853637	5.50
1724	199	5	57.00	9.50	2026-09-17 10:20:45.853637	2026-09-17 10:20:45.853637	1.00
1725	200	2	3557.00	\N	2026-09-18 10:23:02.424252	2026-09-18 10:23:02.424252	2.42
1726	201	7	109.90	53.20	2026-09-18 11:22:08.887107	2026-09-18 11:22:08.887107	1.50
1727	201	9	163.20	24.90	2026-09-18 11:22:08.887107	2026-09-18 11:22:08.887107	1.30
1728	201	2	266.00	125.50	2026-09-18 11:22:08.887107	2026-09-18 11:22:08.887107	5.50
1729	201	12	109.00	69.60	2026-09-18 11:22:08.887107	2026-09-18 11:22:08.887107	1.50
1730	201	4	177.60	118.60	2026-09-18 11:22:08.887107	2026-09-18 11:22:08.887107	1.50
1731	201	5	139.60	55.70	2026-09-18 11:22:08.887107	2026-09-18 11:22:08.887107	1.00
1732	201	1	480.00	135.40	2026-09-18 11:22:08.887107	2026-09-18 11:22:08.887107	2.50
1733	201	1	600.80	272.40	2026-09-18 11:22:08.887107	2026-09-18 11:22:08.887107	2.00
1734	201	10	293.60	12.40	2026-09-18 11:22:08.887107	2026-09-18 11:22:08.887107	3.50
1735	201	8	66.30	37.00	2026-09-18 11:22:08.887107	2026-09-18 11:22:08.887107	1.50
1736	201	14	5.40	2.60	2026-09-18 11:22:08.887107	2026-09-18 11:22:08.887107	10.00
1737	201	2	107.30	49.80	2026-09-18 11:22:08.887107	2026-09-18 11:22:08.887107	1.50
1738	202	1	366.00	278.00	2026-09-18 11:27:34.540643	2026-09-18 11:27:34.540643	2.00
1739	202	1	101.70	40.75	2026-09-18 11:27:34.540643	2026-09-18 11:27:34.540643	2.50
1740	202	2	43.00	28.00	2026-09-18 11:27:34.540643	2026-09-18 11:27:34.540643	1.50
1741	202	4	57.50	31.80	2026-09-18 11:27:34.540643	2026-09-18 11:27:34.540643	1.50
1742	202	7	25.00	7.90	2026-09-18 11:27:34.540643	2026-09-18 11:27:34.540643	1.50
1743	202	8	25.30	10.30	2026-09-18 11:27:34.540643	2026-09-18 11:27:34.540643	1.50
1744	202	12	33.30	11.00	2026-09-18 11:27:34.540643	2026-09-18 11:27:34.540643	1.50
1745	202	9	17.30	4.00	2026-09-18 11:27:34.540643	2026-09-18 11:27:34.540643	1.30
1746	202	2	34.50	28.50	2026-09-18 11:27:34.540643	2026-09-18 11:27:34.540643	5.00
1747	202	5	99.50	34.50	2026-09-18 11:27:34.540643	2026-09-18 11:27:34.540643	1.00
1748	203	1	317.00	201.30	2026-09-18 11:30:58.75382	2026-09-18 11:30:58.75382	1.50
1749	203	1	82.30	54.15	2026-09-18 11:30:58.75382	2026-09-18 11:30:58.75382	2.50
1750	203	2	45.70	24.80	2026-09-18 11:30:58.75382	2026-09-18 11:30:58.75382	1.50
1751	203	4	60.00	36.30	2026-09-18 11:30:58.75382	2026-09-18 11:30:58.75382	1.50
1752	203	7	14.00	9.00	2026-09-18 11:30:58.75382	2026-09-18 11:30:58.75382	1.50
1753	203	8	24.30	21.00	2026-09-18 11:30:58.75382	2026-09-18 11:30:58.75382	1.50
1754	203	12	35.00	25.50	2026-09-18 11:30:58.75382	2026-09-18 11:30:58.75382	1.50
1755	203	9	31.00	12.50	2026-09-18 11:30:58.75382	2026-09-18 11:30:58.75382	1.30
1756	203	2	48.00	40.00	2026-09-18 11:30:58.75382	2026-09-18 11:30:58.75382	5.00
1757	203	5	100.00	56.50	2026-09-18 11:30:58.75382	2026-09-18 11:30:58.75382	1.00
1758	204	1	391.00	281.50	2026-09-19 07:41:03.117055	2026-09-19 07:41:03.117055	2.00
1759	204	1	106.50	20.00	2026-09-19 07:41:03.117055	2026-09-19 07:41:03.117055	2.50
1760	204	2	44.50	32.50	2026-09-19 07:41:03.117055	2026-09-19 07:41:03.117055	1.50
1761	204	2	106.00	59.50	2026-09-19 07:41:03.117055	2026-09-19 07:41:03.117055	5.00
1762	204	4	61.80	23.50	2026-09-19 07:41:03.117055	2026-09-19 07:41:03.117055	1.50
1763	204	7	29.00	17.30	2026-09-19 07:41:03.117055	2026-09-19 07:41:03.117055	1.50
1764	204	8	25.90	15.00	2026-09-19 07:41:03.117055	2026-09-19 07:41:03.117055	1.50
1765	204	12	53.50	39.30	2026-09-19 07:41:03.117055	2026-09-19 07:41:03.117055	1.50
1766	204	9	19.00	4.70	2026-09-19 07:41:03.117055	2026-09-19 07:41:03.117055	1.30
1767	204	5	101.50	83.50	2026-09-19 07:41:03.117055	2026-09-19 07:41:03.117055	1.00
1768	205	1	302.50	145.00	2026-09-19 07:45:07.549561	2026-09-19 07:45:07.549561	1.50
1769	205	1	127.50	18.30	2026-09-19 07:45:07.549561	2026-09-19 07:45:07.549561	2.50
1770	205	2	38.20	33.50	2026-09-19 07:45:07.549561	2026-09-19 07:45:07.549561	1.50
1771	205	2	143.50	60.20	2026-09-19 07:45:07.549561	2026-09-19 07:45:07.549561	5.00
1772	205	4	64.00	20.50	2026-09-19 07:45:07.549561	2026-09-19 07:45:07.549561	1.50
1773	205	7	28.50	27.10	2026-09-19 07:45:07.549561	2026-09-19 07:45:07.549561	1.50
1774	205	8	18.50	16.90	2026-09-19 07:45:07.549561	2026-09-19 07:45:07.549561	1.50
1775	205	12	25.80	15.40	2026-09-19 07:45:07.549561	2026-09-19 07:45:07.549561	1.50
1776	205	9	27.50	23.00	2026-09-19 07:45:07.549561	2026-09-19 07:45:07.549561	1.30
1777	205	5	99.00	41.00	2026-09-19 07:45:07.549561	2026-09-19 07:45:07.549561	1.00
1778	206	1	362.50	305.00	2026-09-20 11:07:52.289878	2026-09-20 11:07:52.289878	2.00
1779	206	1	131.50	63.70	2026-09-20 11:07:52.289878	2026-09-20 11:07:52.289878	2.50
1780	206	2	32.00	6.50	2026-09-20 11:07:52.289878	2026-09-20 11:07:52.289878	1.50
1781	206	2	93.00	48.00	2026-09-20 11:07:52.289878	2026-09-20 11:07:52.289878	5.00
1782	206	4	63.00	38.90	2026-09-20 11:07:52.289878	2026-09-20 11:07:52.289878	1.50
1783	206	7	33.80	12.50	2026-09-20 11:07:52.289878	2026-09-20 11:07:52.289878	1.50
1784	206	8	49.00	42.00	2026-09-20 11:07:52.289878	2026-09-20 11:07:52.289878	1.50
1785	206	12	56.00	16.50	2026-09-20 11:07:52.289878	2026-09-20 11:07:52.289878	1.50
1786	206	9	12.80	3.50	2026-09-20 11:07:52.289878	2026-09-20 11:07:52.289878	1.30
1787	206	5	83.50	0.50	2026-09-20 11:07:52.289878	2026-09-20 11:07:52.289878	1.00
1788	207	1	237.50	120.50	2026-09-20 11:12:14.901094	2026-09-20 11:12:14.901094	1.50
1789	207	1	35.60	5.20	2026-09-20 11:12:14.901094	2026-09-20 11:12:14.901094	2.50
1790	207	2	33.50	31.50	2026-09-20 11:12:14.901094	2026-09-20 11:12:14.901094	1.50
1791	207	2	142.50	95.10	2026-09-20 11:12:14.901094	2026-09-20 11:12:14.901094	5.00
1792	207	4	82.00	43.10	2026-09-20 11:12:14.901094	2026-09-20 11:12:14.901094	1.50
1793	207	7	27.10	12.50	2026-09-20 11:12:14.901094	2026-09-20 11:12:14.901094	1.50
1794	207	8	16.90	11.00	2026-09-20 11:12:14.901094	2026-09-20 11:12:14.901094	1.50
1795	207	12	31.20	15.40	2026-09-20 11:12:14.901094	2026-09-20 11:12:14.901094	1.50
1796	207	9	23.00	18.20	2026-09-20 11:12:14.901094	2026-09-20 11:12:14.901094	1.30
1797	207	5	128.50	86.50	2026-09-20 11:12:14.901094	2026-09-20 11:12:14.901094	1.00
1798	208	1	268.00	181.50	2026-09-23 04:46:09.83179	2026-09-23 04:46:09.83179	2.00
1799	208	1	95.60	38.50	2026-09-23 04:46:09.83179	2026-09-23 04:46:09.83179	2.50
1800	208	2	45.00	18.00	2026-09-23 04:46:09.83179	2026-09-23 04:46:09.83179	5.00
1801	208	4	47.20	11.00	2026-09-23 04:46:09.83179	2026-09-23 04:46:09.83179	1.50
1802	208	7	32.00	13.50	2026-09-23 04:46:09.83179	2026-09-23 04:46:09.83179	1.50
1803	208	8	42.00	35.50	2026-09-23 04:46:09.83179	2026-09-23 04:46:09.83179	1.50
1804	208	12	48.50	12.20	2026-09-23 04:46:09.83179	2026-09-23 04:46:09.83179	1.50
1805	208	9	16.00	3.00	2026-09-23 04:46:09.83179	2026-09-23 04:46:09.83179	1.30
1806	208	5	99.00	3.90	2026-09-23 04:46:09.83179	2026-09-23 04:46:09.83179	1.00
1807	209	1	268.50	83.50	2026-09-23 04:49:50.548386	2026-09-23 04:49:50.548386	1.50
1808	209	1	105.50	32.50	2026-09-23 04:49:50.548386	2026-09-23 04:49:50.548386	2.50
1809	209	2	92.00	71.00	2026-09-23 04:49:50.548386	2026-09-23 04:49:50.548386	5.00
1810	209	4	71.60	56.00	2026-09-23 04:49:50.548386	2026-09-23 04:49:50.548386	1.50
1811	209	7	29.00	18.50	2026-09-23 04:49:50.548386	2026-09-23 04:49:50.548386	1.50
1812	209	8	30.50	27.00	2026-09-23 04:49:50.548386	2026-09-23 04:49:50.548386	1.50
1813	209	12	32.90	11.00	2026-09-23 04:49:50.548386	2026-09-23 04:49:50.548386	1.50
1814	209	9	36.90	15.00	2026-09-23 04:49:50.548386	2026-09-23 04:49:50.548386	1.30
1815	209	5	85.50	71.50	2026-09-23 04:49:50.548386	2026-09-23 04:49:50.548386	1.00
1816	209	2	31.50	31.50	2026-09-23 04:49:50.548386	2026-09-23 04:49:50.548386	1.50
1826	210	12	58.00	27.60	2026-09-23 04:54:24.741147	2026-09-23 04:54:24.741147	1.50
1827	210	9	17.50	10.45	2026-09-23 04:54:24.741147	2026-09-23 04:54:24.741147	1.30
1828	210	5	84.50	30.00	2026-09-23 04:54:24.741147	2026-09-23 04:54:24.741147	1.00
1829	210	8	41.50	23.50	2026-09-23 04:54:24.741147	2026-09-23 04:54:24.741147	1.50
1830	210	7	40.50	22.00	2026-09-23 04:54:24.741147	2026-09-23 04:54:24.741147	1.50
1831	210	4	50.50	29.00	2026-09-23 04:54:24.741147	2026-09-23 04:54:24.741147	1.10
1832	210	2	73.30	23.00	2026-09-23 04:54:24.741147	2026-09-23 04:54:24.741147	5.00
1833	210	1	103.50	35.50	2026-09-23 04:54:24.741147	2026-09-23 04:54:24.741147	2.50
1834	210	1	309.50	250.50	2026-09-23 04:54:24.741147	2026-09-23 04:54:24.741147	2.00
1835	210	15	6.25	1.25	2026-09-23 04:54:24.741147	2026-09-23 04:54:24.741147	5.00
1836	211	1	265.00	174.50	2026-09-23 04:57:22.629838	2026-09-23 04:57:22.629838	1.50
1837	211	1	38.50	21.60	2026-09-23 04:57:22.629838	2026-09-23 04:57:22.629838	2.00
1838	211	2	92.00	81.00	2026-09-23 04:57:22.629838	2026-09-23 04:57:22.629838	5.00
1839	211	4	50.50	44.00	2026-09-23 04:57:22.629838	2026-09-23 04:57:22.629838	1.50
1840	211	7	18.00	8.35	2026-09-23 04:57:22.629838	2026-09-23 04:57:22.629838	1.50
1841	211	8	20.50	8.50	2026-09-23 04:57:22.629838	2026-09-23 04:57:22.629838	1.50
1842	211	12	60.00	54.00	2026-09-23 04:57:22.629838	2026-09-23 04:57:22.629838	1.50
1843	211	9	35.50	26.80	2026-09-23 04:57:22.629838	2026-09-23 04:57:22.629838	1.30
1844	211	5	87.00	65.00	2026-09-23 04:57:22.629838	2026-09-23 04:57:22.629838	1.00
1845	211	15	6.30	0.80	2026-09-23 04:57:22.629838	2026-09-23 04:57:22.629838	5.00
1846	212	12	40.00	\N	2026-09-23 05:00:16.588847	2026-09-23 05:00:16.588847	1.50
1847	212	8	19.00	\N	2026-09-23 05:00:16.588847	2026-09-23 05:00:16.588847	1.50
1848	212	7	21.00	\N	2026-09-23 05:00:16.588847	2026-09-23 05:00:16.588847	1.50
1849	212	9	33.00	\N	2026-09-23 05:00:16.588847	2026-09-23 05:00:16.588847	0.99
1850	212	5	105.00	\N	2026-09-23 05:00:16.588847	2026-09-23 05:00:16.588847	1.50
1851	212	1	4.00	\N	2026-09-23 05:00:16.588847	2026-09-23 05:00:16.588847	2.00
1852	213	5	500.00	\N	2026-09-23 05:01:55.030312	2026-09-23 05:01:55.030312	1.50
1853	213	8	50.00	\N	2026-09-23 05:01:55.030312	2026-09-23 05:01:55.030312	1.50
1854	213	7	50.00	\N	2026-09-23 05:01:55.030312	2026-09-23 05:01:55.030312	1.36
1855	213	12	70.00	\N	2026-09-23 05:01:55.030312	2026-09-23 05:01:55.030312	1.50
1856	213	9	100.00	\N	2026-09-23 05:01:55.030312	2026-09-23 05:01:55.030312	1.50
1857	214	5	390.00	11.70	2026-09-23 09:59:18.461825	2026-09-23 09:59:18.461825	1.00
1858	214	9	187.80	34.10	2026-09-23 09:59:18.461825	2026-09-23 09:59:18.461825	1.30
1859	214	7	99.60	21.20	2026-09-23 09:59:18.461825	2026-09-23 09:59:18.461825	1.50
1860	214	4	106.70	39.60	2026-09-23 09:59:18.461825	2026-09-23 09:59:18.461825	1.50
1861	214	2	100.40	40.40	2026-09-23 09:59:18.461825	2026-09-23 09:59:18.461825	5.50
1862	214	1	1103.20	258.00	2026-09-23 09:59:18.461825	2026-09-23 09:59:18.461825	2.50
1863	214	1	1231.70	410.90	2026-09-23 09:59:18.461825	2026-09-23 09:59:18.461825	2.00
1864	214	8	35.90	15.80	2026-09-23 09:59:18.461825	2026-09-23 09:59:18.461825	1.50
1865	214	12	77.60	45.20	2026-09-23 09:59:18.461825	2026-09-23 09:59:18.461825	1.50
1866	214	2	224.10	57.20	2026-09-23 09:59:18.461825	2026-09-23 09:59:18.461825	5.00
1867	214	2	30.00	2.60	2026-09-23 09:59:18.461825	2026-09-23 09:59:18.461825	4.50
1868	215	9	290.00	74.90	2026-09-23 10:03:31.316964	2026-09-23 10:03:31.316964	1.30
1869	215	5	221.00	55.60	2026-09-23 10:03:31.316964	2026-09-23 10:03:31.316964	1.00
1870	215	8	48.30	35.20	2026-09-23 10:03:31.316964	2026-09-23 10:03:31.316964	1.50
1871	215	2	70.50	43.50	2026-09-23 10:03:31.316964	2026-09-23 10:03:31.316964	5.50
1872	215	1	339.60	162.60	2026-09-23 10:03:31.316964	2026-09-23 10:03:31.316964	2.50
1873	215	1	778.20	402.80	2026-09-23 10:03:31.316964	2026-09-23 10:03:31.316964	2.00
1874	215	7	77.20	49.30	2026-09-23 10:03:31.316964	2026-09-23 10:03:31.316964	1.50
1875	215	12	110.50	54.80	2026-09-23 10:03:31.316964	2026-09-23 10:03:31.316964	1.50
1876	215	4	202.70	124.30	2026-09-23 10:03:31.316964	2026-09-23 10:03:31.316964	1.50
1877	215	2	71.40	8.90	2026-09-23 10:03:31.316964	2026-09-23 10:03:31.316964	5.00
1878	216	5	133.30	78.50	2026-09-24 07:47:19.67236	2026-09-24 07:47:19.67236	1.00
1879	216	2	78.00	22.00	2026-09-24 07:47:19.67236	2026-09-24 07:47:19.67236	1.50
1880	216	2	107.00	15.60	2026-09-24 07:47:19.67236	2026-09-24 07:47:19.67236	5.00
1881	216	2	30.70	6.90	2026-09-24 07:47:19.67236	2026-09-24 07:47:19.67236	5.50
1882	216	4	168.30	99.90	2026-09-24 07:47:19.67236	2026-09-24 07:47:19.67236	1.50
1883	216	12	232.20	163.70	2026-09-24 07:47:19.67236	2026-09-24 07:47:19.67236	1.50
1884	216	8	31.80	15.30	2026-09-24 07:47:19.67236	2026-09-24 07:47:19.67236	1.50
1885	216	1	380.80	152.30	2026-09-24 07:47:19.67236	2026-09-24 07:47:19.67236	2.00
1886	216	1	639.60	204.50	2026-09-24 07:47:19.67236	2026-09-24 07:47:19.67236	2.50
1887	216	7	157.90	75.80	2026-09-24 07:47:19.67236	2026-09-24 07:47:19.67236	1.50
1888	216	9	190.00	31.60	2026-09-24 07:47:19.67236	2026-09-24 07:47:19.67236	1.30
1889	216	2	302.60	171.70	2026-09-24 07:47:19.67236	2026-09-24 07:47:19.67236	5.00
1890	216	2	83.10	27.30	2026-09-24 07:47:19.67236	2026-09-24 07:47:19.67236	4.00
1891	217	1	273.50	75.00	2026-09-24 07:52:21.657757	2026-09-24 07:52:21.657757	1.50
1892	217	1	17.00	17.00	2026-09-24 07:52:21.657757	2026-09-24 07:52:21.657757	2.00
1893	217	2	81.00	45.00	2026-09-24 07:52:21.657757	2026-09-24 07:52:21.657757	5.00
1894	217	4	44.00	11.00	2026-09-24 07:52:21.657757	2026-09-24 07:52:21.657757	1.50
1895	217	7	24.90	11.00	2026-09-24 07:52:21.657757	2026-09-24 07:52:21.657757	1.50
1896	217	8	28.00	13.00	2026-09-24 07:52:21.657757	2026-09-24 07:52:21.657757	1.50
1897	217	12	54.00	43.50	2026-09-24 07:52:21.657757	2026-09-24 07:52:21.657757	1.50
1898	217	9	20.70	3.60	2026-09-24 07:52:21.657757	2026-09-24 07:52:21.657757	1.30
1899	217	5	65.00	41.00	2026-09-24 07:52:21.657757	2026-09-24 07:52:21.657757	1.00
1900	218	1	308.00	240.50	2026-09-24 07:54:28.699877	2026-09-24 07:54:28.699877	2.00
1901	218	1	92.00	29.50	2026-09-24 07:54:28.699877	2026-09-24 07:54:28.699877	2.50
1902	218	2	72.00	54.50	2026-09-24 07:54:28.699877	2026-09-24 07:54:28.699877	5.00
1903	218	4	62.00	41.60	2026-09-24 07:54:28.699877	2026-09-24 07:54:28.699877	1.50
1904	218	7	38.00	22.00	2026-09-24 07:54:28.699877	2026-09-24 07:54:28.699877	1.50
1905	218	8	37.00	25.00	2026-09-24 07:54:28.699877	2026-09-24 07:54:28.699877	1.50
1906	218	12	60.00	11.00	2026-09-24 07:54:28.699877	2026-09-24 07:54:28.699877	1.50
1907	218	9	30.00	21.50	2026-09-24 07:54:28.699877	2026-09-24 07:54:28.699877	1.30
1908	218	5	70.50	42.00	2026-09-24 07:54:28.699877	2026-09-24 07:54:28.699877	1.00
1909	219	1	293.50	205.50	2026-09-26 06:28:40.404064	2026-09-26 06:28:40.404064	2.00
1910	219	1	103.50	47.75	2026-09-26 06:28:40.404064	2026-09-26 06:28:40.404064	2.50
1911	219	2	53.00	45.80	2026-09-26 06:28:40.404064	2026-09-26 06:28:40.404064	5.00
1912	219	4	71.50	55.00	2026-09-26 06:28:40.404064	2026-09-26 06:28:40.404064	1.10
1913	219	7	37.00	13.00	2026-09-26 06:28:40.404064	2026-09-26 06:28:40.404064	1.50
1914	219	8	40.50	32.50	2026-09-26 06:28:40.404064	2026-09-26 06:28:40.404064	1.50
1915	219	12	79.00	56.00	2026-09-26 06:28:40.404064	2026-09-26 06:28:40.404064	1.50
1916	219	9	19.50	1.75	2026-09-26 06:28:40.404064	2026-09-26 06:28:40.404064	1.30
1917	219	5	86.00	65.40	2026-09-26 06:28:40.404064	2026-09-26 06:28:40.404064	1.00
1918	219	6	18.50	3.80	2026-09-26 06:28:40.404064	2026-09-26 06:28:40.404064	4.00
1919	220	1	313.90	270.00	2026-09-26 06:34:18.296784	2026-09-26 06:34:18.296784	2.00
1920	220	1	206.00	132.80	2026-09-26 06:34:18.296784	2026-09-26 06:34:18.296784	2.50
1921	220	2	43.00	33.50	2026-09-26 06:34:18.296784	2026-09-26 06:34:18.296784	5.00
1922	220	4	93.50	65.50	2026-09-26 06:34:18.296784	2026-09-26 06:34:18.296784	1.50
1923	220	7	28.00	25.50	2026-09-26 06:34:18.296784	2026-09-26 06:34:18.296784	1.50
1924	220	8	29.50	28.50	2026-09-26 06:34:18.296784	2026-09-26 06:34:18.296784	1.50
1925	220	12	43.50	30.10	2026-09-26 06:34:18.296784	2026-09-26 06:34:18.296784	1.50
1926	220	5	85.00	75.50	2026-09-26 06:34:18.296784	2026-09-26 06:34:18.296784	1.00
1927	220	6	17.50	11.50	2026-09-26 06:34:18.296784	2026-09-26 06:34:18.296784	4.00
1928	221	1	275.00	222.00	2026-09-26 06:37:37.984625	2026-09-26 06:37:37.984625	2.00
1929	221	1	83.20	39.20	2026-09-26 06:37:37.984625	2026-09-26 06:37:37.984625	2.50
1930	221	2	44.80	21.80	2026-09-26 06:37:37.984625	2026-09-26 06:37:37.984625	5.00
1931	221	4	52.50	38.40	2026-09-26 06:37:37.984625	2026-09-26 06:37:37.984625	1.10
1932	221	7	27.50	19.50	2026-09-26 06:37:37.984625	2026-09-26 06:37:37.984625	1.50
1933	221	8	32.40	24.50	2026-09-26 06:37:37.984625	2026-09-26 06:37:37.984625	1.50
1934	221	12	53.60	24.00	2026-09-26 06:37:37.984625	2026-09-26 06:37:37.984625	1.50
1935	221	6	18.00	4.60	2026-09-26 06:37:37.984625	2026-09-26 06:37:37.984625	2.00
1936	221	5	89.00	5.50	2026-09-26 06:37:37.984625	2026-09-26 06:37:37.984625	1.00
1937	221	2	60.10	13.50	2026-09-26 06:37:37.984625	2026-09-26 06:37:37.984625	5.00
1938	222	1	306.00	201.50	2026-09-26 06:40:22.014856	2026-09-26 06:40:22.014856	2.00
1939	222	1	181.90	86.35	2026-09-26 06:40:22.014856	2026-09-26 06:40:22.014856	2.50
1940	222	2	51.20	32.60	2026-09-26 06:40:22.014856	2026-09-26 06:40:22.014856	2.50
1941	222	4	78.00	55.50	2026-09-26 06:40:22.014856	2026-09-26 06:40:22.014856	5.00
1942	222	7	25.50	14.50	2026-09-26 06:40:22.014856	2026-09-26 06:40:22.014856	1.50
1943	222	8	28.50	22.00	2026-09-26 06:40:22.014856	2026-09-26 06:40:22.014856	1.50
1944	222	12	48.00	43.00	2026-09-26 06:40:22.014856	2026-09-26 06:40:22.014856	1.50
1945	222	5	75.50	47.50	2026-09-26 06:40:22.014856	2026-09-26 06:40:22.014856	1.00
1946	222	6	11.50	6.45	2026-09-26 06:40:22.014856	2026-09-26 06:40:22.014856	4.00
1947	223	1	186.50	126.50	2026-09-27 09:54:53.14801	2026-09-27 09:54:53.14801	2.00
1948	223	1	45.80	43.60	2026-09-27 09:54:53.14801	2026-09-27 09:54:53.14801	2.50
1949	223	2	58.50	25.50	2026-09-27 09:54:53.14801	2026-09-27 09:54:53.14801	5.00
1950	223	4	68.50	43.50	2026-09-27 09:54:53.14801	2026-09-27 09:54:53.14801	1.50
1951	223	7	37.10	17.00	2026-09-27 09:54:53.14801	2026-09-27 09:54:53.14801	1.50
1952	223	8	24.50	18.50	2026-09-27 09:54:53.14801	2026-09-27 09:54:53.14801	1.50
1953	223	12	77.50	21.50	2026-09-27 09:54:53.14801	2026-09-27 09:54:53.14801	1.50
1954	223	5	114.00	38.00	2026-09-27 09:54:53.14801	2026-09-27 09:54:53.14801	1.00
1955	223	2	77.50	45.00	2026-09-27 09:54:53.14801	2026-09-27 09:54:53.14801	5.00
1956	223	2	97.50	13.50	2026-09-27 09:54:53.14801	2026-09-27 09:54:53.14801	3.50
1957	223	9	85.00	63.00	2026-09-27 09:54:53.14801	2026-09-27 09:54:53.14801	1.30
1958	224	1	175.00	98.50	2026-09-27 12:48:35.952851	2026-09-27 12:48:35.952851	2.00
1959	224	1	66.70	22.65	2026-09-27 12:48:35.952851	2026-09-27 12:48:35.952851	2.50
1960	224	2	73.30	39.80	2026-09-27 12:48:35.952851	2026-09-27 12:48:35.952851	5.00
1961	224	4	53.00	19.50	2026-09-27 12:48:35.952851	2026-09-27 12:48:35.952851	1.50
1962	224	7	31.50	26.50	2026-09-27 12:48:35.952851	2026-09-27 12:48:35.952851	1.50
1963	224	8	19.50	19.00	2026-09-27 12:48:35.952851	2026-09-27 12:48:35.952851	1.50
1964	224	12	77.00	75.40	2026-09-27 12:48:35.952851	2026-09-27 12:48:35.952851	1.50
1965	224	5	110.00	108.00	2026-09-27 12:48:35.952851	2026-09-27 12:48:35.952851	1.00
1966	224	2	30.90	31.00	2026-09-27 12:48:35.952851	2026-09-27 12:48:35.952851	5.00
1967	224	2	103.00	13.10	2026-09-27 12:48:35.952851	2026-09-27 12:48:35.952851	3.50
1968	224	9	78.50	48.20	2026-09-27 12:48:35.952851	2026-09-27 12:48:35.952851	1.30
1969	224	6	5.20	2.70	2026-09-27 12:48:35.952851	2026-09-27 12:48:35.952851	4.00
1970	225	1	121.50	98.50	2026-09-30 10:13:10.453107	2026-09-30 10:13:10.453107	2.00
1971	225	1	15.50	3.60	2026-09-30 10:13:10.453107	2026-09-30 10:13:10.453107	2.50
1972	225	2	39.50	23.00	2026-09-30 10:13:10.453107	2026-09-30 10:13:10.453107	5.00
1973	225	2	102.50	13.00	2026-09-30 10:13:10.453107	2026-09-30 10:13:10.453107	3.50
1974	225	2	79.00	15.10	2026-09-30 10:13:10.453107	2026-09-30 10:13:10.453107	2.00
1975	225	4	58.00	19.00	2026-09-30 10:13:10.453107	2026-09-30 10:13:10.453107	1.50
1976	225	7	33.30	14.50	2026-09-30 10:13:10.453107	2026-09-30 10:13:10.453107	1.50
1977	225	8	35.00	26.00	2026-09-30 10:13:10.453107	2026-09-30 10:13:10.453107	1.50
1978	225	12	70.00	53.00	2026-09-30 10:13:10.453107	2026-09-30 10:13:10.453107	1.50
1979	225	5	83.00	52.60	2026-09-30 10:13:10.453107	2026-09-30 10:13:10.453107	1.00
1980	225	9	62.00	39.50	2026-09-30 10:13:10.453107	2026-09-30 10:13:10.453107	1.30
1981	225	6	17.00	3.15	2026-09-30 10:13:10.453107	2026-09-30 10:13:10.453107	3.00
1982	226	1	466.50	302.00	2026-09-30 10:16:13.103893	2026-09-30 10:16:13.103893	1.50
1983	226	2	31.10	17.45	2026-09-30 10:16:13.103893	2026-09-30 10:16:13.103893	5.00
1984	226	2	124.00	18.50	2026-09-30 10:16:13.103893	2026-09-30 10:16:13.103893	3.50
1985	226	2	41.00	34.20	2026-09-30 10:16:13.103893	2026-09-30 10:16:13.103893	3.00
1986	226	4	62.50	49.00	2026-09-30 10:16:13.103893	2026-09-30 10:16:13.103893	1.50
1987	226	7	24.00	17.50	2026-09-30 10:16:13.103893	2026-09-30 10:16:13.103893	1.50
1988	226	8	19.00	5.50	2026-09-30 10:16:13.103893	2026-09-30 10:16:13.103893	1.50
1989	226	12	75.50	69.55	2026-09-30 10:16:13.103893	2026-09-30 10:16:13.103893	1.50
1990	226	5	108.00	108.00	2026-09-30 10:16:13.103893	2026-09-30 10:16:13.103893	1.00
1991	226	9	45.50	33.40	2026-09-30 10:16:13.103893	2026-09-30 10:16:13.103893	1.30
2001	227	1	141.50	39.50	2026-09-30 10:25:39.094703	2026-09-30 10:25:39.094703	2.00
2002	227	4	58.00	17.50	2026-09-30 10:25:39.094703	2026-09-30 10:25:39.094703	1.50
2003	227	7	40.50	21.00	2026-09-30 10:25:39.094703	2026-09-30 10:25:39.094703	1.50
2004	227	8	26.00	19.50	2026-09-30 10:25:39.094703	2026-09-30 10:25:39.094703	1.50
2005	227	12	78.00	53.00	2026-09-30 10:25:39.094703	2026-09-30 10:25:39.094703	1.50
2006	227	2	34.00	13.00	2026-09-30 10:25:39.094703	2026-09-30 10:25:39.094703	2.00
2007	227	2	102.50	13.50	2026-09-30 10:25:39.094703	2026-09-30 10:25:39.094703	3.50
2008	227	5	57.00	\N	2026-09-30 10:25:39.094703	2026-09-30 10:25:39.094703	1.00
2009	227	9	77.50	68.50	2026-09-30 10:25:39.094703	2026-09-30 10:25:39.094703	1.30
2010	227	16	17.50	13.00	2026-09-30 10:25:39.094703	2026-09-30 10:25:39.094703	1.50
2011	228	1	239.50	185.50	2026-09-30 10:29:19.224997	2026-09-30 10:29:19.224997	1.50
2012	228	2	147.00	89.50	2026-09-30 10:29:19.224997	2026-09-30 10:29:19.224997	3.50
2013	228	2	34.50	10.50	2026-09-30 10:29:19.224997	2026-09-30 10:29:19.224997	3.50
2014	228	4	63.50	50.50	2026-09-30 10:29:19.224997	2026-09-30 10:29:19.224997	1.50
2015	228	7	20.50	11.00	2026-09-30 10:29:19.224997	2026-09-30 10:29:19.224997	1.50
2016	228	8	19.00	18.95	2026-09-30 10:29:19.224997	2026-09-30 10:29:19.224997	1.50
2017	228	12	53.00	43.10	2026-09-30 10:29:19.224997	2026-09-30 10:29:19.224997	1.50
2018	228	5	78.00	78.00	2026-09-30 10:29:19.224997	2026-09-30 10:29:19.224997	1.00
2019	228	9	73.10	22.30	2026-09-30 10:29:19.224997	2026-09-30 10:29:19.224997	1.30
2020	228	16	18.50	2.50	2026-09-30 10:29:19.224997	2026-09-30 10:29:19.224997	1.50
2021	229	1	58.00	35.50	2026-10-04 07:10:19.35492	2026-10-04 07:10:19.35492	1.50
2022	229	2	119.50	50.00	2026-10-04 07:10:19.35492	2026-10-04 07:10:19.35492	3.50
2023	229	2	100.00	40.50	2026-10-04 07:10:19.35492	2026-10-04 07:10:19.35492	5.00
2024	229	4	68.00	17.00	2026-10-04 07:10:19.35492	2026-10-04 07:10:19.35492	1.50
2025	229	7	42.30	29.20	2026-10-04 07:10:19.35492	2026-10-04 07:10:19.35492	1.50
2026	229	8	37.00	25.50	2026-10-04 07:10:19.35492	2026-10-04 07:10:19.35492	1.50
2027	229	12	50.50	32.00	2026-10-04 07:10:19.35492	2026-10-04 07:10:19.35492	1.50
2028	229	5	72.50	37.00	2026-10-04 07:10:19.35492	2026-10-04 07:10:19.35492	1.00
2029	229	9	68.00	60.00	2026-10-04 07:10:19.35492	2026-10-04 07:10:19.35492	1.30
2030	229	16	13.00	8.25	2026-10-04 07:10:19.35492	2026-10-04 07:10:19.35492	1.50
2031	230	1	171.50	157.00	2026-10-04 07:13:59.32662	2026-10-04 07:13:59.32662	1.50
2032	230	2	123.00	78.00	2026-10-04 07:13:59.32662	2026-10-04 07:13:59.32662	3.50
2033	230	2	103.00	58.50	2026-10-04 07:13:59.32662	2026-10-04 07:13:59.32662	5.00
2034	230	4	60.00	56.40	2026-10-04 07:13:59.32662	2026-10-04 07:13:59.32662	1.50
2035	230	7	31.00	29.00	2026-10-04 07:13:59.32662	2026-10-04 07:13:59.32662	1.50
2036	230	8	20.60	15.50	2026-10-04 07:13:59.32662	2026-10-04 07:13:59.32662	1.50
2037	230	12	52.20	37.50	2026-10-04 07:13:59.32662	2026-10-04 07:13:59.32662	1.50
2038	230	5	79.00	74.50	2026-10-04 07:13:59.32662	2026-10-04 07:13:59.32662	1.00
2039	230	9	52.00	9.10	2026-10-04 07:13:59.32662	2026-10-04 07:13:59.32662	1.30
2040	230	16	23.00	17.25	2026-10-04 07:13:59.32662	2026-10-04 07:13:59.32662	1.50
2041	231	2	93.50	21.50	2026-10-04 07:18:22.610907	2026-10-04 07:18:22.610907	3.50
2042	231	2	76.00	51.00	2026-10-04 07:18:22.610907	2026-10-04 07:18:22.610907	5.00
2043	231	4	63.50	38.00	2026-10-04 07:18:22.610907	2026-10-04 07:18:22.610907	1.50
2044	231	7	29.00	23.50	2026-10-04 07:18:22.610907	2026-10-04 07:18:22.610907	1.50
2045	231	8	33.50	28.90	2026-10-04 07:18:22.610907	2026-10-04 07:18:22.610907	1.50
2046	231	12	56.00	52.00	2026-10-04 07:18:22.610907	2026-10-04 07:18:22.610907	1.50
2047	231	5	74.50	10.00	2026-10-04 07:18:22.610907	2026-10-04 07:18:22.610907	1.00
2048	231	9	58.00	21.50	2026-10-04 07:18:22.610907	2026-10-04 07:18:22.610907	1.30
2049	231	16	17.25	8.65	2026-10-04 07:18:22.610907	2026-10-04 07:18:22.610907	1.50
2050	231	1	137.50	115.50	2026-10-04 07:18:22.610907	2026-10-04 07:18:22.610907	1.50
2051	232	2	120.00	33.50	2026-10-04 07:23:01.687295	2026-10-04 07:23:01.687295	3.50
2052	232	2	33.00	11.00	2026-10-04 07:23:01.687295	2026-10-04 07:23:01.687295	5.00
2053	232	4	65.00	14.50	2026-10-04 07:23:01.687295	2026-10-04 07:23:01.687295	1.50
2054	232	7	29.20	22.00	2026-10-04 07:23:01.687295	2026-10-04 07:23:01.687295	1.50
2055	232	8	25.50	19.80	2026-10-04 07:23:01.687295	2026-10-04 07:23:01.687295	1.50
2056	232	12	53.50	28.50	2026-10-04 07:23:01.687295	2026-10-04 07:23:01.687295	1.50
2057	232	5	83.50	52.60	2026-10-04 07:23:01.687295	2026-10-04 07:23:01.687295	1.00
2058	232	9	60.00	47.90	2026-10-04 07:23:01.687295	2026-10-04 07:23:01.687295	1.30
2059	232	16	32.70	26.50	2026-10-04 07:23:01.687295	2026-10-04 07:23:01.687295	1.50
2060	233	2	195.00	109.50	2026-10-04 07:26:29.398653	2026-10-04 07:26:29.398653	3.50
2061	233	2	43.00	21.50	2026-10-04 07:26:29.398653	2026-10-04 07:26:29.398653	5.00
2062	233	4	70.00	52.50	2026-10-04 07:26:29.398653	2026-10-04 07:26:29.398653	1.50
2063	233	7	23.50	23.50	2026-10-04 07:26:29.398653	2026-10-04 07:26:29.398653	1.50
2064	233	8	28.90	24.00	2026-10-04 07:26:29.398653	2026-10-04 07:26:29.398653	1.50
2065	233	12	52.00	46.50	2026-10-04 07:26:29.398653	2026-10-04 07:26:29.398653	1.50
2066	233	5	79.50	61.75	2026-10-04 07:26:29.398653	2026-10-04 07:26:29.398653	1.00
2067	233	9	66.50	38.40	2026-10-04 07:26:29.398653	2026-10-04 07:26:29.398653	1.30
2068	233	16	18.70	14.30	2026-10-04 07:26:29.398653	2026-10-04 07:26:29.398653	1.50
2069	233	1	95.00	53.00	2026-10-04 07:26:29.398653	2026-10-04 07:26:29.398653	1.50
2070	234	2	201.00	71.50	2026-10-04 07:28:58.021928	2026-10-04 07:28:58.021928	3.50
2071	234	2	115.50	56.00	2026-10-04 07:28:58.021928	2026-10-04 07:28:58.021928	3.50
2072	234	4	117.50	90.00	2026-10-04 07:28:58.021928	2026-10-04 07:28:58.021928	1.00
2073	234	7	39.00	23.70	2026-10-04 07:28:58.021928	2026-10-04 07:28:58.021928	1.50
2074	234	8	35.90	30.90	2026-10-04 07:28:58.021928	2026-10-04 07:28:58.021928	1.50
2075	234	12	65.00	32.00	2026-10-04 07:28:58.021928	2026-10-04 07:28:58.021928	1.50
2076	234	5	96.50	35.00	2026-10-04 07:28:58.021928	2026-10-04 07:28:58.021928	1.00
2077	234	9	50.00	27.00	2026-10-04 07:28:58.021928	2026-10-04 07:28:58.021928	1.30
2078	234	16	24.00	24.00	2026-10-04 07:28:58.021928	2026-10-04 07:28:58.021928	1.50
2087	236	2	240.00	127.00	2026-10-04 07:34:51.750929	2026-10-04 07:34:51.750929	3.50
2088	236	4	79.50	49.00	2026-10-04 07:34:51.750929	2026-10-04 07:34:51.750929	1.50
2089	236	7	40.00	35.00	2026-10-04 07:34:51.750929	2026-10-04 07:34:51.750929	1.50
2090	236	8	24.00	18.00	2026-10-04 07:34:51.750929	2026-10-04 07:34:51.750929	1.50
2091	236	12	46.50	42.00	2026-10-04 07:34:51.750929	2026-10-04 07:34:51.750929	1.50
2092	236	5	83.80	66.45	2026-10-04 07:34:51.750929	2026-10-04 07:34:51.750929	1.00
2093	236	9	62.70	43.50	2026-10-04 07:34:51.750929	2026-10-04 07:34:51.750929	1.30
2094	236	16	23.50	2.60	2026-10-04 07:34:51.750929	2026-10-04 07:34:51.750929	1.50
2095	236	1	154.00	30.00	2026-10-04 07:34:51.750929	2026-10-04 07:34:51.750929	1.50
2096	237	2	191.50	27.00	2026-10-07 06:14:50.322509	2026-10-07 06:14:50.322509	3.50
2097	237	4	110.00	86.50	2026-10-07 06:14:50.322509	2026-10-07 06:14:50.322509	1.00
2098	237	7	27.50	16.80	2026-10-07 06:14:50.322509	2026-10-07 06:14:50.322509	1.50
2099	237	8	24.50	19.50	2026-10-07 06:14:50.322509	2026-10-07 06:14:50.322509	1.50
2100	237	12	70.50	37.00	2026-10-07 06:14:50.322509	2026-10-07 06:14:50.322509	1.50
2101	237	5	184.50	0.90	2026-10-07 06:14:50.322509	2026-10-07 06:14:50.322509	1.00
2102	237	9	45.50	33.80	2026-10-07 06:14:50.322509	2026-10-07 06:14:50.322509	1.30
2103	237	16	23.80	18.25	2026-10-07 06:14:50.322509	2026-10-07 06:14:50.322509	1.50
2104	238	2	174.00	29.50	2026-10-07 06:24:39.795863	2026-10-07 06:24:39.795863	3.50
2105	238	4	77.50	33.00	2026-10-07 06:24:39.795863	2026-10-07 06:24:39.795863	1.50
2106	238	7	35.00	28.50	2026-10-07 06:24:39.795863	2026-10-07 06:24:39.795863	1.50
2107	238	8	35.50	24.50	2026-10-07 06:24:39.795863	2026-10-07 06:24:39.795863	1.50
2108	238	12	42.00	18.00	2026-10-07 06:24:39.795863	2026-10-07 06:24:39.795863	1.50
2109	238	5	66.40	12.50	2026-10-07 06:24:39.795863	2026-10-07 06:24:39.795863	1.00
2110	238	9	40.00	7.00	2026-10-07 06:24:39.795863	2026-10-07 06:24:39.795863	1.30
2111	238	16	20.50	2.60	2026-10-07 06:24:39.795863	2026-10-07 06:24:39.795863	1.50
2112	238	1	75.00	12.00	2026-10-07 06:24:39.795863	2026-10-07 06:24:39.795863	2.00
2113	239	2	240.00	166.50	2026-10-07 06:27:16.58014	2026-10-07 06:27:16.58014	3.50
2114	239	4	67.00	46.50	2026-10-07 06:27:16.58014	2026-10-07 06:27:16.58014	1.50
2115	239	7	21.00	15.00	2026-10-07 06:27:16.58014	2026-10-07 06:27:16.58014	1.50
2116	239	8	16.50	12.00	2026-10-07 06:27:16.58014	2026-10-07 06:27:16.58014	1.50
2117	239	5	93.00	87.00	2026-10-07 06:27:16.58014	2026-10-07 06:27:16.58014	1.00
2118	239	9	45.00	22.50	2026-10-07 06:27:16.58014	2026-10-07 06:27:16.58014	1.30
2119	239	16	18.00	18.00	2026-10-07 06:27:16.58014	2026-10-07 06:27:16.58014	1.50
2120	240	2	244.00	35.70	2026-10-07 06:33:37.529536	2026-10-07 06:33:37.529536	3.50
2121	240	4	62.50	39.00	2026-10-07 06:33:37.529536	2026-10-07 06:33:37.529536	1.00
2122	240	7	19.00	3.50	2026-10-07 06:33:37.529536	2026-10-07 06:33:37.529536	1.50
2123	240	8	16.50	4.00	2026-10-07 06:33:37.529536	2026-10-07 06:33:37.529536	1.50
2124	240	12	57.00	30.50	2026-10-07 06:33:37.529536	2026-10-07 06:33:37.529536	1.50
2125	240	5	189.00	105.40	2026-10-07 06:33:37.529536	2026-10-07 06:33:37.529536	1.00
2126	240	9	68.00	54.30	2026-10-07 06:33:37.529536	2026-10-07 06:33:37.529536	1.30
2127	240	16	18.00	18.00	2026-10-07 06:33:37.529536	2026-10-07 06:33:37.529536	1.50
2128	241	2	1325.00	\N	2026-10-07 06:45:59.817121	2026-10-07 06:45:59.817121	1.32
2129	242	2	336.00	171.50	2026-10-25 07:48:22.218321	2026-10-25 07:48:22.218321	3.50
2130	242	4	86.00	66.90	2026-10-25 07:48:22.218321	2026-10-25 07:48:22.218321	1.00
2131	242	7	38.70	27.50	2026-10-25 07:48:22.218321	2026-10-25 07:48:22.218321	1.50
2132	242	8	30.90	24.50	2026-10-25 07:48:22.218321	2026-10-25 07:48:22.218321	1.50
2133	242	12	67.50	35.00	2026-10-25 07:48:22.218321	2026-10-25 07:48:22.218321	1.50
2134	242	5	80.50	\N	2026-10-25 07:48:22.218321	2026-10-25 07:48:22.218321	1.00
2135	242	9	75.50	49.50	2026-10-25 07:48:22.218321	2026-10-25 07:48:22.218321	1.30
2136	242	16	23.80	23.80	2026-10-25 07:48:22.218321	2026-10-25 07:48:22.218321	1.50
2158	245	2	194.00	58.00	2026-10-25 12:34:15.145952	2026-10-25 12:34:15.145952	2.50
2159	245	4	80.00	64.50	2026-10-25 12:34:15.145952	2026-10-25 12:34:15.145952	1.00
2160	245	7	38.80	27.50	2026-10-25 12:34:15.145952	2026-10-25 12:34:15.145952	1.50
2161	245	8	41.70	36.50	2026-10-25 12:34:15.145952	2026-10-25 12:34:15.145952	1.50
2162	245	12	47.50	18.00	2026-10-25 12:34:15.145952	2026-10-25 12:34:15.145952	1.50
2163	245	5	154.00	102.50	2026-10-25 12:34:15.145952	2026-10-25 12:34:15.145952	1.00
2164	245	9	53.80	47.50	2026-10-25 12:34:15.145952	2026-10-25 12:34:15.145952	1.30
2165	245	16	18.00	9.00	2026-10-25 12:34:15.145952	2026-10-25 12:34:15.145952	1.50
2166	245	1	173.00	49.00	2026-10-25 12:34:15.145952	2026-10-25 12:34:15.145952	2.00
2167	246	2	172.50	84.50	2026-10-25 12:39:15.518745	2026-10-25 12:39:15.518745	3.50
2168	246	4	68.50	51.50	2026-10-25 12:39:15.518745	2026-10-25 12:39:15.518745	1.50
2169	246	7	29.50	18.00	2026-10-25 12:39:15.518745	2026-10-25 12:39:15.518745	1.00
2170	246	8	29.00	22.00	2026-10-25 12:39:15.518745	2026-10-25 12:39:15.518745	1.00
2171	246	12	52.50	32.00	2026-10-25 12:39:15.518745	2026-10-25 12:39:15.518745	1.00
2172	246	5	72.50	55.00	2026-10-25 12:39:15.518745	2026-10-25 12:39:15.518745	0.98
2173	246	9	58.50	31.90	2026-10-25 12:39:15.518745	2026-10-25 12:39:15.518745	1.30
2174	246	16	24.00	2.50	2026-10-25 12:39:15.518745	2026-10-25 12:39:15.518745	1.50
2175	246	1	13.35	3.50	2026-10-25 12:39:15.518745	2026-10-25 12:39:15.518745	2.00
2176	246	1	41.50	12.50	2026-10-25 12:39:15.518745	2026-10-25 12:39:15.518745	3.00
2177	247	2	198.50	29.00	2026-10-25 12:45:06.107609	2026-10-25 12:45:06.107609	4.00
2178	247	4	60.70	50.50	2026-10-25 12:45:06.107609	2026-10-25 12:45:06.107609	1.00
2179	247	7	27.50	13.90	2026-10-25 12:45:06.107609	2026-10-25 12:45:06.107609	1.50
2180	247	8	36.50	25.80	2026-10-25 12:45:06.107609	2026-10-25 12:45:06.107609	1.50
2181	247	12	51.00	18.00	2026-10-25 12:45:06.107609	2026-10-25 12:45:06.107609	1.50
2182	247	5	102.50	88.00	2026-10-25 12:45:06.107609	2026-10-25 12:45:06.107609	1.00
2183	247	9	68.50	17.30	2026-10-25 12:45:06.107609	2026-10-25 12:45:06.107609	1.30
2184	247	16	14.80	14.80	2026-10-25 12:45:06.107609	2026-10-25 12:45:06.107609	1.50
2185	247	1	33.00	9.00	2026-10-25 12:45:06.107609	2026-10-25 12:45:06.107609	2.00
2186	247	1	42.00	10.50	2026-10-25 12:45:06.107609	2026-10-25 12:45:06.107609	3.00
2187	248	2	293.00	183.30	2026-10-25 12:49:37.727057	2026-10-25 12:49:37.727057	3.50
2188	248	4	65.50	49.20	2026-10-25 12:49:37.727057	2026-10-25 12:49:37.727057	1.50
2189	248	7	35.00	26.50	2026-10-25 12:49:37.727057	2026-10-25 12:49:37.727057	1.00
2190	248	8	39.00	37.50	2026-10-25 12:49:37.727057	2026-10-25 12:49:37.727057	1.00
2191	248	12	98.00	67.50	2026-10-25 12:49:37.727057	2026-10-25 12:49:37.727057	1.00
2192	248	5	103.00	74.50	2026-10-25 12:49:37.727057	2026-10-25 12:49:37.727057	1.00
2193	248	9	64.00	13.00	2026-10-25 12:49:37.727057	2026-10-25 12:49:37.727057	1.30
2194	248	16	65.00	65.00	2026-10-25 12:49:37.727057	2026-10-25 12:49:37.727057	1.50
2195	249	2	387.00	203.00	2026-10-25 12:54:52.173585	2026-10-25 12:54:52.173585	4.00
2196	249	4	50.00	35.00	2026-10-25 12:54:52.173585	2026-10-25 12:54:52.173585	1.00
2197	249	7	50.50	34.00	2026-10-25 12:54:52.173585	2026-10-25 12:54:52.173585	1.50
2198	249	8	41.50	26.50	2026-10-25 12:54:52.173585	2026-10-25 12:54:52.173585	1.50
2199	249	12	84.00	63.50	2026-10-25 12:54:52.173585	2026-10-25 12:54:52.173585	1.50
2200	249	5	83.00	35.50	2026-10-25 12:54:52.173585	2026-10-25 12:54:52.173585	1.00
2201	249	9	76.80	32.00	2026-10-25 12:54:52.173585	2026-10-25 12:54:52.173585	1.30
2202	249	16	51.60	47.50	2026-10-25 12:54:52.173585	2026-10-25 12:54:52.173585	1.50
2203	249	1	11.00	9.50	2026-10-25 12:54:52.173585	2026-10-25 12:54:52.173585	3.00
2204	249	1	6.50	6.50	2026-10-25 12:54:52.173585	2026-10-25 12:54:52.173585	2.00
2205	250	2	285.50	137.50	2026-10-26 10:28:00.44061	2026-10-26 10:28:00.44061	3.50
2206	250	4	73.10	52.50	2026-10-26 10:28:00.44061	2026-10-26 10:28:00.44061	1.50
2207	250	7	26.50	12.00	2026-10-26 10:28:00.44061	2026-10-26 10:28:00.44061	1.00
2208	250	8	37.50	23.00	2026-10-26 10:28:00.44061	2026-10-26 10:28:00.44061	1.00
2209	250	12	103.00	58.00	2026-10-26 10:28:00.44061	2026-10-26 10:28:00.44061	1.00
2210	250	5	119.50	37.40	2026-10-26 10:28:00.44061	2026-10-26 10:28:00.44061	1.00
2211	250	9	128.00	66.50	2026-10-26 10:28:00.44061	2026-10-26 10:28:00.44061	1.30
2212	250	16	40.50	10.00	2026-10-26 10:28:00.44061	2026-10-26 10:28:00.44061	1.50
2213	251	2	297.50	68.50	2026-10-26 10:33:14.292211	2026-10-26 10:33:14.292211	4.00
2214	251	4	89.00	32.35	2026-10-26 10:33:14.292211	2026-10-26 10:33:14.292211	1.50
2215	251	7	50.50	23.50	2026-10-26 10:33:14.292211	2026-10-26 10:33:14.292211	1.50
2216	251	8	45.00	34.00	2026-10-26 10:33:14.292211	2026-10-26 10:33:14.292211	1.50
2217	251	12	80.00	35.20	2026-10-26 10:33:14.292211	2026-10-26 10:33:14.292211	1.50
2218	251	5	123.50	47.00	2026-10-26 10:33:14.292211	2026-10-26 10:33:14.292211	1.00
2219	251	9	75.50	44.00	2026-10-26 10:33:14.292211	2026-10-26 10:33:14.292211	1.30
2220	251	16	25.00	20.50	2026-10-26 10:33:14.292211	2026-10-26 10:33:14.292211	1.50
2221	252	2	281.50	150.60	2026-10-26 10:37:18.359884	2026-10-26 10:37:18.359884	3.50
2222	252	4	49.00	32.00	2026-10-26 10:37:18.359884	2026-10-26 10:37:18.359884	1.50
2223	252	7	28.50	15.00	2026-10-26 10:37:18.359884	2026-10-26 10:37:18.359884	1.00
2224	252	8	23.00	18.60	2026-10-26 10:37:18.359884	2026-10-26 10:37:18.359884	1.00
2225	252	12	53.00	26.50	2026-10-26 10:37:18.359884	2026-10-26 10:37:18.359884	1.00
2226	252	5	86.50	16.50	2026-10-26 10:37:18.359884	2026-10-26 10:37:18.359884	1.00
2227	252	9	116.50	48.00	2026-10-26 10:37:18.359884	2026-10-26 10:37:18.359884	1.30
2228	252	16	26.60	5.20	2026-10-26 10:37:18.359884	2026-10-26 10:37:18.359884	1.50
2229	252	1	108.10	27.00	2026-10-26 10:37:18.359884	2026-10-26 10:37:18.359884	2.00
2230	253	2	290.50	88.00	2026-10-26 10:40:17.151372	2026-10-26 10:40:17.151372	4.00
2231	253	4	79.80	31.90	2026-10-26 10:40:17.151372	2026-10-26 10:40:17.151372	1.50
2232	253	7	34.00	17.50	2026-10-26 10:40:17.151372	2026-10-26 10:40:17.151372	1.50
2233	253	8	31.50	18.50	2026-10-26 10:40:17.151372	2026-10-26 10:40:17.151372	1.50
2234	253	12	73.60	43.00	2026-10-26 10:40:17.151372	2026-10-26 10:40:17.151372	1.50
2235	253	5	111.00	24.50	2026-10-26 10:40:17.151372	2026-10-26 10:40:17.151372	1.00
2236	253	9	92.00	51.00	2026-10-26 10:40:17.151372	2026-10-26 10:40:17.151372	1.30
2237	253	16	20.50	9.00	2026-10-26 10:40:17.151372	2026-10-26 10:40:17.151372	1.50
2238	253	1	99.50	23.50	2026-10-26 10:40:17.151372	2026-10-26 10:40:17.151372	2.00
2243	254	7	18.00	9.50	2026-10-26 10:47:03.095061	2026-10-26 10:47:03.095061	1.00
2244	254	4	72.00	46.50	2026-10-26 10:47:03.095061	2026-10-26 10:47:03.095061	1.50
2245	254	2	138.00	46.50	2026-10-26 10:47:03.095061	2026-10-26 10:47:03.095061	2.50
2246	254	8	40.00	24.50	2026-10-26 10:47:03.095061	2026-10-26 10:47:03.095061	1.00
2247	254	12	55.00	41.10	2026-10-26 10:47:03.095061	2026-10-26 10:47:03.095061	1.00
2248	254	5	62.50	24.00	2026-10-26 10:47:03.095061	2026-10-26 10:47:03.095061	1.00
2249	254	9	71.20	13.50	2026-10-26 10:47:03.095061	2026-10-26 10:47:03.095061	1.30
2250	254	16	22.50	8.65	2026-10-26 10:47:03.095061	2026-10-26 10:47:03.095061	1.50
2251	254	6	19.50	11.85	2026-10-26 10:47:03.095061	2026-10-26 10:47:03.095061	3.00
2252	254	14	11.40	7.55	2026-10-26 10:47:03.095061	2026-10-26 10:47:03.095061	12.00
2253	254	2	76.50	19.00	2026-10-26 10:47:03.095061	2026-10-26 10:47:03.095061	3.50
2254	255	2	210.50	61.50	2026-10-26 10:51:47.204584	2026-10-26 10:51:47.204584	4.00
2255	255	4	73.50	20.50	2026-10-26 10:51:47.204584	2026-10-26 10:51:47.204584	1.50
2256	255	7	38.50	25.40	2026-10-26 10:51:47.204584	2026-10-26 10:51:47.204584	1.50
2257	255	8	38.00	12.55	2026-10-26 10:51:47.204584	2026-10-26 10:51:47.204584	1.50
2258	255	12	79.00	45.50	2026-10-26 10:51:47.204584	2026-10-26 10:51:47.204584	1.50
2259	255	5	88.00	52.90	2026-10-26 10:51:47.204584	2026-10-26 10:51:47.204584	1.00
2260	255	9	72.00	55.50	2026-10-26 10:51:47.204584	2026-10-26 10:51:47.204584	1.30
2261	255	16	27.00	7.80	2026-10-26 10:51:47.204584	2026-10-26 10:51:47.204584	1.50
2262	255	1	27.00	17.50	2026-10-26 10:51:47.204584	2026-10-26 10:51:47.204584	2.00
2263	255	6	19.90	2.60	2026-10-26 10:51:47.204584	2026-10-26 10:51:47.204584	3.00
2264	255	14	8.60	1.15	2026-10-26 10:51:47.204584	2026-10-26 10:51:47.204584	12.00
2265	256	2	195.50	82.50	2026-10-26 10:56:29.088839	2026-10-26 10:56:29.088839	2.00
2266	256	4	44.00	23.00	2026-10-26 10:56:29.088839	2026-10-26 10:56:29.088839	1.50
2267	256	7	9.50	6.50	2026-10-26 10:56:29.088839	2026-10-26 10:56:29.088839	1.00
2268	256	8	24.50	22.00	2026-10-26 10:56:29.088839	2026-10-26 10:56:29.088839	1.00
2269	256	12	58.50	43.50	2026-10-26 10:56:29.088839	2026-10-26 10:56:29.088839	1.00
2270	256	5	94.50	50.50	2026-10-26 10:56:29.088839	2026-10-26 10:56:29.088839	1.00
2271	256	9	76.50	37.00	2026-10-26 10:56:29.088839	2026-10-26 10:56:29.088839	1.30
2272	256	16	8.65	8.65	2026-10-26 10:56:29.088839	2026-10-26 10:56:29.088839	1.50
2273	256	6	11.80	6.20	2026-10-26 10:56:29.088839	2026-10-26 10:56:29.088839	3.00
2274	256	2	10.50	2.85	2026-10-26 10:56:29.088839	2026-10-26 10:56:29.088839	2.50
2275	256	14	7.55	5.10	2026-10-26 10:56:29.088839	2026-10-26 10:56:29.088839	12.00
2276	257	2	320.00	165.00	2026-10-26 11:00:54.457143	2026-10-26 11:00:54.457143	4.00
2277	257	4	89.00	58.50	2026-10-26 11:00:54.457143	2026-10-26 11:00:54.457143	1.50
2278	257	7	25.40	9.50	2026-10-26 11:00:54.457143	2026-10-26 11:00:54.457143	1.50
2279	257	8	30.30	17.50	2026-10-26 11:00:54.457143	2026-10-26 11:00:54.457143	1.50
2280	257	12	59.50	31.00	2026-10-26 11:00:54.457143	2026-10-26 11:00:54.457143	1.50
2281	257	5	102.50	40.50	2026-10-26 11:00:54.457143	2026-10-26 11:00:54.457143	1.30
2282	257	9	68.00	51.00	2026-10-26 11:00:54.457143	2026-10-26 11:00:54.457143	1.30
2283	257	16	7.80	7.80	2026-10-26 11:00:54.457143	2026-10-26 11:00:54.457143	1.50
2284	257	1	14.30	10.65	2026-10-26 11:00:54.457143	2026-10-26 11:00:54.457143	2.00
2285	258	2	257.50	176.50	2026-10-26 11:04:44.366921	2026-10-26 11:04:44.366921	2.50
2286	258	4	56.50	32.00	2026-10-26 11:04:44.366921	2026-10-26 11:04:44.366921	1.50
2287	258	7	24.50	11.00	2026-10-26 11:04:44.366921	2026-10-26 11:04:44.366921	1.00
2288	258	8	22.00	15.50	2026-10-26 11:04:44.366921	2026-10-26 11:04:44.366921	1.00
2289	258	12	43.50	34.50	2026-10-26 11:04:44.366921	2026-10-26 11:04:44.366921	1.00
2290	258	5	142.50	133.00	2026-10-26 11:04:44.366921	2026-10-26 11:04:44.366921	1.00
2291	258	9	61.50	38.50	2026-10-26 11:04:44.366921	2026-10-26 11:04:44.366921	1.30
2292	258	16	20.90	15.80	2026-10-26 11:04:44.366921	2026-10-26 11:04:44.366921	1.50
2293	258	14	5.10	2.70	2026-10-26 11:04:44.366921	2026-10-26 11:04:44.366921	12.00
2294	259	2	288.50	100.00	2026-10-26 11:07:59.083538	2026-10-26 11:07:59.083538	4.00
2295	259	4	71.00	52.00	2026-10-26 11:07:59.083538	2026-10-26 11:07:59.083538	1.50
2296	259	7	37.50	16.00	2026-10-26 11:07:59.083538	2026-10-26 11:07:59.083538	1.50
2297	259	8	33.50	21.50	2026-10-26 11:07:59.083538	2026-10-26 11:07:59.083538	1.50
2298	259	12	69.00	54.00	2026-10-26 11:07:59.083538	2026-10-26 11:07:59.083538	1.50
2299	259	5	102.00	64.00	2026-10-26 11:07:59.083538	2026-10-26 11:07:59.083538	1.00
2300	259	9	48.00	21.00	2026-10-26 11:07:59.083538	2026-10-26 11:07:59.083538	1.30
2301	259	16	18.00	18.00	2026-10-26 11:07:59.083538	2026-10-26 11:07:59.083538	1.50
2302	260	2	184.50	122.00	2026-10-26 11:15:34.999605	2026-10-26 11:15:34.999605	2.50
2303	260	4	78.50	66.00	2026-10-26 11:15:34.999605	2026-10-26 11:15:34.999605	1.50
2304	260	7	24.50	21.00	2026-10-26 11:15:34.999605	2026-10-26 11:15:34.999605	1.00
2305	260	8	31.50	22.00	2026-10-26 11:15:34.999605	2026-10-26 11:15:34.999605	1.00
2306	260	12	50.00	19.00	2026-10-26 11:15:34.999605	2026-10-26 11:15:34.999605	1.00
2307	260	5	132.00	112.20	2026-10-26 11:15:34.999605	2026-10-26 11:15:34.999605	1.00
2308	260	9	69.50	46.00	2026-10-26 11:15:34.999605	2026-10-26 11:15:34.999605	1.30
2309	260	16	15.70	2.60	2026-10-26 11:15:34.999605	2026-10-26 11:15:34.999605	1.50
2310	260	14	2.70	1.70	2026-10-26 11:15:34.999605	2026-10-26 11:15:34.999605	12.00
2311	260	2	61.50	8.50	2026-10-26 11:15:34.999605	2026-10-26 11:15:34.999605	5.00
2312	261	2	252.00	64.00	2026-10-26 11:20:12.177481	2026-10-26 11:20:12.177481	4.00
2313	261	4	47.00	17.35	2026-10-26 11:20:12.177481	2026-10-26 11:20:12.177481	1.50
2314	261	7	30.40	23.40	2026-10-26 11:20:12.177481	2026-10-26 11:20:12.177481	1.50
2315	261	8	37.40	33.00	2026-10-26 11:20:12.177481	2026-10-26 11:20:12.177481	1.50
2316	261	12	88.50	68.00	2026-10-26 11:20:12.177481	2026-10-26 11:20:12.177481	1.50
2317	261	5	136.00	115.00	2026-10-26 11:20:12.177481	2026-10-26 11:20:12.177481	1.00
2318	261	9	67.50	51.00	2026-10-26 11:20:12.177481	2026-10-26 11:20:12.177481	1.30
2319	261	16	18.00	12.90	2026-10-26 11:20:12.177481	2026-10-26 11:20:12.177481	1.50
2320	262	9	68.00	49.25	2026-10-26 11:25:47.72581	2026-10-26 11:25:47.72581	1.30
2321	262	5	112.40	79.50	2026-10-26 11:25:47.72581	2026-10-26 11:25:47.72581	1.00
2322	262	2	297.00	128.00	2026-10-26 11:25:47.72581	2026-10-26 11:25:47.72581	4.00
2323	262	7	37.20	14.50	2026-10-26 11:25:47.72581	2026-10-26 11:25:47.72581	1.50
2324	262	8	33.00	11.70	2026-10-26 11:25:47.72581	2026-10-26 11:25:47.72581	1.50
2325	262	12	65.50	37.00	2026-10-26 11:25:47.72581	2026-10-26 11:25:47.72581	1.50
2326	262	16	12.90	12.90	2026-10-26 11:25:47.72581	2026-10-26 11:25:47.72581	1.50
2327	262	4	65.00	27.00	2026-10-26 11:25:47.72581	2026-10-26 11:25:47.72581	1.50
2328	263	9	72.00	15.00	2026-10-26 11:30:13.780582	2026-10-26 11:30:13.780582	1.30
2329	263	5	112.20	70.70	2026-10-26 11:30:13.780582	2026-10-26 11:30:13.780582	1.00
2330	263	2	133.50	60.50	2026-10-26 11:30:13.780582	2026-10-26 11:30:13.780582	2.50
2331	263	2	100.00	14.50	2026-10-26 11:30:13.780582	2026-10-26 11:30:13.780582	5.00
2332	263	4	63.00	36.50	2026-10-26 11:30:13.780582	2026-10-26 11:30:13.780582	1.50
2333	263	8	22.00	11.00	2026-10-26 11:30:13.780582	2026-10-26 11:30:13.780582	1.00
2334	263	7	21.00	14.10	2026-10-26 11:30:13.780582	2026-10-26 11:30:13.780582	1.00
2335	263	16	17.70	2.60	2026-10-26 11:30:13.780582	2026-10-26 11:30:13.780582	1.50
2336	263	12	51.00	20.50	2026-10-26 11:30:13.780582	2026-10-26 11:30:13.780582	1.00
2337	263	14	1.20	0.25	2026-10-26 11:30:13.780582	2026-10-26 11:30:13.780582	12.00
2339	264	9	65.50	14.00	2026-10-26 11:38:35.720234	2026-10-26 11:38:35.720234	1.30
2340	264	5	104.90	68.00	2026-10-26 11:38:35.720234	2026-10-26 11:38:35.720234	1.00
2341	264	2	89.50	15.00	2026-10-26 11:38:35.720234	2026-10-26 11:38:35.720234	2.50
2342	264	2	38.00	6.00	2026-10-26 11:38:35.720234	2026-10-26 11:38:35.720234	5.00
2343	264	4	38.00	6.00	2026-10-26 11:38:35.720234	2026-10-26 11:38:35.720234	2.20
2344	264	8	27.50	8.00	2026-10-26 11:38:35.720234	2026-10-26 11:38:35.720234	1.00
2345	264	7	30.70	26.50	2026-10-26 11:38:35.720234	2026-10-26 11:38:35.720234	1.00
2346	264	16	26.60	26.60	2026-10-26 11:38:35.720234	2026-10-26 11:38:35.720234	1.50
2347	264	12	51.50	20.50	2026-10-26 11:38:35.720234	2026-10-26 11:38:35.720234	1.00
2348	265	9	46.20	35.00	2026-10-26 11:42:06.787373	2026-10-26 11:42:06.787373	1.30
2349	265	5	113.00	109.50	2026-10-26 11:42:06.787373	2026-10-26 11:42:06.787373	1.00
2350	265	2	207.00	141.50	2026-10-26 11:42:06.787373	2026-10-26 11:42:06.787373	4.00
2351	265	4	52.50	38.00	2026-10-26 11:42:06.787373	2026-10-26 11:42:06.787373	1.50
2352	265	7	12.00	8.00	2026-10-26 11:42:06.787373	2026-10-26 11:42:06.787373	1.50
2353	265	8	28.50	16.50	2026-10-26 11:42:06.787373	2026-10-26 11:42:06.787373	1.50
2354	265	12	53.50	28.00	2026-10-26 11:42:06.787373	2026-10-26 11:42:06.787373	1.50
2355	265	16	12.90	12.90	2026-10-26 11:42:06.787373	2026-10-26 11:42:06.787373	1.50
2356	266	2	219.00	53.00	2026-10-26 11:55:05.831771	2026-10-26 11:55:05.831771	3.50
2357	266	4	54.50	43.50	2026-10-26 11:55:05.831771	2026-10-26 11:55:05.831771	2.20
2358	266	8	24.80	9.00	2026-10-26 11:55:05.831771	2026-10-26 11:55:05.831771	1.00
2359	266	7	143.00	61.50	2026-10-26 11:55:05.831771	2026-10-26 11:55:05.831771	1.00
2360	266	5	143.00	61.50	2026-10-26 11:55:05.831771	2026-10-26 11:55:05.831771	1.00
2361	266	12	35.50	14.00	2026-10-26 11:55:05.831771	2026-10-26 11:55:05.831771	1.00
2362	266	16	24.60	19.00	2026-10-26 11:55:05.831771	2026-10-26 11:55:05.831771	1.50
2363	266	9	71.50	15.80	2026-10-26 11:55:05.831771	2026-10-26 11:55:05.831771	1.30
2364	267	9	79.50	54.00	2026-10-26 12:00:04.04539	2026-10-26 12:00:04.04539	1.30
2365	267	5	88.50	6.00	2026-10-26 12:00:04.04539	2026-10-26 12:00:04.04539	1.00
2366	267	2	194.50	44.00	2026-10-26 12:00:04.04539	2026-10-26 12:00:04.04539	4.00
2367	267	4	66.90	27.50	2026-10-26 12:00:04.04539	2026-10-26 12:00:04.04539	2.20
2368	267	7	32.50	15.30	2026-10-26 12:00:04.04539	2026-10-26 12:00:04.04539	1.50
2369	267	8	34.50	16.50	2026-10-26 12:00:04.04539	2026-10-26 12:00:04.04539	1.50
2370	267	12	64.50	36.40	2026-10-26 12:00:04.04539	2026-10-26 12:00:04.04539	1.50
2371	267	16	16.00	12.85	2026-10-26 12:00:04.04539	2026-10-26 12:00:04.04539	1.50
2372	268	2	246.00	111.00	2026-10-26 12:04:48.390081	2026-10-26 12:04:48.390081	3.50
2373	268	4	39.50	34.50	2026-10-26 12:04:48.390081	2026-10-26 12:04:48.390081	2.20
2374	268	8	25.00	16.50	2026-10-26 12:04:48.390081	2026-10-26 12:04:48.390081	1.00
2375	268	7	35.00	31.00	2026-10-26 12:04:48.390081	2026-10-26 12:04:48.390081	1.00
2376	268	5	132.50	111.00	2026-10-26 12:04:48.390081	2026-10-26 12:04:48.390081	1.00
2377	268	12	30.50	24.00	2026-10-26 12:04:48.390081	2026-10-26 12:04:48.390081	1.00
2378	268	16	19.00	2.60	2026-10-26 12:04:48.390081	2026-10-26 12:04:48.390081	1.50
2379	268	9	92.60	59.50	2026-10-26 12:04:48.390081	2026-10-26 12:04:48.390081	1.30
2380	268	1	96.00	42.50	2026-10-26 12:04:48.390081	2026-10-26 12:04:48.390081	2.00
2381	269	2	257.50	61.00	2026-10-26 12:08:55.380428	2026-10-26 12:08:55.380428	4.00
2382	269	4	67.00	35.00	2026-10-26 12:08:55.380428	2026-10-26 12:08:55.380428	2.20
2383	269	8	35.00	27.60	2026-10-26 12:08:55.380428	2026-10-26 12:08:55.380428	1.50
2384	269	7	32.10	5.95	2026-10-26 12:08:55.380428	2026-10-26 12:08:55.380428	1.50
2385	269	5	143.00	78.00	2026-10-26 12:08:55.380428	2026-10-26 12:08:55.380428	1.00
2386	269	12	51.10	14.30	2026-10-26 12:08:55.380428	2026-10-26 12:08:55.380428	1.50
2387	269	16	12.85	2.60	2026-10-26 12:08:55.380428	2026-10-26 12:08:55.380428	1.50
2388	269	9	82.00	41.50	2026-10-26 12:08:55.380428	2026-10-26 12:08:55.380428	1.30
2389	269	1	111.00	24.00	2026-10-26 12:08:55.380428	2026-10-26 12:08:55.380428	2.00
2390	270	2	246.00	116.00	2026-10-26 12:12:54.34162	2026-10-26 12:12:54.34162	3.50
2391	270	4	49.50	46.00	2026-10-26 12:12:54.34162	2026-10-26 12:12:54.34162	2.20
2392	270	8	14.00	8.35	2026-10-26 12:12:54.34162	2026-10-26 12:12:54.34162	1.00
2393	270	7	31.00	29.20	2026-10-26 12:12:54.34162	2026-10-26 12:12:54.34162	1.00
2394	270	5	111.00	101.50	2026-10-26 12:12:54.34162	2026-10-26 12:12:54.34162	1.00
2395	270	12	24.00	11.00	2026-10-26 12:12:54.34162	2026-10-26 12:12:54.34162	1.00
2396	270	16	15.00	2.60	2026-10-26 12:12:54.34162	2026-10-26 12:12:54.34162	1.50
2397	270	9	67.00	22.50	2026-10-26 12:12:54.34162	2026-10-26 12:12:54.34162	1.30
2398	270	1	32.00	18.00	2026-10-26 12:12:54.34162	2026-10-26 12:12:54.34162	2.00
2406	271	16	17.00	3.85	2026-10-26 12:18:26.831641	2026-10-26 12:18:26.831641	1.50
2407	271	12	9.20	2.60	2026-10-26 12:18:26.831641	2026-10-26 12:18:26.831641	1.50
2408	271	5	72.00	3.00	2026-10-26 12:18:26.831641	2026-10-26 12:18:26.831641	1.00
2409	271	7	38.50	16.00	2026-10-26 12:18:26.831641	2026-10-26 12:18:26.831641	1.50
2410	271	8	27.60	17.90	2026-10-26 12:18:26.831641	2026-10-26 12:18:26.831641	1.50
2411	271	4	61.50	28.00	2026-10-26 12:18:26.831641	2026-10-26 12:18:26.831641	2.20
2412	271	2	302.00	92.00	2026-10-26 12:18:26.831641	2026-10-26 12:18:26.831641	4.00
2413	271	9	32.50	10.00	2026-10-26 12:18:26.831641	2026-10-26 12:18:26.831641	1.30
2425	273	2	288.50	63.50	2026-10-26 12:27:35.852243	2026-10-26 12:27:35.852243	2.50
2426	273	4	34.50	21.50	2026-10-26 12:27:35.852243	2026-10-26 12:27:35.852243	2.20
2427	273	8	46.20	37.00	2026-10-26 12:27:35.852243	2026-10-26 12:27:35.852243	1.50
2428	273	7	31.50	20.50	2026-10-26 12:27:35.852243	2026-10-26 12:27:35.852243	1.00
2429	273	12	33.80	5.55	2026-10-26 12:27:35.852243	2026-10-26 12:27:35.852243	1.50
2430	273	5	110.00	46.00	2026-10-26 12:27:35.852243	2026-10-26 12:27:35.852243	1.00
2431	273	9	89.50	55.50	2026-10-26 12:27:35.852243	2026-10-26 12:27:35.852243	1.30
2432	273	16	21.10	14.70	2026-10-26 12:27:35.852243	2026-10-26 12:27:35.852243	1.50
2433	273	15	6.50	1.95	2026-10-26 12:27:35.852243	2026-10-26 12:27:35.852243	5.00
2434	274	2	305.00	79.10	2026-10-26 12:31:11.103393	2026-10-26 12:31:11.103393	3.50
2435	274	4	43.50	32.50	2026-10-26 12:31:11.103393	2026-10-26 12:31:11.103393	2.20
2436	274	8	90.00	83.50	2026-10-26 12:31:11.103393	2026-10-26 12:31:11.103393	0.50
2437	274	7	38.50	32.50	2026-10-26 12:31:11.103393	2026-10-26 12:31:11.103393	1.00
2438	274	12	30.50	11.15	2026-10-26 12:31:11.103393	2026-10-26 12:31:11.103393	1.00
2439	274	5	101.50	81.50	2026-10-26 12:31:11.103393	2026-10-26 12:31:11.103393	1.00
2440	274	9	103.00	48.50	2026-10-26 12:31:11.103393	2026-10-26 12:31:11.103393	1.30
2441	274	16	18.90	13.20	2026-10-26 12:31:11.103393	2026-10-26 12:31:11.103393	1.50
2442	275	2	314.50	45.00	2026-10-26 12:35:17.122046	2026-10-26 12:35:17.122046	4.00
2443	275	4	83.30	14.00	2026-10-26 12:35:17.122046	2026-10-26 12:35:17.122046	1.50
2444	275	8	34.30	22.50	2026-10-26 12:35:17.122046	2026-10-26 12:35:17.122046	1.50
2445	275	7	40.00	25.50	2026-10-26 12:35:17.122046	2026-10-26 12:35:17.122046	1.50
2446	275	12	24.00	12.50	2026-10-26 12:35:17.122046	2026-10-26 12:35:17.122046	1.50
2447	275	5	92.50	36.00	2026-10-26 12:35:17.122046	2026-10-26 12:35:17.122046	1.00
2448	275	9	112.50	64.00	2026-10-26 12:35:17.122046	2026-10-26 12:35:17.122046	1.30
2449	275	16	14.70	10.40	2026-10-26 12:35:17.122046	2026-10-26 12:35:17.122046	1.50
2450	276	2	186.50	30.00	2026-10-26 12:38:52.452873	2026-10-26 12:38:52.452873	3.50
2451	276	4	29.00	21.90	2026-10-26 12:38:52.452873	2026-10-26 12:38:52.452873	2.20
2452	276	8	83.50	77.00	2026-10-26 12:38:52.452873	2026-10-26 12:38:52.452873	0.50
2453	276	7	32.50	15.50	2026-10-26 12:38:52.452873	2026-10-26 12:38:52.452873	1.00
2454	276	12	25.00	5.00	2026-10-26 12:38:52.452873	2026-10-26 12:38:52.452873	1.00
2455	276	5	81.50	55.40	2026-10-26 12:38:52.452873	2026-10-26 12:38:52.452873	1.00
2456	276	9	105.00	37.00	2026-10-26 12:38:52.452873	2026-10-26 12:38:52.452873	1.30
2457	276	16	13.20	2.50	2026-10-26 12:38:52.452873	2026-10-26 12:38:52.452873	1.50
2458	277	2	256.50	45.50	2026-10-26 12:42:33.567065	2026-10-26 12:42:33.567065	4.00
2459	277	4	82.50	37.00	2026-10-26 12:42:33.567065	2026-10-26 12:42:33.567065	1.50
2460	277	8	20.00	5.00	2026-10-26 12:42:33.567065	2026-10-26 12:42:33.567065	1.50
2461	277	7	23.00	7.00	2026-10-26 12:42:33.567065	2026-10-26 12:42:33.567065	1.50
2462	277	12	28.50	9.50	2026-10-26 12:42:33.567065	2026-10-26 12:42:33.567065	1.50
2463	277	5	79.50	45.00	2026-10-26 12:42:33.567065	2026-10-26 12:42:33.567065	1.00
2464	277	9	115.00	45.50	2026-10-26 12:42:33.567065	2026-10-26 12:42:33.567065	1.30
2465	277	16	10.40	9.00	2026-10-26 12:42:33.567065	2026-10-26 12:42:33.567065	1.50
2466	278	2	301.00	113.00	2026-11-01 06:24:41.31173	2026-11-01 06:24:41.31173	3.50
2467	278	4	81.00	47.50	2026-11-01 06:24:41.31173	2026-11-01 06:24:41.31173	1.50
2468	278	8	37.50	18.40	2026-11-01 06:24:41.31173	2026-11-01 06:24:41.31173	1.00
2469	278	7	38.00	26.00	2026-11-01 06:24:41.31173	2026-11-01 06:24:41.31173	1.00
2470	278	12	19.00	5.00	2026-11-01 06:24:41.31173	2026-11-01 06:24:41.31173	1.00
2471	278	5	107.50	98.50	2026-11-01 06:24:41.31173	2026-11-01 06:24:41.31173	1.00
2472	278	9	100.50	73.50	2026-11-01 06:24:41.31173	2026-11-01 06:24:41.31173	1.30
2473	278	16	19.00	2.60	2026-11-01 06:24:41.31173	2026-11-01 06:24:41.31173	1.50
2474	279	2	297.00	45.50	2026-11-01 06:27:05.297224	2026-11-01 06:27:05.297224	4.00
2475	279	4	77.00	30.00	2026-11-01 06:27:05.297224	2026-11-01 06:27:05.297224	1.50
2476	279	8	55.50	28.50	2026-11-01 06:27:05.297224	2026-11-01 06:27:05.297224	1.00
2477	279	7	59.00	20.20	2026-11-01 06:27:05.297224	2026-11-01 06:27:05.297224	1.00
2478	279	12	26.00	5.15	2026-11-01 06:27:05.297224	2026-11-01 06:27:05.297224	1.50
2479	279	5	86.50	33.50	2026-11-01 06:27:05.297224	2026-11-01 06:27:05.297224	1.00
2480	279	9	107.00	55.50	2026-11-01 06:27:05.297224	2026-11-01 06:27:05.297224	1.30
2481	279	16	28.00	24.00	2026-11-01 06:27:05.297224	2026-11-01 06:27:05.297224	1.50
2482	280	2	144.00	52.00	2026-11-01 06:30:12.455388	2026-11-01 06:30:12.455388	3.50
2483	280	4	76.50	59.50	2026-11-01 06:30:12.455388	2026-11-01 06:30:12.455388	1.50
2484	280	8	35.20	16.50	2026-11-01 06:30:12.455388	2026-11-01 06:30:12.455388	1.00
2485	280	7	26.00	21.50	2026-11-01 06:30:12.455388	2026-11-01 06:30:12.455388	1.00
2486	280	12	5.00	2.50	2026-11-01 06:30:12.455388	2026-11-01 06:30:12.455388	1.00
2487	280	5	98.50	98.00	2026-11-01 06:30:12.455388	2026-11-01 06:30:12.455388	1.00
2488	280	9	65.50	26.50	2026-11-01 06:30:12.455388	2026-11-01 06:30:12.455388	1.30
2489	280	16	21.00	8.50	2026-11-01 06:30:12.455388	2026-11-01 06:30:12.455388	1.50
2490	281	2	215.00	43.50	2026-11-01 06:33:06.472061	2026-11-01 06:33:06.472061	4.00
2491	281	4	84.50	58.00	2026-11-01 06:33:06.472061	2026-11-01 06:33:06.472061	1.50
2492	281	8	42.50	5.45	2026-11-01 06:33:06.472061	2026-11-01 06:33:06.472061	1.00
2493	281	7	33.10	13.10	2026-11-01 06:33:06.472061	2026-11-01 06:33:06.472061	1.00
2494	281	5	75.50	26.00	2026-11-01 06:33:06.472061	2026-11-01 06:33:06.472061	1.00
2495	281	9	102.50	20.00	2026-11-01 06:33:06.472061	2026-11-01 06:33:06.472061	1.30
2496	281	16	21.50	21.50	2026-11-01 06:33:06.472061	2026-11-01 06:33:06.472061	1.50
2497	282	2	288.00	209.50	2026-11-01 06:36:14.500534	2026-11-01 06:36:14.500534	3.50
2498	282	4	56.80	46.50	2026-11-01 06:36:14.500534	2026-11-01 06:36:14.500534	1.50
2499	282	8	30.00	26.90	2026-11-01 06:36:14.500534	2026-11-01 06:36:14.500534	1.00
2500	282	7	38.00	37.00	2026-11-01 06:36:14.500534	2026-11-01 06:36:14.500534	1.00
2501	282	12	21.50	15.00	2026-11-01 06:36:14.500534	2026-11-01 06:36:14.500534	1.50
2502	282	5	98.00	47.00	2026-11-01 06:36:14.500534	2026-11-01 06:36:14.500534	1.00
2503	282	9	84.50	62.50	2026-11-01 06:36:14.500534	2026-11-01 06:36:14.500534	1.30
2504	282	16	19.50	2.60	2026-11-01 06:36:14.500534	2026-11-01 06:36:14.500534	1.50
2505	283	2	285.00	137.00	2026-11-01 06:40:11.428886	2026-11-01 06:40:11.428886	4.00
2506	283	4	85.20	42.70	2026-11-01 06:40:11.428886	2026-11-01 06:40:11.428886	1.50
2507	283	8	52.90	16.50	2026-11-01 06:40:11.428886	2026-11-01 06:40:11.428886	1.00
2508	283	7	47.30	24.50	2026-11-01 06:40:11.428886	2026-11-01 06:40:11.428886	1.00
2509	283	5	85.50	\N	2026-11-01 06:40:11.428886	2026-11-01 06:40:11.428886	1.00
2510	283	9	104.00	26.00	2026-11-01 06:40:11.428886	2026-11-01 06:40:11.428886	1.30
2511	283	16	21.30	21.30	2026-11-01 06:40:11.428886	2026-11-01 06:40:11.428886	1.50
2512	283	12	21.60	6.25	2026-11-01 06:40:11.428886	2026-11-01 06:40:11.428886	1.50
2513	284	2	195.00	135.00	2026-11-01 06:44:22.128712	2026-11-01 06:44:22.128712	3.50
2514	284	4	77.50	58.70	2026-11-01 06:44:22.128712	2026-11-01 06:44:22.128712	1.50
2515	284	8	26.90	17.70	2026-11-01 06:44:22.128712	2026-11-01 06:44:22.128712	1.00
2516	284	7	37.00	33.00	2026-11-01 06:44:22.128712	2026-11-01 06:44:22.128712	1.00
2517	284	12	52.30	36.50	2026-11-01 06:44:22.128712	2026-11-01 06:44:22.128712	1.50
2518	284	5	106.00	106.00	2026-11-01 06:44:22.128712	2026-11-01 06:44:22.128712	1.00
2519	284	9	112.50	74.00	2026-11-01 06:44:22.128712	2026-11-01 06:44:22.128712	1.30
2520	284	16	17.60	12.50	2026-11-01 06:44:22.128712	2026-11-01 06:44:22.128712	1.50
2521	284	2	40.20	5.00	2026-11-01 06:44:22.128712	2026-11-01 06:44:22.128712	4.00
2522	285	2	295.00	113.00	2026-11-01 06:47:27.896489	2026-11-01 06:47:27.896489	4.00
2523	285	4	84.30	50.70	2026-11-01 06:47:27.896489	2026-11-01 06:47:27.896489	1.50
2524	285	8	61.00	43.60	2026-11-01 06:47:27.896489	2026-11-01 06:47:27.896489	1.00
2525	285	7	58.00	43.00	2026-11-01 06:47:27.896489	2026-11-01 06:47:27.896489	1.00
2526	285	12	57.30	27.00	2026-11-01 06:47:27.896489	2026-11-01 06:47:27.896489	1.50
2527	285	5	92.00	40.00	2026-11-01 06:47:27.896489	2026-11-01 06:47:27.896489	1.00
2528	285	9	111.00	83.00	2026-11-01 06:47:27.896489	2026-11-01 06:47:27.896489	1.30
2529	285	16	21.30	15.70	2026-11-01 06:47:27.896489	2026-11-01 06:47:27.896489	1.50
2530	285	2	41.60	5.00	2026-11-01 06:47:27.896489	2026-11-01 06:47:27.896489	3.00
2531	286	2	81.50	22.50	2026-11-01 06:50:10.57372	2026-11-01 06:50:10.57372	3.50
2532	286	4	56.10	20.50	2026-11-01 06:50:10.57372	2026-11-01 06:50:10.57372	1.50
2533	286	8	34.30	27.50	2026-11-01 06:50:10.57372	2026-11-01 06:50:10.57372	1.00
2534	286	7	33.00	17.40	2026-11-01 06:50:10.57372	2026-11-01 06:50:10.57372	1.00
2535	286	12	74.50	62.50	2026-11-01 06:50:10.57372	2026-11-01 06:50:10.57372	1.50
2536	286	5	106.00	88.50	2026-11-01 06:50:10.57372	2026-11-01 06:50:10.57372	1.00
2537	286	9	102.00	58.50	2026-11-01 06:50:10.57372	2026-11-01 06:50:10.57372	1.30
2538	286	16	12.50	4.30	2026-11-01 06:50:10.57372	2026-11-01 06:50:10.57372	1.50
2539	286	2	99.50	13.35	2026-11-01 06:50:10.57372	2026-11-01 06:50:10.57372	4.00
2540	287	2	64.00	31.10	2026-11-01 06:53:22.045619	2026-11-01 06:53:22.045619	5.00
2541	287	4	45.30	23.00	2026-11-01 06:53:22.045619	2026-11-01 06:53:22.045619	1.50
2542	287	8	76.70	64.00	2026-11-01 06:53:22.045619	2026-11-01 06:53:22.045619	1.00
2543	287	7	62.00	46.50	2026-11-01 06:53:22.045619	2026-11-01 06:53:22.045619	1.00
2544	287	12	53.50	39.00	2026-11-01 06:53:22.045619	2026-11-01 06:53:22.045619	1.50
2545	287	5	91.50	56.90	2026-11-01 06:53:22.045619	2026-11-01 06:53:22.045619	1.00
2546	287	9	73.50	42.50	2026-11-01 06:53:22.045619	2026-11-01 06:53:22.045619	1.30
2547	287	16	15.70	15.70	2026-11-01 06:53:22.045619	2026-11-01 06:53:22.045619	1.50
2548	287	2	292.50	199.50	2026-11-01 06:53:22.045619	2026-11-01 06:53:22.045619	1.50
2549	287	2	54.50	11.00	2026-11-01 06:53:22.045619	2026-11-01 06:53:22.045619	4.00
2570	244	12	45.50	36.00	2026-11-01 08:17:57.573173	2026-11-01 08:17:57.573173	1.50
2571	244	2	155.50	81.00	2026-11-01 08:17:57.573173	2026-11-01 08:17:57.573173	3.50
2572	244	8	31.00	29.00	2026-11-01 08:17:57.573173	2026-11-01 08:17:57.573173	1.50
2573	244	1	123.50	27.80	2026-11-01 08:17:57.573173	2026-11-01 08:17:57.573173	2.00
2574	244	9	60.00	29.00	2026-11-01 08:17:57.573173	2026-11-01 08:17:57.573173	1.30
2575	244	5	87.00	50.00	2026-11-01 08:17:57.573173	2026-11-01 08:17:57.573173	1.00
2576	244	4	62.00	39.50	2026-11-01 08:17:57.573173	2026-11-01 08:17:57.573173	1.50
2577	244	7	30.00	29.50	2026-11-01 08:17:57.573173	2026-11-01 08:17:57.573173	1.50
2578	244	16	18.00	11.05	2026-11-01 08:17:57.573173	2026-11-01 08:17:57.573173	1.50
2579	244	2	46.60	2.15	2026-11-01 08:17:57.573173	2026-11-01 08:17:57.573173	3.50
2602	272	2	49.50	13.70	2026-11-01 08:42:20.423166	2026-11-01 08:42:20.423166	5.00
2603	272	2	134.50	51.50	2026-11-01 08:42:20.423166	2026-11-01 08:42:20.423166	3.50
2604	272	4	45.50	43.50	2026-11-01 08:42:20.423166	2026-11-01 08:42:20.423166	2.20
2605	272	8	28.30	26.00	2026-11-01 08:42:20.423166	2026-11-01 08:42:20.423166	1.00
2606	272	7	29.20	25.70	2026-11-01 08:42:20.423166	2026-11-01 08:42:20.423166	1.00
2607	272	1	145.00	8.00	2026-11-01 08:42:20.423166	2026-11-01 08:42:20.423166	2.00
2608	272	12	27.00	14.50	2026-11-01 08:42:20.423166	2026-11-01 08:42:20.423166	1.00
2609	272	5	101.50	101.50	2026-11-01 08:42:20.423166	2026-11-01 08:42:20.423166	1.00
2610	272	9	80.00	65.50	2026-11-01 08:42:20.423166	2026-11-01 08:42:20.423166	1.30
2611	272	16	25.00	21.40	2026-11-01 08:42:20.423166	2026-11-01 08:42:20.423166	1.50
2612	272	15	5.50	0.60	2026-11-01 08:42:20.423166	2026-11-01 08:42:20.423166	5.00
2613	288	12	100.00	\N	2026-11-01 08:53:06.005843	2026-11-01 08:53:06.005843	1.50
2614	288	7	100.00	\N	2026-11-01 08:53:06.005843	2026-11-01 08:53:06.005843	1.50
2615	288	5	400.00	\N	2026-11-01 08:53:06.005843	2026-11-01 08:53:06.005843	0.90
2616	288	8	120.00	\N	2026-11-01 08:53:06.005843	2026-11-01 08:53:06.005843	1.50
2617	288	9	150.00	\N	2026-11-01 08:53:06.005843	2026-11-01 08:53:06.005843	1.50
2618	289	9	112.50	\N	2026-11-01 08:54:26.522514	2026-11-01 08:54:26.522514	0.99
2619	289	8	36.00	\N	2026-11-01 08:54:26.522514	2026-11-01 08:54:26.522514	1.10
2620	289	12	39.00	\N	2026-11-01 08:54:26.522514	2026-11-01 08:54:26.522514	1.21
2621	290	5	45.00	\N	2026-11-01 08:56:25.448856	2026-11-01 08:56:25.448856	1.00
2622	290	1	5.00	\N	2026-11-01 08:56:25.448856	2026-11-01 08:56:25.448856	2.00
2623	290	4	10.00	\N	2026-11-01 08:56:25.448856	2026-11-01 08:56:25.448856	2.20
2624	290	2	10.00	\N	2026-11-01 08:56:25.448856	2026-11-01 08:56:25.448856	3.50
2625	290	9	37.00	\N	2026-11-01 08:56:25.448856	2026-11-01 08:56:25.448856	1.10
2626	291	1	35.00	\N	2026-11-01 08:58:08.648821	2026-11-01 08:58:08.648821	2.00
2627	291	9	50.00	\N	2026-11-01 08:58:08.648821	2026-11-01 08:58:08.648821	1.10
2628	291	8	50.00	\N	2026-11-01 08:58:08.648821	2026-11-01 08:58:08.648821	1.32
2629	291	12	100.00	\N	2026-11-01 08:58:08.648821	2026-11-01 08:58:08.648821	1.32
2630	291	5	400.00	\N	2026-11-01 08:58:08.648821	2026-11-01 08:58:08.648821	1.00
2631	292	5	90.00	\N	2026-11-01 08:59:24.560649	2026-11-01 08:59:24.560649	1.00
2632	292	12	39.00	\N	2026-11-01 08:59:24.560649	2026-11-01 08:59:24.560649	1.32
2633	292	7	19.00	\N	2026-11-01 08:59:24.560649	2026-11-01 08:59:24.560649	1.32
2634	292	8	18.00	\N	2026-11-01 08:59:24.560649	2026-11-01 08:59:24.560649	1.32
2635	293	5	500.00	\N	2026-11-01 09:00:53.475959	2026-11-01 09:00:53.475959	0.90
2636	293	9	150.00	\N	2026-11-01 09:00:53.475959	2026-11-01 09:00:53.475959	1.50
2637	293	12	80.00	\N	2026-11-01 09:00:53.475959	2026-11-01 09:00:53.475959	1.50
2638	293	8	150.00	\N	2026-11-01 09:00:53.475959	2026-11-01 09:00:53.475959	1.50
2639	293	7	100.00	\N	2026-11-01 09:00:53.475959	2026-11-01 09:00:53.475959	1.50
2640	294	9	88.00	\N	2026-11-01 09:01:38.820497	2026-11-01 09:01:38.820497	0.99
2641	294	7	10.00	\N	2026-11-01 09:01:38.820497	2026-11-01 09:01:38.820497	1.10
2642	295	8	18.00	\N	2026-11-01 09:02:48.6341	2026-11-01 09:02:48.6341	1.32
2643	295	9	29.00	\N	2026-11-01 09:02:48.6341	2026-11-01 09:02:48.6341	0.99
2644	295	5	43.00	\N	2026-11-01 09:02:48.6341	2026-11-01 09:02:48.6341	1.00
2645	296	9	50.00	\N	2026-11-01 09:11:28.362196	2026-11-01 09:11:28.362196	1.10
2646	296	8	100.00	\N	2026-11-01 09:11:28.362196	2026-11-01 09:11:28.362196	1.32
2647	296	7	50.00	\N	2026-11-01 09:11:28.362196	2026-11-01 09:11:28.362196	1.32
2648	296	5	300.00	\N	2026-11-01 09:11:28.362196	2026-11-01 09:11:28.362196	1.00
2649	297	1	14.30	\N	2026-11-01 09:12:48.876889	2026-11-01 09:12:48.876889	2.00
2650	297	4	15.00	\N	2026-11-01 09:12:48.876889	2026-11-01 09:12:48.876889	2.20
2651	297	2	20.00	\N	2026-11-01 09:12:48.876889	2026-11-01 09:12:48.876889	3.50
2652	298	9	150.00	\N	2026-11-01 09:14:38.107413	2026-11-01 09:14:38.107413	1.50
2653	298	8	150.00	\N	2026-11-01 09:14:38.107413	2026-11-01 09:14:38.107413	1.50
2654	298	12	90.00	\N	2026-11-01 09:14:38.107413	2026-11-01 09:14:38.107413	1.50
2655	298	7	150.00	\N	2026-11-01 09:14:38.107413	2026-11-01 09:14:38.107413	1.50
2656	298	5	250.00	\N	2026-11-01 09:14:38.107413	2026-11-01 09:14:38.107413	0.90
2657	299	9	77.50	\N	2026-11-01 09:16:24.893404	2026-11-01 09:16:24.893404	0.99
2658	299	12	40.00	\N	2026-11-01 09:16:24.893404	2026-11-01 09:16:24.893404	1.21
2659	299	8	19.00	\N	2026-11-01 09:16:24.893404	2026-11-01 09:16:24.893404	1.10
2660	300	9	50.00	\N	2026-11-01 09:17:22.127638	2026-11-01 09:17:22.127638	1.10
2661	300	12	100.00	\N	2026-11-01 09:17:22.127638	2026-11-01 09:17:22.127638	1.32
2662	300	5	300.00	\N	2026-11-01 09:17:22.127638	2026-11-01 09:17:22.127638	1.00
2663	301	5	111.00	\N	2026-11-01 09:19:16.574311	2026-11-01 09:19:16.574311	1.00
2664	301	12	41.00	\N	2026-11-01 09:19:16.574311	2026-11-01 09:19:16.574311	1.32
2665	301	8	19.00	\N	2026-11-01 09:19:16.574311	2026-11-01 09:19:16.574311	1.32
2666	301	7	19.00	\N	2026-11-01 09:19:16.574311	2026-11-01 09:19:16.574311	1.32
2667	301	9	11.00	\N	2026-11-01 09:19:16.574311	2026-11-01 09:19:16.574311	0.99
2668	302	9	150.00	\N	2026-11-01 09:20:49.632941	2026-11-01 09:20:49.632941	1.50
2669	302	5	250.00	\N	2026-11-01 09:20:49.632941	2026-11-01 09:20:49.632941	1.20
2670	302	12	80.00	\N	2026-11-01 09:20:49.632941	2026-11-01 09:20:49.632941	1.50
2671	302	8	100.00	\N	2026-11-01 09:20:49.632941	2026-11-01 09:20:49.632941	1.50
2672	302	7	90.00	\N	2026-11-01 09:20:49.632941	2026-11-01 09:20:49.632941	1.50
2673	303	7	19.50	\N	2026-11-01 09:23:19.704649	2026-11-01 09:23:19.704649	1.00
2674	303	5	22.00	\N	2026-11-01 09:23:19.704649	2026-11-01 09:23:19.704649	1.00
2675	303	8	20.50	\N	2026-11-01 09:23:19.704649	2026-11-01 09:23:19.704649	1.00
2676	303	4	14.50	\N	2026-11-01 09:23:19.704649	2026-11-01 09:23:19.704649	2.20
2677	304	2	196.00	140.85	2026-11-13 07:13:48.047094	2026-11-13 07:13:48.047094	3.50
2678	304	4	86.50	60.00	2026-11-13 07:13:48.047094	2026-11-13 07:13:48.047094	1.50
2679	304	8	27.50	20.50	2026-11-13 07:13:48.047094	2026-11-13 07:13:48.047094	1.00
2680	304	7	34.40	24.00	2026-11-13 07:13:48.047094	2026-11-13 07:13:48.047094	1.00
2681	304	12	45.00	32.50	2026-11-13 07:13:48.047094	2026-11-13 07:13:48.047094	1.50
2682	304	5	201.50	62.50	2026-11-13 07:13:48.047094	2026-11-13 07:13:48.047094	1.00
2683	304	9	102.00	65.00	2026-11-13 07:13:48.047094	2026-11-13 07:13:48.047094	1.30
2684	304	16	20.00	20.00	2026-11-13 07:13:48.047094	2026-11-13 07:13:48.047094	1.50
2685	304	2	158.50	22.50	2026-11-13 07:13:48.047094	2026-11-13 07:13:48.047094	4.00
2686	305	2	189.00	33.00	2026-11-14 09:27:29.129669	2026-11-14 09:27:29.129669	1.50
2687	305	4	70.50	52.35	2026-11-14 09:27:29.129669	2026-11-14 09:27:29.129669	1.50
2688	305	8	64.00	41.50	2026-11-14 09:27:29.129669	2026-11-14 09:27:29.129669	0.00
2689	305	7	44.00	16.10	2026-11-14 09:27:29.129669	2026-11-14 09:27:29.129669	1.00
2690	305	12	39.00	25.90	2026-11-14 09:27:29.129669	2026-11-14 09:27:29.129669	1.50
2691	305	5	77.00	30.50	2026-11-14 09:27:29.129669	2026-11-14 09:27:29.129669	1.00
2692	305	9	74.50	65.50	2026-11-14 09:27:29.129669	2026-11-14 09:27:29.129669	1.30
2693	305	16	15.70	9.50	2026-11-14 09:27:29.129669	2026-11-14 09:27:29.129669	1.50
2694	305	2	263.50	84.00	2026-11-14 09:27:29.129669	2026-11-14 09:27:29.129669	2.00
2695	305	2	28.40	5.50	2026-11-14 09:27:29.129669	2026-11-14 09:27:29.129669	5.00
2696	306	2	129.50	92.50	2026-11-14 09:31:34.244993	2026-11-14 09:31:34.244993	3.50
2697	306	4	57.50	51.00	2026-11-14 09:31:34.244993	2026-11-14 09:31:34.244993	1.50
2698	306	8	17.50	12.00	2026-11-14 09:31:34.244993	2026-11-14 09:31:34.244993	1.00
2699	306	7	40.50	36.40	2026-11-14 09:31:34.244993	2026-11-14 09:31:34.244993	1.00
2700	306	12	30.00	24.90	2026-11-14 09:31:34.244993	2026-11-14 09:31:34.244993	1.50
2701	306	5	87.00	78.50	2026-11-14 09:31:34.244993	2026-11-14 09:31:34.244993	1.00
2702	306	9	76.00	45.50	2026-11-14 09:31:34.244993	2026-11-14 09:31:34.244993	1.30
2703	306	16	20.00	20.00	2026-11-14 09:31:34.244993	2026-11-14 09:31:34.244993	1.50
2704	306	2	79.50	18.50	2026-11-14 09:31:34.244993	2026-11-14 09:31:34.244993	4.00
2705	306	2	40.50	6.50	2026-11-14 09:31:34.244993	2026-11-14 09:31:34.244993	5.00
2706	307	2	198.50	27.00	2026-11-14 09:35:09.969132	2026-11-14 09:35:09.969132	1.50
2707	307	4	40.50	25.50	2026-11-14 09:35:09.969132	2026-11-14 09:35:09.969132	1.50
2708	307	8	36.00	24.50	2026-11-14 09:35:09.969132	2026-11-14 09:35:09.969132	1.00
2709	307	7	34.50	8.50	2026-11-14 09:35:09.969132	2026-11-14 09:35:09.969132	1.00
2710	307	12	64.00	37.10	2026-11-14 09:35:09.969132	2026-11-14 09:35:09.969132	1.50
2711	307	5	109.00	8.30	2026-11-14 09:35:09.969132	2026-11-14 09:35:09.969132	1.00
2712	307	9	72.00	44.00	2026-11-14 09:35:09.969132	2026-11-14 09:35:09.969132	1.30
2713	307	16	18.00	14.00	2026-11-14 09:35:09.969132	2026-11-14 09:35:09.969132	1.50
2714	307	2	37.00	5.50	2026-11-14 09:35:09.969132	2026-11-14 09:35:09.969132	2.50
2715	308	2	73.50	66.00	2026-11-14 09:38:33.785822	2026-11-14 09:38:33.785822	3.50
2716	308	4	48.50	12.50	2026-11-14 09:38:33.785822	2026-11-14 09:38:33.785822	1.50
2717	308	8	24.50	9.00	2026-11-14 09:38:33.785822	2026-11-14 09:38:33.785822	1.00
2718	308	7	37.30	27.30	2026-11-14 09:38:33.785822	2026-11-14 09:38:33.785822	1.00
2719	308	12	24.90	17.50	2026-11-14 09:38:33.785822	2026-11-14 09:38:33.785822	1.50
2720	308	5	78.50	70.50	2026-11-14 09:38:33.785822	2026-11-14 09:38:33.785822	1.00
2721	308	9	74.00	36.50	2026-11-14 09:38:33.785822	2026-11-14 09:38:33.785822	1.30
2722	308	16	20.00	14.50	2026-11-14 09:38:33.785822	2026-11-14 09:38:33.785822	1.50
2723	308	2	111.00	25.00	2026-11-14 09:38:33.785822	2026-11-14 09:38:33.785822	4.00
2724	309	2	300.00	165.50	2026-11-14 09:40:55.379921	2026-11-14 09:40:55.379921	3.00
2725	309	4	71.50	38.50	2026-11-14 09:40:55.379921	2026-11-14 09:40:55.379921	1.50
2726	309	8	24.50	7.50	2026-11-14 09:40:55.379921	2026-11-14 09:40:55.379921	1.00
2727	309	7	42.00	24.00	2026-11-14 09:40:55.379921	2026-11-14 09:40:55.379921	1.00
2728	309	12	34.60	22.00	2026-11-14 09:40:55.379921	2026-11-14 09:40:55.379921	1.50
2729	309	5	95.00	37.00	2026-11-14 09:40:55.379921	2026-11-14 09:40:55.379921	1.00
2730	309	9	62.50	30.50	2026-11-14 09:40:55.379921	2026-11-14 09:40:55.379921	1.30
2731	309	16	20.30	15.40	2026-11-14 09:40:55.379921	2026-11-14 09:40:55.379921	1.50
2732	310	2	61.50	50.00	2026-11-14 10:03:38.390597	2026-11-14 10:03:38.390597	3.00
2733	310	4	60.00	42.00	2026-11-14 10:03:38.390597	2026-11-14 10:03:38.390597	1.50
2734	310	8	23.50	13.45	2026-11-14 10:03:38.390597	2026-11-14 10:03:38.390597	1.00
2735	310	7	27.30	17.00	2026-11-14 10:03:38.390597	2026-11-14 10:03:38.390597	1.00
2736	310	12	33.40	18.55	2026-11-14 10:03:38.390597	2026-11-14 10:03:38.390597	1.50
2737	310	5	70.50	51.00	2026-11-14 10:03:38.390597	2026-11-14 10:03:38.390597	1.00
2738	310	9	83.50	48.00	2026-11-14 10:03:38.390597	2026-11-14 10:03:38.390597	1.30
2739	310	16	14.50	8.85	2026-11-14 10:03:38.390597	2026-11-14 10:03:38.390597	1.50
2740	310	2	193.50	130.00	2026-11-14 10:03:38.390597	2026-11-14 10:03:38.390597	4.00
2741	311	2	303.50	192.50	2026-11-28 11:00:18.307531	2026-11-28 11:00:18.307531	3.00
2742	311	4	69.50	46.50	2026-11-28 11:00:18.307531	2026-11-28 11:00:18.307531	1.50
2743	311	8	37.00	17.50	2026-11-28 11:00:18.307531	2026-11-28 11:00:18.307531	1.00
2744	311	7	41.30	21.50	2026-11-28 11:00:18.307531	2026-11-28 11:00:18.307531	1.00
2745	311	12	41.00	30.00	2026-11-28 11:00:18.307531	2026-11-28 11:00:18.307531	1.50
2746	311	5	96.50	27.50	2026-11-28 11:00:18.307531	2026-11-28 11:00:18.307531	1.00
2747	311	9	82.00	64.00	2026-11-28 11:00:18.307531	2026-11-28 11:00:18.307531	1.30
2748	311	16	20.00	15.40	2026-11-28 11:00:18.307531	2026-11-28 11:00:18.307531	1.50
2749	312	2	119.50	38.50	2026-11-28 12:39:26.493307	2026-11-28 12:39:26.493307	4.00
2750	312	4	75.50	58.40	2026-11-28 12:39:26.493307	2026-11-28 12:39:26.493307	1.50
2751	312	8	38.30	12.00	2026-11-28 12:39:26.493307	2026-11-28 12:39:26.493307	1.00
2752	312	7	33.50	21.80	2026-11-28 12:39:26.493307	2026-11-28 12:39:26.493307	1.00
2753	312	12	56.55	47.00	2026-11-28 12:39:26.493307	2026-11-28 12:39:26.493307	1.50
2754	312	5	102.50	77.00	2026-11-28 12:39:26.493307	2026-11-28 12:39:26.493307	1.30
2755	312	9	44.50	28.50	2026-11-28 12:39:26.493307	2026-11-28 12:39:26.493307	1.30
2756	312	16	19.20	9.70	2026-11-28 12:39:26.493307	2026-11-28 12:39:26.493307	1.50
2757	312	2	121.50	78.50	2026-11-28 12:39:26.493307	2026-11-28 12:39:26.493307	2.00
2758	313	2	280.00	38.00	2026-11-28 14:40:49.735649	2026-11-28 14:40:49.735649	4.00
2759	313	4	55.80	21.50	2026-11-28 14:40:49.735649	2026-11-28 14:40:49.735649	1.50
2760	313	8	48.50	37.00	2026-11-28 14:40:49.735649	2026-11-28 14:40:49.735649	1.00
2761	313	7	38.90	22.00	2026-11-28 14:40:49.735649	2026-11-28 14:40:49.735649	1.00
2762	313	12	47.00	40.50	2026-11-28 14:40:49.735649	2026-11-28 14:40:49.735649	1.00
2763	313	5	100.50	62.00	2026-11-28 14:40:49.735649	2026-11-28 14:40:49.735649	1.00
2764	313	9	66.00	39.40	2026-11-28 14:40:49.735649	2026-11-28 14:40:49.735649	1.30
2765	313	16	22.10	2.60	2026-11-28 14:40:49.735649	2026-11-28 14:40:49.735649	1.50
2766	313	2	133.00	93.50	2026-11-28 14:40:49.735649	2026-11-28 14:40:49.735649	2.00
2767	314	2	247.00	95.00	2026-11-28 14:47:40.415582	2026-11-28 14:47:40.415582	3.00
2768	314	4	85.50	56.90	2026-11-28 14:47:40.415582	2026-11-28 14:47:40.415582	1.50
2769	314	8	47.70	25.00	2026-11-28 14:47:40.415582	2026-11-28 14:47:40.415582	1.00
2770	314	7	54.50	23.50	2026-11-28 14:47:40.415582	2026-11-28 14:47:40.415582	1.00
2771	314	12	77.00	44.50	2026-11-28 14:47:40.415582	2026-11-28 14:47:40.415582	1.50
2772	314	5	88.00	26.00	2026-11-28 14:47:40.415582	2026-11-28 14:47:40.415582	1.00
2773	314	9	60.00	49.50	2026-11-28 14:47:40.415582	2026-11-28 14:47:40.415582	1.30
2774	314	16	15.00	15.00	2026-11-28 14:47:40.415582	2026-11-28 14:47:40.415582	1.50
2775	315	2	88.00	34.00	2026-11-28 14:52:21.414747	2026-11-28 14:52:21.414747	2.00
2776	315	2	108.00	15.50	2026-11-28 14:52:21.414747	2026-11-28 14:52:21.414747	4.00
2777	315	4	62.50	41.50	2026-11-28 14:52:21.414747	2026-11-28 14:52:21.414747	1.50
2778	315	8	37.00	18.00	2026-11-28 14:52:21.414747	2026-11-28 14:52:21.414747	1.00
2779	315	7	40.80	29.50	2026-11-28 14:52:21.414747	2026-11-28 14:52:21.414747	1.00
2780	315	12	58.00	41.50	2026-11-28 14:52:21.414747	2026-11-28 14:52:21.414747	1.50
2781	315	5	61.50	39.50	2026-11-28 14:52:21.414747	2026-11-28 14:52:21.414747	1.00
2782	315	16	18.20	2.60	2026-11-28 14:52:21.414747	2026-11-28 14:52:21.414747	1.50
2783	315	9	57.10	36.50	2026-11-28 14:52:21.414747	2026-11-28 14:52:21.414747	1.30
2784	316	2	262.00	40.50	2026-11-28 14:54:40.191715	2026-11-28 14:54:40.191715	1.50
2785	316	4	50.90	16.50	2026-11-28 14:54:40.191715	2026-11-28 14:54:40.191715	1.50
2786	316	8	41.00	20.90	2026-11-28 14:54:40.191715	2026-11-28 14:54:40.191715	1.00
2787	316	7	57.50	17.50	2026-11-28 14:54:40.191715	2026-11-28 14:54:40.191715	1.00
2788	316	12	58.00	35.50	2026-11-28 14:54:40.191715	2026-11-28 14:54:40.191715	1.50
2789	316	5	72.00	18.00	2026-11-28 14:54:40.191715	2026-11-28 14:54:40.191715	1.00
2790	316	9	48.50	37.00	2026-11-28 14:54:40.191715	2026-11-28 14:54:40.191715	1.30
2791	316	16	15.30	15.30	2026-11-28 14:54:40.191715	2026-11-28 14:54:40.191715	1.50
2796	317	7	49.00	12.00	2026-11-28 14:57:49.714052	2026-11-28 14:57:49.714052	1.00
2797	317	8	57.20	43.50	2026-11-28 14:57:49.714052	2026-11-28 14:57:49.714052	1.00
2798	317	4	76.50	41.45	2026-11-28 14:57:49.714052	2026-11-28 14:57:49.714052	1.50
2799	317	2	301.50	44.50	2026-11-28 14:57:49.714052	2026-11-28 14:57:49.714052	1.50
2800	317	12	32.50	7.50	2026-11-28 14:57:49.714052	2026-11-28 14:57:49.714052	1.50
2801	317	9	50.50	46.00	2026-11-28 14:57:49.714052	2026-11-28 14:57:49.714052	1.30
2802	317	5	64.50	15.50	2026-11-28 14:57:49.714052	2026-11-28 14:57:49.714052	1.00
2803	317	16	15.30	15.30	2026-11-28 14:57:49.714052	2026-11-28 14:57:49.714052	1.50
2804	318	2	280.00	220.50	2026-11-28 15:08:07.832705	2026-11-28 15:08:07.832705	2.00
2805	318	4	38.50	34.50	2026-11-28 15:08:07.832705	2026-11-28 15:08:07.832705	1.50
2806	318	8	33.50	26.00	2026-11-28 15:08:07.832705	2026-11-28 15:08:07.832705	1.00
2807	318	7	29.50	24.00	2026-11-28 15:08:07.832705	2026-11-28 15:08:07.832705	1.00
2808	318	12	39.00	27.00	2026-11-28 15:08:07.832705	2026-11-28 15:08:07.832705	1.50
2809	318	5	86.50	26.00	2026-11-28 15:08:07.832705	2026-11-28 15:08:07.832705	1.00
2810	318	9	70.00	62.50	2026-11-28 15:08:07.832705	2026-11-28 15:08:07.832705	1.30
2811	318	16	17.00	2.60	2026-11-28 15:08:07.832705	2026-11-28 15:08:07.832705	1.50
2812	319	2	212.00	208.00	2026-11-28 15:10:54.388986	2026-11-28 15:10:54.388986	2.00
2813	319	4	92.50	78.00	2026-11-28 15:10:54.388986	2026-11-28 15:10:54.388986	1.00
2814	319	8	26.00	23.50	2026-11-28 15:10:54.388986	2026-11-28 15:10:54.388986	1.00
2815	319	7	40.50	33.20	2026-11-28 15:10:54.388986	2026-11-28 15:10:54.388986	1.00
2816	319	12	24.50	15.00	2026-11-28 15:10:54.388986	2026-11-28 15:10:54.388986	1.50
2817	319	5	105.50	105.50	2026-11-28 15:10:54.388986	2026-11-28 15:10:54.388986	1.00
2818	319	9	58.50	55.00	2026-11-28 15:10:54.388986	2026-11-28 15:10:54.388986	1.30
2819	319	16	17.00	17.00	2026-11-28 15:10:54.388986	2026-11-28 15:10:54.388986	1.50
2820	319	2	167.50	87.00	2026-11-28 15:10:54.388986	2026-11-28 15:10:54.388986	4.00
2821	320	2	239.50	84.65	2026-11-28 15:14:51.435437	2026-11-28 15:14:51.435437	1.50
2822	320	4	75.40	69.00	2026-11-28 15:14:51.435437	2026-11-28 15:14:51.435437	1.50
2823	320	8	41.50	29.25	2026-11-28 15:14:51.435437	2026-11-28 15:14:51.435437	1.00
2824	320	7	61.50	43.85	2026-11-28 15:14:51.435437	2026-11-28 15:14:51.435437	1.00
2825	320	12	57.50	42.80	2026-11-28 15:14:51.435437	2026-11-28 15:14:51.435437	1.50
2826	320	5	103.00	72.50	2026-11-28 15:14:51.435437	2026-11-28 15:14:51.435437	1.00
2827	320	9	44.50	41.90	2026-11-28 15:14:51.435437	2026-11-28 15:14:51.435437	1.30
2828	320	16	15.30	15.30	2026-11-28 15:14:51.435437	2026-11-28 15:14:51.435437	1.50
2829	321	2	208.00	174.50	2026-11-29 04:28:11.00414	2026-11-29 04:28:11.00414	2.00
2830	321	4	78.00	31.70	2026-11-29 04:28:11.00414	2026-11-29 04:28:11.00414	1.00
2831	321	2	198.50	101.00	2026-11-29 04:28:11.00414	2026-11-29 04:28:11.00414	4.00
2832	321	8	36.50	26.80	2026-11-29 04:28:11.00414	2026-11-29 04:28:11.00414	1.00
2833	321	7	33.20	29.00	2026-11-29 04:28:11.00414	2026-11-29 04:28:11.00414	1.00
2834	321	12	34.50	31.50	2026-11-29 04:28:11.00414	2026-11-29 04:28:11.00414	1.50
2835	321	5	105.50	79.00	2026-11-29 04:28:11.00414	2026-11-29 04:28:11.00414	1.00
2836	321	9	55.00	45.50	2026-11-29 04:28:11.00414	2026-11-29 04:28:11.00414	1.30
2837	321	16	17.00	7.00	2026-11-29 04:28:11.00414	2026-11-29 04:28:11.00414	1.50
2838	322	2	153.00	22.00	2026-11-29 04:30:52.734742	2026-11-29 04:30:52.734742	1.50
2839	322	4	65.50	48.50	2026-11-29 04:30:52.734742	2026-11-29 04:30:52.734742	1.50
2840	322	8	48.80	32.50	2026-11-29 04:30:52.734742	2026-11-29 04:30:52.734742	1.00
2841	322	7	41.10	20.40	2026-11-29 04:30:52.734742	2026-11-29 04:30:52.734742	1.00
2842	322	12	40.00	5.50	2026-11-29 04:30:52.734742	2026-11-29 04:30:52.734742	1.50
2843	322	5	87.50	51.50	2026-11-29 04:30:52.734742	2026-11-29 04:30:52.734742	1.00
2844	322	9	41.90	39.50	2026-11-29 04:30:52.734742	2026-11-29 04:30:52.734742	1.30
2845	322	16	15.30	2.60	2026-11-29 04:30:52.734742	2026-11-29 04:30:52.734742	1.50
2846	322	2	121.00	17.50	2026-11-29 04:30:52.734742	2026-11-29 04:30:52.734742	4.00
2847	323	2	166.00	148.50	2026-11-29 04:35:45.832149	2026-11-29 04:35:45.832149	2.00
2848	323	2	186.50	98.00	2026-11-29 04:35:45.832149	2026-11-29 04:35:45.832149	4.00
2849	323	4	77.40	69.00	2026-11-29 04:35:45.832149	2026-11-29 04:35:45.832149	1.00
2850	323	8	26.80	21.00	2026-11-29 04:35:45.832149	2026-11-29 04:35:45.832149	1.00
2851	323	7	29.00	26.00	2026-11-29 04:35:45.832149	2026-11-29 04:35:45.832149	1.00
2852	323	12	31.50	26.00	2026-11-29 04:35:45.832149	2026-11-29 04:35:45.832149	1.50
2853	323	5	79.00	44.00	2026-11-29 04:35:45.832149	2026-11-29 04:35:45.832149	1.00
2854	323	9	69.00	64.00	2026-11-29 04:35:45.832149	2026-11-29 04:35:45.832149	1.30
2855	323	16	16.70	12.50	2026-11-29 04:35:45.832149	2026-11-29 04:35:45.832149	1.50
2856	324	2	141.50	40.00	2026-11-29 04:38:21.85692	2026-11-29 04:38:21.85692	4.00
2857	324	2	297.00	222.50	2026-11-29 04:38:21.85692	2026-11-29 04:38:21.85692	2.00
2858	324	4	46.00	39.00	2026-11-29 04:38:21.85692	2026-11-29 04:38:21.85692	1.50
2859	324	8	42.00	35.20	2026-11-29 04:38:21.85692	2026-11-29 04:38:21.85692	1.00
2860	324	7	36.50	25.50	2026-11-29 04:38:21.85692	2026-11-29 04:38:21.85692	1.00
2861	324	12	56.00	39.00	2026-11-29 04:38:21.85692	2026-11-29 04:38:21.85692	1.50
2862	324	5	74.50	55.00	2026-11-29 04:38:21.85692	2026-11-29 04:38:21.85692	1.00
2863	324	9	39.50	39.50	2026-11-29 04:38:21.85692	2026-11-29 04:38:21.85692	1.30
2864	324	16	24.00	6.70	2026-11-29 04:38:21.85692	2026-11-29 04:38:21.85692	1.50
2865	325	17	25.00	\N	2026-11-29 04:42:57.617934	2026-11-29 04:42:57.617934	5.00
2866	325	2	146.00	126.00	2026-11-29 04:42:57.617934	2026-11-29 04:42:57.617934	2.00
2867	325	2	181.50	51.50	2026-11-29 04:42:57.617934	2026-11-29 04:42:57.617934	4.00
2868	325	4	66.50	35.00	2026-11-29 04:42:57.617934	2026-11-29 04:42:57.617934	1.00
2869	325	8	40.20	27.50	2026-11-29 04:42:57.617934	2026-11-29 04:42:57.617934	1.00
2870	325	7	37.20	22.00	2026-11-29 04:42:57.617934	2026-11-29 04:42:57.617934	1.00
2871	325	12	26.00	17.50	2026-11-29 04:42:57.617934	2026-11-29 04:42:57.617934	1.50
2872	325	5	106.00	53.50	2026-11-29 04:42:57.617934	2026-11-29 04:42:57.617934	1.00
2873	325	9	60.50	26.50	2026-11-29 04:42:57.617934	2026-11-29 04:42:57.617934	1.30
2874	325	16	17.10	2.60	2026-11-29 04:42:57.617934	2026-11-29 04:42:57.617934	1.50
2875	326	2	204.00	42.50	2026-11-29 04:50:21.626793	2026-11-29 04:50:21.626793	4.00
2876	326	2	212.00	141.50	2026-11-29 04:50:21.626793	2026-11-29 04:50:21.626793	2.00
2877	326	4	69.50	30.50	2026-11-29 04:50:21.626793	2026-11-29 04:50:21.626793	1.50
2878	326	8	51.10	32.60	2026-11-29 04:50:21.626793	2026-11-29 04:50:21.626793	1.00
2879	326	7	43.00	10.80	2026-11-29 04:50:21.626793	2026-11-29 04:50:21.626793	1.00
2880	326	12	55.60	31.20	2026-11-29 04:50:21.626793	2026-11-29 04:50:21.626793	1.50
2881	326	5	100.00	56.00	2026-11-29 04:50:21.626793	2026-11-29 04:50:21.626793	1.00
2882	326	9	37.50	36.50	2026-11-29 04:50:21.626793	2026-11-29 04:50:21.626793	1.30
2883	326	16	19.60	2.60	2026-11-29 04:50:21.626793	2026-11-29 04:50:21.626793	1.50
2884	326	17	25.00	6.00	2026-11-29 04:50:21.626793	2026-11-29 04:50:21.626793	5.00
2885	327	17	6.00	\N	2026-11-29 07:01:50.118742	2026-11-29 07:01:50.118742	5.00
2886	327	2	123.00	26.10	2026-11-29 07:01:50.118742	2026-11-29 07:01:50.118742	4.00
2887	327	2	123.00	72.00	2026-11-29 07:01:50.118742	2026-11-29 07:01:50.118742	2.00
2888	327	4	66.50	40.00	2026-11-29 07:01:50.118742	2026-11-29 07:01:50.118742	1.00
2889	327	8	44.00	41.00	2026-11-29 07:01:50.118742	2026-11-29 07:01:50.118742	1.00
2890	327	7	40.00	27.50	2026-11-29 07:01:50.118742	2026-11-29 07:01:50.118742	1.00
2891	327	12	33.50	30.20	2026-11-29 07:01:50.118742	2026-11-29 07:01:50.118742	1.30
2892	327	5	108.00	73.00	2026-11-29 07:01:50.118742	2026-11-29 07:01:50.118742	1.00
2893	327	9	80.50	70.00	2026-11-29 07:01:50.118742	2026-11-29 07:01:50.118742	1.30
2894	327	16	20.05	8.00	2026-11-29 07:01:50.118742	2026-11-29 07:01:50.118742	1.50
2895	328	17	10.00	4.00	2026-11-29 07:05:43.05397	2026-11-29 07:05:43.05397	5.00
2896	328	2	207.50	64.50	2026-11-29 07:05:43.05397	2026-11-29 07:05:43.05397	4.00
2897	328	2	131.00	80.50	2026-11-29 07:05:43.05397	2026-11-29 07:05:43.05397	2.00
2898	328	4	43.50	16.50	2026-11-29 07:05:43.05397	2026-11-29 07:05:43.05397	1.50
2899	328	8	29.90	17.00	2026-11-29 07:05:43.05397	2026-11-29 07:05:43.05397	1.00
2900	328	7	45.15	27.50	2026-11-29 07:05:43.05397	2026-11-29 07:05:43.05397	1.00
2901	328	12	48.10	41.50	2026-11-29 07:05:43.05397	2026-11-29 07:05:43.05397	1.50
2902	328	5	100.50	55.00	2026-11-29 07:05:43.05397	2026-11-29 07:05:43.05397	1.00
2903	328	9	36.50	27.50	2026-11-29 07:05:43.05397	2026-11-29 07:05:43.05397	1.30
2904	328	16	66.50	9.50	2026-11-29 07:05:43.05397	2026-11-29 07:05:43.05397	1.50
2905	329	17	14.00	8.00	2026-11-29 10:12:45.669477	2026-11-29 10:12:45.669477	5.00
2906	329	2	531.00	336.50	2026-11-29 10:12:45.669477	2026-11-29 10:12:45.669477	1.50
2907	329	4	44.00	16.50	2026-11-29 10:12:45.669477	2026-11-29 10:12:45.669477	1.50
2908	329	8	44.50	26.00	2026-11-29 10:12:45.669477	2026-11-29 10:12:45.669477	1.00
2909	329	7	45.50	25.00	2026-11-29 10:12:45.669477	2026-11-29 10:12:45.669477	1.00
2910	329	12	39.00	20.00	2026-11-29 10:12:45.669477	2026-11-29 10:12:45.669477	1.50
2911	329	5	100.50	75.40	2026-11-29 10:12:45.669477	2026-11-29 10:12:45.669477	1.00
2912	329	9	52.50	43.00	2026-11-29 10:12:45.669477	2026-11-29 10:12:45.669477	1.30
2913	329	16	15.50	15.50	2026-11-29 10:12:45.669477	2026-11-29 10:12:45.669477	1.50
2914	330	2	99.50	91.50	2026-11-29 10:17:12.431878	2026-11-29 10:17:12.431878	2.00
2915	330	2	158.00	109.00	2026-11-29 10:17:12.431878	2026-11-29 10:17:12.431878	4.00
2916	330	4	72.00	65.90	2026-11-29 10:17:12.431878	2026-11-29 10:17:12.431878	1.00
2917	330	8	38.00	37.00	2026-11-29 10:17:12.431878	2026-11-29 10:17:12.431878	1.00
2918	330	7	27.50	27.50	2026-11-29 10:17:12.431878	2026-11-29 10:17:12.431878	1.00
2919	330	12	30.20	28.90	2026-11-29 10:17:12.431878	2026-11-29 10:17:12.431878	1.50
2920	330	5	109.00	89.50	2026-11-29 10:17:12.431878	2026-11-29 10:17:12.431878	1.00
2921	330	9	73.50	58.00	2026-11-29 10:17:12.431878	2026-11-29 10:17:12.431878	1.30
2922	330	16	17.50	17.50	2026-11-29 10:17:12.431878	2026-11-29 10:17:12.431878	1.50
2923	330	17	18.00	8.00	2026-11-29 10:17:12.431878	2026-11-29 10:17:12.431878	5.00
2924	331	2	97.50	49.50	2026-11-29 10:20:15.612282	2026-11-29 10:20:15.612282	4.00
2925	331	4	65.90	62.00	2026-11-29 10:20:15.612282	2026-11-29 10:20:15.612282	1.00
2926	331	8	37.00	32.60	2026-11-29 10:20:15.612282	2026-11-29 10:20:15.612282	1.00
2927	331	7	27.50	24.00	2026-11-29 10:20:15.612282	2026-11-29 10:20:15.612282	1.00
2928	331	12	28.90	22.00	2026-11-29 10:20:15.612282	2026-11-29 10:20:15.612282	1.30
2929	331	5	89.50	87.00	2026-11-29 10:20:15.612282	2026-11-29 10:20:15.612282	1.00
2930	331	9	88.00	78.50	2026-11-29 10:20:15.612282	2026-11-29 10:20:15.612282	1.30
2931	331	16	17.50	11.30	2026-11-29 10:20:15.612282	2026-11-29 10:20:15.612282	1.50
2932	331	17	8.00	\N	2026-11-29 10:20:15.612282	2026-11-29 10:20:15.612282	5.00
2933	331	2	91.50	77.50	2026-11-29 10:20:15.612282	2026-11-29 10:20:15.612282	2.00
2934	332	2	311.50	60.50	2026-11-29 10:22:31.6549	2026-11-29 10:22:31.6549	1.00
2935	332	4	49.50	27.50	2026-11-29 10:22:31.6549	2026-11-29 10:22:31.6549	2.20
2936	332	8	26.00	12.60	2026-11-29 10:22:31.6549	2026-11-29 10:22:31.6549	1.00
2937	332	7	22.30	13.00	2026-11-29 10:22:31.6549	2026-11-29 10:22:31.6549	1.00
2938	332	12	38.50	19.70	2026-11-29 10:22:31.6549	2026-11-29 10:22:31.6549	1.50
2939	332	5	91.00	49.00	2026-11-29 10:22:31.6549	2026-11-29 10:22:31.6549	1.00
2940	332	9	87.00	67.50	2026-11-29 10:22:31.6549	2026-11-29 10:22:31.6549	1.30
2941	332	16	15.50	8.50	2026-11-29 10:22:31.6549	2026-11-29 10:22:31.6549	1.50
2942	332	17	8.00	\N	2026-11-29 10:22:31.6549	2026-11-29 10:22:31.6549	5.00
2943	333	2	39.50	7.00	2026-11-29 10:25:09.239975	2026-11-29 10:25:09.239975	4.00
2944	333	2	77.50	44.50	2026-11-29 10:25:09.239975	2026-11-29 10:25:09.239975	2.00
2945	333	8	32.60	23.20	2026-11-29 10:25:09.239975	2026-11-29 10:25:09.239975	1.00
2946	333	12	38.50	23.00	2026-11-29 10:25:09.239975	2026-11-29 10:25:09.239975	1.30
2947	333	7	40.00	32.50	2026-11-29 10:25:09.239975	2026-11-29 10:25:09.239975	1.00
2948	333	5	87.00	83.50	2026-11-29 10:25:09.239975	2026-11-29 10:25:09.239975	1.00
2949	333	9	75.00	67.50	2026-11-29 10:25:09.239975	2026-11-29 10:25:09.239975	1.30
2950	333	16	11.30	7.40	2026-11-29 10:25:09.239975	2026-11-29 10:25:09.239975	1.50
2951	333	4	62.00	43.10	2026-11-29 10:25:09.239975	2026-11-29 10:25:09.239975	1.00
2952	333	4	33.30	28.00	2026-11-29 10:25:09.239975	2026-11-29 10:25:09.239975	2.20
2953	334	2	255.50	50.00	2026-11-29 10:27:45.603726	2026-11-29 10:27:45.603726	1.50
2954	334	8	50.80	25.40	2026-11-29 10:27:45.603726	2026-11-29 10:27:45.603726	1.00
2955	334	7	35.00	14.65	2026-11-29 10:27:45.603726	2026-11-29 10:27:45.603726	1.00
2956	334	12	37.90	5.50	2026-11-29 10:27:45.603726	2026-11-29 10:27:45.603726	1.50
2957	334	5	98.00	75.40	2026-11-29 10:27:45.603726	2026-11-29 10:27:45.603726	1.00
2958	334	9	67.50	45.50	2026-11-29 10:27:45.603726	2026-11-29 10:27:45.603726	1.30
2959	334	16	20.00	20.00	2026-11-29 10:27:45.603726	2026-11-29 10:27:45.603726	1.50
2960	334	4	57.10	44.50	2026-11-29 10:27:45.603726	2026-11-29 10:27:45.603726	2.20
2961	335	2	199.50	111.50	2026-11-29 10:30:01.351178	2026-11-29 10:30:01.351178	3.00
2962	335	4	53.70	38.50	2026-11-29 10:30:01.351178	2026-11-29 10:30:01.351178	1.00
2963	335	4	45.00	39.80	2026-11-29 10:30:01.351178	2026-11-29 10:30:01.351178	2.20
2964	335	8	40.00	26.30	2026-11-29 10:30:01.351178	2026-11-29 10:30:01.351178	1.00
2965	335	7	32.50	15.50	2026-11-29 10:30:01.351178	2026-11-29 10:30:01.351178	1.00
2966	335	12	39.50	26.30	2026-11-29 10:30:01.351178	2026-11-29 10:30:01.351178	1.30
2967	335	5	100.50	73.00	2026-11-29 10:30:01.351178	2026-11-29 10:30:01.351178	1.00
2968	335	9	101.00	76.00	2026-11-29 10:30:01.351178	2026-11-29 10:30:01.351178	1.30
2969	335	16	20.80	20.80	2026-11-29 10:30:01.351178	2026-11-29 10:30:01.351178	1.50
2970	336	2	364.00	289.00	2026-11-29 10:33:15.690243	2026-11-29 10:33:15.690243	2.00
2971	336	8	76.90	56.65	2026-11-29 10:33:15.690243	2026-11-29 10:33:15.690243	1.00
2972	336	7	50.70	25.60	2026-11-29 10:33:15.690243	2026-11-29 10:33:15.690243	1.00
2973	336	12	39.00	8.50	2026-11-29 10:33:15.690243	2026-11-29 10:33:15.690243	1.50
2974	336	5	112.00	79.10	2026-11-29 10:33:15.690243	2026-11-29 10:33:15.690243	1.00
2975	336	9	79.50	65.00	2026-11-29 10:33:15.690243	2026-11-29 10:33:15.690243	1.30
2976	336	16	20.00	9.50	2026-11-29 10:33:15.690243	2026-11-29 10:33:15.690243	1.50
2977	336	4	39.00	24.25	2026-11-29 10:33:15.690243	2026-11-29 10:33:15.690243	2.20
2978	337	2	191.00	38.50	2026-11-29 10:36:45.203293	2026-11-29 10:36:45.203293	3.00
2979	337	4	38.50	31.50	2026-11-29 10:36:45.203293	2026-11-29 10:36:45.203293	1.00
2980	337	4	56.50	24.50	2026-11-29 10:36:45.203293	2026-11-29 10:36:45.203293	2.20
2981	337	8	37.40	15.60	2026-11-29 10:36:45.203293	2026-11-29 10:36:45.203293	1.00
2982	337	7	32.00	24.00	2026-11-29 10:36:45.203293	2026-11-29 10:36:45.203293	1.00
2983	337	12	26.30	17.50	2026-11-29 10:36:45.203293	2026-11-29 10:36:45.203293	1.30
2984	337	5	110.00	37.50	2026-11-29 10:36:45.203293	2026-11-29 10:36:45.203293	1.00
2985	337	9	72.50	64.00	2026-11-29 10:36:45.203293	2026-11-29 10:36:45.203293	1.30
2986	337	16	20.80	7.00	2026-11-29 10:36:45.203293	2026-11-29 10:36:45.203293	1.50
2987	338	2	275.50	174.00	2026-11-29 10:38:52.221535	2026-11-29 10:38:52.221535	2.00
2988	338	8	54.00	34.00	2026-11-29 10:38:52.221535	2026-11-29 10:38:52.221535	1.00
2989	338	7	62.00	29.00	2026-11-29 10:38:52.221535	2026-11-29 10:38:52.221535	1.00
2990	338	12	58.50	46.80	2026-11-29 10:38:52.221535	2026-11-29 10:38:52.221535	1.50
2991	338	5	131.00	\N	2026-11-29 10:38:52.221535	2026-11-29 10:38:52.221535	1.00
2992	338	9	63.00	51.00	2026-11-29 10:38:52.221535	2026-11-29 10:38:52.221535	1.30
2993	338	16	21.00	21.00	2026-11-29 10:38:52.221535	2026-11-29 10:38:52.221535	1.50
2994	338	4	51.30	27.60	2026-11-29 10:38:52.221535	2026-11-29 10:38:52.221535	2.20
2995	339	2	179.00	24.90	2026-11-29 10:41:05.903584	2026-11-29 10:41:05.903584	3.00
2996	339	4	29.00	5.50	2026-11-29 10:41:05.903584	2026-11-29 10:41:05.903584	1.00
2997	339	4	42.50	14.00	2026-11-29 10:41:05.903584	2026-11-29 10:41:05.903584	2.20
2998	339	8	33.00	20.00	2026-11-29 10:41:05.903584	2026-11-29 10:41:05.903584	1.00
2999	339	7	24.00	15.50	2026-11-29 10:41:05.903584	2026-11-29 10:41:05.903584	1.00
3000	339	12	39.00	5.40	2026-11-29 10:41:05.903584	2026-11-29 10:41:05.903584	1.30
3001	339	5	104.00	62.50	2026-11-29 10:41:05.903584	2026-11-29 10:41:05.903584	1.00
3002	339	9	77.00	59.50	2026-11-29 10:41:05.903584	2026-11-29 10:41:05.903584	1.30
3003	339	16	12.00	2.70	2026-11-29 10:41:05.903584	2026-11-29 10:41:05.903584	1.50
3004	340	2	143.50	40.50	2026-11-29 10:43:36.066754	2026-11-29 10:43:36.066754	2.00
3005	340	4	18.30	7.50	2026-11-29 10:43:36.066754	2026-11-29 10:43:36.066754	2.20
3006	340	8	31.50	21.50	2026-11-29 10:43:36.066754	2026-11-29 10:43:36.066754	1.00
3007	340	7	45.00	20.35	2026-11-29 10:43:36.066754	2026-11-29 10:43:36.066754	1.00
3008	340	12	46.80	31.50	2026-11-29 10:43:36.066754	2026-11-29 10:43:36.066754	1.50
3009	340	5	108.00	48.00	2026-11-29 10:43:36.066754	2026-11-29 10:43:36.066754	1.00
3010	340	9	51.00	23.50	2026-11-29 10:43:36.066754	2026-11-29 10:43:36.066754	1.30
3011	340	16	21.00	16.50	2026-11-29 10:43:36.066754	2026-11-29 10:43:36.066754	1.50
3012	340	2	79.50	11.50	2026-11-29 10:43:36.066754	2026-11-29 10:43:36.066754	4.00
3021	341	5	102.50	15.40	2026-11-29 10:47:35.085035	2026-11-29 10:47:35.085035	1.00
3022	341	12	40.40	33.00	2026-11-29 10:47:35.085035	2026-11-29 10:47:35.085035	1.30
3023	341	7	40.00	24.20	2026-11-29 10:47:35.085035	2026-11-29 10:47:35.085035	1.00
3024	341	8	37.50	26.30	2026-11-29 10:47:35.085035	2026-11-29 10:47:35.085035	1.00
3025	341	9	92.00	40.00	2026-11-29 10:47:35.085035	2026-11-29 10:47:35.085035	1.30
3026	341	4	54.30	37.30	2026-11-29 10:47:35.085035	2026-11-29 10:47:35.085035	1.00
3027	341	17	43.00	15.00	2026-11-29 10:47:35.085035	2026-11-29 10:47:35.085035	5.00
3028	341	16	17.50	17.50	2026-11-29 10:47:35.085035	2026-11-29 10:47:35.085035	1.50
3029	341	18	15.50	15.00	2026-11-29 10:47:35.085035	2026-11-29 10:47:35.085035	15.00
3030	341	19	18.00	17.50	2026-11-29 10:47:35.085035	2026-11-29 10:47:35.085035	20.00
3031	342	2	335.00	80.50	2026-11-29 10:50:55.184517	2026-11-29 10:50:55.184517	1.50
3032	342	4	52.40	14.50	2026-11-29 10:50:55.184517	2026-11-29 10:50:55.184517	1.00
3033	342	8	38.50	29.00	2026-11-29 10:50:55.184517	2026-11-29 10:50:55.184517	1.00
3034	342	7	40.80	9.60	2026-11-29 10:50:55.184517	2026-11-29 10:50:55.184517	1.00
3035	342	12	48.00	26.50	2026-11-29 10:50:55.184517	2026-11-29 10:50:55.184517	1.50
3036	342	5	97.00	46.80	2026-11-29 10:50:55.184517	2026-11-29 10:50:55.184517	1.00
3037	342	9	49.50	38.00	2026-11-29 10:50:55.184517	2026-11-29 10:50:55.184517	1.30
3038	342	16	16.50	9.10	2026-11-29 10:50:55.184517	2026-11-29 10:50:55.184517	1.50
3039	342	17	43.00	37.00	2026-11-29 10:50:55.184517	2026-11-29 10:50:55.184517	5.00
3040	342	18	16.50	16.50	2026-11-29 10:50:55.184517	2026-11-29 10:50:55.184517	15.00
3041	342	19	19.50	19.50	2026-11-29 10:50:55.184517	2026-11-29 10:50:55.184517	20.00
3042	343	2	88.50	15.00	2026-11-29 10:54:14.21556	2026-11-29 10:54:14.21556	3.00
3043	343	4	84.00	67.00	2026-11-29 10:54:14.21556	2026-11-29 10:54:14.21556	1.00
3044	343	9	90.50	83.00	2026-11-29 10:54:14.21556	2026-11-29 10:54:14.21556	1.30
3045	343	8	26.30	19.00	2026-11-29 10:54:14.21556	2026-11-29 10:54:14.21556	1.00
3046	343	7	24.20	11.50	2026-11-29 10:54:14.21556	2026-11-29 10:54:14.21556	1.00
3047	343	12	33.00	22.60	2026-11-29 10:54:14.21556	2026-11-29 10:54:14.21556	1.30
3048	343	5	91.00	86.50	2026-11-29 10:54:14.21556	2026-11-29 10:54:14.21556	1.00
3049	343	16	17.50	13.20	2026-11-29 10:54:14.21556	2026-11-29 10:54:14.21556	1.50
3050	343	18	15.00	13.65	2026-11-29 10:54:14.21556	2026-11-29 10:54:14.21556	15.00
3051	343	19	17.50	17.50	2026-11-29 10:54:14.21556	2026-11-29 10:54:14.21556	20.00
3052	343	17	16.00	5.00	2026-11-29 10:54:14.21556	2026-11-29 10:54:14.21556	5.00
3053	344	2	176.00	39.00	2026-11-29 10:57:49.623099	2026-11-29 10:57:49.623099	1.50
3054	344	4	188.00	167.00	2026-11-29 10:57:49.623099	2026-11-29 10:57:49.623099	1.10
3055	344	9	83.50	78.00	2026-11-29 10:57:49.623099	2026-11-29 10:57:49.623099	1.30
3056	344	8	39.00	10.50	2026-11-29 10:57:49.623099	2026-11-29 10:57:49.623099	1.00
3057	344	7	48.00	19.50	2026-11-29 10:57:49.623099	2026-11-29 10:57:49.623099	1.00
3058	344	12	44.00	20.30	2026-11-29 10:57:49.623099	2026-11-29 10:57:49.623099	1.50
3059	344	5	79.30	68.40	2026-11-29 10:57:49.623099	2026-11-29 10:57:49.623099	1.00
3060	344	16	18.50	13.50	2026-11-29 10:57:49.623099	2026-11-29 10:57:49.623099	1.50
3061	344	18	16.50	16.50	2026-11-29 10:57:49.623099	2026-11-29 10:57:49.623099	15.00
3062	344	19	19.50	19.50	2026-11-29 10:57:49.623099	2026-11-29 10:57:49.623099	20.00
3063	344	17	37.00	35.00	2026-11-29 10:57:49.623099	2026-11-29 10:57:49.623099	5.00
3064	345	2	200.00	126.50	2026-11-29 11:01:10.964358	2026-11-29 11:01:10.964358	3.00
3065	345	4	81.00	68.50	2026-11-29 11:01:10.964358	2026-11-29 11:01:10.964358	1.00
3066	345	9	80.00	55.50	2026-11-29 11:01:10.964358	2026-11-29 11:01:10.964358	1.30
3067	345	8	36.50	29.50	2026-11-29 11:01:10.964358	2026-11-29 11:01:10.964358	1.00
3068	345	7	41.50	11.70	2026-11-29 11:01:10.964358	2026-11-29 11:01:10.964358	1.00
3069	345	12	39.20	35.50	2026-11-29 11:01:10.964358	2026-11-29 11:01:10.964358	1.30
3070	345	5	86.50	75.00	2026-11-29 11:01:10.964358	2026-11-29 11:01:10.964358	1.00
3071	345	16	13.20	2.60	2026-11-29 11:01:10.964358	2026-11-29 11:01:10.964358	1.50
3072	345	18	13.60	12.50	2026-11-29 11:01:10.964358	2026-11-29 11:01:10.964358	15.00
3073	345	19	17.50	17.50	2026-11-29 11:01:10.964358	2026-11-29 11:01:10.964358	20.00
3074	345	17	10.00	3.00	2026-11-29 11:01:10.964358	2026-11-29 11:01:10.964358	5.00
3075	346	2	176.00	63.50	2026-11-29 11:04:46.124426	2026-11-29 11:04:46.124426	2.00
3076	346	4	164.50	134.50	2026-11-29 11:04:46.124426	2026-11-29 11:04:46.124426	1.10
3077	346	9	78.00	63.50	2026-11-29 11:04:46.124426	2026-11-29 11:04:46.124426	1.30
3078	346	8	64.00	37.00	2026-11-29 11:04:46.124426	2026-11-29 11:04:46.124426	1.00
3079	346	7	57.00	24.50	2026-11-29 11:04:46.124426	2026-11-29 11:04:46.124426	1.00
3080	346	12	53.80	28.50	2026-11-29 11:04:46.124426	2026-11-29 11:04:46.124426	1.50
3081	346	5	67.50	31.90	2026-11-29 11:04:46.124426	2026-11-29 11:04:46.124426	1.00
3082	346	16	13.50	9.00	2026-11-29 11:04:46.124426	2026-11-29 11:04:46.124426	1.50
3083	346	18	16.00	16.00	2026-11-29 11:04:46.124426	2026-11-29 11:04:46.124426	15.00
3084	346	19	19.50	19.50	2026-11-29 11:04:46.124426	2026-11-29 11:04:46.124426	20.00
3085	346	17	35.00	24.00	2026-11-29 11:04:46.124426	2026-11-29 11:04:46.124426	5.00
3086	347	2	117.50	45.50	2026-11-29 11:16:21.52446	2026-11-29 11:16:21.52446	3.00
3087	347	4	65.80	55.50	2026-11-29 11:16:21.52446	2026-11-29 11:16:21.52446	1.00
3088	347	9	87.50	79.50	2026-11-29 11:16:21.52446	2026-11-29 11:16:21.52446	1.30
3089	347	8	29.50	15.20	2026-11-29 11:16:21.52446	2026-11-29 11:16:21.52446	1.00
3090	347	7	48.90	15.20	2026-11-29 11:16:21.52446	2026-11-29 11:16:21.52446	1.00
3091	347	12	35.50	28.00	2026-11-29 11:16:21.52446	2026-11-29 11:16:21.52446	1.30
3092	347	5	80.50	46.50	2026-11-29 11:16:21.52446	2026-11-29 11:16:21.52446	1.00
3093	347	16	18.50	6.75	2026-11-29 11:16:21.52446	2026-11-29 11:16:21.52446	1.50
3094	347	18	12.50	12.50	2026-11-29 11:16:21.52446	2026-11-29 11:16:21.52446	15.00
3095	347	19	17.50	17.50	2026-11-29 11:16:21.52446	2026-11-29 11:16:21.52446	20.00
3096	347	17	48.00	15.00	2026-11-29 11:16:21.52446	2026-11-29 11:16:21.52446	5.00
3097	348	2	47.50	8.00	2026-11-29 11:19:57.265632	2026-11-29 11:19:57.265632	2.00
3098	348	4	215.50	202.00	2026-11-29 11:19:57.265632	2026-11-29 11:19:57.265632	1.00
3099	348	9	63.50	31.50	2026-11-29 11:19:57.265632	2026-11-29 11:19:57.265632	1.30
3100	348	8	68.50	54.70	2026-11-29 11:19:57.265632	2026-11-29 11:19:57.265632	1.00
3101	348	7	56.50	25.00	2026-11-29 11:19:57.265632	2026-11-29 11:19:57.265632	1.00
3102	348	12	63.00	51.00	2026-11-29 11:19:57.265632	2026-11-29 11:19:57.265632	1.50
3103	348	5	76.50	46.50	2026-11-29 11:19:57.265632	2026-11-29 11:19:57.265632	1.00
3104	348	16	9.00	9.00	2026-11-29 11:19:57.265632	2026-11-29 11:19:57.265632	1.50
3105	348	18	16.00	16.00	2026-11-29 11:19:57.265632	2026-11-29 11:19:57.265632	15.00
3106	348	19	19.00	19.00	2026-11-29 11:19:57.265632	2026-11-29 11:19:57.265632	20.00
3107	348	17	34.00	16.00	2026-11-29 11:19:57.265632	2026-11-29 11:19:57.265632	5.00
3108	349	2	69.00	12.40	2026-11-29 11:23:38.957403	2026-11-29 11:23:38.957403	3.00
3109	349	4	104.50	76.70	2026-11-29 11:23:38.957403	2026-11-29 11:23:38.957403	1.00
3110	349	9	73.50	51.50	2026-11-29 11:23:38.957403	2026-11-29 11:23:38.957403	1.30
3111	349	8	51.70	30.00	2026-11-29 11:23:38.957403	2026-11-29 11:23:38.957403	1.00
3112	349	7	36.10	16.20	2026-11-29 11:23:38.957403	2026-11-29 11:23:38.957403	1.00
3113	349	12	48.00	37.50	2026-11-29 11:23:38.957403	2026-11-29 11:23:38.957403	1.30
3114	349	5	74.00	11.50	2026-11-29 11:23:38.957403	2026-11-29 11:23:38.957403	1.00
3115	349	16	19.40	13.90	2026-11-29 11:23:38.957403	2026-11-29 11:23:38.957403	1.50
3116	349	18	12.50	10.50	2026-11-29 11:23:38.957403	2026-11-29 11:23:38.957403	15.00
3117	349	19	17.50	17.50	2026-11-29 11:23:38.957403	2026-11-29 11:23:38.957403	20.00
3118	349	17	20.00	3.00	2026-11-29 11:23:38.957403	2026-11-29 11:23:38.957403	5.00
3119	349	2	95.00	16.10	2026-11-29 11:23:38.957403	2026-11-29 11:23:38.957403	2.00
3131	350	2	174.00	27.50	2026-11-29 11:30:02.443947	2026-11-29 11:30:02.443947	1.50
3132	350	4	199.50	115.00	2026-11-29 11:30:02.443947	2026-11-29 11:30:02.443947	0.50
3133	350	9	99.50	81.50	2026-11-29 11:30:02.443947	2026-11-29 11:30:02.443947	1.30
3134	350	8	52.00	23.70	2026-11-29 11:30:02.443947	2026-11-29 11:30:02.443947	1.00
3135	350	7	58.50	17.80	2026-11-29 11:30:02.443947	2026-11-29 11:30:02.443947	1.00
3136	350	12	48.00	24.00	2026-11-29 11:30:02.443947	2026-11-29 11:30:02.443947	1.50
3137	350	5	81.50	6.50	2026-11-29 11:30:02.443947	2026-11-29 11:30:02.443947	1.00
3138	350	16	19.30	14.70	2026-11-29 11:30:02.443947	2026-11-29 11:30:02.443947	1.50
3139	350	18	16.50	15.60	2026-11-29 11:30:02.443947	2026-11-29 11:30:02.443947	15.00
3140	350	19	19.00	19.00	2026-11-29 11:30:02.443947	2026-11-29 11:30:02.443947	20.00
3141	350	17	16.00	1.00	2026-11-29 11:30:02.443947	2026-11-29 11:30:02.443947	5.00
3142	351	2	194.50	79.00	2026-11-29 14:31:50.488102	2026-11-29 14:31:50.488102	3.00
3143	351	4	74.20	24.00	2026-11-29 14:31:50.488102	2026-11-29 14:31:50.488102	1.00
3144	351	9	64.50	15.50	2026-11-29 14:31:50.488102	2026-11-29 14:31:50.488102	1.30
3145	351	8	27.40	16.00	2026-11-29 14:31:50.488102	2026-11-29 14:31:50.488102	1.00
3146	351	7	34.20	13.00	2026-11-29 14:31:50.488102	2026-11-29 14:31:50.488102	1.00
3147	351	12	34.50	14.50	2026-11-29 14:31:50.488102	2026-11-29 14:31:50.488102	1.30
3148	351	5	79.50	2.60	2026-11-29 14:31:50.488102	2026-11-29 14:31:50.488102	1.00
3149	351	16	13.90	3.00	2026-11-29 14:31:50.488102	2026-11-29 14:31:50.488102	1.50
3150	351	18	10.50	9.50	2026-11-29 14:31:50.488102	2026-11-29 14:31:50.488102	15.00
3151	351	19	17.00	17.00	2026-11-29 14:31:50.488102	2026-11-29 14:31:50.488102	20.00
3152	351	17	33.00	9.00	2026-11-29 14:31:50.488102	2026-11-29 14:31:50.488102	5.00
3153	352	2	286.00	53.50	2026-11-29 14:35:27.837634	2026-11-29 14:35:27.837634	1.50
3154	352	4	168.50	121.50	2026-11-29 14:35:27.837634	2026-11-29 14:35:27.837634	0.50
3155	352	9	80.50	68.50	2026-11-29 14:35:27.837634	2026-11-29 14:35:27.837634	1.30
3156	352	8	36.50	15.00	2026-11-29 14:35:27.837634	2026-11-29 14:35:27.837634	1.00
3157	352	7	52.20	34.50	2026-11-29 14:35:27.837634	2026-11-29 14:35:27.837634	1.00
3158	352	12	38.50	9.00	2026-11-29 14:35:27.837634	2026-11-29 14:35:27.837634	1.50
3159	352	5	98.50	68.50	2026-11-29 14:35:27.837634	2026-11-29 14:35:27.837634	1.00
3160	352	16	14.70	9.00	2026-11-29 14:35:27.837634	2026-11-29 14:35:27.837634	1.50
3161	352	18	16.50	16.50	2026-11-29 14:35:27.837634	2026-11-29 14:35:27.837634	15.00
3162	352	19	18.80	18.80	2026-11-29 14:35:27.837634	2026-11-29 14:35:27.837634	20.00
3163	352	17	21.00	14.00	2026-11-29 14:35:27.837634	2026-11-29 14:35:27.837634	5.00
3164	353	2	216.50	163.50	2026-12-02 09:04:29.240717	2026-12-02 09:04:29.240717	3.00
3165	353	4	79.50	69.30	2026-12-02 09:04:29.240717	2026-12-02 09:04:29.240717	1.00
3166	353	9	53.00	48.40	2026-12-02 09:04:29.240717	2026-12-02 09:04:29.240717	1.30
3167	353	8	33.50	25.10	2026-12-02 09:04:29.240717	2026-12-02 09:04:29.240717	1.00
3168	353	7	37.50	26.90	2026-12-02 09:04:29.240717	2026-12-02 09:04:29.240717	1.00
3169	353	12	45.00	28.50	2026-12-02 09:04:29.240717	2026-12-02 09:04:29.240717	1.30
3170	353	5	85.00	17.60	2026-12-02 09:04:29.240717	2026-12-02 09:04:29.240717	1.00
3171	353	18	9.50	9.50	2026-12-02 09:04:29.240717	2026-12-02 09:04:29.240717	15.00
3172	353	19	17.00	17.00	2026-12-02 09:04:29.240717	2026-12-02 09:04:29.240717	20.00
3173	353	16	19.30	19.30	2026-12-02 09:04:29.240717	2026-12-02 09:04:29.240717	1.50
3174	353	17	9.00	\N	2026-12-02 09:04:29.240717	2026-12-02 09:04:29.240717	5.00
3175	354	2	211.00	62.50	2026-12-02 09:10:06.542785	2026-12-02 09:10:06.542785	1.50
3176	354	4	144.50	85.60	2026-12-02 09:10:06.542785	2026-12-02 09:10:06.542785	0.50
3177	354	9	79.50	61.00	2026-12-02 09:10:06.542785	2026-12-02 09:10:06.542785	1.30
3178	354	8	31.00	18.10	2026-12-02 09:10:06.542785	2026-12-02 09:10:06.542785	1.00
3179	354	7	34.50	11.50	2026-12-02 09:10:06.542785	2026-12-02 09:10:06.542785	1.00
3180	354	12	58.50	45.80	2026-12-02 09:10:06.542785	2026-12-02 09:10:06.542785	1.50
3181	354	5	118.50	106.70	2026-12-02 09:10:06.542785	2026-12-02 09:10:06.542785	1.00
3182	354	18	7.40	4.90	2026-12-02 09:10:06.542785	2026-12-02 09:10:06.542785	15.00
3183	354	19	6.50	6.35	2026-12-02 09:10:06.542785	2026-12-02 09:10:06.542785	20.00
3184	354	16	27.30	27.30	2026-12-02 09:10:06.542785	2026-12-02 09:10:06.542785	1.50
3185	354	17	14.00	8.00	2026-12-02 09:10:06.542785	2026-12-02 09:10:06.542785	5.00
3186	355	2	211.50	153.40	2026-12-03 07:47:01.120811	2026-12-03 07:47:01.120811	3.00
3187	355	4	69.30	62.90	2026-12-03 07:47:01.120811	2026-12-03 07:47:01.120811	1.00
3188	355	9	48.40	48.40	2026-12-03 07:47:01.120811	2026-12-03 07:47:01.120811	1.30
3189	355	8	25.10	23.00	2026-12-03 07:47:01.120811	2026-12-03 07:47:01.120811	1.00
3190	355	7	26.90	19.20	2026-12-03 07:47:01.120811	2026-12-03 07:47:01.120811	1.00
3191	355	12	42.30	37.80	2026-12-03 07:47:01.120811	2026-12-03 07:47:01.120811	1.30
3192	355	5	84.50	33.55	2026-12-03 07:47:01.120811	2026-12-03 07:47:01.120811	1.00
3193	355	18	9.50	9.50	2026-12-03 07:47:01.120811	2026-12-03 07:47:01.120811	15.00
3194	355	19	17.00	17.00	2026-12-03 07:47:01.120811	2026-12-03 07:47:01.120811	20.00
3195	355	16	19.30	19.30	2026-12-03 07:47:01.120811	2026-12-03 07:47:01.120811	1.50
3196	355	17	40.00	31.00	2026-12-03 07:47:01.120811	2026-12-03 07:47:01.120811	5.00
3197	356	2	216.60	60.20	2026-12-03 07:52:09.352093	2026-12-03 07:52:09.352093	1.50
3198	356	4	81.10	14.80	2026-12-03 07:52:09.352093	2026-12-03 07:52:09.352093	0.50
3199	356	9	73.50	62.50	2026-12-03 07:52:09.352093	2026-12-03 07:52:09.352093	0.00
3200	356	8	55.00	44.40	2026-12-03 07:52:09.352093	2026-12-03 07:52:09.352093	1.00
3201	356	7	48.60	29.40	2026-12-03 07:52:09.352093	2026-12-03 07:52:09.352093	1.00
3202	356	12	43.00	31.60	2026-12-03 07:52:09.352093	2026-12-03 07:52:09.352093	1.50
3203	356	5	106.70	95.45	2026-12-03 07:52:09.352093	2026-12-03 07:52:09.352093	1.00
3204	356	18	4.90	4.90	2026-12-03 07:52:09.352093	2026-12-03 07:52:09.352093	15.00
3205	356	19	6.35	6.35	2026-12-03 07:52:09.352093	2026-12-03 07:52:09.352093	20.00
3206	356	16	27.30	27.30	2026-12-03 07:52:09.352093	2026-12-03 07:52:09.352093	1.50
3207	356	17	28.00	18.00	2026-12-03 07:52:09.352093	2026-12-03 07:52:09.352093	5.00
3208	357	2	196.80	123.60	2026-12-04 04:35:47.976157	2026-12-04 04:35:47.976157	3.00
3209	357	4	60.20	44.70	2026-12-04 04:35:47.976157	2026-12-04 04:35:47.976157	1.00
3210	357	9	63.20	55.30	2026-12-04 04:35:47.976157	2026-12-04 04:35:47.976157	1.30
3211	357	8	21.10	19.10	2026-12-04 04:35:47.976157	2026-12-04 04:35:47.976157	1.00
3212	357	7	16.70	13.50	2026-12-04 04:35:47.976157	2026-12-04 04:35:47.976157	1.00
3213	357	12	37.80	23.10	2026-12-04 04:35:47.976157	2026-12-04 04:35:47.976157	1.30
3214	357	5	57.50	40.60	2026-12-04 04:35:47.976157	2026-12-04 04:35:47.976157	1.00
3215	357	18	9.50	9.50	2026-12-04 04:35:47.976157	2026-12-04 04:35:47.976157	15.00
3216	357	19	16.90	16.90	2026-12-04 04:35:47.976157	2026-12-04 04:35:47.976157	20.00
3217	357	16	19.40	19.40	2026-12-04 04:35:47.976157	2026-12-04 04:35:47.976157	1.50
3218	357	17	31.00	11.00	2026-12-04 04:35:47.976157	2026-12-04 04:35:47.976157	5.00
3219	358	2	218.30	52.50	2026-12-04 04:40:52.047304	2026-12-04 04:40:52.047304	1.50
3220	358	4	118.60	39.35	2026-12-04 04:40:52.047304	2026-12-04 04:40:52.047304	0.50
3221	358	9	60.80	48.50	2026-12-04 04:40:52.047304	2026-12-04 04:40:52.047304	1.30
3222	358	8	33.50	19.00	2026-12-04 04:40:52.047304	2026-12-04 04:40:52.047304	1.00
3223	358	7	26.70	13.30	2026-12-04 04:40:52.047304	2026-12-04 04:40:52.047304	1.00
3224	358	12	44.30	36.80	2026-12-04 04:40:52.047304	2026-12-04 04:40:52.047304	1.50
3225	358	5	95.45	69.30	2026-12-04 04:40:52.047304	2026-12-04 04:40:52.047304	1.00
3226	358	18	4.90	4.90	2026-12-04 04:40:52.047304	2026-12-04 04:40:52.047304	15.00
3227	358	19	6.36	6.35	2026-12-04 04:40:52.047304	2026-12-04 04:40:52.047304	20.00
3228	358	16	27.30	27.30	2026-12-04 04:40:52.047304	2026-12-04 04:40:52.047304	1.50
3229	358	17	28.00	24.00	2026-12-04 04:40:52.047304	2026-12-04 04:40:52.047304	5.00
\.


--
-- Data for Name: shipments; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.shipments (id, "clientId", date, notes, "createdAt", "updatedAt") FROM stdin;
7	4	2026-08-05	\N	2026-08-05 14:07:18.992751	2026-08-05 14:07:18.992751
8	3	2026-08-05	\N	2026-08-05 14:56:30.657008	2026-08-05 14:56:30.657008
9	5	2026-08-03	\N	2026-08-05 15:03:02.003389	2026-08-05 15:03:02.003389
10	5	2026-01-13	\N	2026-08-05 15:08:47.413094	2026-08-05 15:08:47.413094
11	5	2026-01-21	\N	2026-08-05 15:10:42.666255	2026-08-05 15:10:42.666255
12	5	2026-01-22	\N	2026-08-05 15:12:37.776356	2026-08-05 15:12:37.776356
13	5	2026-01-24	\N	2026-08-05 15:14:14.999986	2026-08-05 15:14:14.999986
14	5	2026-02-06	\N	2026-08-05 15:15:19.658199	2026-08-05 15:15:19.658199
15	5	2026-02-24	\N	2026-08-05 15:17:48.993403	2026-08-05 15:17:48.993403
16	5	2026-02-25	\N	2026-08-05 15:18:37.460726	2026-08-05 15:18:37.460726
17	5	2026-07-06	\N	2026-08-05 15:19:39.550675	2026-08-05 15:19:39.550675
19	5	2026-06-03	\N	2026-08-06 06:42:01.109142	2026-08-06 06:42:01.109142
20	5	2026-06-02	\N	2026-08-06 06:42:48.125855	2026-08-06 06:42:48.125855
21	5	2026-07-10	\N	2026-08-06 06:44:22.026219	2026-08-06 06:44:22.026219
22	5	2026-07-11	\N	2026-08-06 06:45:17.904976	2026-08-06 06:45:17.904976
23	5	2026-05-01	\N	2026-08-06 06:47:36.632783	2026-08-06 06:47:36.632783
24	3	2026-08-04	\N	2026-08-06 06:51:12.124356	2026-08-06 06:51:12.124356
25	4	2026-08-04	\N	2026-08-06 06:55:39.7548	2026-08-06 06:55:39.7548
26	6	2026-08-03	\N	2026-08-06 06:57:32.572122	2026-08-06 06:57:32.572122
27	3	2026-08-02	\N	2026-08-06 07:08:57.285656	2026-08-06 07:08:57.285656
28	4	2026-08-02	\N	2026-08-06 07:14:20.549206	2026-08-06 07:14:20.549206
29	3	2026-08-01	\N	2026-08-06 07:21:49.286426	2026-08-06 07:21:49.286426
30	4	2026-08-01	\N	2026-08-06 07:28:54.549098	2026-08-06 07:28:54.549098
31	7	2026-07-28	\N	2026-08-06 08:16:15.396917	2026-08-06 08:16:15.396917
32	8	2026-07-28	\N	2026-08-06 08:21:03.003833	2026-08-06 08:21:03.003833
33	9	2026-07-29	\N	2026-08-06 08:36:01.970237	2026-08-06 08:36:01.970237
34	4	2026-08-06	\N	2026-08-07 07:06:03.549404	2026-08-07 07:06:03.549404
35	3	2026-08-06	\N	2026-08-07 07:16:01.030726	2026-08-07 07:16:01.030726
36	5	2026-08-06	\N	2026-08-07 10:41:17.642725	2026-08-07 10:42:00.600297
37	5	2026-08-07	\N	2026-08-07 10:42:31.841576	2026-08-07 10:42:31.841576
38	4	2026-08-07	\N	2026-08-08 05:06:24.058862	2026-08-08 05:06:24.058862
39	3	2026-08-07	\N	2026-08-08 05:13:33.489379	2026-08-08 05:13:33.489379
40	3	2026-07-31	\N	2026-08-08 12:30:28.616929	2026-08-08 12:30:28.616929
41	4	2026-07-31	\N	2026-08-08 12:38:29.760064	2026-08-08 12:38:29.760064
42	3	2026-07-30	\N	2026-08-08 12:47:00.922472	2026-08-08 12:47:00.922472
43	4	2026-07-30	\N	2026-08-08 12:53:01.027459	2026-08-08 12:53:01.027459
44	4	2026-08-08	\N	2026-08-08 15:07:30.058612	2026-08-08 15:07:30.058612
45	3	2026-08-08	\N	2026-08-08 15:17:21.881358	2026-08-08 15:17:21.881358
46	4	2026-08-09	\N	2026-08-11 07:05:24.734862	2026-08-11 07:05:24.734862
47	3	2026-08-09	\N	2026-08-11 07:08:11.720686	2026-08-11 07:08:11.720686
48	3	2026-08-11	\N	2026-08-12 05:56:02.640865	2026-08-12 05:56:16.581375
49	4	2026-08-11	\N	2026-08-12 06:00:38.08069	2026-08-12 06:00:38.08069
50	5	2026-08-11	\N	2026-08-12 06:10:32.720703	2026-08-12 06:10:32.720703
51	10	2026-06-22	\N	2026-08-12 06:17:55.230799	2026-08-12 06:17:55.230799
52	10	2026-06-24	\N	2026-08-12 06:19:46.157526	2026-08-12 06:19:46.157526
53	10	2026-07-02	\N	2026-08-12 06:21:16.551751	2026-08-12 06:21:16.551751
54	10	2026-07-06	\N	2026-08-12 06:22:27.394112	2026-08-12 06:22:27.394112
55	10	2026-07-09	\N	2026-08-12 06:24:18.782953	2026-08-12 06:24:18.782953
56	10	2026-07-13	\N	2026-08-12 06:27:41.236335	2026-08-12 06:27:41.236335
57	10	2026-07-22	\N	2026-08-12 06:42:21.797832	2026-08-12 06:42:21.797832
58	10	2026-07-27	\N	2026-08-12 06:44:14.097415	2026-08-12 06:44:14.097415
59	10	2026-08-04	\N	2026-08-12 06:46:12.508711	2026-08-12 06:46:12.508711
60	10	2026-08-07	\N	2026-08-12 06:47:19.729319	2026-08-12 06:47:50.76496
61	10	2026-08-11	\N	2026-08-12 07:11:21.924847	2026-08-12 07:11:21.924847
62	7	2026-08-04	\N	2026-08-12 07:34:34.58733	2026-08-12 07:34:34.58733
63	8	2026-08-04	\N	2026-08-12 07:39:26.442938	2026-08-12 07:39:26.442938
64	5	2026-08-13	\N	2026-08-13 09:52:11.326226	2026-08-13 09:52:11.326226
65	4	2026-08-12	\N	2026-08-13 10:06:12.297143	2026-08-13 10:06:12.297143
66	3	2026-08-12	\N	2026-08-13 10:09:14.573418	2026-08-13 10:09:14.573418
67	9	2026-08-05	\N	2026-08-13 11:09:09.608049	2026-08-13 11:09:09.608049
68	4	2026-08-13	\N	2026-08-14 07:20:03.67247	2026-08-14 07:20:03.67247
69	3	2026-08-13	\N	2026-08-14 07:22:14.035008	2026-08-14 07:22:14.035008
70	3	2026-08-14	\N	2026-08-15 06:34:45.95556	2026-08-15 06:34:45.95556
71	4	2026-08-14	\N	2026-08-15 06:39:56.41255	2026-08-15 06:39:56.41255
72	3	2026-08-15	\N	2026-08-16 06:35:37.092902	2026-08-16 06:35:37.092902
73	4	2026-08-15	\N	2026-08-16 06:42:33.078412	2026-08-16 06:42:33.078412
74	5	2026-08-17	\N	2026-08-17 09:24:51.344997	2026-08-17 09:24:51.344997
75	3	2026-08-16	\N	2026-08-17 09:39:18.479806	2026-08-17 09:39:18.479806
76	4	2026-08-16	\N	2026-08-17 09:41:47.285072	2026-08-17 09:41:47.285072
77	6	2026-08-18	\N	2026-08-19 09:17:48.940364	2026-08-19 09:17:48.940364
78	3	2026-08-18	\N	2026-08-19 09:24:35.315153	2026-08-19 09:24:35.315153
79	4	2026-08-18	\N	2026-08-19 09:28:42.442364	2026-08-19 09:28:42.442364
80	7	2026-08-11	\N	2026-08-19 09:40:50.524974	2026-08-19 09:40:50.524974
81	8	2026-08-11	\N	2026-08-19 09:45:29.101277	2026-08-19 09:45:29.101277
82	3	2026-08-19	\N	2026-08-20 10:10:09.053746	2026-08-20 10:10:09.053746
83	4	2026-08-19	\N	2026-08-20 10:13:27.341169	2026-08-20 10:13:27.341169
84	9	2026-08-12	\N	2026-08-20 10:22:10.567891	2026-08-20 10:22:10.567891
85	5	2026-08-19	\N	2026-08-20 10:43:19.682062	2026-08-20 10:43:19.682062
86	10	2026-08-20	\N	2026-08-20 11:44:30.357683	2026-08-20 11:44:30.357683
87	3	2026-08-20	\N	2026-08-21 08:42:14.216458	2026-08-21 08:42:14.216458
88	4	2026-08-20	\N	2026-08-21 08:46:12.662239	2026-08-21 08:46:12.662239
89	5	2026-08-20	\N	2026-08-21 08:51:08.716755	2026-08-21 08:51:08.716755
90	4	2026-08-21	\N	2026-08-22 06:56:43.177842	2026-08-22 06:56:43.177842
91	3	2026-08-21	\N	2026-08-22 07:02:20.866347	2026-08-22 07:02:20.866347
92	3	2026-08-22	\N	2026-08-23 07:28:04.477074	2026-08-23 07:28:04.477074
93	4	2026-08-22	\N	2026-08-23 07:36:58.385142	2026-08-23 07:36:58.385142
94	10	2026-08-18	\N	2026-08-23 09:58:16.875964	2026-08-23 09:58:16.875964
95	11	2026-08-18	\N	2026-08-23 09:59:49.750085	2026-08-23 09:59:49.750085
96	12	2026-08-18	\N	2026-08-23 10:02:55.048054	2026-08-23 10:02:55.048054
97	13	2026-08-18	\N	2026-08-23 10:03:17.120946	2026-08-23 10:03:17.120946
98	13	2026-08-20	\N	2026-08-23 10:05:08.324801	2026-08-23 10:05:08.324801
99	14	2026-08-17	\N	2026-08-23 10:12:00.309435	2026-08-23 10:12:00.309435
100	11	2026-08-12	\N	2026-08-23 10:13:05.737979	2026-08-23 10:13:05.737979
101	12	2026-08-12	\N	2026-08-23 10:14:32.724146	2026-08-23 10:14:32.724146
102	13	2026-08-11	\N	2026-08-23 10:15:32.976848	2026-08-23 10:15:32.976848
103	14	2026-08-10	\N	2026-08-23 10:17:19.788362	2026-08-23 10:17:19.788362
104	11	2026-08-10	\N	2026-08-23 10:17:43.442875	2026-08-23 10:17:43.442875
105	12	2026-08-08	\N	2026-08-23 10:50:18.100286	2026-08-23 10:50:18.100286
106	13	2026-08-04	\N	2026-08-23 10:56:03.093949	2026-08-23 10:56:03.093949
107	14	2026-08-04	\N	2026-08-23 11:41:43.673918	2026-08-23 11:41:43.673918
108	11	2026-08-03	\N	2026-08-23 11:44:03.971451	2026-08-23 11:44:03.971451
109	13	2026-07-30	\N	2026-08-23 11:45:04.787605	2026-08-23 11:45:04.787605
110	3	2026-08-23	\N	2026-08-25 07:13:04.428881	2026-08-25 07:13:04.428881
111	4	2026-08-23	\N	2026-08-25 07:20:16.618369	2026-08-25 07:22:05.909896
112	5	2026-08-24	\N	2026-08-25 07:31:27.493356	2026-08-25 07:31:27.493356
113	3	2026-08-25	\N	2026-08-26 07:27:01.398742	2026-08-26 07:27:01.398742
114	4	2026-08-25	\N	2026-08-26 07:29:58.64372	2026-08-26 07:29:58.64372
115	7	2026-08-18	\N	2026-08-26 07:33:51.617328	2026-08-26 07:33:51.617328
116	8	2026-08-18	\N	2026-08-26 07:38:21.775707	2026-08-26 07:38:21.775707
117	10	2026-08-25	\N	2026-08-26 07:41:02.121542	2026-08-26 07:41:02.121542
118	12	2026-08-24	\N	2026-08-26 07:45:21.572141	2026-08-26 07:45:21.572141
119	13	2026-08-25	\N	2026-08-26 07:47:05.393084	2026-08-26 07:47:05.393084
120	6	2026-08-26	\N	2026-08-26 07:47:34.185629	2026-08-26 07:47:34.185629
121	11	2026-08-26	\N	2026-08-26 07:48:39.890733	2026-08-26 07:48:39.890733
122	9	2026-08-19	\N	2026-08-27 09:30:59.606768	2026-08-27 09:30:59.606768
123	3	2026-08-26	\N	2026-08-27 09:45:18.958586	2026-08-27 09:45:18.958586
124	4	2026-08-26	\N	2026-08-27 09:50:50.644496	2026-08-27 09:50:50.644496
125	3	2026-08-27	\N	2026-08-29 07:02:36.202355	2026-08-29 07:02:36.202355
126	4	2026-08-27	\N	2026-08-29 07:04:07.128037	2026-08-29 07:04:07.128037
127	3	2026-08-28	\N	2026-08-29 07:12:56.590405	2026-08-29 07:12:56.590405
128	4	2026-08-28	\N	2026-08-29 07:19:44.845992	2026-08-29 07:19:44.845992
129	12	2026-08-28	\N	2026-08-29 07:36:51.016759	2026-08-29 07:36:51.016759
130	6	2026-08-27	\N	2026-08-29 07:40:43.530272	2026-08-29 07:40:43.530272
131	14	2026-08-26	\N	2026-08-29 07:43:11.897309	2026-08-29 07:43:11.897309
132	12	2026-07-29	\N	2026-08-29 07:45:39.842626	2026-08-29 07:45:39.842626
133	14	2026-07-28	\N	2026-08-29 07:48:34.911441	2026-08-29 07:48:34.911441
134	13	2026-07-28	\N	2026-08-30 06:52:23.002232	2026-08-30 06:52:23.002232
135	3	2026-08-29	\N	2026-08-30 06:57:17.858013	2026-08-30 06:57:17.858013
136	4	2026-08-29	\N	2026-08-30 07:01:30.298043	2026-08-30 07:01:30.298043
137	12	2026-07-24	\N	2026-08-30 07:06:32.292328	2026-08-30 07:06:32.292328
138	14	2026-07-21	\N	2026-08-30 07:08:38.541935	2026-08-30 07:08:38.541935
139	13	2026-07-17	\N	2026-08-30 07:09:33.020415	2026-08-30 07:09:33.020415
140	14	2026-07-13	\N	2026-08-30 07:11:47.278203	2026-08-30 07:11:47.278203
141	5	2026-08-26	\N	2026-08-31 08:11:24.659962	2026-08-31 08:13:54.585245
142	5	2026-08-31	\N	2026-08-31 08:12:05.924285	2026-08-31 08:13:26.964838
143	3	2026-08-30	\N	2026-09-01 07:36:44.498832	2026-09-01 07:36:44.498832
144	4	2026-08-30	\N	2026-09-01 07:40:08.911857	2026-09-01 07:40:08.911857
145	3	2026-09-01	\N	2026-09-02 08:08:27.41867	2026-09-02 08:08:27.41867
146	4	2026-09-01	\N	2026-09-02 08:17:51.109298	2026-09-02 08:17:51.109298
147	7	2026-08-25	\N	2026-09-02 08:20:48.603676	2026-09-02 08:20:48.603676
148	8	2026-08-25	\N	2026-09-02 08:27:57.17623	2026-09-02 08:27:57.17623
149	5	2026-09-01	\N	2026-09-02 08:40:07.196092	2026-09-02 08:40:07.196092
150	4	2026-09-02	\N	2026-09-03 07:46:58.465535	2026-09-03 07:46:58.465535
151	3	2026-09-02	\N	2026-09-03 07:50:34.482157	2026-09-03 07:50:34.482157
152	3	2026-09-03	\N	2026-09-05 07:30:43.448789	2026-09-05 07:30:43.448789
153	4	2026-09-03	\N	2026-09-05 07:33:53.013969	2026-09-05 07:33:53.013969
154	3	2026-09-04	\N	2026-09-05 07:38:58.949626	2026-09-05 07:38:58.949626
155	4	2026-09-04	\N	2026-09-05 07:41:23.184537	2026-09-05 07:41:23.184537
156	9	2026-08-26	\N	2026-09-05 07:44:40.154737	2026-09-05 07:44:40.154737
157	3	2026-09-05	\N	2026-09-06 06:51:00.763691	2026-09-06 06:51:00.763691
158	4	2026-09-05	\N	2026-09-06 06:54:57.488085	2026-09-06 06:54:57.488085
159	3	2026-09-06	\N	2026-09-08 07:10:27.195475	2026-09-08 07:10:27.195475
160	4	2026-09-06	\N	2026-09-08 07:15:30.41729	2026-09-08 07:15:30.41729
161	4	2026-09-08	\N	2026-09-09 06:47:32.195864	2026-09-09 06:47:32.195864
162	3	2026-09-08	\N	2026-09-09 06:50:10.352524	2026-09-09 06:50:10.352524
163	7	2026-09-01	\N	2026-09-09 07:46:23.926746	2026-09-09 07:46:23.926746
164	8	2026-09-01	\N	2026-09-09 07:51:01.174307	2026-09-09 07:51:01.174307
165	3	2026-09-09	\N	2026-09-10 06:32:23.928923	2026-09-10 06:32:23.928923
166	4	2026-09-09	\N	2026-09-10 06:36:35.801037	2026-09-10 06:36:35.801037
167	5	2026-09-08	\N	2026-09-10 06:44:45.0013	2026-09-10 06:44:45.0013
168	5	2026-09-05	\N	2026-09-10 06:46:00.97124	2026-09-10 06:46:00.97124
169	9	2026-09-02	\N	2026-09-10 06:55:45.009223	2026-09-10 06:55:45.009223
170	3	2026-09-10	\N	2026-09-12 07:31:34.301119	2026-09-12 07:31:34.301119
171	4	2026-09-10	\N	2026-09-12 07:36:05.229264	2026-09-12 07:36:05.229264
172	3	2026-09-11	\N	2026-09-12 07:40:36.444256	2026-09-12 07:40:36.444256
173	4	2026-09-11	\N	2026-09-12 07:47:24.130916	2026-09-12 07:47:24.130916
174	11	2026-09-01	\N	2026-09-12 08:50:23.228534	2026-09-12 08:50:23.228534
175	13	2026-09-01	\N	2026-09-12 08:52:17.929021	2026-09-12 08:52:17.929021
176	14	2026-09-01	\N	2026-09-12 08:55:16.127147	2026-09-12 08:55:16.127147
177	10	2026-09-02	\N	2026-09-12 08:56:19.518818	2026-09-12 08:56:19.518818
178	12	2026-09-02	\N	2026-09-12 08:58:40.465852	2026-09-12 08:58:40.465852
179	15	2026-09-04	\N	2026-09-13 04:26:47.280758	2026-09-13 04:26:47.280758
180	11	2026-09-04	\N	2026-09-13 04:27:47.699065	2026-09-13 04:27:47.699065
181	16	2026-09-04	\N	2026-09-13 04:30:45.002862	2026-09-13 04:30:45.002862
182	10	2026-09-08	\N	2026-09-13 04:32:31.071266	2026-09-13 04:32:31.071266
183	13	2026-09-08	\N	2026-09-13 04:34:06.147134	2026-09-13 04:34:06.147134
184	14	2026-09-09	\N	2026-09-13 04:37:18.101994	2026-09-13 04:37:18.101994
185	6	2026-09-09	\N	2026-09-13 04:38:19.079853	2026-09-13 04:38:19.079853
186	12	2026-09-10	\N	2026-09-13 04:40:09.87624	2026-09-13 04:40:09.87624
187	10	2026-09-11	\N	2026-09-13 04:41:31.693975	2026-09-13 04:41:31.693975
188	6	2026-09-12	\N	2026-09-13 04:43:16.108499	2026-09-13 04:43:16.108499
189	4	2026-09-12	\N	2026-09-13 04:48:18.514237	2026-09-13 04:48:18.514237
190	3	2026-09-12	\N	2026-09-13 04:54:40.455146	2026-09-13 04:54:40.455146
191	3	2026-09-13	\N	2026-09-15 09:10:12.748361	2026-09-15 09:10:12.748361
192	5	2026-09-14	\N	2026-09-15 09:49:08.919313	2026-09-15 09:49:08.919313
193	5	2026-09-15	\N	2026-09-15 09:49:44.562601	2026-09-15 09:49:44.562601
194	7	2026-09-08	\N	2026-09-16 08:52:31.383513	2026-09-16 08:52:31.383513
195	8	2026-09-08	\N	2026-09-16 08:55:38.123242	2026-09-16 08:55:38.123242
196	4	2026-09-15	\N	2026-09-16 08:59:06.351136	2026-09-16 08:59:06.351136
197	3	2026-09-15	\N	2026-09-16 09:01:29.568652	2026-09-16 09:01:29.568652
198	4	2026-09-16	\N	2026-09-17 10:14:53.186649	2026-09-17 10:14:53.186649
199	3	2026-09-16	\N	2026-09-17 10:20:45.827232	2026-09-17 10:20:45.827232
200	5	2026-09-18	\N	2026-09-18 10:23:02.268516	2026-09-18 10:23:02.268516
201	9	2026-09-09	\N	2026-09-18 11:22:08.862216	2026-09-18 11:22:08.862216
202	3	2026-09-17	\N	2026-09-18 11:27:34.507585	2026-09-18 11:27:34.507585
203	4	2026-09-17	\N	2026-09-18 11:30:58.742283	2026-09-18 11:30:58.742283
204	3	2026-09-18	\N	2026-09-19 07:41:03.074581	2026-09-19 07:41:03.074581
205	4	2026-09-18	\N	2026-09-19 07:45:07.533306	2026-09-19 07:45:07.533306
206	3	2026-09-19	\N	2026-09-20 11:07:52.246874	2026-09-20 11:07:52.246874
207	4	2026-09-19	\N	2026-09-20 11:12:14.88577	2026-09-20 11:12:14.88577
208	3	2026-09-20	\N	2026-09-23 04:46:09.802831	2026-09-23 04:46:09.802831
209	4	2026-09-20	\N	2026-09-23 04:49:50.528926	2026-09-23 04:49:50.528926
210	3	2026-09-22	\N	2026-09-23 04:53:17.210032	2026-09-23 04:53:17.210032
211	4	2026-09-22	\N	2026-09-23 04:57:22.605309	2026-09-23 04:57:22.605309
212	11	2026-09-11	\N	2026-09-23 05:00:16.569683	2026-09-23 05:00:16.569683
213	10	2026-09-15	\N	2026-09-23 05:01:55.011835	2026-09-23 05:01:55.011835
214	7	2026-09-15	\N	2026-09-23 09:59:18.364865	2026-09-23 09:59:18.364865
215	8	2026-09-15	\N	2026-09-23 10:03:31.297504	2026-09-23 10:03:31.297504
216	9	2026-09-16	\N	2026-09-24 07:47:19.645699	2026-09-24 07:47:19.645699
217	4	2026-09-23	\N	2026-09-24 07:52:21.626854	2026-09-24 07:52:21.626854
218	3	2026-09-23	\N	2026-09-24 07:54:28.668434	2026-09-24 07:54:28.668434
219	3	2026-09-24	\N	2026-09-26 06:28:40.360439	2026-09-26 06:28:40.360439
220	4	2026-09-24	\N	2026-09-26 06:34:18.279462	2026-09-26 06:34:18.279462
221	3	2026-09-25	\N	2026-09-26 06:37:37.96665	2026-09-26 06:37:37.96665
222	4	2026-09-25	\N	2026-09-26 06:40:21.994687	2026-09-26 06:40:21.994687
223	3	2026-09-26	\N	2026-09-27 09:54:53.116394	2026-09-27 09:54:53.116394
224	4	2026-09-26	\N	2026-09-27 12:48:35.930975	2026-09-27 12:48:35.930975
225	3	2026-09-27	\N	2026-09-30 10:13:10.413004	2026-09-30 10:13:10.413004
226	4	2026-09-27	\N	2026-09-30 10:16:13.080124	2026-09-30 10:16:13.080124
227	3	2026-09-29	\N	2026-09-30 10:24:31.059779	2026-09-30 10:24:31.059779
228	4	2026-09-29	\N	2026-09-30 10:29:19.209171	2026-09-30 10:29:19.209171
229	3	2026-09-30	\N	2026-10-04 07:10:19.336884	2026-10-04 07:10:19.336884
230	4	2026-09-30	\N	2026-10-04 07:13:59.316249	2026-10-04 07:13:59.316249
231	4	2026-10-01	\N	2026-10-04 07:18:22.59438	2026-10-04 07:18:22.59438
232	3	2026-10-01	\N	2026-10-04 07:23:01.672562	2026-10-04 07:23:01.672562
233	4	2026-10-02	\N	2026-10-04 07:26:29.387953	2026-10-04 07:26:29.387953
234	3	2026-10-02	\N	2026-10-04 07:28:58.010702	2026-10-04 07:28:58.010702
236	4	2026-10-03	\N	2026-10-04 07:34:51.727346	2026-10-04 07:34:51.727346
237	3	2026-10-04	\N	2026-10-07 06:14:50.299474	2026-10-07 06:14:50.299474
238	4	2026-10-04	\N	2026-10-07 06:24:39.788005	2026-10-07 06:24:39.788005
239	4	2026-10-06	\N	2026-10-07 06:27:16.567878	2026-10-07 06:27:16.567878
240	3	2026-10-06	\N	2026-10-07 06:33:37.519283	2026-10-07 06:33:37.519283
241	6	2026-09-29	\N	2026-10-07 06:45:59.806816	2026-10-07 06:45:59.806816
242	3	2026-10-03	\N	2026-10-25 07:48:22.176367	2026-10-25 07:48:22.176367
244	4	2026-10-07	\N	2026-10-25 12:28:46.803596	2026-10-25 12:28:46.803596
245	3	2026-10-07	\N	2026-10-25 12:29:58.235219	2026-10-25 12:29:58.235219
246	4	2026-10-08	\N	2026-10-25 12:39:15.491115	2026-10-25 12:39:15.491115
247	3	2026-10-08	\N	2026-10-25 12:45:06.09243	2026-10-25 12:45:06.09243
248	4	2026-10-09	\N	2026-10-25 12:49:37.708881	2026-10-25 12:49:37.708881
249	3	2026-10-09	\N	2026-10-25 12:54:52.160076	2026-10-25 12:54:52.160076
250	4	2026-10-10	\N	2026-10-26 10:28:00.42613	2026-10-26 10:28:00.42613
251	3	2026-10-10	\N	2026-10-26 10:33:14.281484	2026-10-26 10:33:14.281484
252	4	2026-10-11	\N	2026-10-26 10:37:18.347677	2026-10-26 10:37:18.347677
253	3	2026-10-11	\N	2026-10-26 10:40:17.133317	2026-10-26 10:40:17.133317
254	4	2026-10-13	\N	2026-10-26 10:43:34.963937	2026-10-26 10:43:34.963937
255	3	2026-10-13	\N	2026-10-26 10:51:47.191413	2026-10-26 10:51:47.191413
256	4	2026-10-14	\N	2026-10-26 10:56:29.065269	2026-10-26 10:56:29.065269
257	3	2026-10-14	\N	2026-10-26 11:00:54.44935	2026-10-26 11:00:54.44935
258	4	2026-10-15	\N	2026-10-26 11:04:44.355283	2026-10-26 11:04:44.355283
259	3	2026-10-15	\N	2026-10-26 11:07:59.075314	2026-10-26 11:07:59.075314
260	4	2026-10-16	\N	2026-10-26 11:15:34.988594	2026-10-26 11:15:34.988594
261	3	2026-10-16	\N	2026-10-26 11:20:12.153026	2026-10-26 11:20:12.153026
262	3	2026-10-17	\N	2026-10-26 11:25:47.712042	2026-10-26 11:25:47.712042
263	3	2026-10-17	\N	2026-10-26 11:30:13.766958	2026-10-26 11:30:13.766958
264	4	2026-10-18	\N	2026-10-26 11:35:34.849222	2026-10-26 11:35:34.849222
265	3	2026-10-18	\N	2026-10-26 11:42:06.772426	2026-10-26 11:42:06.772426
266	4	2026-10-20	\N	2026-10-26 11:55:05.816672	2026-10-26 11:55:05.816672
267	3	2026-10-20	\N	2026-10-26 12:00:04.027772	2026-10-26 12:00:04.027772
268	4	2026-10-21	\N	2026-10-26 12:04:48.37772	2026-10-26 12:04:48.37772
269	3	2026-10-21	\N	2026-10-26 12:08:55.369757	2026-10-26 12:08:55.369757
270	4	2026-10-22	\N	2026-10-26 12:12:54.332429	2026-10-26 12:12:54.332429
271	3	2026-10-22	\N	2026-10-26 12:17:20.206784	2026-10-26 12:17:20.206784
272	4	2026-10-23	\N	2026-10-26 12:24:04.62877	2026-10-26 12:24:04.62877
273	3	2026-10-23	\N	2026-10-26 12:27:35.843383	2026-10-26 12:27:35.843383
274	4	2026-10-24	\N	2026-10-26 12:31:11.093623	2026-10-26 12:31:11.093623
275	3	2026-10-24	\N	2026-10-26 12:35:17.104555	2026-10-26 12:35:17.104555
276	4	2026-10-25	\N	2026-10-26 12:38:52.43424	2026-10-26 12:38:52.43424
277	3	2026-10-25	\N	2026-10-26 12:42:33.554167	2026-10-26 12:42:33.554167
278	4	2026-10-27	\N	2026-11-01 06:24:41.283444	2026-11-01 06:24:41.283444
279	3	2026-10-27	\N	2026-11-01 06:27:05.278629	2026-11-01 06:27:05.278629
280	4	2026-10-28	\N	2026-11-01 06:30:12.444311	2026-11-01 06:30:12.444311
281	3	2026-10-28	\N	2026-11-01 06:33:06.455887	2026-11-01 06:33:06.455887
282	4	2026-10-29	\N	2026-11-01 06:36:14.492617	2026-11-01 06:36:14.492617
283	3	2026-10-29	\N	2026-11-01 06:40:11.410293	2026-11-01 06:40:11.410293
284	4	2026-10-30	\N	2026-11-01 06:44:22.118221	2026-11-01 06:44:22.118221
285	3	2026-10-30	\N	2026-11-01 06:47:27.880328	2026-11-01 06:47:27.880328
286	4	2026-10-31	\N	2026-11-01 06:50:10.563632	2026-11-01 06:50:10.563632
287	3	2026-10-31	\N	2026-11-01 06:53:22.034271	2026-11-01 06:53:22.034271
288	10	2026-10-08	\N	2026-11-01 08:53:05.99422	2026-11-01 08:53:05.99422
289	12	2026-10-08	\N	2026-11-01 08:54:26.513118	2026-11-01 08:54:26.513118
290	13	2026-10-10	\N	2026-11-01 08:56:25.439064	2026-11-01 08:56:25.439064
291	14	2026-10-12	\N	2026-11-01 08:58:08.640153	2026-11-01 08:58:08.640153
292	11	2026-10-13	\N	2026-11-01 08:59:24.549639	2026-11-01 08:59:24.549639
293	10	2026-10-15	\N	2026-11-01 09:00:53.464284	2026-11-01 09:00:53.464284
294	12	2026-10-16	\N	2026-11-01 09:01:38.811574	2026-11-01 09:01:38.811574
295	11	2026-10-19	\N	2026-11-01 09:02:48.61939	2026-11-01 09:02:48.61939
296	14	2026-10-19	\N	2026-11-01 09:11:28.351434	2026-11-01 09:11:28.351434
297	13	2026-10-20	\N	2026-11-01 09:12:48.866075	2026-11-01 09:12:48.866075
298	10	2026-10-22	\N	2026-11-01 09:14:38.098446	2026-11-01 09:14:38.098446
299	12	2026-10-22	\N	2026-11-01 09:16:24.883676	2026-11-01 09:16:24.883676
300	14	2026-10-26	\N	2026-11-01 09:17:22.111465	2026-11-01 09:17:22.111465
301	11	2026-10-26	\N	2026-11-01 09:19:16.567464	2026-11-01 09:19:16.567464
302	10	2026-10-27	\N	2026-11-01 09:20:49.618304	2026-11-01 09:20:49.618304
303	13	2026-10-27	\N	2026-11-01 09:23:19.697256	2026-11-01 09:23:19.697256
304	4	2026-11-01	\N	2026-11-13 07:13:48.022181	2026-11-13 07:13:48.022181
305	3	2026-11-01	\N	2026-11-14 09:27:29.121316	2026-11-14 09:27:29.121316
306	4	2026-11-03	\N	2026-11-14 09:31:34.226012	2026-11-14 09:31:34.226012
307	3	2026-11-03	\N	2026-11-14 09:35:09.951925	2026-11-14 09:35:09.951925
308	4	2026-11-04	\N	2026-11-14 09:38:33.778214	2026-11-14 09:38:33.778214
309	3	2026-11-04	\N	2026-11-14 09:40:55.364484	2026-11-14 09:40:55.364484
310	4	2026-11-05	\N	2026-11-14 10:03:38.372764	2026-11-14 10:03:38.372764
311	3	2026-11-05	\N	2026-11-28 11:00:18.256526	2026-11-28 11:00:18.256526
312	4	2026-11-06	\N	2026-11-28 12:39:26.455711	2026-11-28 12:39:26.455711
313	4	2026-11-07	\N	2026-11-28 14:40:49.707841	2026-11-28 14:40:49.707841
314	3	2026-11-07	\N	2026-11-28 14:47:40.398584	2026-11-28 14:47:40.398584
315	4	2026-11-08	\N	2026-11-28 14:52:21.398333	2026-11-28 14:52:21.398333
316	3	2026-11-08	\N	2026-11-28 14:54:40.181749	2026-11-28 14:54:40.181749
317	3	2026-11-10	\N	2026-11-28 14:55:45.519139	2026-11-28 14:55:45.519139
318	4	2026-11-10	\N	2026-11-28 15:08:07.82004	2026-11-28 15:08:07.82004
319	4	2026-11-11	\N	2026-11-28 15:10:54.382084	2026-11-28 15:10:54.382084
320	3	2026-11-11	\N	2026-11-28 15:14:51.424176	2026-11-28 15:14:51.424176
321	4	2026-11-12	\N	2026-11-29 04:28:10.991906	2026-11-29 04:28:10.991906
322	3	2026-11-12	\N	2026-11-29 04:30:52.723778	2026-11-29 04:30:52.723778
323	4	2026-11-13	\N	2026-11-29 04:35:45.824554	2026-11-29 04:35:45.824554
324	3	2026-11-13	\N	2026-11-29 04:38:21.847225	2026-11-29 04:38:21.847225
325	4	2026-11-14	\N	2026-11-29 04:42:57.608965	2026-11-29 04:42:57.608965
326	3	2026-11-14	\N	2026-11-29 04:50:21.601284	2026-11-29 04:50:21.601284
327	4	2026-11-15	\N	2026-11-29 07:01:50.098657	2026-11-29 07:01:50.098657
328	3	2026-11-15	\N	2026-11-29 07:05:43.039573	2026-11-29 07:05:43.039573
329	3	2026-11-17	\N	2026-11-29 10:12:45.619251	2026-11-29 10:12:45.619251
330	4	2026-11-17	\N	2026-11-29 10:17:12.414342	2026-11-29 10:17:12.414342
331	4	2026-11-18	\N	2026-11-29 10:20:15.60052	2026-11-29 10:20:15.60052
332	3	2026-11-18	\N	2026-11-29 10:22:31.645614	2026-11-29 10:22:31.645614
333	4	2026-11-19	\N	2026-11-29 10:25:09.23291	2026-11-29 10:25:09.23291
334	3	2026-11-19	\N	2026-11-29 10:27:45.594367	2026-11-29 10:27:45.594367
335	4	2026-11-20	\N	2026-11-29 10:30:01.338442	2026-11-29 10:30:01.338442
336	3	2026-11-20	\N	2026-11-29 10:33:15.680637	2026-11-29 10:33:15.680637
337	4	2026-11-21	\N	2026-11-29 10:36:45.192727	2026-11-29 10:36:45.192727
338	3	2026-11-21	\N	2026-11-29 10:38:52.210652	2026-11-29 10:38:52.210652
339	4	2026-11-22	\N	2026-11-29 10:41:05.894983	2026-11-29 10:41:05.894983
340	3	2026-11-22	\N	2026-11-29 10:43:36.055264	2026-11-29 10:43:36.055264
341	4	2026-11-24	\N	2026-11-29 10:46:08.426341	2026-11-29 10:46:08.426341
342	3	2026-11-24	\N	2026-11-29 10:50:55.175139	2026-11-29 10:50:55.175139
343	4	2026-11-25	\N	2026-11-29 10:54:14.203736	2026-11-29 10:54:14.203736
344	3	2026-11-25	\N	2026-11-29 10:57:49.613326	2026-11-29 10:57:49.613326
345	4	2026-11-26	\N	2026-11-29 11:01:10.951915	2026-11-29 11:01:10.951915
346	3	2026-11-26	\N	2026-11-29 11:04:46.109275	2026-11-29 11:04:46.109275
347	4	2026-11-27	\N	2026-11-29 11:16:21.509984	2026-11-29 11:16:21.509984
348	3	2026-11-27	\N	2026-11-29 11:19:57.252825	2026-11-29 11:19:57.252825
349	4	2026-11-28	\N	2026-11-29 11:23:38.943475	2026-11-29 11:23:38.943475
350	3	2026-11-28	\N	2026-11-29 11:27:18.448003	2026-11-29 11:27:18.448003
351	4	2026-11-29	\N	2026-11-29 14:31:50.465423	2026-11-29 14:31:50.465423
352	3	2026-11-29	\N	2026-11-29 14:35:27.827833	2026-11-29 14:35:27.827833
353	4	2026-12-01	\N	2026-12-02 09:04:29.173777	2026-12-02 09:04:29.173777
354	3	2026-12-01	\N	2026-12-02 09:10:06.527913	2026-12-02 09:10:06.527913
355	4	2026-12-02	\N	2026-12-03 07:47:01.049015	2026-12-03 07:47:01.049015
356	3	2026-12-02	\N	2026-12-03 07:52:09.338476	2026-12-03 07:52:09.338476
357	4	2026-12-03	\N	2026-12-04 04:35:47.926184	2026-12-04 04:35:47.926184
358	3	2026-12-03	\N	2026-12-04 04:40:52.033241	2026-12-04 04:40:52.033241
\.


--
-- Data for Name: treatment_products; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.treatment_products (id, "productId", "ratePerHa", unit, "treatmentId") FROM stdin;
175	416	0.40	л/га	77
176	430	0.10	л/га	77
104	422	1.50	л/га	51
105	421	0.50	л/га	51
106	416	2.50	л/га	44
107	418	1.50	л/га	44
108	417	2.00	л/га	43
109	420	2.00	л/га	45
177	422	3.50	л/га	78
178	385	1.00	л/га	79
179	402	0.40	л/га	79
180	407	1.50	л/га	79
117	421	0.50	л/га	50
118	424	1.70	л/га	50
119	425	1.20	л/га	52
120	427	0.80	л/га	52
121	428	1.20	л/га	53
181	402	0.40	л/га	80
182	403	0.20	л/га	80
183	402	0.40	л/га	81
184	403	0.20	л/га	81
185	362	0.20	л/га	82
186	438	5.00	л/га	83
128	399	10.00	кг/га	54
129	399	10.00	кг/га	55
130	399	10.00	кг/га	56
131	422	3.00	л/га	42
187	422	3.30	л/га	84
188	416	0.40	л/га	85
189	430	0.15	л/га	85
191	452	5.00	л/га	87
193	422	3.30	л/га	89
194	445	2.00	л/га	90
195	385	1.00	л/га	91
196	402	0.40	л/га	91
197	405	0.50	л/га	91
198	369	0.50	л/га	92
199	389	0.30	л/га	92
200	381	1.50	кг/га	92
201	397	0.50	л/га	92
203	405	0.50	л/га	94
204	430	0.15	л/га	95
205	440	0.05	л/га	95
208	405	0.66	л/га	97
209	431	1.00	л/га	97
155	402	0.40	л/га	46
156	381	2.00	кг/га	41
157	365	0.75	л/га	41
210	366	0.15	л/га	97
211	397	0.10	л/га	97
212	450	3.00	л/га	98
161	380	1.50	кг/га	47
162	402	0.40	л/га	47
163	403	0.20	л/га	47
164	365	0.30	л/га	49
217	453	0.75	кг/га	100
167	425	0.50	л/га	59
168	429	0.35	л/га	59
169	402	0.15	л/га	58
170	402	0.15	л/га	57
222	376	0.20	л/га	102
223	362	0.20	л/га	102
173	416	0.40	л/га	60
174	430	0.10	л/га	60
224	405	0.50	л/га	102
225	397	0.50	л/га	102
226	405	0.50	л/га	103
227	452	3.00	л/га	104
228	405	0.50	л/га	105
231	364	0.30	л/га	107
232	375	0.80	кг/га	107
233	397	0.50	л/га	107
234	405	0.50	л/га	107
235	417	2.00	л/га	108
236	447	0.50	л/га	108
237	357	0.66	л/га	109
238	368	0.50	л/га	109
239	440	0.10	л/га	110
240	430	0.15	л/га	110
241	402	0.15	л/га	111
242	362	0.20	л/га	111
244	418	1.50	л/га	113
245	416	2.00	л/га	113
254	417	1.00	л/га	117
255	447	0.10	л/га	117
256	453	0.15	л/га	117
257	432	1.00	л/га	118
258	357	0.50	л/га	118
259	425	1.50	л/га	119
260	442	2.00	л/га	119
261	440	0.15	л/га	120
262	430	0.15	л/га	120
263	375	0.80	кг/га	121
264	364	0.30	л/га	121
265	405	0.50	л/га	121
266	453	0.70	кг/га	122
267	387	0.02	кг/га	122
268	448	0.60	л/га	122
269	456	0.03	кг/га	123
270	425	1.00	л/га	123
271	427	0.80	л/га	123
272	440	0.20	л/га	124
273	430	0.15	л/га	124
282	425	1.00	л/га	126
283	427	0.80	л/га	126
284	439	0.60	л/га	126
285	456	0.03	кг/га	126
286	385	1.20	л/га	127
287	403	0.20	л/га	127
288	364	0.40	л/га	127
294	367	0.03	л/га	130
295	457	2.50	кг/га	130
296	458	0.30	л/га	130
297	459	0.50	л/га	131
298	421	0.50	л/га	131
299	402	0.30	л/га	132
300	448	0.50	л/га	132
301	413	0.30	кг/га	133
302	458	0.30	л/га	133
309	439	0.80	л/га	136
310	429	1.20	л/га	136
316	457	2.00	кг/га	139
317	405	0.50	л/га	139
318	458	0.30	л/га	139
319	419	2.00	л/га	140
322	445	2.00	л/га	142
329	387	0.02	кг/га	144
330	453	0.30	кг/га	144
331	458	0.30	л/га	144
332	445	2.00	л/га	145
333	438	5.00	л/га	146
337	437	0.35	л/га	148
338	385	1.20	л/га	148
339	404	0.20	л/га	148
340	384	2.50	кг/га	149
341	405	0.50	л/га	149
342	458	0.25	л/га	149
344	398	1.50	л/га	151
345	452	5.00	л/га	152
346	411	3.00	кг/га	153
347	369	1.00	л/га	154
348	376	0.40	л/га	154
349	405	0.50	л/га	154
350	458	0.25	л/га	154
356	398	1.50	л/га	158
357	376	0.40	л/га	159
358	369	1.00	л/га	159
359	458	0.25	л/га	159
360	453	0.40	кг/га	160
361	421	0.50	л/га	160
362	417	1.50	л/га	160
364	409	5.00	кг/га	162
365	402	0.30	л/га	163
366	357	0.50	л/га	163
367	455	0.66	л/га	163
368	458	0.30	л/га	163
369	410	5.00	кг/га	164
370	371	1.00	л/га	165
371	422	1.70	л/га	166
372	424	2.50	л/га	167
379	424	1.50	л/га	171
380	362	0.20	л/га	172
381	357	0.50	л/га	172
382	458	0.25	л/га	172
383	455	0.50	л/га	172
384	430	0.10	л/га	173
385	416	0.40	л/га	173
387	462	0.75	л/га	175
389	430	0.10	л/га	177
390	416	0.40	л/га	177
398	440	0.10	л/га	181
399	370	1.00	л/га	182
400	463	0.50	л/га	182
401	458	0.20	л/га	182
402	376	1.00	л/га	183
\.


--
-- Data for Name: treatments; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.treatments (id, culture, area, completed, "dueDate", "actualDate", "isTankMix", "hasCompatibilityIssues", "compatibilityWarnings", notes, "createdAt") FROM stdin;
41	груша	2.00	t	2026-04-19	2026-04-19	t	f	\N	Летние сорта, южный сад	2026-05-16 07:20:20.542355
42	другое	1.50	t	2026-04-15	2026-04-15	f	f	\N	Подготовка почвы пот посадку Капусты	2026-05-16 07:20:20.551186
43	морковь	1.50	t	2026-04-27	2026-04-27	f	f	\N	\N	2026-05-16 07:20:20.555292
44	свекла	1.50	t	2026-04-27	2026-04-27	t	f	\N	\N	2026-05-16 07:20:20.559816
45	другое	0.15	t	2026-04-29	2026-04-28	f	f	\N	Редиска	2026-05-16 07:20:20.56373
46	груша	3.00	t	2026-04-14	2026-04-14	f	f	\N	Беларусская поздняя	2026-05-16 07:20:20.56715
49	другое	0.15	t	2026-05-07	2026-05-07	f	f	\N	Редиска	2026-05-16 07:20:20.577504
52	свекла	1.50	t	2026-05-10	2026-05-10	t	f	\N	\N	2026-05-16 07:20:20.585876
53	морковь	1.50	t	2026-05-10	2026-05-09	f	f	\N	\N	2026-05-16 07:20:20.58848
55	черешня	5.00	t	2026-03-27	2026-03-27	f	f	\N	\N	2026-05-16 07:20:20.594721
56	слива	0.40	t	2026-03-28	2026-03-28	f	f	\N	\N	2026-05-16 07:20:20.598106
57	свекла	1.50	t	2026-05-12	2026-05-12	f	f	\N	\N	2026-05-16 07:20:20.601495
58	капуста	1.50	t	2026-05-12	2026-05-12	f	f	\N	\N	2026-05-16 07:20:20.604639
59	морковь	1.50	t	2026-05-12	2026-05-12	t	f	\N	\N	2026-05-16 07:20:20.60784
102	яблоко	12.00	t	2026-06-05	2026-06-14	t	f	Слишком много разных типов препаратов в смеси - возможна нестабильность	\N	2026-06-04 06:33:18.643258
90	лук	4.00	t	2026-05-26	2026-05-25	f	f	\N	\N	2026-05-26 09:13:09.234911
91	яблоко	4.00	t	2026-05-28	2026-05-27	t	f		\N	2026-05-27 06:34:00.242089
92	груша	16.00	t	2026-05-30	2026-05-31	t	f		\N	2026-05-27 08:21:36.171319
122	томаты	4.30	t	2026-06-25	2026-06-24	t	f		\N	2026-06-24 14:39:37.911378
54	груша	22.50	t	2026-03-22	2026-03-22	f	f	\N	\N	2026-05-16 07:20:20.591416
94	груша	12.00	t	2026-06-01	2026-05-31	f	f	\N	\N	2026-05-31 11:23:55.858656
95	лук	4.00	t	2026-06-03	2026-06-02	t	f		\N	2026-06-02 09:50:26.682609
47	груша	16.00	t	2026-05-02	2026-05-05	t	f	\N	Розовый бутон	2026-05-16 07:20:20.570458
51	лук	4.00	t	2026-04-27	2026-04-26	t	f	\N	\N	2026-05-16 07:20:20.583231
50	лук	4.00	t	2026-05-10	2026-05-09	t	f	\N	\N	2026-05-16 07:20:20.580641
60	лук	4.00	t	2026-05-13	2026-05-13	t	f	\N	\N	2026-05-16 07:20:20.611039
77	лук	4.00	t	2026-05-16	2026-05-16	t	f		\N	2026-05-16 14:14:44.050783
78	другое	2.00	t	2026-05-17	2026-05-17	f	f	\N	Потготовка почвы под томат	2026-05-17 09:14:07.169847
82	капуста	1.50	t	2026-05-21	2026-05-20	f	f	\N	\N	2026-05-20 05:01:30.623327
83	другое	2.00	t	2026-05-22	2026-05-21	f	f	\N	Подготовка почвы	2026-05-21 07:02:09.909801
84	другое	1.50	t	2026-05-22	2026-05-21	f	f	\N	\N	2026-05-21 09:10:34.744335
97	капуста	1.50	t	2026-06-03	2026-06-02	t	f		\N	2026-06-02 10:50:21.343252
85	лук	4.00	t	2026-05-21	2026-05-22	f	f	\N	\N	2026-05-21 12:59:36.671435
87	другое	4.00	t	2026-05-22	2026-05-22	f	f	\N	Подготовка почвы	2026-05-22 13:28:28.329041
80	слива	0.40	t	2026-05-20	2026-05-22	t	f		\N	2026-05-19 09:11:53.950051
81	черешня	3.50	t	2026-05-20	2026-05-22	t	f		\N	2026-05-19 09:16:03.125404
89	другое	2.00	t	2026-05-24	2026-05-23	f	f	\N	Подготовка почвы	2026-05-23 11:21:56.074223
79	яблоко	10.00	t	2026-05-18	2026-05-24	t	f		\N	2026-05-17 09:25:26.028316
98	свекла	1.50	t	2026-06-04	2026-06-03	f	f	\N	\N	2026-06-03 06:39:30.031793
100	картофель	6.66	t	2026-06-04	2026-06-03	f	f	\N	\N	2026-06-03 14:02:59.521432
104	другое	2.00	t	2026-06-06	2026-06-05	f	f	\N	Подготовка почвы под свеклу	2026-06-05 09:28:05.440613
103	лук	4.00	t	2026-06-06	2026-06-05	f	f	\N	\N	2026-06-05 06:29:22.419933
105	капуста	1.00	t	2026-06-06	2026-06-05	f	f	\N	\N	2026-06-05 13:48:21.528748
109	капуста	1.50	t	2026-06-10	2026-06-09	t	f		\N	2026-06-09 12:56:03.364984
108	морковь	1.00	t	2026-06-07	2026-06-07	t	f		\N	2026-06-06 13:53:43.86397
123	свекла	1.50	t	2026-06-27	2026-06-26	t	f		Поле в деревне	2026-06-26 08:18:05.65592
110	лук	4.00	t	2026-06-12	2026-06-11	t	f		\N	2026-06-11 11:00:23.111802
111	капуста	1.50	t	2026-06-13	2026-06-11	t	f		\N	2026-06-12 08:17:51.700824
124	лук	4.00	t	2026-06-28	2026-06-28	t	f		\N	2026-06-27 11:46:57.908175
117	морковь	1.50	t	2026-06-20	2026-06-18	t	f		\N	2026-06-19 13:17:54.533899
113	свекла	1.50	t	2026-06-19	2026-06-18	t	f		Поле в Деревне	2026-06-18 08:02:13.733904
107	груша	16.00	t	2026-06-07	2026-06-20	t	f	Слишком много разных типов препаратов в смеси - возможна нестабильность	\N	2026-06-06 13:50:08.092213
118	груша	2.00	t	2026-06-21	2026-06-20	t	f		По медянице в южном саду	2026-06-20 09:45:47.627443
119	свекла	1.50	t	2026-06-21	2026-06-20	t	f		\N	2026-06-20 09:51:04.520468
120	лук	4.00	t	2026-06-21	2026-06-20	t	f		\N	2026-06-20 11:01:39.699351
121	слива	0.40	t	2026-06-24	2026-06-23	t	f		\N	2026-06-23 14:58:11.625132
131	лук	4.00	t	2026-07-03	2026-07-01	t	f		\N	2026-07-02 08:24:31.117633
130	томаты	4.30	t	2026-07-03	2026-06-30	t	f		\N	2026-07-02 08:22:13.652028
132	капуста	1.50	t	2026-07-03	2026-06-26	t	f		\N	2026-07-02 08:38:01.13439
142	свекла	1.50	t	2026-07-10	2026-07-09	f	f	\N	\N	2026-07-09 08:00:19.310454
144	томаты	4.50	t	2026-07-11	2026-07-10	t	f		\N	2026-07-10 11:03:15.449609
139	лук	4.00	t	2026-07-05	2026-07-04	t	f		\N	2026-07-04 09:55:05.09284
136	морковь	1.00	t	2026-07-03	2026-07-02	t	f		сев-зап. поле	2026-07-02 11:12:46.382886
126	свекла	1.50	t	2026-07-03	2026-07-08	t	f		поле в деревне  (Смыло дождем)	2026-07-02 07:46:30.986832
133	капуста	1.00	t	2026-07-03	2026-07-04	t	f		Поздняя	2026-07-02 09:03:17.695259
140	капуста	1.00	t	2026-07-06	2026-07-08	f	f	\N	поздняя	2026-07-05 07:20:18.626974
127	яблоко	12.00	t	2026-07-03	2026-07-12	t	f		\N	2026-07-02 08:01:35.680247
146	другое	2.00	t	2026-07-13	2026-07-12	f	f	\N	Восточное поле	2026-07-12 09:08:44.390612
149	лук	4.00	t	2026-07-26	2026-07-25	t	f		\N	2026-07-25 11:29:17.832267
148	груша	16.00	t	2026-07-26	2026-07-20	t	f		\N	2026-07-25 11:27:38.173512
153	лук	4.00	t	2026-08-01	2026-07-31	f	f	\N	\N	2026-07-31 09:04:36.545883
152	другое	4.00	t	2026-07-31	2026-07-30	f	f	\N	Подготовка поля под ЛУК	2026-07-30 13:32:24.603807
151	свекла	1.50	t	2026-07-27	2026-07-26	f	f	\N	\N	2026-07-26 09:38:25.413321
159	свекла	1.50	t	2026-08-05	2026-08-05	t	f		\N	2026-08-05 06:37:04.179517
158	свекла	1.50	t	2026-08-05	2026-08-08	f	f	\N	\N	2026-08-04 09:46:19.551093
154	лук	4.00	t	2026-08-03	2026-08-08	t	f		\N	2026-08-02 08:38:44.382464
160	морковь	1.00	t	2026-08-09	2026-08-11	t	f		\N	2026-08-08 13:47:02.72612
162	груша	2.00	t	2026-08-12	2026-08-12	f	f	\N	Южный сад	2026-08-11 13:20:09.393263
163	капуста	1.50	t	2026-08-15	2026-08-14	t	f		\N	2026-08-14 11:54:05.842403
145	морковь	1.00	t	2026-07-13	2026-07-12	f	f	\N	Болото	2026-07-12 08:10:39.923855
166	лук	2.20	t	2026-08-21	2026-08-21	f	f	\N	Озимый	2026-08-22 07:56:00.883904
165	свекла	1.50	t	2026-08-16	2026-08-23	f	f	\N	\N	2026-08-15 06:13:21.259762
167	лук	2.00	t	2026-08-23	2026-08-23	f	f	\N	Половина поля	2026-08-23 11:38:59.826892
164	капуста	1.50	t	2026-08-15	2026-08-26	f	f	\N	\N	2026-08-14 11:56:57.370929
172	капуста	1.50	t	2026-08-28	2026-08-27	t	f		\N	2026-08-27 10:45:52.634843
171	лук	2.20	t	2026-08-28	2026-08-27	f	f	\N	\N	2026-08-25 13:31:53.38518
175	томаты	4.30	t	2026-09-06	2026-09-05	t	f	\N	\N	2026-09-05 05:05:42.895152
173	лук	2.20	t	2026-08-31	2026-09-10	t	f		\N	2026-08-28 04:59:29.918133
177	лук	2.20	t	2026-09-26	2026-09-25	t	f		\N	2026-09-25 08:44:43.979794
181	лук	2.20	t	2026-09-28	2026-09-27	f	f	\N	\N	2026-09-27 09:08:23.612548
182	лук	2.20	t	2026-09-30	2026-09-29	t	f		\N	2026-09-29 09:05:30.197171
183	яблоко	2.00	f	2027-12-08	\N	f	f	\N	\N	2026-12-03 09:02:26.932841
\.


--
-- Data for Name: vehicles; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.vehicles (id, name, type, model, year, vin, "insuranceDate", "roadLegalUntil", notes, "createdAt", "updatedAt") FROM stdin;
1	ГАЗ КУПАВА [AA 6343-3]	грузовой автомобиль	ГАЗ 3309 370031 "КУПАВА"	2006	Y3H47380060039306	2026-12-10	2025-08-23	\N	2026-05-16 04:58:20.724115	2026-05-16 04:58:20.724115
3	ГАЗ 3309 [EC 9281]	грузовой автомобиль	ГАЗ 3309	2004	XTH33090040864227	2026-09-23	2024-10-09	\N	2026-05-16 04:58:20.735516	2026-05-16 04:58:20.735516
5	ГАЗ 377030 [AA 2656-3]	грузовой автомобиль	ГАЗ 377030	2005	X9437703050005023	2026-12-27	2025-03-10	\N	2026-05-16 04:58:20.745016	2026-05-16 04:58:20.745016
6	ГАЗ 377030 [AA 2655-3]	грузовой автомобиль	ГАЗ 377030	2005	33090050888278	2026-12-27	2025-04-25	\N	2026-05-16 04:58:20.750087	2026-05-16 04:58:20.750087
8	МТЗ 82.1 [ГТ 0495]	трактор	Беларус 82.1	2008	80883383	2025-08-28	2024-04-01	\N	2026-05-16 04:58:20.759339	2026-05-16 04:58:20.759339
11	МТЗ 80 [ГТ 9211]	трактор	Беларус 80	1990	715251	\N	2008-01-01	\N	2026-05-16 04:58:20.773114	2026-05-16 04:58:20.773114
12	МТЗ 80 [ГТ 9230]	трактор	Беларус 80	1993	899915	\N	2008-01-01	\N	2026-05-16 04:58:20.777294	2026-05-16 04:58:20.777294
13	МТЗ 82 [EA 4076]	трактор	Беларус 82.1	2002	08060246	2026-01-20	2024-01-04	\N	2026-05-16 04:58:20.781236	2026-05-16 04:58:20.781236
15	ПСЕ-Ф [EK-3 1510]	прицеп	ПСЕ-Ф 12.56	1996	075911	2026-03-05	2025-04-01	\N	2026-05-19 09:46:07.880496	2026-05-19 09:46:07.880496
14	ПСТ-6 [EA-3 7017]	прицеп	ПСТ-6	2006	22	\N	2019-08-21	\N	2026-05-19 09:43:47.82045	2026-05-19 09:46:44.661071
20	Опрыскиватель навесной Jacto 600	сельхозорудие	Jacto Falcon Vortex	\N	\N	\N	\N	\N	2026-05-19 09:57:59.064108	2026-09-19 08:33:38.843279
21	Опрыскиватель садовый Jacto 2000	сельхозорудие	Jacto	\N	\N	\N	\N	\N	2026-05-19 09:59:57.544302	2026-09-19 08:33:44.821338
17	ПСЕ-Ф [EK-3 2945]	прицеп	ПСЕ-Ф-12.55	1992	056297	2026-12-10	2025-04-01	\N	2026-05-19 09:51:11.726616	2026-11-29 07:08:50.897804
9	МТЗ 1221 [EA 4873]	трактор	Беларус 1221B	2005	12015540	2027-10-10	2024-04-01	\N	2026-05-16 04:58:20.764334	2026-11-29 07:10:22.367382
18	2ПСТ-5 [EA 6366]	прицеп	2ПСТ-5	2006	174	2027-03-05	2019-08-21	\N	2026-05-19 09:53:01.584017	2026-11-29 07:10:59.83067
10	Амкадор [EB-3 8139]	другая техника	Амкадор 332С4	2011	110789	2027-03-05	2026-08-01	\N	2026-05-16 04:58:20.769027	2026-11-29 07:11:47.806388
16	ПСТ-9 [EA 1205]	прицеп	ПСТ-9	2006	124	2027-10-26	2025-04-01	\N	2026-05-19 09:49:22.566993	2026-11-29 07:12:39.618993
7	МТЗ 82.1 [EA 5618]	трактор	Беларус 82.1	2003	08086165	2027-10-10	2024-04-01	\N	2026-05-16 04:58:20.754694	2026-11-29 07:13:30.811039
19	ПСЕ-Ф [5687 EA]	прицеп	ПСЕ-Ф-12.5 Б	1995	074133	2026-12-10	2018-06-12	\N	2026-05-19 09:54:37.965672	2026-11-29 07:14:07.204664
2	МАЗ КУПАВА [AB 1265-3]	грузовой автомобиль	МАЗ 437041 281 КУПАВА 478800	\N	Y3M43704170005527	2027-10-19	2025-12-06	\N	2026-05-16 04:58:20.730412	2026-11-29 07:15:28.68696
4	ГАЗ Самосвал [AK 6436-3]	грузовой автомобиль	ГАЗ САЗ 35071	2005	X3E35071050001767	2027-09-21	2024-08-02	\N	2026-05-16 04:58:20.740212	2026-11-29 07:16:11.077654
\.


--
-- Name: clients_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.clients_id_seq', 16, true);


--
-- Name: equipment_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.equipment_id_seq', 26, true);


--
-- Name: inventory_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.inventory_id_seq', 463, true);


--
-- Name: inventory_transactions_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.inventory_transactions_id_seq', 510, true);


--
-- Name: maintenance_records_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.maintenance_records_id_seq', 13, true);


--
-- Name: products_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.products_id_seq', 19, true);


--
-- Name: shipment_items_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.shipment_items_id_seq', 3229, true);


--
-- Name: shipments_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.shipments_id_seq', 358, true);


--
-- Name: treatment_products_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.treatment_products_id_seq', 403, true);


--
-- Name: treatments_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.treatments_id_seq', 184, true);


--
-- Name: vehicles_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.vehicles_id_seq', 21, true);


--
-- Name: equipment PK_0722e1b9d6eb19f5874c1678740; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.equipment
    ADD CONSTRAINT "PK_0722e1b9d6eb19f5874c1678740" PRIMARY KEY (id);


--
-- Name: products PK_0806c755e0aca124e67c0cf6d7d; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.products
    ADD CONSTRAINT "PK_0806c755e0aca124e67c0cf6d7d" PRIMARY KEY (id);


--
-- Name: treatments PK_133f26d52c70b9fa3c2dbb3c89e; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.treatments
    ADD CONSTRAINT "PK_133f26d52c70b9fa3c2dbb3c89e" PRIMARY KEY (id);


--
-- Name: vehicles PK_18d8646b59304dce4af3a9e35b6; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.vehicles
    ADD CONSTRAINT "PK_18d8646b59304dce4af3a9e35b6" PRIMARY KEY (id);


--
-- Name: maintenance_records PK_287b838a22e8c8804262ccdb6a1; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.maintenance_records
    ADD CONSTRAINT "PK_287b838a22e8c8804262ccdb6a1" PRIMARY KEY (id);


--
-- Name: shipments PK_6deda4532ac542a93eab214b564; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.shipments
    ADD CONSTRAINT "PK_6deda4532ac542a93eab214b564" PRIMARY KEY (id);


--
-- Name: shipment_items PK_7dfc873be1417190f0e5e001dd3; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.shipment_items
    ADD CONSTRAINT "PK_7dfc873be1417190f0e5e001dd3" PRIMARY KEY (id);


--
-- Name: inventory PK_82aa5da437c5bbfb80703b08309; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.inventory
    ADD CONSTRAINT "PK_82aa5da437c5bbfb80703b08309" PRIMARY KEY (id);


--
-- Name: inventory_transactions PK_9b7144851f08f9eededde7edd42; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.inventory_transactions
    ADD CONSTRAINT "PK_9b7144851f08f9eededde7edd42" PRIMARY KEY (id);


--
-- Name: treatment_products PK_dc1a4a361890da5792c3db95250; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.treatment_products
    ADD CONSTRAINT "PK_dc1a4a361890da5792c3db95250" PRIMARY KEY (id);


--
-- Name: clients PK_f1ab7cf3a5714dbc6bb4e1c28a4; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.clients
    ADD CONSTRAINT "PK_f1ab7cf3a5714dbc6bb4e1c28a4" PRIMARY KEY (id);


--
-- Name: maintenance_records FK_1190e448dca1a6a2982600f0bb9; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.maintenance_records
    ADD CONSTRAINT "FK_1190e448dca1a6a2982600f0bb9" FOREIGN KEY ("vehicleId") REFERENCES public.vehicles(id) ON DELETE CASCADE;


--
-- Name: treatment_products FK_11dc10dbd67685bd5c2fc09994a; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.treatment_products
    ADD CONSTRAINT "FK_11dc10dbd67685bd5c2fc09994a" FOREIGN KEY ("treatmentId") REFERENCES public.treatments(id) ON DELETE CASCADE;


--
-- Name: shipment_items FK_4adc7d31b2e34803fb8b0d7ec7f; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.shipment_items
    ADD CONSTRAINT "FK_4adc7d31b2e34803fb8b0d7ec7f" FOREIGN KEY ("productId") REFERENCES public.products(id);


--
-- Name: treatment_products FK_78b61248c8eecc09107d82c2264; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.treatment_products
    ADD CONSTRAINT "FK_78b61248c8eecc09107d82c2264" FOREIGN KEY ("productId") REFERENCES public.inventory(id);


--
-- Name: shipments FK_ac32e989bba954a3ab561f2467e; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.shipments
    ADD CONSTRAINT "FK_ac32e989bba954a3ab561f2467e" FOREIGN KEY ("clientId") REFERENCES public.clients(id);


--
-- Name: shipment_items FK_eeef177e88218449410bbb3af44; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.shipment_items
    ADD CONSTRAINT "FK_eeef177e88218449410bbb3af44" FOREIGN KEY ("shipmentId") REFERENCES public.shipments(id) ON DELETE CASCADE;


--
-- Name: inventory_transactions FK_f21250669a9728997c6d8f6f5da; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.inventory_transactions
    ADD CONSTRAINT "FK_f21250669a9728997c6d8f6f5da" FOREIGN KEY ("productId") REFERENCES public.inventory(id) ON DELETE CASCADE;


--
-- PostgreSQL database dump complete
--

\unrestrict 84eindznOpyVv8pyVpybSNKSzu1qskEtK4JFfq9g3USUkBzfp4BwBiayaZmK2bV

