--
-- PostgreSQL database dump
--

\restrict kkeYTyRUUXw8gCkIXhk4nwe3fAdlvIWnESgxZLA7TASZCCjRtwMN9TJtpCAwVRC

-- Dumped from database version 18.1
-- Dumped by pg_dump version 18.0

-- Started on 2026-05-19 15:55:51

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
-- TOC entry 229 (class 1255 OID 24649)
-- Name: dodaj_odwrotna_relacje(); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.dodaj_odwrotna_relacje() RETURNS trigger
    LANGUAGE plpgsql
    AS $$
BEGIN
	IF EXISTS (
        SELECT 1 FROM znajomi
        WHERE user_id = NEW.friend_id
          AND friend_id = NEW.user_id
    ) THEN
        RETURN NEW;
    END IF;

    INSERT INTO znajomi (user_id, friend_id)
    VALUES (NEW.friend_id, NEW.user_id);

    RETURN NEW;
END;
$$;


ALTER FUNCTION public.dodaj_odwrotna_relacje() OWNER TO postgres;

--
-- TOC entry 230 (class 1255 OID 24650)
-- Name: usun_odwrotna_relacje(); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.usun_odwrotna_relacje() RETURNS trigger
    LANGUAGE plpgsql
    AS $$
BEGIN
    DELETE FROM znajomi
    WHERE user_id = OLD.friend_id
      AND friend_id = OLD.user_id;

    RETURN OLD;
END;
$$;


ALTER FUNCTION public.usun_odwrotna_relacje() OWNER TO postgres;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- TOC entry 220 (class 1259 OID 24588)
-- Name: dane_logowania; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.dane_logowania (
    id integer NOT NULL,
    user_id integer NOT NULL,
    login character varying(50) NOT NULL,
    haslo character varying(255) NOT NULL,
    email character varying(100) NOT NULL
);


ALTER TABLE public.dane_logowania OWNER TO postgres;

--
-- TOC entry 219 (class 1259 OID 24587)
-- Name: dane_logowania_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.dane_logowania_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.dane_logowania_id_seq OWNER TO postgres;

--
-- TOC entry 5068 (class 0 OID 0)
-- Dependencies: 219
-- Name: dane_logowania_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.dane_logowania_id_seq OWNED BY public.dane_logowania.id;


--
-- TOC entry 226 (class 1259 OID 24628)
-- Name: personalia; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.personalia (
    id integer CONSTRAINT personalia_new_id_not_null NOT NULL,
    user_id integer CONSTRAINT personalia_new_user_id_not_null NOT NULL,
    imie character varying(50) CONSTRAINT personalia_new_imie_not_null NOT NULL,
    nazwisko character varying(50) CONSTRAINT personalia_new_nazwisko_not_null NOT NULL,
    data_urodzenia date CONSTRAINT personalia_new_data_urodzenia_not_null NOT NULL,
    miasto_pochodzenia character varying(100),
    kraj_pochodzenia character varying(100)
);


ALTER TABLE public.personalia OWNER TO postgres;

--
-- TOC entry 225 (class 1259 OID 24627)
-- Name: personalia_new_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.personalia_new_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.personalia_new_id_seq OWNER TO postgres;

--
-- TOC entry 5069 (class 0 OID 0)
-- Dependencies: 225
-- Name: personalia_new_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.personalia_new_id_seq OWNED BY public.personalia.id;


--
-- TOC entry 222 (class 1259 OID 24604)
-- Name: statystyki_sesji; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.statystyki_sesji (
    id integer NOT NULL,
    user_id integer NOT NULL,
    numer_sesji character varying(50) NOT NULL,
    rozpoczecie_sesji timestamp without time zone NOT NULL
);


ALTER TABLE public.statystyki_sesji OWNER TO postgres;

--
-- TOC entry 221 (class 1259 OID 24603)
-- Name: statystyki_sesji_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.statystyki_sesji_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.statystyki_sesji_id_seq OWNER TO postgres;

--
-- TOC entry 5070 (class 0 OID 0)
-- Dependencies: 221
-- Name: statystyki_sesji_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.statystyki_sesji_id_seq OWNED BY public.statystyki_sesji.id;


--
-- TOC entry 224 (class 1259 OID 24615)
-- Name: udostepniana_zawartosc; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.udostepniana_zawartosc (
    id integer NOT NULL,
    user_id integer NOT NULL,
    rodzaj character varying(20) NOT NULL,
    rozmiar integer NOT NULL,
    widocznosc character varying(20) NOT NULL
);


ALTER TABLE public.udostepniana_zawartosc OWNER TO postgres;

--
-- TOC entry 223 (class 1259 OID 24614)
-- Name: udostepniana_zawartosc_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.udostepniana_zawartosc_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.udostepniana_zawartosc_id_seq OWNER TO postgres;

--
-- TOC entry 5071 (class 0 OID 0)
-- Dependencies: 223
-- Name: udostepniana_zawartosc_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.udostepniana_zawartosc_id_seq OWNED BY public.udostepniana_zawartosc.id;


--
-- TOC entry 228 (class 1259 OID 24640)
-- Name: znajomi; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.znajomi (
    id integer NOT NULL,
    user_id integer NOT NULL,
    friend_id integer NOT NULL
);


ALTER TABLE public.znajomi OWNER TO postgres;

--
-- TOC entry 227 (class 1259 OID 24639)
-- Name: znajomi_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.znajomi_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.znajomi_id_seq OWNER TO postgres;

--
-- TOC entry 5072 (class 0 OID 0)
-- Dependencies: 227
-- Name: znajomi_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.znajomi_id_seq OWNED BY public.znajomi.id;


--
-- TOC entry 4878 (class 2604 OID 24591)
-- Name: dane_logowania id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.dane_logowania ALTER COLUMN id SET DEFAULT nextval('public.dane_logowania_id_seq'::regclass);


--
-- TOC entry 4881 (class 2604 OID 24631)
-- Name: personalia id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.personalia ALTER COLUMN id SET DEFAULT nextval('public.personalia_new_id_seq'::regclass);


--
-- TOC entry 4879 (class 2604 OID 24607)
-- Name: statystyki_sesji id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.statystyki_sesji ALTER COLUMN id SET DEFAULT nextval('public.statystyki_sesji_id_seq'::regclass);


--
-- TOC entry 4880 (class 2604 OID 24618)
-- Name: udostepniana_zawartosc id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.udostepniana_zawartosc ALTER COLUMN id SET DEFAULT nextval('public.udostepniana_zawartosc_id_seq'::regclass);


--
-- TOC entry 4882 (class 2604 OID 24643)
-- Name: znajomi id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.znajomi ALTER COLUMN id SET DEFAULT nextval('public.znajomi_id_seq'::regclass);


--
-- TOC entry 5054 (class 0 OID 24588)
-- Dependencies: 220
-- Data for Name: dane_logowania; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.dane_logowania (id, user_id, login, haslo, email) FROM stdin;
1	1	JanKowalski	qwerty	jan.kowalski@wp.pl
2	2	AnnaNowak	AlBeRt746!	145644@student.pwr.edu.pl
3	3	MichaelSmith	urodziny6@	msmith443@outlook.com
4	4	LauraMüller	BerlinHBF	taschengeld@gmail.com
\.


--
-- TOC entry 5060 (class 0 OID 24628)
-- Dependencies: 226
-- Data for Name: personalia; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.personalia (id, user_id, imie, nazwisko, data_urodzenia, miasto_pochodzenia, kraj_pochodzenia) FROM stdin;
1	1	Jan	Kowalski	1990-05-12	Warszawa	Polska
2	2	Anna	Nowak	1988-11-03	Kraków	Polska
3	3	Michael	Smith	1995-07-21	New York	USA
4	4	Laura	Müller	1992-02-10	Berlin	Niemcy
\.


--
-- TOC entry 5056 (class 0 OID 24604)
-- Dependencies: 222
-- Data for Name: statystyki_sesji; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.statystyki_sesji (id, user_id, numer_sesji, rozpoczecie_sesji) FROM stdin;
1	1	SES10001	2025-02-01 09:15:00
2	2	SES10002	2025-02-01 12:42:00
3	3	SES10003	2025-02-02 08:05:00
4	4	SES10004	2025-02-02 16:30:00
\.


--
-- TOC entry 5058 (class 0 OID 24615)
-- Dependencies: 224
-- Data for Name: udostepniana_zawartosc; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.udostepniana_zawartosc (id, user_id, rodzaj, rozmiar, widocznosc) FROM stdin;
1	1	post	15	publiczna
2	2	zdjecie	2048	znajomi
3	3	film	150000	publiczna
4	1	zdjecie	1024	prywatna
\.


--
-- TOC entry 5062 (class 0 OID 24640)
-- Dependencies: 228
-- Data for Name: znajomi; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.znajomi (id, user_id, friend_id) FROM stdin;
2	1	3
3	1	4
5	3	1
6	4	1
\.


--
-- TOC entry 5073 (class 0 OID 0)
-- Dependencies: 219
-- Name: dane_logowania_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.dane_logowania_id_seq', 4, true);


--
-- TOC entry 5074 (class 0 OID 0)
-- Dependencies: 225
-- Name: personalia_new_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.personalia_new_id_seq', 1, false);


--
-- TOC entry 5075 (class 0 OID 0)
-- Dependencies: 221
-- Name: statystyki_sesji_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.statystyki_sesji_id_seq', 4, true);


--
-- TOC entry 5076 (class 0 OID 0)
-- Dependencies: 223
-- Name: udostepniana_zawartosc_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.udostepniana_zawartosc_id_seq', 4, true);


--
-- TOC entry 5077 (class 0 OID 0)
-- Dependencies: 227
-- Name: znajomi_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.znajomi_id_seq', 6, true);


--
-- TOC entry 4884 (class 2606 OID 24602)
-- Name: dane_logowania dane_logowania_email_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.dane_logowania
    ADD CONSTRAINT dane_logowania_email_key UNIQUE (email);


--
-- TOC entry 4886 (class 2606 OID 24600)
-- Name: dane_logowania dane_logowania_login_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.dane_logowania
    ADD CONSTRAINT dane_logowania_login_key UNIQUE (login);


--
-- TOC entry 4888 (class 2606 OID 24598)
-- Name: dane_logowania dane_logowania_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.dane_logowania
    ADD CONSTRAINT dane_logowania_pkey PRIMARY KEY (id);


--
-- TOC entry 4894 (class 2606 OID 24638)
-- Name: personalia personalia_new_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.personalia
    ADD CONSTRAINT personalia_new_pkey PRIMARY KEY (id);


--
-- TOC entry 4896 (class 2606 OID 24654)
-- Name: personalia personalia_user_id_unique; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.personalia
    ADD CONSTRAINT personalia_user_id_unique UNIQUE (user_id);


--
-- TOC entry 4890 (class 2606 OID 24613)
-- Name: statystyki_sesji statystyki_sesji_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.statystyki_sesji
    ADD CONSTRAINT statystyki_sesji_pkey PRIMARY KEY (id);


--
-- TOC entry 4892 (class 2606 OID 24625)
-- Name: udostepniana_zawartosc udostepniana_zawartosc_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.udostepniana_zawartosc
    ADD CONSTRAINT udostepniana_zawartosc_pkey PRIMARY KEY (id);


--
-- TOC entry 4898 (class 2606 OID 24648)
-- Name: znajomi znajomi_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.znajomi
    ADD CONSTRAINT znajomi_pkey PRIMARY KEY (id);


--
-- TOC entry 4904 (class 2620 OID 24652)
-- Name: znajomi znajomi_obustronnie; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER znajomi_obustronnie AFTER INSERT ON public.znajomi FOR EACH ROW EXECUTE FUNCTION public.dodaj_odwrotna_relacje();


--
-- TOC entry 4905 (class 2620 OID 24651)
-- Name: znajomi znajomi_usun_odwrotna; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER znajomi_usun_odwrotna AFTER DELETE ON public.znajomi FOR EACH ROW EXECUTE FUNCTION public.usun_odwrotna_relacje();


--
-- TOC entry 4899 (class 2606 OID 24655)
-- Name: dane_logowania fk_logowania_user; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.dane_logowania
    ADD CONSTRAINT fk_logowania_user FOREIGN KEY (user_id) REFERENCES public.personalia(user_id) ON DELETE CASCADE;


--
-- TOC entry 4900 (class 2606 OID 24660)
-- Name: statystyki_sesji fk_sesje_user; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.statystyki_sesji
    ADD CONSTRAINT fk_sesje_user FOREIGN KEY (user_id) REFERENCES public.personalia(user_id) ON DELETE CASCADE;


--
-- TOC entry 4901 (class 2606 OID 24665)
-- Name: udostepniana_zawartosc fk_zawartosc_user; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.udostepniana_zawartosc
    ADD CONSTRAINT fk_zawartosc_user FOREIGN KEY (user_id) REFERENCES public.personalia(user_id) ON DELETE CASCADE;


--
-- TOC entry 4902 (class 2606 OID 24675)
-- Name: znajomi fk_znajomi_friend; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.znajomi
    ADD CONSTRAINT fk_znajomi_friend FOREIGN KEY (friend_id) REFERENCES public.personalia(user_id) ON DELETE CASCADE;


--
-- TOC entry 4903 (class 2606 OID 24670)
-- Name: znajomi fk_znajomi_user; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.znajomi
    ADD CONSTRAINT fk_znajomi_user FOREIGN KEY (user_id) REFERENCES public.personalia(user_id) ON DELETE CASCADE;


-- Completed on 2026-05-19 15:55:52

--
-- PostgreSQL database dump complete
--

\unrestrict kkeYTyRUUXw8gCkIXhk4nwe3fAdlvIWnESgxZLA7TASZCCjRtwMN9TJtpCAwVRC

