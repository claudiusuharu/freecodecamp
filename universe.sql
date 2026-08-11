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
    name character varying(50) NOT NULL,
    galaxy_type character varying(50) NOT NULL,
    has_life boolean DEFAULT false,
    distance_from_earth_mly integer,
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
-- Name: mission; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.mission (
    mission_id integer NOT NULL,
    name character varying(100) NOT NULL,
    planet_id integer,
    launch_year integer,
    is_successful boolean DEFAULT true,
    agency character varying(100) NOT NULL,
    description text
);


ALTER TABLE public.mission OWNER TO freecodecamp;

--
-- Name: mission_mission_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.mission_mission_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.mission_mission_id_seq OWNER TO freecodecamp;

--
-- Name: mission_mission_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.mission_mission_id_seq OWNED BY public.mission.mission_id;


--
-- Name: moon; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.moon (
    moon_id integer NOT NULL,
    name character varying(50) NOT NULL,
    planet_id integer NOT NULL,
    diameter_km integer,
    has_atmosphere boolean DEFAULT false,
    is_spherical boolean DEFAULT true,
    description text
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
    name character varying(50) NOT NULL,
    star_id integer NOT NULL,
    planet_type character varying(50),
    is_spherical boolean DEFAULT true,
    has_life boolean DEFAULT false,
    distance_from_star_million_km numeric,
    moon_count integer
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
    name character varying(50) NOT NULL,
    galaxy_id integer NOT NULL,
    star_type character varying(50),
    age_in_millions_of_years numeric,
    mass_solar_masses numeric,
    is_main_sequence boolean DEFAULT true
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
-- Name: mission mission_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.mission ALTER COLUMN mission_id SET DEFAULT nextval('public.mission_mission_id_seq'::regclass);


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
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Milky Way', 'Barred Spiral', true, 0, 'Our home galaxy, containing the Solar System.');
INSERT INTO public.galaxy VALUES (2, 'Andromeda', 'Spiral', false, 2537, 'The nearest large galaxy to the Milky Way, on a collision course with it.');
INSERT INTO public.galaxy VALUES (3, 'Triangulum', 'Spiral', false, 2723, 'The third-largest member of the Local Group.');
INSERT INTO public.galaxy VALUES (4, 'Whirlpool Galaxy', 'Spiral', false, 23000, 'Famous for its well-defined spiral arms and a companion galaxy.');
INSERT INTO public.galaxy VALUES (5, 'Sombrero Galaxy', 'Lenticular', false, 29000, 'Known for its bright nucleus and large central bulge.');
INSERT INTO public.galaxy VALUES (6, 'Cartwheel Galaxy', 'Lenticular', false, 500000, 'A ring galaxy formed by a high-speed collision with a smaller galaxy.');


--
-- Data for Name: mission; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.mission VALUES (1, 'Apollo 11', 3, 1969, true, 'NASA', 'The first crewed mission to land on Earth''s Moon.');
INSERT INTO public.mission VALUES (2, 'Voyager 1', 5, 1977, true, 'NASA', 'A probe that studied Jupiter and Saturn before entering interstellar space.');
INSERT INTO public.mission VALUES (3, 'Cassini-Huygens', 6, 1997, true, 'NASA/ESA', 'A mission that studied Saturn and its moon Titan in detail.');
INSERT INTO public.mission VALUES (4, 'Mars Pathfinder', 4, 1996, true, 'NASA', 'Delivered the Sojourner rover to explore the surface of Mars.');
INSERT INTO public.mission VALUES (5, 'Uranus Flyby Probe', 7, 2032, false, 'ESA', 'A hypothetical future probe planned to study Uranus and its moons.');


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'Moon', 3, 3474, false, true, 'Earth''s only natural satellite, responsible for tides.');
INSERT INTO public.moon VALUES (2, 'Phobos', 4, 22, false, false, 'The larger and inner of Mars'' two moons, slowly spiraling inward.');
INSERT INTO public.moon VALUES (3, 'Deimos', 4, 12, false, false, 'The smaller and outer moon of Mars.');
INSERT INTO public.moon VALUES (4, 'Io', 5, 3643, false, true, 'The most volcanically active body in the Solar System.');
INSERT INTO public.moon VALUES (5, 'Europa', 5, 3122, false, true, 'An icy moon believed to hide a subsurface ocean.');
INSERT INTO public.moon VALUES (6, 'Ganymede', 5, 5268, true, true, 'The largest moon in the Solar System, larger than Mercury.');
INSERT INTO public.moon VALUES (7, 'Callisto', 5, 4821, false, true, 'One of the most heavily cratered bodies in the Solar System.');
INSERT INTO public.moon VALUES (8, 'Titan', 6, 5150, true, true, 'Saturn''s largest moon, with a thick nitrogen atmosphere and methane lakes.');
INSERT INTO public.moon VALUES (9, 'Enceladus', 6, 504, false, true, 'An icy moon with geysers erupting from its south pole.');
INSERT INTO public.moon VALUES (10, 'Mimas', 6, 396, false, true, 'Known for its large crater giving it a Death-Star-like appearance.');
INSERT INTO public.moon VALUES (11, 'Rhea', 6, 1527, false, true, 'Saturn''s second-largest moon, made mostly of ice.');
INSERT INTO public.moon VALUES (12, 'Titania', 7, 1578, false, true, 'The largest moon of Uranus.');
INSERT INTO public.moon VALUES (13, 'Oberon', 7, 1523, false, true, 'The outermost major moon of Uranus.');
INSERT INTO public.moon VALUES (14, 'Miranda', 7, 471, false, true, 'Known for its extreme and varied terrain.');
INSERT INTO public.moon VALUES (15, 'Triton', 8, 2707, true, true, 'Neptune''s largest moon, likely a captured Kuiper Belt object.');
INSERT INTO public.moon VALUES (16, 'Nereid', 8, 340, false, true, 'One of the most distant and eccentric moons of Neptune.');
INSERT INTO public.moon VALUES (17, 'Sirius Prime I', 9, 1800, false, true, 'A rocky moon orbiting the fictional planet Sirius Prime.');
INSERT INTO public.moon VALUES (18, 'Betelgeuse I-a', 10, 2200, true, true, 'A cloud-covered moon orbiting a gas giant near Betelgeuse.');
INSERT INTO public.moon VALUES (19, 'Betelgeuse I-b', 10, 950, false, false, 'A small, irregularly shaped moon.');
INSERT INTO public.moon VALUES (20, 'Betelgeuse II-a', 11, 1650, false, true, 'An icy moon reflecting the red light of its parent star.');
INSERT INTO public.moon VALUES (21, 'Alpheratz Minor Moon', 12, 1200, false, true, 'The sole natural satellite of Alpheratz Minor.');
INSERT INTO public.moon VALUES (22, 'Mirach Prime Moon', 13, 2600, true, true, 'A moon with a thin methane atmosphere.');
INSERT INTO public.moon VALUES (23, 'Algol B-a', 14, 800, false, true, 'The inner moon of Algol B.');
INSERT INTO public.moon VALUES (24, 'Algol B-b', 14, 650, false, false, 'The outer, irregularly shaped moon of Algol B.');


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'Mercury', 1, 'Terrestrial', true, false, 57.9, 0);
INSERT INTO public.planet VALUES (2, 'Venus', 1, 'Terrestrial', true, false, 108.2, 0);
INSERT INTO public.planet VALUES (3, 'Earth', 1, 'Terrestrial', true, true, 149.6, 1);
INSERT INTO public.planet VALUES (4, 'Mars', 1, 'Terrestrial', true, false, 227.9, 2);
INSERT INTO public.planet VALUES (5, 'Jupiter', 1, 'Gas Giant', true, false, 778.5, 4);
INSERT INTO public.planet VALUES (6, 'Saturn', 1, 'Gas Giant', true, false, 1434.0, 4);
INSERT INTO public.planet VALUES (7, 'Uranus', 1, 'Ice Giant', true, false, 2871.0, 3);
INSERT INTO public.planet VALUES (8, 'Neptune', 1, 'Ice Giant', true, false, 4495.0, 2);
INSERT INTO public.planet VALUES (9, 'Sirius Prime', 2, 'Terrestrial', true, false, 89.0, 1);
INSERT INTO public.planet VALUES (10, 'Betelgeuse I', 3, 'Gas Giant', true, false, 450.0, 2);
INSERT INTO public.planet VALUES (11, 'Betelgeuse II', 3, 'Ice Giant', true, false, 980.0, 1);
INSERT INTO public.planet VALUES (12, 'Alpheratz Minor', 4, 'Terrestrial', true, false, 120.0, 1);
INSERT INTO public.planet VALUES (13, 'Mirach Prime', 5, 'Gas Giant', true, false, 610.0, 1);
INSERT INTO public.planet VALUES (14, 'Algol B', 6, 'Terrestrial', true, false, 75.0, 2);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Sun', 1, 'G-type Main Sequence', 4600, 1.00, true);
INSERT INTO public.star VALUES (2, 'Sirius', 1, 'A-type Main Sequence', 242, 2.02, true);
INSERT INTO public.star VALUES (3, 'Betelgeuse', 1, 'Red Supergiant', 10, 16.50, false);
INSERT INTO public.star VALUES (4, 'Alpheratz', 2, 'Blue Subgiant', 60, 3.80, false);
INSERT INTO public.star VALUES (5, 'Mirach', 2, 'Red Giant', 7000, 2.49, false);
INSERT INTO public.star VALUES (6, 'Algol', 3, 'Eclipsing Binary', 300, 3.17, true);
INSERT INTO public.star VALUES (7, 'Deneb', 4, 'Blue Supergiant', 10, 19.00, false);


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 6, true);


--
-- Name: mission_mission_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.mission_mission_id_seq', 5, true);


--
-- Name: moon_moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_moon_id_seq', 24, true);


--
-- Name: planet_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_planet_id_seq', 14, true);


--
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_star_id_seq', 7, true);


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
-- Name: mission mission_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.mission
    ADD CONSTRAINT mission_name_key UNIQUE (name);


--
-- Name: mission mission_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.mission
    ADD CONSTRAINT mission_pkey PRIMARY KEY (mission_id);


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
-- Name: mission mission_planet_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.mission
    ADD CONSTRAINT mission_planet_id_fkey FOREIGN KEY (planet_id) REFERENCES public.planet(planet_id);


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

