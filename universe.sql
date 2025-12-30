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
    name character varying(30) NOT NULL,
    star_ct_bn integer,
    satellite_galaxy_ct integer,
    distance_earth_m numeric,
    description text,
    has_active_blackhole boolean NOT NULL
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
    name character varying(30) NOT NULL,
    was_visited boolean NOT NULL,
    is_inhabitable boolean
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
-- Name: observation; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.observation (
    observation_id integer NOT NULL,
    galaxy_id integer,
    star_id integer,
    planet_id integer,
    moon_id integer,
    date_observed date NOT NULL,
    telescope_or_mission character varying(50),
    name character varying(50)
);


ALTER TABLE public.observation OWNER TO freecodecamp;

--
-- Name: observation_observation_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.observation_observation_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.observation_observation_id_seq OWNER TO freecodecamp;

--
-- Name: observation_observation_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.observation_observation_id_seq OWNED BY public.observation.observation_id;


--
-- Name: planet; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.planet (
    planet_id integer NOT NULL,
    star_id integer,
    name character varying(30) NOT NULL,
    has_life boolean NOT NULL,
    distance_from_center_m numeric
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
    planet_ct_m integer,
    is_alive boolean NOT NULL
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
-- Name: observation observation_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.observation ALTER COLUMN observation_id SET DEFAULT nextval('public.observation_observation_id_seq'::regclass);


--
-- Name: planet planet_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet ALTER COLUMN planet_id SET DEFAULT nextval('public.planet_planet_id_seq'::regclass);


--
-- Name: star star_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star ALTER COLUMN star_id SET DEFAULT nextval('public.star_star_id_seq'::regclass);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Milky Way', 250000000, 50, 0, 'Our home galaxy, spiral type', true);
INSERT INTO public.galaxy VALUES (2, 'Andromeda', 1000000000, 14, 2537000, 'Nearest large spiral galaxy', true);
INSERT INTO public.galaxy VALUES (3, 'Triangulum', 40000000, 0, 3000000, 'Smaller spiral galaxy in Local Group', false);
INSERT INTO public.galaxy VALUES (4, 'Sombrero', 80000000, 2, 29000000, 'Notable for its bright nucleus and dust', true);
INSERT INTO public.galaxy VALUES (5, 'Messier 87', 1200000000, 1, 53000000, 'Elliptical galaxy with a supermassive BH', true);
INSERT INTO public.galaxy VALUES (6, 'IC 1613', 10000000, 0, 2700000, 'Irregular galaxy, isolated and faint', false);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 3, 'Moon', true, false);
INSERT INTO public.moon VALUES (2, 4, 'Phobos', false, false);
INSERT INTO public.moon VALUES (3, 4, 'Deimos', false, false);
INSERT INTO public.moon VALUES (4, 5, 'Io', false, false);
INSERT INTO public.moon VALUES (5, 5, 'Europa', false, false);
INSERT INTO public.moon VALUES (6, 5, 'Ganymede', false, false);
INSERT INTO public.moon VALUES (7, 5, 'Callisto', false, false);
INSERT INTO public.moon VALUES (8, 6, 'Titan', false, false);
INSERT INTO public.moon VALUES (9, 6, 'Enceladus', false, false);
INSERT INTO public.moon VALUES (10, 6, 'Mimas', false, false);
INSERT INTO public.moon VALUES (11, 7, 'Proxima b Moon 1', false, false);
INSERT INTO public.moon VALUES (12, 7, 'Proxima b Moon 2', false, false);
INSERT INTO public.moon VALUES (13, 8, 'Proxima c Moon 1', false, false);
INSERT INTO public.moon VALUES (14, 9, 'Triangulum I-a', false, false);
INSERT INTO public.moon VALUES (15, 9, 'Triangulum I-b', false, false);
INSERT INTO public.moon VALUES (16, 10, 'Triangulum II-a', false, false);
INSERT INTO public.moon VALUES (17, 10, 'Triangulum II-b', false, false);
INSERT INTO public.moon VALUES (18, 11, 'Sombrero I-a', false, false);
INSERT INTO public.moon VALUES (19, 11, 'Sombrero I-b', false, false);
INSERT INTO public.moon VALUES (20, 12, 'Sombrero II-a', false, false);


--
-- Data for Name: observation; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.observation VALUES (1, 1, NULL, NULL, NULL, '2025-01-10', 'Hubble', 'Dr. Smith');
INSERT INTO public.observation VALUES (2, 2, NULL, NULL, NULL, '2025-02-15', 'James Webb', 'Dr. Lee');
INSERT INTO public.observation VALUES (3, NULL, 1, NULL, NULL, '2025-03-05', 'Hubble', 'Dr. Patel');
INSERT INTO public.observation VALUES (4, NULL, 2, NULL, NULL, '2025-03-12', 'Keck Observatory', 'Dr. Chen');
INSERT INTO public.observation VALUES (5, NULL, NULL, 3, NULL, '2025-04-01', 'Mars Rover', 'Dr. Kim');
INSERT INTO public.observation VALUES (6, NULL, NULL, 4, NULL, '2025-04-05', 'Mars Rover', 'Dr. Davis');
INSERT INTO public.observation VALUES (7, NULL, NULL, 5, NULL, '2025-04-10', 'Cassini', 'Dr. Johnson');
INSERT INTO public.observation VALUES (8, NULL, NULL, NULL, 1, '2025-05-01', 'Apollo Mission', 'Dr. Brown');
INSERT INTO public.observation VALUES (9, NULL, NULL, NULL, 2, '2025-05-03', 'Mars Recon Orbiter', 'Dr. Wilson');
INSERT INTO public.observation VALUES (10, NULL, NULL, 6, NULL, '2025-04-15', 'Cassini', 'Dr. Thompson');
INSERT INTO public.observation VALUES (11, NULL, NULL, NULL, 3, '2025-05-05', 'Galileo Mission', 'Dr. White');
INSERT INTO public.observation VALUES (12, NULL, 3, NULL, NULL, '2025-03-20', 'Keck Observatory', 'Dr. Garcia');
INSERT INTO public.observation VALUES (13, NULL, NULL, 7, NULL, '2025-06-01', 'TESS', 'Dr. Martinez');
INSERT INTO public.observation VALUES (14, NULL, NULL, 8, NULL, '2025-06-05', 'TESS', 'Dr. Robinson');
INSERT INTO public.observation VALUES (15, NULL, NULL, NULL, 4, '2025-07-01', 'Mars Recon Orbiter', 'Dr. Clark');
INSERT INTO public.observation VALUES (16, NULL, NULL, NULL, 5, '2025-07-03', 'Mars Recon Orbiter', 'Dr. Rodriguez');
INSERT INTO public.observation VALUES (17, 3, NULL, NULL, NULL, '2025-02-20', 'Hubble', 'Dr. Lewis');
INSERT INTO public.observation VALUES (18, NULL, 4, NULL, NULL, '2025-03-25', 'Keck Observatory', 'Dr. Walker');
INSERT INTO public.observation VALUES (19, NULL, NULL, 9, NULL, '2025-06-10', 'TESS', 'Dr. Hall');
INSERT INTO public.observation VALUES (20, NULL, NULL, NULL, 6, '2025-07-10', 'Voyager', 'Dr. Allen');


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 1, 'Mercury', false, 57.9);
INSERT INTO public.planet VALUES (2, 1, 'Venus', false, 108.2);
INSERT INTO public.planet VALUES (3, 1, 'Earth', true, 149.6);
INSERT INTO public.planet VALUES (4, 1, 'Mars', false, 227.9);
INSERT INTO public.planet VALUES (5, 1, 'Jupiter', false, 778.3);
INSERT INTO public.planet VALUES (6, 1, 'Saturn', false, 1427);
INSERT INTO public.planet VALUES (7, 2, 'Proxima b', false, 0.048);
INSERT INTO public.planet VALUES (8, 2, 'Proxima c', false, 0.1);
INSERT INTO public.planet VALUES (9, 3, 'Triangulum I', false, 150);
INSERT INTO public.planet VALUES (10, 3, 'Triangulum II', false, 250);
INSERT INTO public.planet VALUES (11, 4, 'Sombrero I', false, 1000);
INSERT INTO public.planet VALUES (12, 4, 'Sombrero II', false, 1500);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 1, 'Sun', 8, true);
INSERT INTO public.star VALUES (2, 1, 'Proxima Centauri', 1, true);
INSERT INTO public.star VALUES (3, 2, 'Rigel', 5, false);
INSERT INTO public.star VALUES (4, 2, 'Betelgeuse', 0, false);
INSERT INTO public.star VALUES (5, 3, 'Alpha Trianguli', 2, true);
INSERT INTO public.star VALUES (6, 4, 'Sombrero Star', 3, false);


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 1, false);


--
-- Name: moon_moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_moon_id_seq', 20, true);


--
-- Name: observation_observation_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.observation_observation_id_seq', 20, true);


--
-- Name: planet_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_planet_id_seq', 12, true);


--
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_star_id_seq', 1, false);


--
-- Name: galaxy galaxy_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_pkey PRIMARY KEY (galaxy_id);


--
-- Name: moon moon_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_pkey PRIMARY KEY (moon_id);


--
-- Name: observation observation_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.observation
    ADD CONSTRAINT observation_pkey PRIMARY KEY (observation_id);


--
-- Name: observation observation_unique; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.observation
    ADD CONSTRAINT observation_unique UNIQUE (observation_id);


--
-- Name: planet planet_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_pkey PRIMARY KEY (planet_id);


--
-- Name: star star_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_pkey PRIMARY KEY (star_id);


--
-- Name: galaxy unique_galaxy_name; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT unique_galaxy_name UNIQUE (name);


--
-- Name: moon unique_moon_name; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT unique_moon_name UNIQUE (name);


--
-- Name: planet unique_planet_name; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT unique_planet_name UNIQUE (name);


--
-- Name: star unique_star_name; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT unique_star_name UNIQUE (name);


--
-- Name: moon moon_planet_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_planet_id_fkey FOREIGN KEY (planet_id) REFERENCES public.planet(planet_id);


--
-- Name: observation observation_galaxy_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.observation
    ADD CONSTRAINT observation_galaxy_id_fkey FOREIGN KEY (galaxy_id) REFERENCES public.galaxy(galaxy_id);


--
-- Name: observation observation_moon_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.observation
    ADD CONSTRAINT observation_moon_id_fkey FOREIGN KEY (moon_id) REFERENCES public.moon(moon_id);


--
-- Name: observation observation_planet_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.observation
    ADD CONSTRAINT observation_planet_id_fkey FOREIGN KEY (planet_id) REFERENCES public.planet(planet_id);


--
-- Name: observation observation_star_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.observation
    ADD CONSTRAINT observation_star_id_fkey FOREIGN KEY (star_id) REFERENCES public.star(star_id);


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

