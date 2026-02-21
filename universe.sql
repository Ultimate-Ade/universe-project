--
-- PostgreSQL database dump
--

-- Dumped from database version 12.22 (Ubuntu 12.22-0ubuntu0.20.04.4)
-- Dumped by pg_dump version 12.22 (Ubuntu 12.22-0ubuntu0.20.04.4)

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

DROP DATABASE universe;
--
-- Name: universe; Type: DATABASE; Schema: -; Owner: freecodecamp
--

CREATE DATABASE universe WITH TEMPLATE = template0 ENCODING = 'UTF8' LC_COLLATE = 'C.UTF-8' LC_CTYPE = 'C.UTF-8';


ALTER DATABASE universe OWNER TO freecodecamp;

\connect universe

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

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy (
    galaxy_id integer NOT NULL,
    name character varying(40) NOT NULL,
    age_in_millions_of_years double precision,
    distance_from_earth double precision,
    description text
);


ALTER TABLE public.galaxy OWNER TO freecodecamp;

--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.galaxy_galaxy_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.galaxy_galaxy_id_seq OWNER TO freecodecamp;

--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.galaxy_galaxy_id_seq OWNED BY public.galaxy.galaxy_id;


--
-- Name: moon; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.moon (
    moon_id integer NOT NULL,
    name character varying(40) NOT NULL,
    age_in_millions_of_years double precision,
    distance_from_earth double precision,
    is_spherical boolean,
    planet_id integer
);


ALTER TABLE public.moon OWNER TO freecodecamp;

--
-- Name: moon_moon_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.moon_moon_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.moon_moon_id_seq OWNER TO freecodecamp;

--
-- Name: moon_moon_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.moon_moon_id_seq OWNED BY public.moon.moon_id;


--
-- Name: planet; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.planet (
    planet_id integer NOT NULL,
    name character varying(40) NOT NULL,
    age_in_millions_of_years double precision,
    distance_from_earth double precision,
    has_life boolean,
    number_of_moons integer,
    description text,
    star_id integer
);


ALTER TABLE public.planet OWNER TO freecodecamp;

--
-- Name: planet_planet_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.planet_planet_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.planet_planet_id_seq OWNER TO freecodecamp;

--
-- Name: planet_planet_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.planet_planet_id_seq OWNED BY public.planet.planet_id;


--
-- Name: space_station; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.space_station (
    space_station_id integer NOT NULL,
    name character varying(40) NOT NULL,
    crew_capacity integer,
    operational_status text,
    planet_id integer
);


ALTER TABLE public.space_station OWNER TO freecodecamp;

--
-- Name: space_station_space_station_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.space_station_space_station_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.space_station_space_station_id_seq OWNER TO freecodecamp;

--
-- Name: space_station_space_station_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.space_station_space_station_id_seq OWNED BY public.space_station.space_station_id;


--
-- Name: star; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.star (
    star_id integer NOT NULL,
    name character varying(40) NOT NULL,
    age_in_millions_of_years double precision,
    distance_from_earth double precision,
    temperature numeric(5,1),
    number_of_planets integer,
    galaxy_id integer
);


ALTER TABLE public.star OWNER TO freecodecamp;

--
-- Name: star_star_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.star_star_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.star_star_id_seq OWNER TO freecodecamp;

--
-- Name: star_star_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.star_star_id_seq OWNED BY public.star.star_id;


--
-- Name: galaxy galaxy_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy ALTER COLUMN galaxy_id SET DEFAULT nextval('public.galaxy_galaxy_id_seq'::regclass);


--
-- Name: moon moon_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon ALTER COLUMN moon_id SET DEFAULT nextval('public.moon_moon_id_seq'::regclass);


--
-- Name: planet planet_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet ALTER COLUMN planet_id SET DEFAULT nextval('public.planet_planet_id_seq'::regclass);


--
-- Name: space_station space_station_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.space_station ALTER COLUMN space_station_id SET DEFAULT nextval('public.space_station_space_station_id_seq'::regclass);


--
-- Name: star star_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star ALTER COLUMN star_id SET DEFAULT nextval('public.star_star_id_seq'::regclass);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Andros', 13200000.5, 2500000.75, 'Spiral');
INSERT INTO public.galaxy VALUES (2, 'Zypher', 9800000.3, 4100000.2, 'Elliptical');
INSERT INTO public.galaxy VALUES (3, 'Kronos', 15400000.8, 6200000.9, 'Irregular');
INSERT INTO public.galaxy VALUES (4, 'Helios', 8700000.1, 3000000.4, 'Spiral');
INSERT INTO public.galaxy VALUES (5, 'Nyxara', 11200000.6, 5400000.7, 'Elliptical');
INSERT INTO public.galaxy VALUES (6, 'Orionis', 14100000.2, 7100000.8, 'Spiral');


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (21, 'Aero-1', 500.2, 2500110.1, true, 1);
INSERT INTO public.moon VALUES (22, 'Aero-2', 480.4, 2500120.5, true, 1);
INSERT INTO public.moon VALUES (23, 'Bor-1', 300.7, 2500210.3, false, 2);
INSERT INTO public.moon VALUES (24, 'Cry-1', 600.1, 4100110.9, true, 3);
INSERT INTO public.moon VALUES (25, 'Cry-2', 580.6, 4100120.4, true, 3);
INSERT INTO public.moon VALUES (26, 'Pyr-1', 420.9, 4100210.7, false, 4);
INSERT INTO public.moon VALUES (27, 'Zep-1', 710.5, 6200110.2, true, 5);
INSERT INTO public.moon VALUES (28, 'Zep-2', 690.3, 6200120.6, true, 5);
INSERT INTO public.moon VALUES (29, 'Zep-3', 670.8, 6200130.1, true, 5);
INSERT INTO public.moon VALUES (30, 'Hel-1', 450.2, 3000110.9, true, 7);
INSERT INTO public.moon VALUES (31, 'Hel-2', 430.7, 3000120.3, false, 7);
INSERT INTO public.moon VALUES (32, 'Lun-1', 390.4, 3000210.5, true, 8);
INSERT INTO public.moon VALUES (33, 'Nyr-1', 610.8, 5400110.2, true, 9);
INSERT INTO public.moon VALUES (34, 'Nyr-2', 590.1, 5400120.6, true, 9);
INSERT INTO public.moon VALUES (35, 'Nyr-3', 570.9, 5400130.4, false, 9);
INSERT INTO public.moon VALUES (36, 'Xer-1', 360.5, 5400210.3, false, 10);
INSERT INTO public.moon VALUES (37, 'Orb-1', 480.7, 7100110.9, true, 11);
INSERT INTO public.moon VALUES (38, 'Orb-2', 460.4, 7100120.2, true, 11);
INSERT INTO public.moon VALUES (39, 'Myth-1', 520.6, 7100210.5, true, 12);
INSERT INTO public.moon VALUES (40, 'Myth-2', 500.2, 7100220.8, true, 12);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'Aeron', 2100.5, 2500100.3, true, 2, 'Ocean world', 1);
INSERT INTO public.planet VALUES (2, 'Borex', 1900.2, 2500200.6, false, 1, 'Rocky desert', 1);
INSERT INTO public.planet VALUES (3, 'Cryos', 3300.8, 4100100.1, false, 2, 'Frozen planet', 2);
INSERT INTO public.planet VALUES (4, 'Pyra', 2900.4, 4100200.9, false, 1, 'Volcanic surface', 2);
INSERT INTO public.planet VALUES (5, 'Zephra', 4100.1, 6200100.2, true, 3, 'Habitable atmosphere', 3);
INSERT INTO public.planet VALUES (6, 'Korda', 3700.6, 6200200.8, false, 0, 'Gas dwarf', 3);
INSERT INTO public.planet VALUES (7, 'Helion', 2600.9, 3000100.4, false, 2, 'Hot rocky planet', 4);
INSERT INTO public.planet VALUES (8, 'Lunex', 2400.3, 3000200.7, false, 1, 'Dust planet', 4);
INSERT INTO public.planet VALUES (9, 'Nyros', 3900.7, 5400100.5, true, 3, 'Water-rich planet', 5);
INSERT INTO public.planet VALUES (10, 'Xerion', 3600.2, 5400200.9, false, 1, 'Dry rocky planet', 5);
INSERT INTO public.planet VALUES (11, 'Orbis', 2800.8, 7100100.6, false, 2, 'Dense atmosphere', 6);
INSERT INTO public.planet VALUES (12, 'Mythos', 3100.4, 7100200.3, true, 2, 'Life-supporting biosphere', 6);


--
-- Data for Name: space_station; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.space_station VALUES (1, 'Station-Aeron', 500, 'Operational', 1);
INSERT INTO public.space_station VALUES (2, 'Station-Borex', 200, 'Operational', 2);
INSERT INTO public.space_station VALUES (3, 'Station-Cryos', 200, 'Operational', 3);
INSERT INTO public.space_station VALUES (4, 'Station-Pyra', 180, 'Operational', 4);
INSERT INTO public.space_station VALUES (5, 'Station-Zephra', 550, 'Operational', 5);
INSERT INTO public.space_station VALUES (6, 'Station-Korda', 150, 'Operational', 6);
INSERT INTO public.space_station VALUES (7, 'Station-Helion', 220, 'Operational', 7);
INSERT INTO public.space_station VALUES (8, 'Station-Lunex', 180, 'Operational', 8);
INSERT INTO public.space_station VALUES (9, 'Station-Nyros', 600, 'Operational', 9);
INSERT INTO public.space_station VALUES (10, 'Station-Xerion', 160, 'Operational', 10);
INSERT INTO public.space_station VALUES (11, 'Station-Orbis', 240, 'Operational', 11);
INSERT INTO public.space_station VALUES (12, 'Station-Mythos', 650, 'Operational', 12);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Astra', 5200.5, 2500000.75, 5800.0, 2, 1);
INSERT INTO public.star VALUES (2, 'Pyros', 6100.3, 4100000.2, 6200.0, 2, 2);
INSERT INTO public.star VALUES (3, 'Cryon', 4800.8, 6200000.9, 4900.0, 2, 3);
INSERT INTO public.star VALUES (4, 'Solara', 7000.1, 3000000.4, 6100.0, 2, 4);
INSERT INTO public.star VALUES (5, 'Vortex', 6600.6, 5400000.7, 5700.0, 2, 5);
INSERT INTO public.star VALUES (6, 'Luxor', 5900.2, 7100000.8, 6000.0, 2, 6);


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 6, true);


--
-- Name: moon_moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_moon_id_seq', 40, true);


--
-- Name: planet_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_planet_id_seq', 12, true);


--
-- Name: space_station_space_station_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.space_station_space_station_id_seq', 12, true);


--
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_star_id_seq', 6, true);


--
-- Name: galaxy galaxy_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_name_key UNIQUE (name);


--
-- Name: galaxy galaxy_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_pkey PRIMARY KEY (galaxy_id);


--
-- Name: moon moon_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_name_key UNIQUE (name);


--
-- Name: moon moon_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_pkey PRIMARY KEY (moon_id);


--
-- Name: planet planet_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_name_key UNIQUE (name);


--
-- Name: planet planet_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_pkey PRIMARY KEY (planet_id);


--
-- Name: space_station space_station_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.space_station
    ADD CONSTRAINT space_station_name_key UNIQUE (name);


--
-- Name: space_station space_station_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.space_station
    ADD CONSTRAINT space_station_pkey PRIMARY KEY (space_station_id);


--
-- Name: star star_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_name_key UNIQUE (name);


--
-- Name: star star_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_pkey PRIMARY KEY (star_id);


--
-- Name: moon moon_planet_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_planet_id_fkey FOREIGN KEY (planet_id) REFERENCES public.planet(planet_id);


--
-- Name: planet planet_star_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_star_id_fkey FOREIGN KEY (star_id) REFERENCES public.star(star_id);


--
-- Name: space_station space_station_planet_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.space_station
    ADD CONSTRAINT space_station_planet_id_fkey FOREIGN KEY (planet_id) REFERENCES public.planet(planet_id);


--
-- Name: star star_galaxy_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_galaxy_id_fkey FOREIGN KEY (galaxy_id) REFERENCES public.galaxy(galaxy_id);


--
-- PostgreSQL database dump complete
--

