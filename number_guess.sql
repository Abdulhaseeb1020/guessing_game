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

DROP DATABASE number_guess;
--
-- Name: number_guess; Type: DATABASE; Schema: -; Owner: freecodecamp
--

CREATE DATABASE number_guess WITH TEMPLATE = template0 ENCODING = 'UTF8' LC_COLLATE = 'C.UTF-8' LC_CTYPE = 'C.UTF-8';


ALTER DATABASE number_guess OWNER TO freecodecamp;

\connect number_guess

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
-- Name: games; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.games (
    game_id integer NOT NULL,
    user_id integer NOT NULL,
    number_of_guesses integer NOT NULL
);


ALTER TABLE public.games OWNER TO freecodecamp;

--
-- Name: games_game_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.games_game_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.games_game_id_seq OWNER TO freecodecamp;

--
-- Name: games_game_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.games_game_id_seq OWNED BY public.games.game_id;


--
-- Name: users; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.users (
    user_id integer NOT NULL,
    username character varying(22) NOT NULL
);


ALTER TABLE public.users OWNER TO freecodecamp;

--
-- Name: users_user_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.users_user_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.users_user_id_seq OWNER TO freecodecamp;

--
-- Name: users_user_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.users_user_id_seq OWNED BY public.users.user_id;


--
-- Name: games game_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.games ALTER COLUMN game_id SET DEFAULT nextval('public.games_game_id_seq'::regclass);


--
-- Name: users user_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.users ALTER COLUMN user_id SET DEFAULT nextval('public.users_user_id_seq'::regclass);


--
-- Data for Name: games; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.games VALUES (1, 2, 993);
INSERT INTO public.games VALUES (2, 3, 882);
INSERT INTO public.games VALUES (3, 2, 156);
INSERT INTO public.games VALUES (4, 2, 978);
INSERT INTO public.games VALUES (5, 2, 576);
INSERT INTO public.games VALUES (6, 4, 797);
INSERT INTO public.games VALUES (7, 5, 718);
INSERT INTO public.games VALUES (8, 4, 324);
INSERT INTO public.games VALUES (9, 4, 500);
INSERT INTO public.games VALUES (10, 4, 609);
INSERT INTO public.games VALUES (11, 6, 529);
INSERT INTO public.games VALUES (12, 7, 788);
INSERT INTO public.games VALUES (13, 6, 301);
INSERT INTO public.games VALUES (14, 6, 417);
INSERT INTO public.games VALUES (15, 6, 68);
INSERT INTO public.games VALUES (16, 8, 226);
INSERT INTO public.games VALUES (17, 9, 206);
INSERT INTO public.games VALUES (18, 8, 631);
INSERT INTO public.games VALUES (19, 8, 137);
INSERT INTO public.games VALUES (20, 8, 27);
INSERT INTO public.games VALUES (21, 10, 650);
INSERT INTO public.games VALUES (22, 10, 876);
INSERT INTO public.games VALUES (23, 11, 722);
INSERT INTO public.games VALUES (24, 11, 144);
INSERT INTO public.games VALUES (25, 10, 840);
INSERT INTO public.games VALUES (26, 10, 753);
INSERT INTO public.games VALUES (27, 10, 672);
INSERT INTO public.games VALUES (28, 12, 254);
INSERT INTO public.games VALUES (29, 12, 917);
INSERT INTO public.games VALUES (30, 13, 481);
INSERT INTO public.games VALUES (31, 13, 808);
INSERT INTO public.games VALUES (32, 12, 6);
INSERT INTO public.games VALUES (33, 12, 989);
INSERT INTO public.games VALUES (34, 12, 87);
INSERT INTO public.games VALUES (35, 14, 911);
INSERT INTO public.games VALUES (36, 14, 494);
INSERT INTO public.games VALUES (37, 15, 808);
INSERT INTO public.games VALUES (38, 15, 556);
INSERT INTO public.games VALUES (39, 14, 272);
INSERT INTO public.games VALUES (40, 14, 334);
INSERT INTO public.games VALUES (41, 14, 326);
INSERT INTO public.games VALUES (42, 16, 195);
INSERT INTO public.games VALUES (43, 16, 526);
INSERT INTO public.games VALUES (44, 17, 987);
INSERT INTO public.games VALUES (45, 17, 2);
INSERT INTO public.games VALUES (46, 16, 185);
INSERT INTO public.games VALUES (47, 16, 830);
INSERT INTO public.games VALUES (48, 16, 927);
INSERT INTO public.games VALUES (49, 18, 195);
INSERT INTO public.games VALUES (50, 18, 282);
INSERT INTO public.games VALUES (51, 19, 961);
INSERT INTO public.games VALUES (52, 19, 308);
INSERT INTO public.games VALUES (53, 18, 415);
INSERT INTO public.games VALUES (54, 18, 198);
INSERT INTO public.games VALUES (55, 18, 464);
INSERT INTO public.games VALUES (56, 20, 785);
INSERT INTO public.games VALUES (57, 20, 103);
INSERT INTO public.games VALUES (58, 21, 17);
INSERT INTO public.games VALUES (59, 21, 161);
INSERT INTO public.games VALUES (60, 20, 855);
INSERT INTO public.games VALUES (61, 20, 292);
INSERT INTO public.games VALUES (62, 20, 394);
INSERT INTO public.games VALUES (63, 22, 797);
INSERT INTO public.games VALUES (64, 22, 542);
INSERT INTO public.games VALUES (65, 23, 471);
INSERT INTO public.games VALUES (66, 23, 459);
INSERT INTO public.games VALUES (67, 22, 254);
INSERT INTO public.games VALUES (68, 22, 729);
INSERT INTO public.games VALUES (69, 22, 150);
INSERT INTO public.games VALUES (70, 24, 325);
INSERT INTO public.games VALUES (71, 24, 570);
INSERT INTO public.games VALUES (72, 25, 710);
INSERT INTO public.games VALUES (73, 25, 796);
INSERT INTO public.games VALUES (74, 24, 481);
INSERT INTO public.games VALUES (75, 24, 435);
INSERT INTO public.games VALUES (76, 24, 147);
INSERT INTO public.games VALUES (77, 26, 491);
INSERT INTO public.games VALUES (78, 26, 516);
INSERT INTO public.games VALUES (79, 27, 205);
INSERT INTO public.games VALUES (80, 27, 104);
INSERT INTO public.games VALUES (81, 26, 560);
INSERT INTO public.games VALUES (82, 26, 704);
INSERT INTO public.games VALUES (83, 26, 485);
INSERT INTO public.games VALUES (84, 28, 37);
INSERT INTO public.games VALUES (85, 28, 148);
INSERT INTO public.games VALUES (86, 29, 434);
INSERT INTO public.games VALUES (87, 29, 621);
INSERT INTO public.games VALUES (88, 28, 526);
INSERT INTO public.games VALUES (89, 28, 582);
INSERT INTO public.games VALUES (90, 28, 845);
INSERT INTO public.games VALUES (91, 30, 489);
INSERT INTO public.games VALUES (92, 30, 214);
INSERT INTO public.games VALUES (93, 31, 816);
INSERT INTO public.games VALUES (94, 31, 857);
INSERT INTO public.games VALUES (95, 30, 293);
INSERT INTO public.games VALUES (96, 30, 464);
INSERT INTO public.games VALUES (97, 30, 933);
INSERT INTO public.games VALUES (98, 32, 6);
INSERT INTO public.games VALUES (99, 33, 836);
INSERT INTO public.games VALUES (100, 33, 992);
INSERT INTO public.games VALUES (101, 34, 482);
INSERT INTO public.games VALUES (102, 34, 82);
INSERT INTO public.games VALUES (103, 33, 264);
INSERT INTO public.games VALUES (104, 33, 5);
INSERT INTO public.games VALUES (105, 33, 543);
INSERT INTO public.games VALUES (106, 35, 957);
INSERT INTO public.games VALUES (107, 35, 128);
INSERT INTO public.games VALUES (108, 36, 472);
INSERT INTO public.games VALUES (109, 36, 39);
INSERT INTO public.games VALUES (110, 35, 716);
INSERT INTO public.games VALUES (111, 35, 28);
INSERT INTO public.games VALUES (112, 35, 954);
INSERT INTO public.games VALUES (113, 37, 881);
INSERT INTO public.games VALUES (114, 37, 933);
INSERT INTO public.games VALUES (115, 38, 871);
INSERT INTO public.games VALUES (116, 38, 149);
INSERT INTO public.games VALUES (117, 37, 851);
INSERT INTO public.games VALUES (118, 37, 335);
INSERT INTO public.games VALUES (119, 37, 988);
INSERT INTO public.games VALUES (120, 39, 397);
INSERT INTO public.games VALUES (121, 39, 536);
INSERT INTO public.games VALUES (122, 40, 218);
INSERT INTO public.games VALUES (123, 40, 883);
INSERT INTO public.games VALUES (124, 39, 544);
INSERT INTO public.games VALUES (125, 39, 356);
INSERT INTO public.games VALUES (126, 39, 571);


--
-- Data for Name: users; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.users VALUES (1, 'haseeb');
INSERT INTO public.users VALUES (2, 'user_1797052871585');
INSERT INTO public.users VALUES (3, 'user_1797052871584');
INSERT INTO public.users VALUES (4, 'user_1797052963180');
INSERT INTO public.users VALUES (5, 'user_1797052963179');
INSERT INTO public.users VALUES (6, 'user_1797053004575');
INSERT INTO public.users VALUES (7, 'user_1797053004574');
INSERT INTO public.users VALUES (8, 'user_1797053021001');
INSERT INTO public.users VALUES (9, 'user_1797053021000');
INSERT INTO public.users VALUES (10, 'user_1797053135693');
INSERT INTO public.users VALUES (11, 'user_1797053135692');
INSERT INTO public.users VALUES (12, 'user_1797053256202');
INSERT INTO public.users VALUES (13, 'user_1797053256201');
INSERT INTO public.users VALUES (14, 'user_1797053384894');
INSERT INTO public.users VALUES (15, 'user_1797053384893');
INSERT INTO public.users VALUES (16, 'user_1797053401844');
INSERT INTO public.users VALUES (17, 'user_1797053401843');
INSERT INTO public.users VALUES (18, 'user_1797053551529');
INSERT INTO public.users VALUES (19, 'user_1797053551528');
INSERT INTO public.users VALUES (20, 'user_1797053556201');
INSERT INTO public.users VALUES (21, 'user_1797053556200');
INSERT INTO public.users VALUES (22, 'user_1797053664917');
INSERT INTO public.users VALUES (23, 'user_1797053664916');
INSERT INTO public.users VALUES (24, 'user_1797053762549');
INSERT INTO public.users VALUES (25, 'user_1797053762548');
INSERT INTO public.users VALUES (26, 'user_1797053774127');
INSERT INTO public.users VALUES (27, 'user_1797053774126');
INSERT INTO public.users VALUES (28, 'user_1797053814032');
INSERT INTO public.users VALUES (29, 'user_1797053814031');
INSERT INTO public.users VALUES (30, 'user_1797053868693');
INSERT INTO public.users VALUES (31, 'user_1797053868692');
INSERT INTO public.users VALUES (32, 'abdul');
INSERT INTO public.users VALUES (33, 'user_1797053916108');
INSERT INTO public.users VALUES (34, 'user_1797053916107');
INSERT INTO public.users VALUES (35, 'user_1797053930294');
INSERT INTO public.users VALUES (36, 'user_1797053930293');
INSERT INTO public.users VALUES (37, 'user_1797054188333');
INSERT INTO public.users VALUES (38, 'user_1797054188332');
INSERT INTO public.users VALUES (39, 'user_1797054408453');
INSERT INTO public.users VALUES (40, 'user_1797054408452');


--
-- Name: games_game_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.games_game_id_seq', 126, true);


--
-- Name: users_user_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.users_user_id_seq', 40, true);


--
-- Name: games games_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.games
    ADD CONSTRAINT games_pkey PRIMARY KEY (game_id);


--
-- Name: users users_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_pkey PRIMARY KEY (user_id);


--
-- Name: users users_username_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_username_key UNIQUE (username);


--
-- Name: games games_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.games
    ADD CONSTRAINT games_user_id_fkey FOREIGN KEY (user_id) REFERENCES public.users(user_id);


--
-- PostgreSQL database dump complete
--

