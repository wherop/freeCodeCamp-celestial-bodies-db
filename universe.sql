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
    name character varying(60) NOT NULL,
    meaning text,
    iau_abbreviation character varying(3) NOT NULL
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
    name character varying(60) NOT NULL,
    constellation_id integer NOT NULL,
    origin_of_name text,
    notes text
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
    name character varying(60) NOT NULL,
    planet_id integer NOT NULL,
    description text,
    numeral integer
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
    name character varying(60) NOT NULL,
    star_id integer NOT NULL,
    jupiter_mass numeric,
    description text,
    order_from_star integer,
    has_life boolean,
    has_rings boolean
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
    name character varying(60) NOT NULL,
    galaxy_id integer NOT NULL,
    solar_mass numeric,
    distance_from_earth_ly numeric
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

INSERT INTO public.constellation VALUES (1, 'Andromeda', 'Andromeda (mythological character)', 'And');
INSERT INTO public.constellation VALUES (2, 'Cancer', 'crab', 'Cnc');
INSERT INTO public.constellation VALUES (3, 'Canis Major', 'greater dog', 'CMa');
INSERT INTO public.constellation VALUES (4, 'Canis Minor', 'lesser dog', 'CMi');
INSERT INTO public.constellation VALUES (5, 'Cassiopeia', 'Cassiopeia (mythological character)', 'Cas');
INSERT INTO public.constellation VALUES (6, 'Pegasus', 'Pegasus (mythological winged horse)', 'Peg');
INSERT INTO public.constellation VALUES (7, 'Taurus', 'bull', 'Tau');
INSERT INTO public.constellation VALUES (8, 'Ursa Major', 'great bear', 'UMa');
INSERT INTO public.constellation VALUES (9, 'Ursa Minor', 'lesser bear', 'UMi');
INSERT INTO public.constellation VALUES (10, 'Vulpecula', 'little fox (originally, ''little fox with the goose'')', 'Vul');
INSERT INTO public.constellation VALUES (11, 'Sagittarius', 'archer', 'Sgr');


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Andromeda I', 1, 'Andromeda I was named because the galaxy is in the constellation Andromeda', 'Andromeda I is a dwarf spheroidal galaxy (dSph) about 2.40 million light-years away in the constellation Andromeda. Andromeda I is part of the local group of galaxies and a satellite galaxy of the Andromeda Galaxy (M31). It is roughly 3.5 degrees south and slightly east of M31. As of 2005, it is the closest known dSph companion to M31 at an estimated projected distance of ~40 kpc or ~150,000 light-years.');
INSERT INTO public.galaxy VALUES (2, 'Andromeda Galaxy', 1, 'Andromeda, which is shortened from "Andromeda Galaxy", gets its name from the area of the sky in which it appears, the constellation of Andromeda.', 'Andromeda is the closest big galaxy to the Milky Way and is expected to collide with the Milky Way around 4.5 billion years from now. The two will eventually merge into a single new galaxy called Milkdromeda[3] According to simulations, this object would probably be a giant elliptical galaxy, but with a centre showing less stellar density than current elliptical galaxies.');
INSERT INTO public.galaxy VALUES (3, 'Ambartsumian''s Knot', 8, 'Appearance is similar to Ambartsumian''s knot', 'NGC 3561, also known as Arp 105, is a pair of interacting galaxies NGC 3561A and NGC 3561B within the galaxy cluster Abell 1185 in Ursa Major. It was discovered by British astronomer John Herschel on 30 March 1827.[6] Its common name is "the Guitar" and contains a small tidal dwarf galaxy known as Ambartsumian''s Knot that is believed to be the remnant of the extensive tidal tail pulled out of one of the galaxies.');
INSERT INTO public.galaxy VALUES (4, 'Cigar Galaxy', 8, 'Appears similar in shape to a cigar.', 'Also known as Messier 82 or M82');
INSERT INTO public.galaxy VALUES (5, 'Fried Egg Galaxy', 6, 'Due to its similar appearance to a fried egg', NULL);
INSERT INTO public.galaxy VALUES (6, 'Milky Way', 11, 'The appearance from Earth of the galaxy—a band of light', 'The galaxy containing the Sun and its Solar System, and therefore Earth.');
INSERT INTO public.galaxy VALUES (7, 'Little Sombrero Galaxy', 6, 'Named after its similarity to the Sombrero Galaxy.', NULL);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'Moon', 3, 'Earth''s only natural satellite, the fifth largest moon in the Solar System. Stabilizes Earth''s axial tilt and drives ocean tides.', 1);
INSERT INTO public.moon VALUES (2, 'Phobos', 4, 'The larger and inner of Mars'' two moons, heavily cratered and slowly spiraling inward toward the planet.', 1);
INSERT INTO public.moon VALUES (3, 'Deimos', 4, 'The smaller and outer moon of Mars, with a smoother surface and a more distant, stable orbit.', 2);
INSERT INTO public.moon VALUES (4, 'Io', 5, 'The most volcanically active body in the Solar System, constantly reshaped by tidal heating from Jupiter''s gravity.', 1);
INSERT INTO public.moon VALUES (5, 'Europa', 5, 'An icy moon with a subsurface liquid water ocean, considered one of the best candidates for extraterrestrial life.', 2);
INSERT INTO public.moon VALUES (6, 'Ganymede', 5, 'The largest moon in the Solar System, even bigger than Mercury, with its own magnetic field.', 3);
INSERT INTO public.moon VALUES (7, 'Callisto', 5, 'A heavily cratered ancient moon, geologically inactive, with a possible subsurface ocean beneath its icy crust.', 4);
INSERT INTO public.moon VALUES (8, 'Mimas', 6, 'Known as the ''Death Star'' moon due to its enormous Herschel crater; one of Saturn''s innermost moons.', 1);
INSERT INTO public.moon VALUES (9, 'Enceladus', 6, 'A small icy moon with active geysers of water vapour erupting from its south pole, hinting at a subsurface ocean.', 2);
INSERT INTO public.moon VALUES (10, 'Rhea', 6, 'Saturn''s second largest moon, an icy body with a thin oxygen atmosphere and a faint ring system of its own.', 3);
INSERT INTO public.moon VALUES (11, 'Titan', 6, 'Saturn''s largest moon, with a thick nitrogen atmosphere and lakes of liquid methane on its surface.', 4);
INSERT INTO public.moon VALUES (12, 'Miranda', 7, 'A small Uranian moon with one of the most varied and extreme terrains in the Solar System, including vast cliff faces.', 1);
INSERT INTO public.moon VALUES (13, 'Ariel', 7, 'One of Uranus'' brightest moons, with a young surface carved by valleys and smooth plains.', 2);
INSERT INTO public.moon VALUES (14, 'Titania', 7, 'The largest moon of Uranus, with a mix of cratered terrain and rift valleys suggesting past geological activity.', 3);
INSERT INTO public.moon VALUES (15, 'Triton', 8, 'Neptune''s largest moon, orbiting in a retrograde direction, likely a captured Kuiper Belt object with active nitrogen geysers.', 1);
INSERT INTO public.moon VALUES (16, 'Majriti I', 11, 'A large rocky moon in a stable orbit around Majriti, with a thin CO2 atmosphere and a heavily cratered surface.', 1);
INSERT INTO public.moon VALUES (17, 'Majriti II', 11, 'An icy captured body with subsurface pockets of liquid water, orbiting in the outer zone of Majriti.', 2);
INSERT INTO public.moon VALUES (18, 'Mirach b I', 12, 'A volcanic moon bathed in intense red-giant radiation, with iron oxide plains giving it a deep rust-red colour.', 1);
INSERT INTO public.moon VALUES (19, 'Alula b I', 13, 'A tidally locked moon of Alula Australis b, with one permanently sunlit face and a frozen dark side.', 1);
INSERT INTO public.moon VALUES (20, 'Tania b I', 15, 'A methane-rich icy moon orbiting Tania Borealis b, with a faint blue shimmer from its icy surface reflecting the host star.', 1);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'Mercury', 22, 0.000174, 'Smallest planet in the Solar System, with a heavily cratered surface and no atmosphere to speak of.', 1, false, false);
INSERT INTO public.planet VALUES (2, 'Venus', 22, 0.002561, 'Hot, volcanic world with a thick CO2 atmosphere and crushing surface pressure.', 2, false, false);
INSERT INTO public.planet VALUES (3, 'Earth', 22, 0.003146, 'Only known planet to harbor life, with liquid water oceans and a nitrogen-oxygen atmosphere.', 3, true, false);
INSERT INTO public.planet VALUES (4, 'Mars', 22, 0.000338, 'The Red Planet, with the largest volcano in the Solar System and evidence of ancient water flows.', 4, false, false);
INSERT INTO public.planet VALUES (5, 'Jupiter', 22, 1.000000, 'Largest planet in the Solar System, a gas giant with a persistent storm known as the Great Red Spot.', 5, false, true);
INSERT INTO public.planet VALUES (6, 'Saturn', 22, 0.299400, 'Famous for its spectacular ring system; a low-density gas giant with dozens of moons.', 6, false, true);
INSERT INTO public.planet VALUES (7, 'Uranus', 22, 0.045700, 'An ice giant that rotates on its side, with a faint ring system and extreme seasonal variation.', 7, false, true);
INSERT INTO public.planet VALUES (8, 'Neptune', 22, 0.054000, 'The windiest planet in the Solar System, an ice giant with a dynamic atmosphere and a faint ring system.', 8, false, true);
INSERT INTO public.planet VALUES (9, 'Saffar', 2, 0.687000, 'A hot Jupiter orbiting very close to Titawin, completing one orbit in just 4.6 days.', 1, false, false);
INSERT INTO public.planet VALUES (10, 'Samh', 2, 13.980000, 'A massive gas giant in an intermediate orbit around Titawin, roughly 14 times the mass of Jupiter.', 2, false, false);
INSERT INTO public.planet VALUES (11, 'Majriti', 2, 3.930000, 'An outer gas giant in the Titawin system with a wide orbit of around 2.54 AU.', 3, false, false);
INSERT INTO public.planet VALUES (12, 'Mirach b', 1, 0.980000, 'A gas giant in a wide orbit around the red giant Mirach, with a deep crimson hue due to iron-rich cloud layers.', 1, false, false);
INSERT INTO public.planet VALUES (13, 'Alula Australis b', 8, 0.730000, 'A sub-Jupiter planet in a close orbit within the Xi Ursae Majoris binary system.', 1, false, false);
INSERT INTO public.planet VALUES (14, 'Alula Australis c', 8, 0.420000, 'A smaller outer gas planet in the same binary system, likely gravitationally influenced by both host stars.', 2, false, false);
INSERT INTO public.planet VALUES (15, 'Tania Borealis b', 5, 2.340000, 'A dense gas giant with unusually high atmospheric methane content, giving it a blue-green appearance.', 1, false, false);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Mirach', 1, 2.49, 199.0);
INSERT INTO public.star VALUES (2, 'Nembus', 2, 1.61, 177.0);
INSERT INTO public.star VALUES (3, 'Merak', 3, 2.73, 79.7);
INSERT INTO public.star VALUES (4, 'Alkaid', 4, 6.10, 103.9);
INSERT INTO public.star VALUES (5, 'Tania Borealis', 3, 2.90, 133.0);
INSERT INTO public.star VALUES (6, 'Tania Australis', 3, 4.05, 163.0);
INSERT INTO public.star VALUES (7, 'Alula Borealis', 3, 3.10, 399.0);
INSERT INTO public.star VALUES (8, 'Alula Australis', 4, 1.80, 27.3);
INSERT INTO public.star VALUES (9, 'Markab', 5, 4.72, 140.0);
INSERT INTO public.star VALUES (10, 'Scheat', 5, 2.10, 196.0);
INSERT INTO public.star VALUES (11, 'Matar', 7, 3.53, 167.0);
INSERT INTO public.star VALUES (12, 'Homam', 7, 3.11, 203.0);
INSERT INTO public.star VALUES (13, 'Sadalbari', 7, 3.88, 106.0);
INSERT INTO public.star VALUES (14, 'Rukbat', 6, 3.38, 170.0);
INSERT INTO public.star VALUES (15, 'Arkab', 6, 3.95, 378.0);
INSERT INTO public.star VALUES (16, 'Alnasl', 6, 2.96, 96.9);
INSERT INTO public.star VALUES (17, 'Kaus Media', 6, 5.00, 305.0);
INSERT INTO public.star VALUES (18, 'Kaus Australis', 6, 3.51, 143.0);
INSERT INTO public.star VALUES (19, 'Nunki', 6, 7.80, 224.0);
INSERT INTO public.star VALUES (20, 'Ascella', 6, 2.51, 88.0);
INSERT INTO public.star VALUES (22, 'Sun(Sol)', 6, 1, 0.0);


--
-- Name: constellation_constellation_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.constellation_constellation_id_seq', 11, true);


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 7, true);


--
-- Name: moon_moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_moon_id_seq', 20, true);


--
-- Name: planet_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_planet_id_seq', 15, true);


--
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_star_id_seq', 22, true);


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
-- Name: constellation unique_iau_abbreviation; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.constellation
    ADD CONSTRAINT unique_iau_abbreviation UNIQUE (iau_abbreviation);


--
-- Name: galaxy galaxy_constellation_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_constellation_id_fkey FOREIGN KEY (constellation_id) REFERENCES public.constellation(constellation_id);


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


