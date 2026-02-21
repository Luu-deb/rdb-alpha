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
-- Name: constellation; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.constellation (
    constellation_id integer NOT NULL,
    name character varying(30) NOT NULL,
    has_life boolean,
    description text,
    distance_from_earth numeric(4,2)
);


ALTER TABLE public.constellation OWNER TO freecodecamp;

--
-- Name: constellation_constellation_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.constellation_constellation_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.constellation_constellation_id_seq OWNER TO freecodecamp;

--
-- Name: constellation_constellation_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.constellation_constellation_id_seq OWNED BY public.constellation.constellation_id;


--
-- Name: galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy (
    galaxy_id integer NOT NULL,
    name character varying NOT NULL,
    description text,
    galaxy_types character varying,
    age_in_millions_of_years integer,
    distance_from_earth numeric(4,2)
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
    planet_id integer,
    name character varying(30),
    has_life boolean NOT NULL,
    is_spherical boolean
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
    star_id integer,
    name character varying(30),
    has_life boolean NOT NULL,
    description text,
    planet_types character varying(30)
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
-- Name: star; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.star (
    star_id integer NOT NULL,
    galaxy_id integer,
    name character varying(30) NOT NULL,
    is_spherical boolean,
    constellation_id integer,
    description text,
    age_in_millions_of_years numeric(4,2),
    distance_from_earth numeric(4,2)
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
-- Name: constellation constellation_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.constellation ALTER COLUMN constellation_id SET DEFAULT nextval('public.constellation_constellation_id_seq'::regclass);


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
-- Name: star star_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star ALTER COLUMN star_id SET DEFAULT nextval('public.star_star_id_seq'::regclass);


--
-- Data for Name: constellation; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.constellation VALUES (1, 'Orion', false, 'El Cazador, muy visible desde ambos hemisferios.', 13.44);
INSERT INTO public.constellation VALUES (2, 'Osa Mayor', false, 'Contiene el asterismo del Carro.', 80.00);
INSERT INTO public.constellation VALUES (3, 'Casiopea', false, 'Reconocible por su forma de W.', 61.00);
INSERT INTO public.constellation VALUES (4, 'Lyra', false, 'Contiene la brillante estrella Vega.', 25.04);
INSERT INTO public.constellation VALUES (5, 'Cisne', false, 'Ubicada en el plano de la Via Lactea.', 15.00);
INSERT INTO public.constellation VALUES (6, 'Escorpio', false, 'Representa al escorpion mitologico.', 50.00);
INSERT INTO public.constellation VALUES (7, 'Centauro', true, 'Contiene el sistema Alpha Centauri.', 4.37);
INSERT INTO public.constellation VALUES (8, 'Pegaso', false, 'Caballo alado de la mitologia griega.', 15.00);
INSERT INTO public.constellation VALUES (9, 'Sagitario', false, 'Apunta hacia el centro de la galaxia.', 26.00);
INSERT INTO public.constellation VALUES (10, 'Can Mayor', false, 'Hogar de Sirio, la estrella mas brillante.', 8.60);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Via Lactea', 'Nuestra galaxia hogar.', 'Espiral', 13, 0.00);
INSERT INTO public.galaxy VALUES (2, 'Andromeda', 'Galaxia vecina cercana.', 'Espiral', 10, 2.54);
INSERT INTO public.galaxy VALUES (3, 'Sombrero', 'Galaxia con núcleo brillante.', 'Lenticular', 13, 29.30);
INSERT INTO public.galaxy VALUES (4, 'Triangulo', 'Tercera mas grande del grupo.', 'Espiral', 12, 2.73);
INSERT INTO public.galaxy VALUES (5, 'Centaurus A', 'Galaxia de radio cercana.', 'Eliptica', 13, 11.00);
INSERT INTO public.galaxy VALUES (6, 'Remolino', 'Galaxia espiral clasica.', 'Espiral', 4, 23.50);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 3, 'Luna', false, true);
INSERT INTO public.moon VALUES (2, 4, 'Fobos', false, false);
INSERT INTO public.moon VALUES (3, 4, 'Deimos', false, false);
INSERT INTO public.moon VALUES (4, 5, 'Io', false, true);
INSERT INTO public.moon VALUES (5, 5, 'Europa', false, true);
INSERT INTO public.moon VALUES (6, 5, 'Ganimedes', false, true);
INSERT INTO public.moon VALUES (7, 5, 'Calisto', false, true);
INSERT INTO public.moon VALUES (8, 5, 'Metis', false, false);
INSERT INTO public.moon VALUES (9, 5, 'Adrastea', false, false);
INSERT INTO public.moon VALUES (10, 6, 'Titan', false, true);
INSERT INTO public.moon VALUES (11, 6, 'Encelado', false, true);
INSERT INTO public.moon VALUES (12, 6, 'Mimas', false, true);
INSERT INTO public.moon VALUES (13, 6, 'Dione', false, true);
INSERT INTO public.moon VALUES (14, 6, 'Rea', false, true);
INSERT INTO public.moon VALUES (15, 6, 'Japeto', false, true);
INSERT INTO public.moon VALUES (16, 7, 'Ariel', false, true);
INSERT INTO public.moon VALUES (17, 7, 'Umbriel', false, true);
INSERT INTO public.moon VALUES (18, 7, 'Titania', false, true);
INSERT INTO public.moon VALUES (19, 7, 'Oberon', false, true);
INSERT INTO public.moon VALUES (20, 7, 'Miranda', false, true);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 1, 'Mercurio', false, 'Cercano al Sol.', 'Rocoso');
INSERT INTO public.planet VALUES (2, 1, 'Venus', false, 'Atmosfera densa.', 'Rocoso');
INSERT INTO public.planet VALUES (3, 1, 'Tierra', true, 'Vida confirmada.', 'Rocoso');
INSERT INTO public.planet VALUES (4, 1, 'Marte', false, 'Planeta rojo.', 'Rocoso');
INSERT INTO public.planet VALUES (5, 1, 'Jupiter', false, 'Gigante gaseoso.', 'Gaseoso');
INSERT INTO public.planet VALUES (6, 1, 'Saturno', false, 'Tiene anillos.', 'Gaseoso');
INSERT INTO public.planet VALUES (7, 1, 'Urano', false, 'Gigante helado.', 'Helado');
INSERT INTO public.planet VALUES (8, 1, 'Neptuno', false, 'Muy ventoso.', 'Helado');
INSERT INTO public.planet VALUES (9, 3, 'Proxima b', false, 'Zona habitable.', 'Rocoso');
INSERT INTO public.planet VALUES (10, 5, 'Kepler 22', false, 'Exoplaneta.', 'Rocoso');
INSERT INTO public.planet VALUES (11, 1, 'Ceres', false, 'Planeta enano.', 'Rocoso');
INSERT INTO public.planet VALUES (12, 1, 'Eris', false, 'Objeto lejano.', 'Rocoso');


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 1, 'Sol', true, 1, 'Estrella central.', 46.00, 0.00);
INSERT INTO public.star VALUES (2, 1, 'Sirio', true, 10, 'Estrella brillante.', 24.00, 8.60);
INSERT INTO public.star VALUES (3, 1, 'Proxima', true, 7, 'La mas cercana.', 48.00, 4.24);
INSERT INTO public.star VALUES (4, 1, 'Betelgeuse', true, 1, 'Supergigante roja.', 10.00, 64.25);
INSERT INTO public.star VALUES (5, 1, 'Vega', true, 4, 'Estrella blanca.', 45.00, 25.04);
INSERT INTO public.star VALUES (6, 1, 'Rigel', true, 1, 'Supergigante azul.', 8.00, 86.43);
INSERT INTO public.star VALUES (7, 1, 'Deneb', true, 5, 'Estrella lejana.', 10.00, 26.15);


--
-- Name: constellation_constellation_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.constellation_constellation_id_seq', 10, true);


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 6, true);


--
-- Name: moon_moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_moon_id_seq', 20, true);


--
-- Name: planet_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_planet_id_seq', 12, true);


--
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_star_id_seq', 7, true);


--
-- Name: constellation constellation_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.constellation
    ADD CONSTRAINT constellation_name_key UNIQUE (name);


--
-- Name: constellation constellation_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.constellation
    ADD CONSTRAINT constellation_pkey PRIMARY KEY (constellation_id);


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
-- Name: star star_galaxy_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_galaxy_id_fkey FOREIGN KEY (galaxy_id) REFERENCES public.galaxy(galaxy_id);


--
-- PostgreSQL database dump complete
--

