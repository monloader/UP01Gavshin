--
-- PostgreSQL database dump
--

\restrict m0WzkDrTqov0ZC8MPwDRQsdFHabVTO5hrq2XGiTyeY1Dr2qK5Lmbe6nJYVwA48h

-- Dumped from database version 18.6
-- Dumped by pg_dump version 18.6

-- Started on 2026-12-06 02:23:51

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

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- TOC entry 224 (class 1259 OID 17518)
-- Name: categories; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.categories (
    id integer NOT NULL,
    name character varying(25) NOT NULL
);


ALTER TABLE public.categories OWNER TO postgres;

--
-- TOC entry 223 (class 1259 OID 17517)
-- Name: categories_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.categories_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.categories_id_seq OWNER TO postgres;

--
-- TOC entry 5142 (class 0 OID 0)
-- Dependencies: 223
-- Name: categories_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.categories_id_seq OWNED BY public.categories.id;


--
-- TOC entry 228 (class 1259 OID 17544)
-- Name: developers; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.developers (
    id integer NOT NULL,
    name character varying(50) NOT NULL
);


ALTER TABLE public.developers OWNER TO postgres;

--
-- TOC entry 227 (class 1259 OID 17543)
-- Name: developers_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.developers_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.developers_id_seq OWNER TO postgres;

--
-- TOC entry 5143 (class 0 OID 0)
-- Dependencies: 227
-- Name: developers_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.developers_id_seq OWNED BY public.developers.id;


--
-- TOC entry 238 (class 1259 OID 17642)
-- Name: orderitems; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.orderitems (
    id integer NOT NULL,
    "order" integer NOT NULL,
    product integer NOT NULL,
    size integer NOT NULL,
    quantity integer NOT NULL,
    price numeric(10,2) NOT NULL,
    CONSTRAINT orderitems_price_check CHECK ((price >= (0)::numeric)),
    CONSTRAINT orderitems_quantity_check CHECK ((quantity > 0))
);


ALTER TABLE public.orderitems OWNER TO postgres;

--
-- TOC entry 237 (class 1259 OID 17641)
-- Name: orderitems_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.orderitems_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.orderitems_id_seq OWNER TO postgres;

--
-- TOC entry 5144 (class 0 OID 0)
-- Dependencies: 237
-- Name: orderitems_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.orderitems_id_seq OWNED BY public.orderitems.id;


--
-- TOC entry 236 (class 1259 OID 17624)
-- Name: orders; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.orders (
    id integer NOT NULL,
    number integer NOT NULL,
    date date NOT NULL,
    "user" integer NOT NULL
);


ALTER TABLE public.orders OWNER TO postgres;

--
-- TOC entry 235 (class 1259 OID 17623)
-- Name: orders_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.orders_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.orders_id_seq OWNER TO postgres;

--
-- TOC entry 5145 (class 0 OID 0)
-- Dependencies: 235
-- Name: orders_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.orders_id_seq OWNED BY public.orders.id;


--
-- TOC entry 232 (class 1259 OID 17566)
-- Name: products; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.products (
    id integer NOT NULL,
    subcategory integer NOT NULL,
    image character varying(50) NOT NULL,
    product character varying(150) NOT NULL,
    developer integer NOT NULL,
    description character varying NOT NULL,
    compound character varying NOT NULL,
    price numeric(10,2) NOT NULL,
    CONSTRAINT products_price_check CHECK ((price >= (0)::numeric))
);


ALTER TABLE public.products OWNER TO postgres;

--
-- TOC entry 231 (class 1259 OID 17565)
-- Name: products_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.products_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.products_id_seq OWNER TO postgres;

--
-- TOC entry 5146 (class 0 OID 0)
-- Dependencies: 231
-- Name: products_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.products_id_seq OWNED BY public.products.id;


--
-- TOC entry 220 (class 1259 OID 17489)
-- Name: roles; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.roles (
    id integer NOT NULL,
    name character varying(50) NOT NULL
);


ALTER TABLE public.roles OWNER TO postgres;

--
-- TOC entry 219 (class 1259 OID 17488)
-- Name: roles_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.roles_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.roles_id_seq OWNER TO postgres;

--
-- TOC entry 5147 (class 0 OID 0)
-- Dependencies: 219
-- Name: roles_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.roles_id_seq OWNED BY public.roles.id;


--
-- TOC entry 230 (class 1259 OID 17555)
-- Name: sizes; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.sizes (
    id integer NOT NULL,
    size numeric(4,1) NOT NULL
);


ALTER TABLE public.sizes OWNER TO postgres;

--
-- TOC entry 229 (class 1259 OID 17554)
-- Name: sizes_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.sizes_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.sizes_id_seq OWNER TO postgres;

--
-- TOC entry 5148 (class 0 OID 0)
-- Dependencies: 229
-- Name: sizes_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.sizes_id_seq OWNED BY public.sizes.id;


--
-- TOC entry 234 (class 1259 OID 17594)
-- Name: stocks; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.stocks (
    id integer NOT NULL,
    product integer NOT NULL,
    developer integer NOT NULL,
    size integer NOT NULL,
    quantity_available integer NOT NULL,
    CONSTRAINT stocks_quantity_check CHECK ((quantity_available >= 0))
);


ALTER TABLE public.stocks OWNER TO postgres;

--
-- TOC entry 233 (class 1259 OID 17593)
-- Name: stocks_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.stocks_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.stocks_id_seq OWNER TO postgres;

--
-- TOC entry 5149 (class 0 OID 0)
-- Dependencies: 233
-- Name: stocks_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.stocks_id_seq OWNED BY public.stocks.id;


--
-- TOC entry 226 (class 1259 OID 17529)
-- Name: subcategories; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.subcategories (
    id integer NOT NULL,
    category integer NOT NULL,
    name character varying(50) NOT NULL
);


ALTER TABLE public.subcategories OWNER TO postgres;

--
-- TOC entry 225 (class 1259 OID 17528)
-- Name: subcategories_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.subcategories_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.subcategories_id_seq OWNER TO postgres;

--
-- TOC entry 5150 (class 0 OID 0)
-- Dependencies: 225
-- Name: subcategories_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.subcategories_id_seq OWNED BY public.subcategories.id;


--
-- TOC entry 222 (class 1259 OID 17500)
-- Name: users; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.users (
    id integer NOT NULL,
    fio character varying(100) NOT NULL,
    login character varying(50) NOT NULL,
    role integer NOT NULL
);


ALTER TABLE public.users OWNER TO postgres;

--
-- TOC entry 221 (class 1259 OID 17499)
-- Name: users_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.users_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.users_id_seq OWNER TO postgres;

--
-- TOC entry 5151 (class 0 OID 0)
-- Dependencies: 221
-- Name: users_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.users_id_seq OWNED BY public.users.id;


--
-- TOC entry 4903 (class 2604 OID 17521)
-- Name: categories id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.categories ALTER COLUMN id SET DEFAULT nextval('public.categories_id_seq'::regclass);


--
-- TOC entry 4905 (class 2604 OID 17547)
-- Name: developers id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.developers ALTER COLUMN id SET DEFAULT nextval('public.developers_id_seq'::regclass);


--
-- TOC entry 4910 (class 2604 OID 17645)
-- Name: orderitems id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.orderitems ALTER COLUMN id SET DEFAULT nextval('public.orderitems_id_seq'::regclass);


--
-- TOC entry 4909 (class 2604 OID 17627)
-- Name: orders id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.orders ALTER COLUMN id SET DEFAULT nextval('public.orders_id_seq'::regclass);


--
-- TOC entry 4907 (class 2604 OID 17569)
-- Name: products id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.products ALTER COLUMN id SET DEFAULT nextval('public.products_id_seq'::regclass);


--
-- TOC entry 4901 (class 2604 OID 17492)
-- Name: roles id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.roles ALTER COLUMN id SET DEFAULT nextval('public.roles_id_seq'::regclass);


--
-- TOC entry 4906 (class 2604 OID 17558)
-- Name: sizes id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.sizes ALTER COLUMN id SET DEFAULT nextval('public.sizes_id_seq'::regclass);


--
-- TOC entry 4908 (class 2604 OID 17597)
-- Name: stocks id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.stocks ALTER COLUMN id SET DEFAULT nextval('public.stocks_id_seq'::regclass);


--
-- TOC entry 4904 (class 2604 OID 17532)
-- Name: subcategories id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.subcategories ALTER COLUMN id SET DEFAULT nextval('public.subcategories_id_seq'::regclass);


--
-- TOC entry 4902 (class 2604 OID 17503)
-- Name: users id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.users ALTER COLUMN id SET DEFAULT nextval('public.users_id_seq'::regclass);


--
-- TOC entry 5122 (class 0 OID 17518)
-- Dependencies: 224
-- Data for Name: categories; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.categories (id, name) VALUES (1, 'Детская обувь');
INSERT INTO public.categories (id, name) VALUES (2, 'Женская обувь');
INSERT INTO public.categories (id, name) VALUES (3, 'Мужская обувь');


--
-- TOC entry 5126 (class 0 OID 17544)
-- Dependencies: 228
-- Data for Name: developers; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.developers (id, name) VALUES (1, 'Малыш-Спорт');
INSERT INTO public.developers (id, name) VALUES (2, 'Топ-Топ');
INSERT INTO public.developers (id, name) VALUES (3, 'Лапушка');
INSERT INTO public.developers (id, name) VALUES (4, 'Тёплые ножки');
INSERT INTO public.developers (id, name) VALUES (5, 'Северята');
INSERT INTO public.developers (id, name) VALUES (6, 'Весна');
INSERT INTO public.developers (id, name) VALUES (7, 'Здоровый шаг');
INSERT INTO public.developers (id, name) VALUES (8, 'Карапуз');
INSERT INTO public.developers (id, name) VALUES (9, 'Маленький франт');
INSERT INTO public.developers (id, name) VALUES (10, 'Барбари');
INSERT INTO public.developers (id, name) VALUES (11, 'Твой комфорт');
INSERT INTO public.developers (id, name) VALUES (12, 'Стиль и комфорт');
INSERT INTO public.developers (id, name) VALUES (13, 'Кожевенные традиции');
INSERT INTO public.developers (id, name) VALUES (14, 'Модный силуэт');
INSERT INTO public.developers (id, name) VALUES (15, 'Азимут');
INSERT INTO public.developers (id, name) VALUES (16, 'Берестов');


--
-- TOC entry 5136 (class 0 OID 17642)
-- Dependencies: 238
-- Data for Name: orderitems; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.orderitems (id, "order", product, size, quantity, price) VALUES (1, 1, 1, 3, 1, 2190.00);
INSERT INTO public.orderitems (id, "order", product, size, quantity, price) VALUES (2, 7, 6, 1, 1, 4290.00);
INSERT INTO public.orderitems (id, "order", product, size, quantity, price) VALUES (3, 7, 1, 4, 2, 2190.00);
INSERT INTO public.orderitems (id, "order", product, size, quantity, price) VALUES (4, 1, 7, 5, 1, 2790.00);
INSERT INTO public.orderitems (id, "order", product, size, quantity, price) VALUES (5, 9, 5, 5, 2, 3190.00);
INSERT INTO public.orderitems (id, "order", product, size, quantity, price) VALUES (6, 9, 2, 16, 1, 2490.00);
INSERT INTO public.orderitems (id, "order", product, size, quantity, price) VALUES (7, 2, 10, 19, 1, 25000.00);
INSERT INTO public.orderitems (id, "order", product, size, quantity, price) VALUES (8, 10, 17, 19, 1, 12340.00);
INSERT INTO public.orderitems (id, "order", product, size, quantity, price) VALUES (9, 4, 21, 19, 1, 8765.00);
INSERT INTO public.orderitems (id, "order", product, size, quantity, price) VALUES (10, 2, 13, 23, 1, 7500.00);
INSERT INTO public.orderitems (id, "order", product, size, quantity, price) VALUES (11, 4, 17, 23, 1, 12340.00);
INSERT INTO public.orderitems (id, "order", product, size, quantity, price) VALUES (12, 4, 15, 23, 1, 7757.00);
INSERT INTO public.orderitems (id, "order", product, size, quantity, price) VALUES (13, 3, 12, 21, 1, 17000.00);
INSERT INTO public.orderitems (id, "order", product, size, quantity, price) VALUES (14, 3, 20, 21, 1, 8565.00);
INSERT INTO public.orderitems (id, "order", product, size, quantity, price) VALUES (15, 10, 16, 21, 1, 7130.00);
INSERT INTO public.orderitems (id, "order", product, size, quantity, price) VALUES (16, 3, 22, 18, 1, 7795.00);
INSERT INTO public.orderitems (id, "order", product, size, quantity, price) VALUES (17, 10, 21, 18, 2, 8765.00);
INSERT INTO public.orderitems (id, "order", product, size, quantity, price) VALUES (18, 10, 18, 18, 1, 7550.00);
INSERT INTO public.orderitems (id, "order", product, size, quantity, price) VALUES (19, 7, 8, 11, 1, 1690.00);
INSERT INTO public.orderitems (id, "order", product, size, quantity, price) VALUES (20, 4, 16, 25, 1, 7130.00);
INSERT INTO public.orderitems (id, "order", product, size, quantity, price) VALUES (21, 4, 11, 25, 1, 15000.00);
INSERT INTO public.orderitems (id, "order", product, size, quantity, price) VALUES (22, 5, 24, 25, 1, 7890.00);
INSERT INTO public.orderitems (id, "order", product, size, quantity, price) VALUES (23, 6, 30, 31, 1, 14567.00);
INSERT INTO public.orderitems (id, "order", product, size, quantity, price) VALUES (24, 6, 31, 29, 1, 15670.00);
INSERT INTO public.orderitems (id, "order", product, size, quantity, price) VALUES (25, 5, 25, 29, 1, 9567.00);
INSERT INTO public.orderitems (id, "order", product, size, quantity, price) VALUES (26, 5, 29, 29, 1, 21500.00);
INSERT INTO public.orderitems (id, "order", product, size, quantity, price) VALUES (27, 6, 26, 27, 1, 24569.00);
INSERT INTO public.orderitems (id, "order", product, size, quantity, price) VALUES (28, 8, 24, 27, 3, 7890.00);
INSERT INTO public.orderitems (id, "order", product, size, quantity, price) VALUES (29, 8, 23, 33, 2, 6550.00);
INSERT INTO public.orderitems (id, "order", product, size, quantity, price) VALUES (30, 8, 28, 34, 1, 25625.00);
INSERT INTO public.orderitems (id, "order", product, size, quantity, price) VALUES (31, 11, 3, 2, 1, 1492.50);
INSERT INTO public.orderitems (id, "order", product, size, quantity, price) VALUES (32, 12, 6, 1, 3, 3217.50);
INSERT INTO public.orderitems (id, "order", product, size, quantity, price) VALUES (33, 13, 3, 2, 1, 1492.50);
INSERT INTO public.orderitems (id, "order", product, size, quantity, price) VALUES (34, 14, 3, 2, 1, 1492.50);
INSERT INTO public.orderitems (id, "order", product, size, quantity, price) VALUES (36, 15, 19, 18, 1, 7087.50);
INSERT INTO public.orderitems (id, "order", product, size, quantity, price) VALUES (38, 16, 1, 3, 2, 1642.50);
INSERT INTO public.orderitems (id, "order", product, size, quantity, price) VALUES (41, 18, 2, 17, 1, 1867.50);


--
-- TOC entry 5134 (class 0 OID 17624)
-- Dependencies: 236
-- Data for Name: orders; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.orders (id, number, date, "user") VALUES (1, 1, '2026-04-02', 4);
INSERT INTO public.orders (id, number, date, "user") VALUES (2, 2, '2026-04-05', 17);
INSERT INTO public.orders (id, number, date, "user") VALUES (3, 3, '2026-04-08', 7);
INSERT INTO public.orders (id, number, date, "user") VALUES (4, 4, '2026-04-12', 15);
INSERT INTO public.orders (id, number, date, "user") VALUES (5, 5, '2026-04-18', 12);
INSERT INTO public.orders (id, number, date, "user") VALUES (6, 6, '2026-04-22', 9);
INSERT INTO public.orders (id, number, date, "user") VALUES (7, 7, '2026-04-25', 14);
INSERT INTO public.orders (id, number, date, "user") VALUES (8, 8, '2026-04-28', 20);
INSERT INTO public.orders (id, number, date, "user") VALUES (9, 9, '2026-05-05', 5);
INSERT INTO public.orders (id, number, date, "user") VALUES (10, 10, '2026-05-08', 17);
INSERT INTO public.orders (id, number, date, "user") VALUES (11, 11, '2026-12-04', 14);
INSERT INTO public.orders (id, number, date, "user") VALUES (12, 12, '2026-12-04', 14);
INSERT INTO public.orders (id, number, date, "user") VALUES (13, 13, '2026-12-04', 14);
INSERT INTO public.orders (id, number, date, "user") VALUES (14, 14, '2026-12-04', 14);
INSERT INTO public.orders (id, number, date, "user") VALUES (15, 15, '2026-11-05', 14);
INSERT INTO public.orders (id, number, date, "user") VALUES (16, 16, '2026-11-05', 14);
INSERT INTO public.orders (id, number, date, "user") VALUES (18, 17, '2026-12-06', 14);


--
-- TOC entry 5130 (class 0 OID 17566)
-- Dependencies: 232
-- Data for Name: products; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.products (id, subcategory, image, product, developer, description, compound, price) VALUES (1, 1, 'IMG_KS_195217.png', 'Кроссовки детские «Звёздочка» экокожа', 1, 'Кроссовки детские «Звёздочка» экокожа. Производитель: ООО «Малыш-Спорт», г. Смоленск', 'Верх — экокожа (полиуретан на хлопковой основе), подкладка — хлопок 100%, подошва — ПВХ', 2190.00);
INSERT INTO public.products (id, subcategory, image, product, developer, description, compound, price) VALUES (2, 1, 'IMG_KS_195213.png', 'Кроссовки детские «Гонщик» экокожа', 2, 'Кроссовки детские «Гонщик» экокожа. Производитель: Фабрика «Топ-Топ», г. Киров', 'Верх — экокожа (микрофибра), подкладка — текстиль сетчатый (полиэстер), подошва — термопластичная резина (ТЭП)', 2490.00);
INSERT INTO public.products (id, subcategory, image, product, developer, description, compound, price) VALUES (3, 1, 'IMG_KS_195222.png', 'Кроссовки детские «Радуга» экокожа перфорированная', 3, 'Кроссовки детские «Радуга» экокожа перфорированная. Производитель: ИП Смирнова Л.В. (бренд «Лапушка»), г. Вологда', 'Верх — экокожа перфорированная, вставки — нейлон, стелька — ортопедическая с латексной подушкой, подошва — ЭВА', 1990.00);
INSERT INTO public.products (id, subcategory, image, product, developer, description, compound, price) VALUES (4, 2, 'IMG_KB_185501.png', 'Сапожки детские «Снежинка» зимние на меху', 4, 'Сапожки детские «Снежинка» зимние на меху. Производитель: ООО «Тёплые ножки», г. Новосибирск', 'Верх — экокожа морозостойкая, утеплитель — искусственный мех (акрил 70%, полиэстер 30%), подкладка — флис, подошва — термоэластопласт (ТЭП)', 3490.00);
INSERT INTO public.products (id, subcategory, image, product, developer, description, compound, price) VALUES (5, 2, 'IMG_KB_164816.png', 'Сапожки детские «Медвежонок» демисезонные непромокаемые', 5, 'Сапожки детские «Медвежонок» демисезонные непромокаемые. Производитель: Компания «Северята», г. Архангельск', 'Верх — плащёвая ткань с водоотталкивающей пропиткой (полиэстер 100%), отделка — экокожа, подкладка — микрофибра, мембрана — AirTex, подошва — резина', 3190.00);
INSERT INTO public.products (id, subcategory, image, product, developer, description, compound, price) VALUES (6, 2, 'IMG_KB_164811.png', 'Сапожки детские «Принцесса» кожаные', 6, 'Сапожки детские «Принцесса» кожаные. Производитель: Мастерская «Весна», г. Тула', 'Верх — натуральная кожа (КРС), подкладка — шерсть натуральная (70%), байка (30%), стелька — войлочная, подошва — полиуретан', 4290.00);
INSERT INTO public.products (id, subcategory, image, product, developer, description, compound, price) VALUES (7, 3, 'IMG_KSd_195207.png', 'Сандалии детские «Пчёлка» ортопедические летние', 7, 'Сандалии детские «Пчёлка» ортопедические летние. Производитель: ООО «Здоровый шаг», г. Воронеж', 'Верх — нубук натуральный, подкладка — кожа растительного дубления, стелька — анатомическая с супинатором (латекс + пробка), подошва — каучук', 2790.00);
INSERT INTO public.products (id, subcategory, image, product, developer, description, compound, price) VALUES (8, 3, 'IMG_KSd_185508.png', 'Сандалии детские «Морячок» текстильные с фиксатором', 8, 'Сандалии детские «Морячок» текстильные с фиксатором. Производитель: ИП Кузнецов А.Д. (бренд «Карапуз»), г. Краснодар', 'Верх — джинсовая ткань (хлопок 100%), окантовка — искусственная кожа, подкладка — хлопок, подошва — ЭВА лёгкая', 1690.00);
INSERT INTO public.products (id, subcategory, image, product, developer, description, compound, price) VALUES (9, 4, 'IMG_KSho_185512.png', 'Туфли детские «Бантик» лаковые праздничные', 9, 'Туфли детские «Бантик» лаковые праздничные. Производитель: Дом обуви «Маленький франт», г. Москва', 'Верх — искусственная лаковая кожа (ПВХ), носок усиленный — термопластичный полиуретан, подкладка — кожа искусственная дышащая, стелька — анатомическая с амортизацией, подошва — полиуретан', 2390.00);
INSERT INTO public.products (id, subcategory, image, product, developer, description, compound, price) VALUES (10, 5, 'IMG_WB_170905.png', 'Сапоги зимние натуральная кожа', 10, 'Сапоги женские зимние, нескользящая, устойчивая подошва, натуральный мех. Производитель: Дом обуви «Барбари», г. Новороссийск ', 'Верх — натуральная кожа, подкладка — евромех, натуральный мех, текстильный утеплитель, подошва — резина', 25000.00);
INSERT INTO public.products (id, subcategory, image, product, developer, description, compound, price) VALUES (11, 5, 'IMG_WB_170859.png', 'Сапоги осенние натуральная кожа', 10, 'Сапоги женские демисезонные из высококачественной натуральной кожи. Производитель: Дом обуви «Барбари», г. Новороссийск ', 'Верх — натуральная кожа, подкладка — текстильный утеплитель, стелька — текстиль, подошва — ТПР', 15000.00);
INSERT INTO public.products (id, subcategory, image, product, developer, description, compound, price) VALUES (12, 5, 'IMG_WB_170906.png', 'Сапоги трубы демисезонные замшевые', 11, 'Сапоги женские демисезонные замшевые. Производитель: ОАО «Твой комфорт», г. Ярославль', 'Верх — натуральная замша, утепленные, тракторная подошва, стелька — байка, подошва — резина', 17000.00);
INSERT INTO public.products (id, subcategory, image, product, developer, description, compound, price) VALUES (13, 6, 'IMG_WSd_174332.png', 'Босоножки «Песчаный берег» коричневые', 12, 'Коричневая кожаная модель с открытым носком, боковой пряжкой и закрытым каблуком. Производитель: ИП «Стиль и комфорт», г. Санкт-Петербург', 'Верх — 100% козья кожа, подкладка — 100% кожа; подошва: 100% кожа', 7500.00);
INSERT INTO public.products (id, subcategory, image, product, developer, description, compound, price) VALUES (14, 6, 'IMG_WSd_185156.png', 'Женские босоножки «Черный кофе» со скульптурным каблуком', 13, 'Открытый носок и ремешок со сборной пряжкой, низкий каблук и резиновая подошва гарантируют комфорт. Производитель: ЗАО «Кожевенные традиции», г. Вятка', 'Верх — кожа собственного производств, подкладка — кожа; подошва: резина', 5600.00);
INSERT INTO public.products (id, subcategory, image, product, developer, description, compound, price) VALUES (15, 7, 'IMG_WSho_185202.png', 'Туфли женские натуральная кожа с металлическими вставками', 13, 'Стильные туфли для весеннего и летнего сезона. Производитель: ЗАО «Кожевенные традиции», г. Вятка', 'Верх — натуральная телячьей кожа, металлическая пряжка, подкладка и стелька— натуральная овечья кожа, подошва — резина', 7757.00);
INSERT INTO public.products (id, subcategory, image, product, developer, description, compound, price) VALUES (16, 6, 'IMG_WSd_185551.png', 'Босоножки женские «Летний бриз»', 14, 'Босоножки женские кожаные белые, регулируемый ремешок, закрытый каблук и кожаная подошва. Производитель: ООО «Модный силуэт», г. Кострома', 'Верх — натуральная кожа, подкладка — натуральная кожа, подошва — кожа', 7130.00);
INSERT INTO public.products (id, subcategory, image, product, developer, description, compound, price) VALUES (17, 7, 'IMG_WSho_174409.png', 'Демисезонные туфли натуральная кожа', 14, 'Комфортные лаконичные лодочки, классический дизайна с современными акцентами. Производитель: ООО «Модный силуэт», г. Кострома', 'Верх — натуральная овечья кожа, подкладка и стелька — натуральная овечья кожа, подошва — резина', 12340.00);
INSERT INTO public.products (id, subcategory, image, product, developer, description, compound, price) VALUES (18, 7, 'IMG_WSho_185545.png', 'Туфли классические лодочки натуральная кожа', 12, 'Модель из натуральной кожи, классический острый носок и изящная шпилька. Производитель: ИП «Стиль и комфорт», г. Санкт-Петербург', 'Верх — натуральная кожа, подкладка и стелька — натуральная кожа, подошва — тунит', 7550.00);
INSERT INTO public.products (id, subcategory, image, product, developer, description, compound, price) VALUES (19, 8, 'IMG_WS_174110.png', 'Кроссовки белые с оранжевым и красным', 2, 'Многослойный верх из кожи и текстиля. Производитель: Фабрика «Топ-Топ», г. Киров', 'Верх — 70% кожа, 30% текстиль, подкладка — текстиль, подошва — резина', 9450.00);
INSERT INTO public.products (id, subcategory, image, product, developer, description, compound, price) VALUES (20, 8, 'IMG_WS_185528.png', 'Кроссовки летние кожаные', 2, 'Уверенность на каждом шагу. Материал обеспечивает долговечность и комфорт при носке. Производитель: Фабрика «Топ-Топ», г. Киров', 'Верх — 87% кожа, 11% текстиль, 2% синтетика; подкладка: 100% текстиль; подошва: резина, пластик', 8565.00);
INSERT INTO public.products (id, subcategory, image, product, developer, description, compound, price) VALUES (21, 8, 'IMG_WS_185535.png', 'Кроссовки кожаные', 12, 'Кроссовки женские из натуральной кожи. Производитель: ИП «Стиль и комфорт», г. Санкт-Петербург', 'Верх — натуральная кожа, подкладка — кожа, подошва — полиуретан', 8765.00);
INSERT INTO public.products (id, subcategory, image, product, developer, description, compound, price) VALUES (22, 8, 'IMG_WS_185538.png', 'Кроссовки «Стиль и комфорт»', 12, 'Кроссовки женские из натуральной кожи и синтетических материалов, сетчатые вставки. Производитель: ИП «Стиль и комфорт», г. Санкт-Петербург', 'Верх — 70% кожа, 20% полиамид, 10% полиуретан; подкладка — текстиль, подошва — ТПУ', 7795.00);
INSERT INTO public.products (id, subcategory, image, product, developer, description, compound, price) VALUES (23, 9, 'IMG_MS_185531.png', 'Кроссовки для бега «Драйв»', 15, 'Сочетание стиля, комфорта и современных технологий. Производитель: Фабрика «Азимут», г. Санкт-Петербург', 'Верх —  сетка, подкладка — текстиль, подошва —  резина', 6550.00);
INSERT INTO public.products (id, subcategory, image, product, developer, description, compound, price) VALUES (24, 9, 'IMG_MS_185532.png', 'Кроссовки «Азимут Бег» ', 15, 'Универсальный выбор для повседневного использования. Производитель: Фабрика «Азимут», г. Санкт-Петербург', 'Верх — 6% кожа, 29% текстиль, 15% полимерные материалы; подкладка — 100% текстиль; подошва — полимерные материалы, резина', 7890.00);
INSERT INTO public.products (id, subcategory, image, product, developer, description, compound, price) VALUES (25, 9, 'IMG_MS_185533.png', 'Кроссовки', 2, 'Кроссовки для мужчин, идеальное сочетание стиля и комфорта. Производитель: Фабрика «Топ-Топ», г. Киров', 'Верх — 56% кожа, 29% текстиль, 15% полимерные материалы; подкладка — 100% текстиль; подошва — полимерные материалы, резина', 9567.00);
INSERT INTO public.products (id, subcategory, image, product, developer, description, compound, price) VALUES (26, 10, 'IMG_MSho_190514.png', 'Черные туфли в классическом стиле — база для деловых образов', 10, 'Модель выполнена из натуральной кожи, на резиновой подошве. Производитель: Дом обуви «Барбари», г. Новороссийск ', 'Верх — натуральная кожа, подкладка — текстиль, стелька — натуральная кожа, подошва — резина', 24569.00);
INSERT INTO public.products (id, subcategory, image, product, developer, description, compound, price) VALUES (27, 10, 'IMG_MSho_190518.png', 'Туфли мужские светлые классика демисезонные', 16, 'Туфли на низком каблуке кожаные', 'Верх — натуральная кожа, подкладка — текстиль, стелька — натуральная кожа, подошва — ТЭП', 10155.00);
INSERT INTO public.products (id, subcategory, image, product, developer, description, compound, price) VALUES (28, 10, 'IMG_MSho_191612.png', 'Туфли из натуральной кожи', 16, 'Модель выполнена из натуральной кожи, на резиновой подошве, поддеживает классический и деловой стиль образов. Производитель: Дом обуви «Берестов», г. Москва', 'Верх — натуральная кожа, подкладка — натуральная кожа, стелька — натуральная кожа, подошва — резина', 25625.00);
INSERT INTO public.products (id, subcategory, image, product, developer, description, compound, price) VALUES (29, 11, 'IMG_MB_174349.png', 'Ботинки мужские демисезонные', 10, 'Ботинки из натуральной кожи темно-коричневого и черного цвета на шнурках. Производитель: Дом обуви «Берестов», г. Москва', 'Верх — натуральная кожа, подкладка — текстиль, подошва — искусственный материал', 21500.00);
INSERT INTO public.products (id, subcategory, image, product, developer, description, compound, price) VALUES (30, 11, 'IMG_MB_191200.png', 'Ботинки черные из натуральной кожи', 13, 'Ботинки представляют баланс традиций и современности. Выполнены из натуральной кожи насыщенного черного цвета. Производитель: ЗАО «Кожевенные традиции», г. Вятка', 'Верх — натуральная кожа, подкладка — ворсин, стелька — ворсин, подошва — тунит', 14567.00);
INSERT INTO public.products (id, subcategory, image, product, developer, description, compound, price) VALUES (31, 11, 'IMG_MB_191205.png', 'Ботинки зимние классические', 10, 'Выбор на каждый день — натуральная кожа, натуральный мех. Производитель: Дом обуви «Барбари», г. Новороссийск ', 'Верх — натуральная кожа, подкладка — натуральный мех, стелька — натуральный мех, подошва — ТЭП', 15670.00);


--
-- TOC entry 5118 (class 0 OID 17489)
-- Dependencies: 220
-- Data for Name: roles; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.roles (id, name) VALUES (1, 'Администратор');
INSERT INTO public.roles (id, name) VALUES (2, 'Менеджер');
INSERT INTO public.roles (id, name) VALUES (3, 'Авторизованный пользователь');


--
-- TOC entry 5128 (class 0 OID 17555)
-- Dependencies: 230
-- Data for Name: sizes; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.sizes (id, size) VALUES (1, 18.0);
INSERT INTO public.sizes (id, size) VALUES (2, 19.0);
INSERT INTO public.sizes (id, size) VALUES (3, 20.0);
INSERT INTO public.sizes (id, size) VALUES (4, 21.0);
INSERT INTO public.sizes (id, size) VALUES (5, 22.0);
INSERT INTO public.sizes (id, size) VALUES (6, 23.0);
INSERT INTO public.sizes (id, size) VALUES (7, 24.0);
INSERT INTO public.sizes (id, size) VALUES (8, 25.0);
INSERT INTO public.sizes (id, size) VALUES (9, 26.0);
INSERT INTO public.sizes (id, size) VALUES (10, 27.0);
INSERT INTO public.sizes (id, size) VALUES (11, 28.0);
INSERT INTO public.sizes (id, size) VALUES (12, 29.0);
INSERT INTO public.sizes (id, size) VALUES (13, 30.0);
INSERT INTO public.sizes (id, size) VALUES (14, 31.0);
INSERT INTO public.sizes (id, size) VALUES (15, 32.0);
INSERT INTO public.sizes (id, size) VALUES (16, 33.0);
INSERT INTO public.sizes (id, size) VALUES (17, 34.0);
INSERT INTO public.sizes (id, size) VALUES (18, 35.0);
INSERT INTO public.sizes (id, size) VALUES (19, 36.0);
INSERT INTO public.sizes (id, size) VALUES (20, 36.5);
INSERT INTO public.sizes (id, size) VALUES (21, 37.0);
INSERT INTO public.sizes (id, size) VALUES (22, 37.5);
INSERT INTO public.sizes (id, size) VALUES (23, 38.0);
INSERT INTO public.sizes (id, size) VALUES (24, 38.5);
INSERT INTO public.sizes (id, size) VALUES (25, 39.0);
INSERT INTO public.sizes (id, size) VALUES (26, 39.5);
INSERT INTO public.sizes (id, size) VALUES (27, 40.0);
INSERT INTO public.sizes (id, size) VALUES (28, 40.5);
INSERT INTO public.sizes (id, size) VALUES (29, 41.0);
INSERT INTO public.sizes (id, size) VALUES (30, 41.5);
INSERT INTO public.sizes (id, size) VALUES (31, 42.0);
INSERT INTO public.sizes (id, size) VALUES (32, 42.5);
INSERT INTO public.sizes (id, size) VALUES (33, 43.0);
INSERT INTO public.sizes (id, size) VALUES (34, 44.0);
INSERT INTO public.sizes (id, size) VALUES (35, 45.0);


--
-- TOC entry 5132 (class 0 OID 17594)
-- Dependencies: 234
-- Data for Name: stocks; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.stocks (id, product, developer, size, quantity_available) VALUES (2, 3, 3, 3, 30);
INSERT INTO public.stocks (id, product, developer, size, quantity_available) VALUES (3, 4, 4, 3, 15);
INSERT INTO public.stocks (id, product, developer, size, quantity_available) VALUES (4, 6, 6, 3, 4);
INSERT INTO public.stocks (id, product, developer, size, quantity_available) VALUES (5, 9, 9, 3, 7);
INSERT INTO public.stocks (id, product, developer, size, quantity_available) VALUES (7, 9, 9, 1, 7);
INSERT INTO public.stocks (id, product, developer, size, quantity_available) VALUES (8, 1, 1, 4, 20);
INSERT INTO public.stocks (id, product, developer, size, quantity_available) VALUES (9, 5, 5, 4, 5);
INSERT INTO public.stocks (id, product, developer, size, quantity_available) VALUES (10, 7, 7, 4, 4);
INSERT INTO public.stocks (id, product, developer, size, quantity_available) VALUES (12, 4, 4, 2, 15);
INSERT INTO public.stocks (id, product, developer, size, quantity_available) VALUES (13, 6, 6, 2, 4);
INSERT INTO public.stocks (id, product, developer, size, quantity_available) VALUES (14, 9, 9, 2, 7);
INSERT INTO public.stocks (id, product, developer, size, quantity_available) VALUES (15, 1, 1, 5, 20);
INSERT INTO public.stocks (id, product, developer, size, quantity_available) VALUES (16, 5, 5, 5, 5);
INSERT INTO public.stocks (id, product, developer, size, quantity_available) VALUES (17, 7, 7, 5, 4);
INSERT INTO public.stocks (id, product, developer, size, quantity_available) VALUES (18, 1, 1, 6, 20);
INSERT INTO public.stocks (id, product, developer, size, quantity_available) VALUES (19, 5, 5, 6, 5);
INSERT INTO public.stocks (id, product, developer, size, quantity_available) VALUES (20, 7, 7, 6, 4);
INSERT INTO public.stocks (id, product, developer, size, quantity_available) VALUES (21, 1, 1, 7, 20);
INSERT INTO public.stocks (id, product, developer, size, quantity_available) VALUES (22, 7, 7, 7, 4);
INSERT INTO public.stocks (id, product, developer, size, quantity_available) VALUES (23, 1, 1, 8, 20);
INSERT INTO public.stocks (id, product, developer, size, quantity_available) VALUES (26, 8, 8, 10, 7);
INSERT INTO public.stocks (id, product, developer, size, quantity_available) VALUES (27, 8, 8, 11, 7);
INSERT INTO public.stocks (id, product, developer, size, quantity_available) VALUES (28, 8, 8, 12, 7);
INSERT INTO public.stocks (id, product, developer, size, quantity_available) VALUES (29, 8, 8, 13, 7);
INSERT INTO public.stocks (id, product, developer, size, quantity_available) VALUES (30, 10, 10, 19, 12);
INSERT INTO public.stocks (id, product, developer, size, quantity_available) VALUES (31, 10, 10, 21, 12);
INSERT INTO public.stocks (id, product, developer, size, quantity_available) VALUES (32, 12, 11, 21, 5);
INSERT INTO public.stocks (id, product, developer, size, quantity_available) VALUES (33, 11, 10, 25, 2);
INSERT INTO public.stocks (id, product, developer, size, quantity_available) VALUES (34, 12, 11, 25, 5);
INSERT INTO public.stocks (id, product, developer, size, quantity_available) VALUES (35, 11, 10, 27, 2);
INSERT INTO public.stocks (id, product, developer, size, quantity_available) VALUES (36, 12, 11, 27, 5);
INSERT INTO public.stocks (id, product, developer, size, quantity_available) VALUES (37, 13, 12, 19, 10);
INSERT INTO public.stocks (id, product, developer, size, quantity_available) VALUES (38, 13, 12, 21, 10);
INSERT INTO public.stocks (id, product, developer, size, quantity_available) VALUES (39, 13, 12, 23, 10);
INSERT INTO public.stocks (id, product, developer, size, quantity_available) VALUES (40, 13, 12, 25, 10);
INSERT INTO public.stocks (id, product, developer, size, quantity_available) VALUES (41, 13, 12, 27, 10);
INSERT INTO public.stocks (id, product, developer, size, quantity_available) VALUES (42, 14, 13, 18, 3);
INSERT INTO public.stocks (id, product, developer, size, quantity_available) VALUES (43, 16, 14, 21, 23);
INSERT INTO public.stocks (id, product, developer, size, quantity_available) VALUES (44, 16, 14, 25, 23);
INSERT INTO public.stocks (id, product, developer, size, quantity_available) VALUES (45, 16, 14, 27, 23);
INSERT INTO public.stocks (id, product, developer, size, quantity_available) VALUES (46, 17, 14, 19, 25);
INSERT INTO public.stocks (id, product, developer, size, quantity_available) VALUES (47, 17, 14, 21, 25);
INSERT INTO public.stocks (id, product, developer, size, quantity_available) VALUES (48, 17, 14, 23, 25);
INSERT INTO public.stocks (id, product, developer, size, quantity_available) VALUES (49, 15, 13, 19, 4);
INSERT INTO public.stocks (id, product, developer, size, quantity_available) VALUES (50, 15, 13, 23, 4);
INSERT INTO public.stocks (id, product, developer, size, quantity_available) VALUES (51, 15, 13, 25, 4);
INSERT INTO public.stocks (id, product, developer, size, quantity_available) VALUES (52, 15, 13, 27, 4);
INSERT INTO public.stocks (id, product, developer, size, quantity_available) VALUES (53, 18, 12, 18, 9);
INSERT INTO public.stocks (id, product, developer, size, quantity_available) VALUES (54, 18, 12, 23, 9);
INSERT INTO public.stocks (id, product, developer, size, quantity_available) VALUES (56, 19, 2, 19, 2);
INSERT INTO public.stocks (id, product, developer, size, quantity_available) VALUES (57, 20, 2, 21, 5);
INSERT INTO public.stocks (id, product, developer, size, quantity_available) VALUES (58, 20, 2, 22, 5);
INSERT INTO public.stocks (id, product, developer, size, quantity_available) VALUES (59, 20, 2, 23, 5);
INSERT INTO public.stocks (id, product, developer, size, quantity_available) VALUES (60, 20, 2, 24, 5);
INSERT INTO public.stocks (id, product, developer, size, quantity_available) VALUES (61, 21, 12, 18, 16);
INSERT INTO public.stocks (id, product, developer, size, quantity_available) VALUES (62, 21, 12, 19, 16);
INSERT INTO public.stocks (id, product, developer, size, quantity_available) VALUES (63, 21, 12, 23, 16);
INSERT INTO public.stocks (id, product, developer, size, quantity_available) VALUES (64, 21, 12, 25, 16);
INSERT INTO public.stocks (id, product, developer, size, quantity_available) VALUES (65, 22, 12, 18, 3);
INSERT INTO public.stocks (id, product, developer, size, quantity_available) VALUES (66, 22, 12, 23, 3);
INSERT INTO public.stocks (id, product, developer, size, quantity_available) VALUES (67, 23, 15, 30, 18);
INSERT INTO public.stocks (id, product, developer, size, quantity_available) VALUES (68, 23, 15, 31, 18);
INSERT INTO public.stocks (id, product, developer, size, quantity_available) VALUES (69, 23, 15, 32, 18);
INSERT INTO public.stocks (id, product, developer, size, quantity_available) VALUES (70, 23, 15, 33, 18);
INSERT INTO public.stocks (id, product, developer, size, quantity_available) VALUES (71, 24, 15, 23, 50);
INSERT INTO public.stocks (id, product, developer, size, quantity_available) VALUES (72, 24, 15, 24, 50);
INSERT INTO public.stocks (id, product, developer, size, quantity_available) VALUES (73, 24, 15, 25, 50);
INSERT INTO public.stocks (id, product, developer, size, quantity_available) VALUES (74, 24, 15, 26, 50);
INSERT INTO public.stocks (id, product, developer, size, quantity_available) VALUES (75, 24, 15, 27, 50);
INSERT INTO public.stocks (id, product, developer, size, quantity_available) VALUES (76, 24, 15, 29, 50);
INSERT INTO public.stocks (id, product, developer, size, quantity_available) VALUES (77, 25, 2, 29, 3);
INSERT INTO public.stocks (id, product, developer, size, quantity_available) VALUES (78, 25, 2, 31, 3);
INSERT INTO public.stocks (id, product, developer, size, quantity_available) VALUES (79, 25, 2, 34, 3);
INSERT INTO public.stocks (id, product, developer, size, quantity_available) VALUES (80, 26, 10, 27, 23);
INSERT INTO public.stocks (id, product, developer, size, quantity_available) VALUES (81, 26, 10, 29, 23);
INSERT INTO public.stocks (id, product, developer, size, quantity_available) VALUES (82, 26, 10, 33, 23);
INSERT INTO public.stocks (id, product, developer, size, quantity_available) VALUES (83, 27, 16, 31, 15);
INSERT INTO public.stocks (id, product, developer, size, quantity_available) VALUES (84, 27, 16, 33, 15);
INSERT INTO public.stocks (id, product, developer, size, quantity_available) VALUES (85, 27, 16, 34, 15);
INSERT INTO public.stocks (id, product, developer, size, quantity_available) VALUES (86, 28, 16, 34, 3);
INSERT INTO public.stocks (id, product, developer, size, quantity_available) VALUES (87, 29, 10, 29, 1);
INSERT INTO public.stocks (id, product, developer, size, quantity_available) VALUES (88, 29, 10, 31, 1);
INSERT INTO public.stocks (id, product, developer, size, quantity_available) VALUES (89, 30, 13, 31, 20);
INSERT INTO public.stocks (id, product, developer, size, quantity_available) VALUES (90, 30, 13, 33, 20);
INSERT INTO public.stocks (id, product, developer, size, quantity_available) VALUES (91, 31, 10, 29, 30);
INSERT INTO public.stocks (id, product, developer, size, quantity_available) VALUES (92, 31, 10, 31, 30);
INSERT INTO public.stocks (id, product, developer, size, quantity_available) VALUES (6, 6, 6, 1, 1);
INSERT INTO public.stocks (id, product, developer, size, quantity_available) VALUES (11, 3, 3, 2, 27);
INSERT INTO public.stocks (id, product, developer, size, quantity_available) VALUES (55, 19, 2, 18, 1);
INSERT INTO public.stocks (id, product, developer, size, quantity_available) VALUES (24, 2, 2, 16, 2);
INSERT INTO public.stocks (id, product, developer, size, quantity_available) VALUES (1, 1, 1, 3, 18);
INSERT INTO public.stocks (id, product, developer, size, quantity_available) VALUES (25, 2, 2, 17, 1);


--
-- TOC entry 5124 (class 0 OID 17529)
-- Dependencies: 226
-- Data for Name: subcategories; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.subcategories (id, category, name) VALUES (1, 1, 'Кроссовки');
INSERT INTO public.subcategories (id, category, name) VALUES (2, 1, 'Сапоги');
INSERT INTO public.subcategories (id, category, name) VALUES (3, 1, 'Босоножки');
INSERT INTO public.subcategories (id, category, name) VALUES (4, 1, 'Туфли');
INSERT INTO public.subcategories (id, category, name) VALUES (5, 2, 'Сапоги');
INSERT INTO public.subcategories (id, category, name) VALUES (6, 2, 'Босоножки');
INSERT INTO public.subcategories (id, category, name) VALUES (7, 2, 'Туфли');
INSERT INTO public.subcategories (id, category, name) VALUES (8, 2, 'Кроссовки');
INSERT INTO public.subcategories (id, category, name) VALUES (9, 3, 'Кроссовки');
INSERT INTO public.subcategories (id, category, name) VALUES (10, 3, 'Туфли');
INSERT INTO public.subcategories (id, category, name) VALUES (11, 3, 'Ботинки');


--
-- TOC entry 5120 (class 0 OID 17500)
-- Dependencies: 222
-- Data for Name: users; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.users (id, fio, login, role) VALUES (1, 'Иванов Иван Сергеевич', 'isivanov', 1);
INSERT INTO public.users (id, fio, login, role) VALUES (2, 'Петров Пётр Алексеевич', 'papetrov', 2);
INSERT INTO public.users (id, fio, login, role) VALUES (3, 'Кузнецова Екатерина Андреевна', 'ekuznetsova', 2);
INSERT INTO public.users (id, fio, login, role) VALUES (4, 'Сидорова Анна Дмитриевна', 'asidorova', 3);
INSERT INTO public.users (id, fio, login, role) VALUES (5, 'Смирнов Дмитрий Владимирович', 'dsmirnov', 3);
INSERT INTO public.users (id, fio, login, role) VALUES (6, 'Попов Алексей Николаевич', 'apopov', 1);
INSERT INTO public.users (id, fio, login, role) VALUES (7, 'Васильева Ольга Игоревна', 'ovasileva', 3);
INSERT INTO public.users (id, fio, login, role) VALUES (8, 'Соколов Павел Викторович', 'psokolov', 2);
INSERT INTO public.users (id, fio, login, role) VALUES (9, 'Михайлова Татьяна Юрьевна', 'tmikhailova', 3);
INSERT INTO public.users (id, fio, login, role) VALUES (10, 'Новикова Наталья Сергеевна', 'nnovikova', 2);
INSERT INTO public.users (id, fio, login, role) VALUES (11, 'Фёдоров Андрей Максимович', 'afedorov', 1);
INSERT INTO public.users (id, fio, login, role) VALUES (12, 'Морозов Сергей Павлович', 'smorozov', 3);
INSERT INTO public.users (id, fio, login, role) VALUES (13, 'Волкова Юлия Александровна', 'jvolkova', 2);
INSERT INTO public.users (id, fio, login, role) VALUES (14, 'Алексеев Артём Евгеньевич', 'aalekseev', 3);
INSERT INTO public.users (id, fio, login, role) VALUES (15, 'Лебедева Ирина Владимировна', 'ilebedeva', 3);
INSERT INTO public.users (id, fio, login, role) VALUES (16, 'Егоров Никита Денисович', 'negorov', 2);
INSERT INTO public.users (id, fio, login, role) VALUES (17, 'Павлова Елена Петровна', 'epavlova', 3);
INSERT INTO public.users (id, fio, login, role) VALUES (18, 'Козлов Роман Олегович', 'rkozlov', 1);
INSERT INTO public.users (id, fio, login, role) VALUES (19, 'Степанова Виктория Романовна', 'vstepanova', 2);
INSERT INTO public.users (id, fio, login, role) VALUES (20, 'Николаев Владимир Иванович', 'vnikolaev', 3);


--
-- TOC entry 5152 (class 0 OID 0)
-- Dependencies: 223
-- Name: categories_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.categories_id_seq', 3, true);


--
-- TOC entry 5153 (class 0 OID 0)
-- Dependencies: 227
-- Name: developers_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.developers_id_seq', 16, true);


--
-- TOC entry 5154 (class 0 OID 0)
-- Dependencies: 237
-- Name: orderitems_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.orderitems_id_seq', 41, true);


--
-- TOC entry 5155 (class 0 OID 0)
-- Dependencies: 235
-- Name: orders_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.orders_id_seq', 18, true);


--
-- TOC entry 5156 (class 0 OID 0)
-- Dependencies: 231
-- Name: products_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.products_id_seq', 31, true);


--
-- TOC entry 5157 (class 0 OID 0)
-- Dependencies: 219
-- Name: roles_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.roles_id_seq', 3, true);


--
-- TOC entry 5158 (class 0 OID 0)
-- Dependencies: 229
-- Name: sizes_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.sizes_id_seq', 35, true);


--
-- TOC entry 5159 (class 0 OID 0)
-- Dependencies: 233
-- Name: stocks_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.stocks_id_seq', 92, true);


--
-- TOC entry 5160 (class 0 OID 0)
-- Dependencies: 225
-- Name: subcategories_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.subcategories_id_seq', 11, true);


--
-- TOC entry 5161 (class 0 OID 0)
-- Dependencies: 221
-- Name: users_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.users_id_seq', 20, true);


--
-- TOC entry 4925 (class 2606 OID 17527)
-- Name: categories categories_name_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.categories
    ADD CONSTRAINT categories_name_key UNIQUE (name);


--
-- TOC entry 4927 (class 2606 OID 17525)
-- Name: categories categories_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.categories
    ADD CONSTRAINT categories_pkey PRIMARY KEY (id);


--
-- TOC entry 4932 (class 2606 OID 17553)
-- Name: developers developers_name_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.developers
    ADD CONSTRAINT developers_name_key UNIQUE (name);


--
-- TOC entry 4934 (class 2606 OID 17551)
-- Name: developers developers_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.developers
    ADD CONSTRAINT developers_pkey PRIMARY KEY (id);


--
-- TOC entry 4957 (class 2606 OID 17655)
-- Name: orderitems orderitems_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.orderitems
    ADD CONSTRAINT orderitems_pkey PRIMARY KEY (id);


--
-- TOC entry 4951 (class 2606 OID 17635)
-- Name: orders orders_number_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.orders
    ADD CONSTRAINT orders_number_key UNIQUE (number);


--
-- TOC entry 4953 (class 2606 OID 17633)
-- Name: orders orders_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.orders
    ADD CONSTRAINT orders_pkey PRIMARY KEY (id);


--
-- TOC entry 4941 (class 2606 OID 17582)
-- Name: products products_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.products
    ADD CONSTRAINT products_pkey PRIMARY KEY (id);


--
-- TOC entry 4916 (class 2606 OID 17498)
-- Name: roles roles_name_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.roles
    ADD CONSTRAINT roles_name_key UNIQUE (name);


--
-- TOC entry 4918 (class 2606 OID 17496)
-- Name: roles roles_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.roles
    ADD CONSTRAINT roles_pkey PRIMARY KEY (id);


--
-- TOC entry 4936 (class 2606 OID 17562)
-- Name: sizes sizes_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.sizes
    ADD CONSTRAINT sizes_pkey PRIMARY KEY (id);


--
-- TOC entry 4938 (class 2606 OID 17564)
-- Name: sizes sizes_size_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.sizes
    ADD CONSTRAINT sizes_size_key UNIQUE (size);


--
-- TOC entry 4944 (class 2606 OID 17605)
-- Name: stocks stocks_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.stocks
    ADD CONSTRAINT stocks_pkey PRIMARY KEY (id);


--
-- TOC entry 4947 (class 2606 OID 17607)
-- Name: stocks stocks_product_size_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.stocks
    ADD CONSTRAINT stocks_product_size_key UNIQUE (product, size);


--
-- TOC entry 4930 (class 2606 OID 17537)
-- Name: subcategories subcategories_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.subcategories
    ADD CONSTRAINT subcategories_pkey PRIMARY KEY (id);


--
-- TOC entry 4920 (class 2606 OID 17511)
-- Name: users users_login_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_login_key UNIQUE (login);


--
-- TOC entry 4922 (class 2606 OID 17509)
-- Name: users users_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_pkey PRIMARY KEY (id);


--
-- TOC entry 4955 (class 1259 OID 17679)
-- Name: orderitems_order_idx; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX orderitems_order_idx ON public.orderitems USING btree ("order");


--
-- TOC entry 4958 (class 1259 OID 17680)
-- Name: orderitems_product_idx; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX orderitems_product_idx ON public.orderitems USING btree (product);


--
-- TOC entry 4949 (class 1259 OID 17678)
-- Name: orders_date_idx; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX orders_date_idx ON public.orders USING btree (date);


--
-- TOC entry 4954 (class 1259 OID 17677)
-- Name: orders_user_idx; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX orders_user_idx ON public.orders USING btree ("user");


--
-- TOC entry 4939 (class 1259 OID 17674)
-- Name: products_developer_idx; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX products_developer_idx ON public.products USING btree (developer);


--
-- TOC entry 4942 (class 1259 OID 17673)
-- Name: products_subcategory_idx; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX products_subcategory_idx ON public.products USING btree (subcategory);


--
-- TOC entry 4945 (class 1259 OID 17675)
-- Name: stocks_product_idx; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX stocks_product_idx ON public.stocks USING btree (product);


--
-- TOC entry 4948 (class 1259 OID 17676)
-- Name: stocks_size_idx; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX stocks_size_idx ON public.stocks USING btree (size);


--
-- TOC entry 4928 (class 1259 OID 17672)
-- Name: subcategories_category_idx; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX subcategories_category_idx ON public.subcategories USING btree (category);


--
-- TOC entry 4923 (class 1259 OID 17671)
-- Name: users_role_idx; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX users_role_idx ON public.users USING btree (role);


--
-- TOC entry 4967 (class 2606 OID 17656)
-- Name: orderitems orderitems_order_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.orderitems
    ADD CONSTRAINT orderitems_order_fkey FOREIGN KEY ("order") REFERENCES public.orders(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- TOC entry 4968 (class 2606 OID 17661)
-- Name: orderitems orderitems_product_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.orderitems
    ADD CONSTRAINT orderitems_product_fkey FOREIGN KEY (product) REFERENCES public.products(id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- TOC entry 4969 (class 2606 OID 17666)
-- Name: orderitems orderitems_size_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.orderitems
    ADD CONSTRAINT orderitems_size_fkey FOREIGN KEY (size) REFERENCES public.sizes(id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- TOC entry 4966 (class 2606 OID 17636)
-- Name: orders orders_user_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.orders
    ADD CONSTRAINT orders_user_fkey FOREIGN KEY ("user") REFERENCES public.users(id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- TOC entry 4961 (class 2606 OID 17588)
-- Name: products products_developer_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.products
    ADD CONSTRAINT products_developer_fkey FOREIGN KEY (developer) REFERENCES public.developers(id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- TOC entry 4962 (class 2606 OID 17583)
-- Name: products products_subcategory_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.products
    ADD CONSTRAINT products_subcategory_fkey FOREIGN KEY (subcategory) REFERENCES public.subcategories(id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- TOC entry 4963 (class 2606 OID 17613)
-- Name: stocks stocks_developer_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.stocks
    ADD CONSTRAINT stocks_developer_fkey FOREIGN KEY (developer) REFERENCES public.developers(id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- TOC entry 4964 (class 2606 OID 17608)
-- Name: stocks stocks_product_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.stocks
    ADD CONSTRAINT stocks_product_fkey FOREIGN KEY (product) REFERENCES public.products(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- TOC entry 4965 (class 2606 OID 17618)
-- Name: stocks stocks_size_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.stocks
    ADD CONSTRAINT stocks_size_fkey FOREIGN KEY (size) REFERENCES public.sizes(id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- TOC entry 4960 (class 2606 OID 17538)
-- Name: subcategories subcategories_category_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.subcategories
    ADD CONSTRAINT subcategories_category_fkey FOREIGN KEY (category) REFERENCES public.categories(id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- TOC entry 4959 (class 2606 OID 17512)
-- Name: users users_role_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_role_fkey FOREIGN KEY (role) REFERENCES public.roles(id) ON UPDATE CASCADE ON DELETE RESTRICT;


-- Completed on 2026-12-06 02:23:51

--
-- PostgreSQL database dump complete
--

\unrestrict m0WzkDrTqov0ZC8MPwDRQsdFHabVTO5hrq2XGiTyeY1Dr2qK5Lmbe6nJYVwA48h

