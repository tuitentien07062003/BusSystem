--
-- PostgreSQL database dump
--

\restrict A9vmXn63n7jGkwDzQhNBEoSBKGiRJBjOSWKIVCgGrdl1b2eFrnSJDFWcXjlkuxs

-- Dumped from database version 18.0
-- Dumped by pg_dump version 18.0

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

ALTER TABLE IF EXISTS ONLY public.vehicles DROP CONSTRAINT IF EXISTS vehicles_vehicle_type_id_fkey;
ALTER TABLE IF EXISTS ONLY public.rosters DROP CONSTRAINT IF EXISTS rosters_shift_template_id_fkey;
ALTER TABLE IF EXISTS ONLY public.rosters DROP CONSTRAINT IF EXISTS rosters_employee_id_fkey;
ALTER TABLE IF EXISTS ONLY public.incident_actions DROP CONSTRAINT IF EXISTS incident_actions_incident_id_fkey;
ALTER TABLE IF EXISTS ONLY public.duty_assignments DROP CONSTRAINT IF EXISTS duty_assignments_vehicle_id_fkey;
ALTER TABLE IF EXISTS ONLY public.duty_assignments DROP CONSTRAINT IF EXISTS duty_assignments_shift_template_id_fkey;
ALTER TABLE IF EXISTS ONLY public.duty_assignments DROP CONSTRAINT IF EXISTS duty_assignments_employee_id_fkey;
ALTER TABLE IF EXISTS ONLY public.duty_assignments DROP CONSTRAINT IF EXISTS duty_assignments_co_driver_id_fkey;
DROP INDEX IF EXISTS public.vehicles_is_active;
DROP INDEX IF EXISTS public.vehicles_depot_id;
DROP INDEX IF EXISTS public.shift_swap_requests_duty_assignment_id;
DROP INDEX IF EXISTS public.rosters_employee_id_date;
DROP INDEX IF EXISTS public.rosters_date;
DROP INDEX IF EXISTS public.incidents_trip_id;
DROP INDEX IF EXISTS public.incidents_status;
DROP INDEX IF EXISTS public.incidents_created_at;
DROP INDEX IF EXISTS public.incident_actions_incident_id;
DROP INDEX IF EXISTS public.employees_type;
DROP INDEX IF EXISTS public.employees_is_active;
DROP INDEX IF EXISTS public.duty_assignments_vehicle_id_date;
DROP INDEX IF EXISTS public.duty_assignments_employee_id_date;
DROP INDEX IF EXISTS public.duty_assignments_date;
DROP INDEX IF EXISTS public.driver_unavailability_driver_id_date_from_date_to;
ALTER TABLE IF EXISTS ONLY public.vehicles DROP CONSTRAINT IF EXISTS vehicles_vehicle_code_key;
ALTER TABLE IF EXISTS ONLY public.vehicles DROP CONSTRAINT IF EXISTS vehicles_pkey;
ALTER TABLE IF EXISTS ONLY public.vehicles DROP CONSTRAINT IF EXISTS vehicles_license_plate_key;
ALTER TABLE IF EXISTS ONLY public.vehicle_types DROP CONSTRAINT IF EXISTS vehicle_types_type_code_key;
ALTER TABLE IF EXISTS ONLY public.vehicle_types DROP CONSTRAINT IF EXISTS vehicle_types_pkey;
ALTER TABLE IF EXISTS ONLY public.shift_templates DROP CONSTRAINT IF EXISTS shift_templates_pkey;
ALTER TABLE IF EXISTS ONLY public.shift_templates DROP CONSTRAINT IF EXISTS shift_templates_code_key;
ALTER TABLE IF EXISTS ONLY public.shift_swap_requests DROP CONSTRAINT IF EXISTS shift_swap_requests_pkey;
ALTER TABLE IF EXISTS ONLY public.rosters DROP CONSTRAINT IF EXISTS rosters_pkey;
ALTER TABLE IF EXISTS ONLY public.incidents DROP CONSTRAINT IF EXISTS incidents_pkey;
ALTER TABLE IF EXISTS ONLY public.incidents DROP CONSTRAINT IF EXISTS incidents_incident_code_key;
ALTER TABLE IF EXISTS ONLY public.incident_actions DROP CONSTRAINT IF EXISTS incident_actions_pkey;
ALTER TABLE IF EXISTS ONLY public.employees DROP CONSTRAINT IF EXISTS employees_pkey;
ALTER TABLE IF EXISTS ONLY public.employees DROP CONSTRAINT IF EXISTS employees_employee_code_key;
ALTER TABLE IF EXISTS ONLY public.duty_assignments DROP CONSTRAINT IF EXISTS duty_assignments_pkey;
ALTER TABLE IF EXISTS ONLY public.driver_unavailability DROP CONSTRAINT IF EXISTS driver_unavailability_pkey;
ALTER TABLE IF EXISTS ONLY public."SequelizeMeta" DROP CONSTRAINT IF EXISTS "SequelizeMeta_pkey";
ALTER TABLE IF EXISTS public.vehicles ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.vehicle_types ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.shift_templates ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.shift_swap_requests ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.rosters ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.incidents ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.incident_actions ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.employees ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.duty_assignments ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.driver_unavailability ALTER COLUMN id DROP DEFAULT;
DROP SEQUENCE IF EXISTS public.vehicles_id_seq;
DROP TABLE IF EXISTS public.vehicles;
DROP SEQUENCE IF EXISTS public.vehicle_types_id_seq;
DROP TABLE IF EXISTS public.vehicle_types;
DROP SEQUENCE IF EXISTS public.shift_templates_id_seq;
DROP TABLE IF EXISTS public.shift_templates;
DROP SEQUENCE IF EXISTS public.shift_swap_requests_id_seq;
DROP TABLE IF EXISTS public.shift_swap_requests;
DROP SEQUENCE IF EXISTS public.rosters_id_seq;
DROP TABLE IF EXISTS public.rosters;
DROP SEQUENCE IF EXISTS public.incidents_id_seq;
DROP TABLE IF EXISTS public.incidents;
DROP SEQUENCE IF EXISTS public.incident_actions_id_seq;
DROP TABLE IF EXISTS public.incident_actions;
DROP SEQUENCE IF EXISTS public.employees_id_seq;
DROP TABLE IF EXISTS public.employees;
DROP SEQUENCE IF EXISTS public.duty_assignments_id_seq;
DROP TABLE IF EXISTS public.duty_assignments;
DROP SEQUENCE IF EXISTS public.driver_unavailability_id_seq;
DROP TABLE IF EXISTS public.driver_unavailability;
DROP TABLE IF EXISTS public."SequelizeMeta";
DROP TYPE IF EXISTS public.enum_shift_swap_requests_status;
DROP TYPE IF EXISTS public.enum_rosters_status;
DROP TYPE IF EXISTS public.enum_incidents_type;
DROP TYPE IF EXISTS public.enum_incidents_status;
DROP TYPE IF EXISTS public.enum_incidents_severity;
DROP TYPE IF EXISTS public.enum_incidents_admin_action;
DROP TYPE IF EXISTS public.enum_incident_actions_action_type;
DROP TYPE IF EXISTS public.enum_employees_type;
DROP TYPE IF EXISTS public.enum_duty_assignments_status;
DROP TYPE IF EXISTS public.enum_driver_unavailability_type;
--
-- Name: enum_driver_unavailability_type; Type: TYPE; Schema: public; Owner: -
--

CREATE TYPE public.enum_driver_unavailability_type AS ENUM (
    'sick',
    'personal',
    'vacation',
    'training',
    'suspended'
);


--
-- Name: enum_duty_assignments_status; Type: TYPE; Schema: public; Owner: -
--

CREATE TYPE public.enum_duty_assignments_status AS ENUM (
    'scheduled',
    'in_progress',
    'completed',
    'cancelled',
    'swapped'
);


--
-- Name: enum_employees_type; Type: TYPE; Schema: public; Owner: -
--

CREATE TYPE public.enum_employees_type AS ENUM (
    'driver',
    'co_driver',
    'depot_staff',
    'dispatcher'
);


--
-- Name: enum_incident_actions_action_type; Type: TYPE; Schema: public; Owner: -
--

CREATE TYPE public.enum_incident_actions_action_type AS ENUM (
    'call',
    'reroute',
    'substitute',
    'cancel',
    'note'
);


--
-- Name: enum_incidents_admin_action; Type: TYPE; Schema: public; Owner: -
--

CREATE TYPE public.enum_incidents_admin_action AS ENUM (
    'none',
    'reroute',
    'cancel_trip',
    'substitute_vehicle'
);


--
-- Name: enum_incidents_severity; Type: TYPE; Schema: public; Owner: -
--

CREATE TYPE public.enum_incidents_severity AS ENUM (
    'low',
    'medium',
    'high',
    'critical'
);


--
-- Name: enum_incidents_status; Type: TYPE; Schema: public; Owner: -
--

CREATE TYPE public.enum_incidents_status AS ENUM (
    'reported',
    'acknowledged',
    'resolved',
    'closed'
);


--
-- Name: enum_incidents_type; Type: TYPE; Schema: public; Owner: -
--

CREATE TYPE public.enum_incidents_type AS ENUM (
    'accident',
    'traffic_jam',
    'breakdown',
    'passenger_emergency',
    'other'
);


--
-- Name: enum_rosters_status; Type: TYPE; Schema: public; Owner: -
--

CREATE TYPE public.enum_rosters_status AS ENUM (
    'scheduled',
    'working',
    'completed',
    'swapped',
    'absent',
    'off'
);


--
-- Name: enum_shift_swap_requests_status; Type: TYPE; Schema: public; Owner: -
--

CREATE TYPE public.enum_shift_swap_requests_status AS ENUM (
    'pending',
    'approved',
    'rejected',
    'completed'
);


SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: SequelizeMeta; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public."SequelizeMeta" (
    name character varying(255) NOT NULL
);


--
-- Name: driver_unavailability; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.driver_unavailability (
    id integer NOT NULL,
    driver_id integer NOT NULL,
    date_from date NOT NULL,
    date_to date NOT NULL,
    type public.enum_driver_unavailability_type NOT NULL,
    reason text,
    reported_by integer,
    created_at timestamp with time zone
);


--
-- Name: driver_unavailability_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.driver_unavailability_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: driver_unavailability_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.driver_unavailability_id_seq OWNED BY public.driver_unavailability.id;


--
-- Name: duty_assignments; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.duty_assignments (
    id integer NOT NULL,
    date date NOT NULL,
    shift_template_id integer,
    employee_id integer,
    co_driver_id integer,
    vehicle_id integer,
    route_id integer NOT NULL,
    depot_id integer,
    start_time time without time zone NOT NULL,
    end_time time without time zone NOT NULL,
    buffer_minutes integer DEFAULT 45,
    status public.enum_duty_assignments_status DEFAULT 'scheduled'::public.enum_duty_assignments_status,
    notes text,
    created_at timestamp with time zone,
    updated_at timestamp with time zone
);


--
-- Name: duty_assignments_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.duty_assignments_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: duty_assignments_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.duty_assignments_id_seq OWNED BY public.duty_assignments.id;


--
-- Name: employees; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.employees (
    id integer NOT NULL,
    employee_code character varying(50) NOT NULL,
    full_name character varying(150) NOT NULL,
    phone character varying(20),
    email character varying(150),
    type public.enum_employees_type NOT NULL,
    license_number character varying(50),
    license_class character varying(10),
    license_expiry date,
    hire_date date,
    is_active boolean DEFAULT true,
    user_id integer,
    created_at timestamp with time zone,
    updated_at timestamp with time zone
);


--
-- Name: employees_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.employees_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: employees_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.employees_id_seq OWNED BY public.employees.id;


--
-- Name: incident_actions; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.incident_actions (
    id integer NOT NULL,
    incident_id integer,
    action_type public.enum_incident_actions_action_type NOT NULL,
    performed_by integer,
    notes text,
    created_at timestamp with time zone
);


--
-- Name: incident_actions_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.incident_actions_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: incident_actions_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.incident_actions_id_seq OWNED BY public.incident_actions.id;


--
-- Name: incidents; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.incidents (
    id integer NOT NULL,
    incident_code character varying(50),
    trip_id integer,
    route_id integer,
    vehicle_id integer,
    driver_id integer,
    type public.enum_incidents_type NOT NULL,
    severity public.enum_incidents_severity DEFAULT 'medium'::public.enum_incidents_severity,
    description text,
    latitude numeric(10,7),
    longitude numeric(10,7),
    status public.enum_incidents_status DEFAULT 'reported'::public.enum_incidents_status,
    admin_action public.enum_incidents_admin_action DEFAULT 'none'::public.enum_incidents_admin_action,
    admin_action_notes text,
    affects_otp boolean DEFAULT true,
    reported_by integer,
    acknowledged_by integer,
    acknowledged_at timestamp with time zone,
    resolved_at timestamp with time zone,
    created_at timestamp with time zone
);


--
-- Name: incidents_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.incidents_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: incidents_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.incidents_id_seq OWNED BY public.incidents.id;


--
-- Name: rosters; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.rosters (
    id integer NOT NULL,
    date date NOT NULL,
    employee_id integer,
    shift_template_id integer,
    depot_id integer,
    is_backup boolean DEFAULT false,
    status public.enum_rosters_status DEFAULT 'scheduled'::public.enum_rosters_status,
    notes text,
    created_at timestamp with time zone,
    updated_at timestamp with time zone
);


--
-- Name: rosters_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.rosters_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: rosters_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.rosters_id_seq OWNED BY public.rosters.id;


--
-- Name: shift_swap_requests; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.shift_swap_requests (
    id integer NOT NULL,
    original_employee_id integer NOT NULL,
    substitute_employee_id integer NOT NULL,
    duty_assignment_id integer NOT NULL,
    swap_date date NOT NULL,
    reason text,
    requested_by integer,
    status public.enum_shift_swap_requests_status DEFAULT 'pending'::public.enum_shift_swap_requests_status,
    created_at timestamp with time zone,
    completed_at timestamp with time zone
);


--
-- Name: shift_swap_requests_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.shift_swap_requests_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: shift_swap_requests_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.shift_swap_requests_id_seq OWNED BY public.shift_swap_requests.id;


--
-- Name: shift_templates; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.shift_templates (
    id integer NOT NULL,
    code character varying(30) NOT NULL,
    name character varying(100) NOT NULL,
    prep_start time without time zone NOT NULL,
    prep_end time without time zone NOT NULL,
    drive_start time without time zone NOT NULL,
    drive_end time without time zone NOT NULL,
    handover_start time without time zone,
    handover_end time without time zone,
    buffer_minutes integer DEFAULT 45,
    is_active boolean DEFAULT true
);


--
-- Name: shift_templates_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.shift_templates_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: shift_templates_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.shift_templates_id_seq OWNED BY public.shift_templates.id;


--
-- Name: vehicle_types; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.vehicle_types (
    id integer NOT NULL,
    type_code character varying(50) NOT NULL,
    name character varying(100) NOT NULL,
    capacity_seated integer NOT NULL,
    capacity_standing integer DEFAULT 0,
    is_accessible boolean DEFAULT false
);


--
-- Name: vehicle_types_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.vehicle_types_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: vehicle_types_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.vehicle_types_id_seq OWNED BY public.vehicle_types.id;


--
-- Name: vehicles; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.vehicles (
    id integer NOT NULL,
    vehicle_code character varying(50) NOT NULL,
    license_plate character varying(20) NOT NULL,
    vehicle_type_id integer,
    capacity_seated integer,
    capacity_standing integer,
    battery_capacity_kwh numeric(6,2),
    range_km integer,
    depot_id integer,
    is_active boolean DEFAULT true,
    created_at timestamp with time zone,
    updated_at timestamp with time zone
);


--
-- Name: vehicles_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.vehicles_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: vehicles_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.vehicles_id_seq OWNED BY public.vehicles.id;


--
-- Name: driver_unavailability id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.driver_unavailability ALTER COLUMN id SET DEFAULT nextval('public.driver_unavailability_id_seq'::regclass);


--
-- Name: duty_assignments id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.duty_assignments ALTER COLUMN id SET DEFAULT nextval('public.duty_assignments_id_seq'::regclass);


--
-- Name: employees id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.employees ALTER COLUMN id SET DEFAULT nextval('public.employees_id_seq'::regclass);


--
-- Name: incident_actions id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.incident_actions ALTER COLUMN id SET DEFAULT nextval('public.incident_actions_id_seq'::regclass);


--
-- Name: incidents id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.incidents ALTER COLUMN id SET DEFAULT nextval('public.incidents_id_seq'::regclass);


--
-- Name: rosters id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.rosters ALTER COLUMN id SET DEFAULT nextval('public.rosters_id_seq'::regclass);


--
-- Name: shift_swap_requests id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.shift_swap_requests ALTER COLUMN id SET DEFAULT nextval('public.shift_swap_requests_id_seq'::regclass);


--
-- Name: shift_templates id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.shift_templates ALTER COLUMN id SET DEFAULT nextval('public.shift_templates_id_seq'::regclass);


--
-- Name: vehicle_types id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.vehicle_types ALTER COLUMN id SET DEFAULT nextval('public.vehicle_types_id_seq'::regclass);


--
-- Name: vehicles id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.vehicles ALTER COLUMN id SET DEFAULT nextval('public.vehicles_id_seq'::regclass);


--
-- Data for Name: SequelizeMeta; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public."SequelizeMeta" (name) FROM stdin;
20260929000001-create-fleet-tables.js
\.


--
-- Data for Name: driver_unavailability; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.driver_unavailability (id, driver_id, date_from, date_to, type, reason, reported_by, created_at) FROM stdin;
1	1	2026-10-15	2026-10-17	sick	Sốt xuất huyết	1	2026-09-30 20:46:36.956+07
\.


--
-- Data for Name: duty_assignments; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.duty_assignments (id, date, shift_template_id, employee_id, co_driver_id, vehicle_id, route_id, depot_id, start_time, end_time, buffer_minutes, status, notes, created_at, updated_at) FROM stdin;
1	2026-10-08	1	1	72	1	3	5909	05:00:00	11:05:00	45	scheduled	\N	2026-10-08 22:39:44.012+07	2026-10-08 22:39:44.012+07
2	2026-10-08	1	2	70	2	3	5909	07:00:00	13:05:00	45	scheduled	\N	2026-10-08 22:39:44.012+07	2026-10-08 22:39:44.012+07
3	2026-10-08	1	3	68	3	3	5909	05:00:00	13:05:00	45	scheduled	\N	2026-10-08 22:50:41.837+07	2026-10-08 22:50:41.837+07
4	2026-10-08	1	4	63	10	3	5909	06:00:00	11:05:00	45	scheduled	\N	2026-10-08 22:50:41.837+07	2026-10-08 22:50:41.837+07
5	2026-10-08	1	5	80	11	3	5909	07:00:00	12:05:00	45	scheduled	\N	2026-10-08 22:50:41.837+07	2026-10-08 22:50:41.837+07
6	2026-10-08	2	9	69	12	3	5909	14:00:00	19:05:00	45	scheduled	\N	2026-10-08 22:51:01.074+07	2026-10-08 22:51:01.074+07
7	2026-10-08	2	10	76	13	3	5909	15:00:00	20:05:00	45	scheduled	\N	2026-10-08 22:51:01.074+07	2026-10-08 22:51:01.074+07
8	2026-10-08	2	11	75	14	3	5909	16:00:00	21:05:00	45	scheduled	\N	2026-10-08 22:51:01.074+07	2026-10-08 22:51:01.074+07
9	2026-10-09	1	1	68	1	3	5909	05:00:00	13:05:00	45	scheduled	\N	2026-10-09 22:47:50.271+07	2026-10-09 22:47:50.271+07
10	2026-10-09	1	2	69	2	3	5909	06:00:00	11:05:00	45	scheduled	\N	2026-10-09 22:47:50.271+07	2026-10-09 22:47:50.271+07
11	2026-10-09	1	3	66	3	3	5909	07:00:00	12:05:00	45	scheduled	\N	2026-10-09 22:47:50.271+07	2026-10-09 22:47:50.271+07
12	2026-10-09	2	9	80	10	3	5909	14:00:00	19:05:00	45	scheduled	\N	2026-10-09 22:48:50.284+07	2026-10-09 22:48:50.284+07
13	2026-10-09	2	10	62	11	3	5909	15:00:00	20:05:00	45	scheduled	\N	2026-10-09 22:48:50.284+07	2026-10-09 22:48:50.284+07
14	2026-10-09	2	11	74	12	3	5909	16:00:00	21:05:00	45	scheduled	\N	2026-10-09 22:48:50.284+07	2026-10-09 22:48:50.284+07
15	2026-10-12	1	1	62	1	3	5909	05:00:00	13:05:00	45	scheduled	\N	2026-10-11 15:10:16.601+07	2026-10-11 15:10:16.601+07
16	2026-10-12	1	2	75	2	3	5909	06:00:00	11:05:00	45	scheduled	\N	2026-10-11 15:10:16.601+07	2026-10-11 15:10:16.601+07
17	2026-10-12	1	3	66	3	3	5909	07:00:00	12:05:00	45	scheduled	\N	2026-10-11 15:10:16.601+07	2026-10-11 15:10:16.601+07
18	2026-10-12	2	9	71	10	3	5909	14:00:00	19:05:00	45	scheduled	\N	2026-10-11 15:10:32.406+07	2026-10-11 15:10:32.406+07
20	2026-10-12	2	11	63	12	3	5909	16:00:00	21:05:00	45	scheduled	\N	2026-10-11 15:10:32.406+07	2026-10-11 15:10:32.406+07
19	2026-10-12	2	24	69	11	3	5909	15:00:00	20:05:00	45	scheduled	Đã swap từ N/A sang DRV_024 lúc 2026-10-11T08:30:41.220Z. Lý do: ốm	2026-10-11 15:10:32.406+07	2026-10-11 15:30:41.22+07
21	2026-11-09	1	9	75	1	3	5909	05:00:00	13:05:00	45	scheduled	\N	2026-11-08 10:47:32.642+07	2026-11-08 10:47:32.642+07
22	2026-11-09	1	10	63	2	3	5909	06:00:00	11:05:00	45	scheduled	\N	2026-11-08 10:47:32.642+07	2026-11-08 10:47:32.642+07
23	2026-11-09	1	11	64	3	3	5909	07:00:00	12:05:00	45	scheduled	\N	2026-11-08 10:47:32.642+07	2026-11-08 10:47:32.642+07
24	2026-11-09	2	1	77	10	3	5909	14:00:00	19:05:00	45	scheduled	\N	2026-11-08 10:48:20.259+07	2026-11-08 10:48:20.259+07
25	2026-11-09	2	2	78	11	3	5909	15:00:00	20:05:00	45	scheduled	\N	2026-11-08 10:48:20.259+07	2026-11-08 10:48:20.259+07
26	2026-11-09	2	3	72	12	3	5909	16:00:00	21:05:00	45	scheduled	\N	2026-11-08 10:48:20.259+07	2026-11-08 10:48:20.259+07
27	2026-11-10	1	23	73	1	3	5909	05:00:00	13:05:00	45	scheduled	\N	2026-11-08 10:55:53.802+07	2026-11-08 10:55:53.802+07
28	2026-11-10	1	24	75	2	3	5909	06:00:00	11:05:00	45	scheduled	\N	2026-11-08 10:55:53.802+07	2026-11-08 10:55:53.802+07
29	2026-11-10	1	25	80	3	3	5909	07:00:00	12:05:00	45	scheduled	\N	2026-11-08 10:55:53.802+07	2026-11-08 10:55:53.802+07
30	2026-11-10	2	16	65	10	3	5909	14:00:00	19:05:00	45	in_progress	\N	2026-11-08 10:56:12.458+07	2026-11-10 14:24:34.775+07
31	2026-11-10	2	17	64	11	3	5909	15:00:00	20:05:00	45	in_progress	\N	2026-11-08 10:56:12.458+07	2026-11-10 14:24:40.251+07
32	2026-11-10	2	18	62	12	3	5909	16:00:00	21:05:00	45	in_progress	\N	2026-11-08 10:56:12.458+07	2026-11-10 14:24:43.83+07
35	2026-11-25	2	11	79	3	3	5909	15:00:00	20:05:00	45	scheduled	\N	2026-11-25 14:13:56.143+07	2026-11-25 14:13:56.143+07
36	2026-11-25	2	12	80	10	3	5909	15:00:00	20:05:00	45	scheduled	\N	2026-11-25 14:13:56.143+07	2026-11-25 14:13:56.143+07
37	2026-11-25	2	13	63	11	3	5909	16:00:00	21:05:00	45	scheduled	\N	2026-11-25 14:13:56.143+07	2026-11-25 14:13:56.143+07
38	2026-11-25	2	14	65	12	3	5909	16:00:00	21:05:00	45	scheduled	\N	2026-11-25 14:13:56.143+07	2026-11-25 14:13:56.143+07
33	2026-11-25	2	9	62	1	3	5909	14:00:00	19:05:00	45	in_progress	\N	2026-11-25 14:13:56.143+07	2026-11-25 14:19:30.209+07
34	2026-11-25	2	10	69	2	3	5909	14:00:00	19:05:00	45	in_progress	\N	2026-11-25 14:13:56.143+07	2026-11-25 14:19:34.33+07
62	2026-12-01	2	28	67	19	4	5920	16:00:00	21:05:00	45	completed	\N	2026-12-01 08:42:59.613+07	2026-12-01 08:42:59.613+07
47	2026-11-27	2	11	75	3	3	5909	15:00:00	20:05:00	45	in_progress	\N	2026-11-27 13:12:39.74+07	2026-11-27 15:29:16.056+07
48	2026-11-27	2	12	70	10	3	5909	15:00:00	20:05:00	45	in_progress	\N	2026-11-27 13:12:39.74+07	2026-11-27 15:29:17.632+07
49	2026-11-27	2	13	77	11	3	5909	16:00:00	21:05:00	45	in_progress	\N	2026-11-27 13:12:39.74+07	2026-11-27 13:12:39.74+07
50	2026-11-27	2	14	67	12	3	5909	16:00:00	21:05:00	45	in_progress	\N	2026-11-27 13:12:39.74+07	2026-11-27 13:12:39.74+07
45	2026-11-27	2	9	79	1	3	5909	14:00:00	19:05:00	45	completed	\N	2026-11-27 13:12:39.74+07	2026-11-27 15:29:12.109+07
46	2026-11-27	2	10	71	2	3	5909	14:00:00	19:05:00	45	completed	\N	2026-11-27 13:12:39.74+07	2026-11-27 15:29:14.495+07
51	2026-11-30	2	9	75	4	4	5920	14:00:00	19:05:00	45	completed	\N	2026-11-30 16:11:08.45+07	2026-11-30 16:11:15.398+07
52	2026-11-30	2	10	77	5	4	5920	14:00:00	19:05:00	45	completed	\N	2026-11-30 16:11:08.45+07	2026-11-30 16:11:18.181+07
53	2026-11-30	2	11	67	6	4	5920	15:00:00	20:05:00	45	completed	\N	2026-11-30 16:11:08.45+07	2026-11-30 16:11:19.965+07
54	2026-11-30	2	12	62	17	4	5920	15:00:00	20:05:00	45	completed	\N	2026-11-30 16:11:08.45+07	2026-11-30 16:11:24.197+07
55	2026-11-30	2	13	72	18	4	5920	16:00:00	21:05:00	45	completed	\N	2026-11-30 16:11:08.45+07	2026-11-30 16:11:25.951+07
56	2026-11-30	2	14	64	19	4	5920	16:00:00	21:05:00	45	completed	\N	2026-11-30 16:11:08.45+07	2026-11-30 16:11:27.436+07
57	2026-12-01	2	23	75	4	4	5920	14:00:00	19:05:00	45	completed	\N	2026-12-01 08:42:59.613+07	2026-12-01 08:42:59.613+07
58	2026-12-01	2	24	63	5	4	5920	14:00:00	19:05:00	45	completed	\N	2026-12-01 08:42:59.613+07	2026-12-01 08:42:59.613+07
59	2026-12-01	2	25	64	6	4	5920	15:00:00	20:05:00	45	completed	\N	2026-12-01 08:42:59.613+07	2026-12-01 08:42:59.613+07
60	2026-12-01	2	26	66	17	4	5920	15:00:00	20:05:00	45	completed	\N	2026-12-01 08:42:59.613+07	2026-12-01 08:42:59.613+07
61	2026-12-01	2	27	71	18	4	5920	16:00:00	21:05:00	45	completed	\N	2026-12-01 08:42:59.613+07	2026-12-01 08:42:59.613+07
66	2026-12-02	2	12	62	10	3	5909	15:00:00	20:05:00	45	completed	\N	2026-12-02 11:09:20.97+07	2026-12-02 11:09:20.97+07
67	2026-12-02	2	13	70	11	3	5909	16:00:00	21:05:00	45	completed	\N	2026-12-02 11:09:20.97+07	2026-12-02 11:09:20.97+07
68	2026-12-02	2	14	64	12	3	5909	16:00:00	21:05:00	45	completed	\N	2026-12-02 11:09:20.97+07	2026-12-02 11:09:20.97+07
63	2026-12-02	2	9	80	1	3	5909	14:00:00	19:05:00	45	completed	\N	2026-12-02 11:09:20.97+07	2026-12-02 11:09:20.97+07
64	2026-12-02	2	10	78	2	3	5909	14:00:00	19:05:00	45	completed	\N	2026-12-02 11:09:20.97+07	2026-12-02 11:09:20.97+07
65	2026-12-02	2	11	61	3	3	5909	15:00:00	20:05:00	45	completed	\N	2026-12-02 11:09:20.97+07	2026-12-02 11:09:20.97+07
\.


--
-- Data for Name: employees; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.employees (id, employee_code, full_name, phone, email, type, license_number, license_class, license_expiry, hire_date, is_active, user_id, created_at, updated_at) FROM stdin;
1	DRV_001	Nguyễn Văn An	0910000001	driver1@tbus.vn	driver	GPLX-000001	D	2028-12-31	2023-01-15	t	\N	2026-09-29 21:30:15.321+07	2026-09-29 21:30:15.321+07
2	DRV_002	Trần Thị Bình	0910000002	driver2@tbus.vn	driver	GPLX-000002	D	2028-12-31	2023-01-15	t	\N	2026-09-29 21:30:15.321+07	2026-09-29 21:30:15.321+07
3	DRV_003	Lê Văn Cường	0910000003	driver3@tbus.vn	driver	GPLX-000003	E	2028-12-31	2023-01-15	t	\N	2026-09-29 21:30:15.321+07	2026-09-29 21:30:15.321+07
4	DRV_004	Phạm Thị Dung	0910000004	driver4@tbus.vn	driver	GPLX-000004	D	2028-12-31	2023-01-15	t	\N	2026-09-29 21:30:15.321+07	2026-09-29 21:30:15.321+07
5	DRV_005	Hoàng Văn Em	0910000005	driver5@tbus.vn	driver	GPLX-000005	D	2028-12-31	2023-01-15	t	\N	2026-09-29 21:30:15.321+07	2026-09-29 21:30:15.321+07
6	DRV_006	Vũ Thị Phương	0910000006	driver6@tbus.vn	driver	GPLX-000006	E	2028-12-31	2023-01-15	t	\N	2026-09-29 21:30:15.321+07	2026-09-29 21:30:15.321+07
7	DRV_007	Đặng Văn Giang	0910000007	driver7@tbus.vn	driver	GPLX-000007	D	2028-12-31	2023-01-15	t	\N	2026-09-29 21:30:15.321+07	2026-09-29 21:30:15.321+07
8	DRV_008	Bùi Thị Hoa	0910000008	driver8@tbus.vn	driver	GPLX-000008	D	2028-12-31	2023-01-15	t	\N	2026-09-29 21:30:15.321+07	2026-09-29 21:30:15.321+07
9	DRV_009	Ngô Văn Inh	0910000009	driver9@tbus.vn	driver	GPLX-000009	E	2028-12-31	2023-01-15	t	\N	2026-09-29 21:30:15.321+07	2026-09-29 21:30:15.321+07
10	DRV_010	Đỗ Thị Kim	0910000010	driver10@tbus.vn	driver	GPLX-000010	D	2028-12-31	2023-01-15	t	\N	2026-09-29 21:30:15.321+07	2026-09-29 21:30:15.321+07
11	DRV_011	Lý Văn Long	0910000011	driver11@tbus.vn	driver	GPLX-000011	D	2028-12-31	2023-01-15	t	\N	2026-09-29 21:30:15.321+07	2026-09-29 21:30:15.321+07
12	DRV_012	Trương Thị Mai	0910000012	driver12@tbus.vn	driver	GPLX-000012	E	2028-12-31	2023-01-15	t	\N	2026-09-29 21:30:15.321+07	2026-09-29 21:30:15.321+07
13	DRV_013	Phan Văn Nam	0910000013	driver13@tbus.vn	driver	GPLX-000013	D	2028-12-31	2023-01-15	t	\N	2026-09-29 21:30:15.321+07	2026-09-29 21:30:15.321+07
14	DRV_014	Dương Thị Oanh	0910000014	driver14@tbus.vn	driver	GPLX-000014	D	2028-12-31	2023-01-15	t	\N	2026-09-29 21:30:15.321+07	2026-09-29 21:30:15.321+07
15	DRV_015	Võ Văn Phúc	0910000015	driver15@tbus.vn	driver	GPLX-000015	E	2028-12-31	2023-01-15	t	\N	2026-09-29 21:30:15.321+07	2026-09-29 21:30:15.321+07
16	DRV_016	Đinh Thị Quỳnh	0910000016	driver16@tbus.vn	driver	GPLX-000016	D	2028-12-31	2023-01-15	t	\N	2026-09-29 21:30:15.321+07	2026-09-29 21:30:15.321+07
17	DRV_017	Tạ Văn Sơn	0910000017	driver17@tbus.vn	driver	GPLX-000017	D	2028-12-31	2023-01-15	t	\N	2026-09-29 21:30:15.321+07	2026-09-29 21:30:15.321+07
18	DRV_018	Lương Thị Tuyết	0910000018	driver18@tbus.vn	driver	GPLX-000018	E	2028-12-31	2023-01-15	t	\N	2026-09-29 21:30:15.321+07	2026-09-29 21:30:15.321+07
19	DRV_019	Hồ Văn Uy	0910000019	driver19@tbus.vn	driver	GPLX-000019	D	2028-12-31	2023-01-15	t	\N	2026-09-29 21:30:15.321+07	2026-09-29 21:30:15.321+07
20	DRV_020	Mai Thị Vân	0910000020	driver20@tbus.vn	driver	GPLX-000020	D	2028-12-31	2023-01-15	t	\N	2026-09-29 21:30:15.321+07	2026-09-29 21:30:15.321+07
21	DRV_021	Cao Văn Xuân	0910000021	driver21@tbus.vn	driver	GPLX-000021	E	2028-12-31	2023-01-15	t	\N	2026-09-29 21:30:15.321+07	2026-09-29 21:30:15.321+07
22	DRV_022	Tô Thị Yến	0910000022	driver22@tbus.vn	driver	GPLX-000022	D	2028-12-31	2023-01-15	t	\N	2026-09-29 21:30:15.321+07	2026-09-29 21:30:15.321+07
23	DRV_023	Chu Văn An	0910000023	driver23@tbus.vn	driver	GPLX-000023	D	2028-12-31	2023-01-15	t	\N	2026-09-29 21:30:15.321+07	2026-09-29 21:30:15.321+07
24	DRV_024	Vương Thị Bích	0910000024	driver24@tbus.vn	driver	GPLX-000024	E	2028-12-31	2023-01-15	t	\N	2026-09-29 21:30:15.321+07	2026-09-29 21:30:15.321+07
25	DRV_025	Kiều Văn Cảnh	0910000025	driver25@tbus.vn	driver	GPLX-000025	D	2028-12-31	2023-01-15	t	\N	2026-09-29 21:30:15.321+07	2026-09-29 21:30:15.321+07
26	DRV_026	Âu Thị Diệp	0910000026	driver26@tbus.vn	driver	GPLX-000026	D	2028-12-31	2023-01-15	t	\N	2026-09-29 21:30:15.321+07	2026-09-29 21:30:15.321+07
27	DRV_027	Quách Văn Đức	0910000027	driver27@tbus.vn	driver	GPLX-000027	E	2028-12-31	2023-01-15	t	\N	2026-09-29 21:30:15.321+07	2026-09-29 21:30:15.321+07
28	DRV_028	Thái Thị Hằng	0910000028	driver28@tbus.vn	driver	GPLX-000028	D	2028-12-31	2023-01-15	t	\N	2026-09-29 21:30:15.321+07	2026-09-29 21:30:15.321+07
29	DRV_029	Lâm Văn Hùng	0910000029	driver29@tbus.vn	driver	GPLX-000029	D	2028-12-31	2023-01-15	t	\N	2026-09-29 21:30:15.321+07	2026-09-29 21:30:15.321+07
30	DRV_030	Từ Thị Lan	0910000030	driver30@tbus.vn	driver	GPLX-000030	E	2028-12-31	2023-01-15	t	\N	2026-09-29 21:30:15.321+07	2026-09-29 21:30:15.321+07
31	DRV_031	Nguyễn Văn An	0910000031	driver31@tbus.vn	driver	GPLX-000031	D	2028-12-31	2023-01-15	t	\N	2026-09-29 21:30:15.321+07	2026-09-29 21:30:15.321+07
32	DRV_032	Trần Thị Bình	0910000032	driver32@tbus.vn	driver	GPLX-000032	D	2028-12-31	2023-01-15	t	\N	2026-09-29 21:30:15.321+07	2026-09-29 21:30:15.321+07
33	DRV_033	Lê Văn Cường	0910000033	driver33@tbus.vn	driver	GPLX-000033	E	2028-12-31	2023-01-15	t	\N	2026-09-29 21:30:15.321+07	2026-09-29 21:30:15.321+07
34	DRV_034	Phạm Thị Dung	0910000034	driver34@tbus.vn	driver	GPLX-000034	D	2028-12-31	2023-01-15	t	\N	2026-09-29 21:30:15.321+07	2026-09-29 21:30:15.321+07
35	DRV_035	Hoàng Văn Em	0910000035	driver35@tbus.vn	driver	GPLX-000035	D	2028-12-31	2023-01-15	t	\N	2026-09-29 21:30:15.321+07	2026-09-29 21:30:15.321+07
36	DRV_036	Vũ Thị Phương	0910000036	driver36@tbus.vn	driver	GPLX-000036	E	2028-12-31	2023-01-15	t	\N	2026-09-29 21:30:15.321+07	2026-09-29 21:30:15.321+07
37	DRV_037	Đặng Văn Giang	0910000037	driver37@tbus.vn	driver	GPLX-000037	D	2028-12-31	2023-01-15	t	\N	2026-09-29 21:30:15.321+07	2026-09-29 21:30:15.321+07
38	DRV_038	Bùi Thị Hoa	0910000038	driver38@tbus.vn	driver	GPLX-000038	D	2028-12-31	2023-01-15	t	\N	2026-09-29 21:30:15.321+07	2026-09-29 21:30:15.321+07
39	DRV_039	Ngô Văn Inh	0910000039	driver39@tbus.vn	driver	GPLX-000039	E	2028-12-31	2023-01-15	t	\N	2026-09-29 21:30:15.321+07	2026-09-29 21:30:15.321+07
40	DRV_040	Đỗ Thị Kim	0910000040	driver40@tbus.vn	driver	GPLX-000040	D	2028-12-31	2023-01-15	t	\N	2026-09-29 21:30:15.321+07	2026-09-29 21:30:15.321+07
41	DRV_041	Lý Văn Long	0910000041	driver41@tbus.vn	driver	GPLX-000041	D	2028-12-31	2023-01-15	t	\N	2026-09-29 21:30:15.321+07	2026-09-29 21:30:15.321+07
42	DRV_042	Trương Thị Mai	0910000042	driver42@tbus.vn	driver	GPLX-000042	E	2028-12-31	2023-01-15	t	\N	2026-09-29 21:30:15.321+07	2026-09-29 21:30:15.321+07
43	DRV_043	Phan Văn Nam	0910000043	driver43@tbus.vn	driver	GPLX-000043	D	2028-12-31	2023-01-15	t	\N	2026-09-29 21:30:15.321+07	2026-09-29 21:30:15.321+07
44	DRV_044	Dương Thị Oanh	0910000044	driver44@tbus.vn	driver	GPLX-000044	D	2028-12-31	2023-01-15	t	\N	2026-09-29 21:30:15.321+07	2026-09-29 21:30:15.321+07
45	DRV_045	Võ Văn Phúc	0910000045	driver45@tbus.vn	driver	GPLX-000045	E	2028-12-31	2023-01-15	t	\N	2026-09-29 21:30:15.321+07	2026-09-29 21:30:15.321+07
46	DRV_046	Đinh Thị Quỳnh	0910000046	driver46@tbus.vn	driver	GPLX-000046	D	2028-12-31	2023-01-15	t	\N	2026-09-29 21:30:15.321+07	2026-09-29 21:30:15.321+07
47	DRV_047	Tạ Văn Sơn	0910000047	driver47@tbus.vn	driver	GPLX-000047	D	2028-12-31	2023-01-15	t	\N	2026-09-29 21:30:15.321+07	2026-09-29 21:30:15.321+07
48	DRV_048	Lương Thị Tuyết	0910000048	driver48@tbus.vn	driver	GPLX-000048	E	2028-12-31	2023-01-15	t	\N	2026-09-29 21:30:15.321+07	2026-09-29 21:30:15.321+07
49	DRV_049	Hồ Văn Uy	0910000049	driver49@tbus.vn	driver	GPLX-000049	D	2028-12-31	2023-01-15	t	\N	2026-09-29 21:30:15.321+07	2026-09-29 21:30:15.321+07
50	DRV_050	Mai Thị Vân	0910000050	driver50@tbus.vn	driver	GPLX-000050	D	2028-12-31	2023-01-15	t	\N	2026-09-29 21:30:15.321+07	2026-09-29 21:30:15.321+07
51	DRV_051	Cao Văn Xuân	0910000051	driver51@tbus.vn	driver	GPLX-000051	E	2028-12-31	2023-01-15	t	\N	2026-09-29 21:30:15.321+07	2026-09-29 21:30:15.321+07
52	DRV_052	Tô Thị Yến	0910000052	driver52@tbus.vn	driver	GPLX-000052	D	2028-12-31	2023-01-15	t	\N	2026-09-29 21:30:15.321+07	2026-09-29 21:30:15.321+07
53	DRV_053	Chu Văn An	0910000053	driver53@tbus.vn	driver	GPLX-000053	D	2028-12-31	2023-01-15	t	\N	2026-09-29 21:30:15.321+07	2026-09-29 21:30:15.321+07
54	DRV_054	Vương Thị Bích	0910000054	driver54@tbus.vn	driver	GPLX-000054	E	2028-12-31	2023-01-15	t	\N	2026-09-29 21:30:15.321+07	2026-09-29 21:30:15.321+07
55	DRV_055	Kiều Văn Cảnh	0910000055	driver55@tbus.vn	driver	GPLX-000055	D	2028-12-31	2023-01-15	t	\N	2026-09-29 21:30:15.321+07	2026-09-29 21:30:15.321+07
56	DRV_056	Âu Thị Diệp	0910000056	driver56@tbus.vn	driver	GPLX-000056	D	2028-12-31	2023-01-15	t	\N	2026-09-29 21:30:15.321+07	2026-09-29 21:30:15.321+07
57	DRV_057	Quách Văn Đức	0910000057	driver57@tbus.vn	driver	GPLX-000057	E	2028-12-31	2023-01-15	t	\N	2026-09-29 21:30:15.321+07	2026-09-29 21:30:15.321+07
58	DRV_058	Thái Thị Hằng	0910000058	driver58@tbus.vn	driver	GPLX-000058	D	2028-12-31	2023-01-15	t	\N	2026-09-29 21:30:15.321+07	2026-09-29 21:30:15.321+07
59	DRV_059	Lâm Văn Hùng	0910000059	driver59@tbus.vn	driver	GPLX-000059	D	2028-12-31	2023-01-15	t	\N	2026-09-29 21:30:15.321+07	2026-09-29 21:30:15.321+07
60	DRV_060	Từ Thị Lan	0910000060	driver60@tbus.vn	driver	GPLX-000060	E	2028-12-31	2023-01-15	t	\N	2026-09-29 21:30:15.321+07	2026-09-29 21:30:15.321+07
61	COD_001	Đặng Văn Giang	0820000001	codriver1@tbus.vn	co_driver	\N	\N	\N	2024-03-01	t	\N	2026-09-29 21:30:15.321+07	2026-09-29 21:30:15.321+07
62	COD_002	Bùi Thị Hoa	0820000002	codriver2@tbus.vn	co_driver	\N	\N	\N	2024-03-01	t	\N	2026-09-29 21:30:15.321+07	2026-09-29 21:30:15.321+07
63	COD_003	Ngô Văn Inh	0820000003	codriver3@tbus.vn	co_driver	\N	\N	\N	2024-03-01	t	\N	2026-09-29 21:30:15.321+07	2026-09-29 21:30:15.321+07
64	COD_004	Đỗ Thị Kim	0820000004	codriver4@tbus.vn	co_driver	\N	\N	\N	2024-03-01	t	\N	2026-09-29 21:30:15.321+07	2026-09-29 21:30:15.321+07
65	COD_005	Lý Văn Long	0820000005	codriver5@tbus.vn	co_driver	\N	\N	\N	2024-03-01	t	\N	2026-09-29 21:30:15.321+07	2026-09-29 21:30:15.321+07
66	COD_006	Trương Thị Mai	0820000006	codriver6@tbus.vn	co_driver	\N	\N	\N	2024-03-01	t	\N	2026-09-29 21:30:15.321+07	2026-09-29 21:30:15.321+07
67	COD_007	Phan Văn Nam	0820000007	codriver7@tbus.vn	co_driver	\N	\N	\N	2024-03-01	t	\N	2026-09-29 21:30:15.321+07	2026-09-29 21:30:15.321+07
68	COD_008	Dương Thị Oanh	0820000008	codriver8@tbus.vn	co_driver	\N	\N	\N	2024-03-01	t	\N	2026-09-29 21:30:15.321+07	2026-09-29 21:30:15.321+07
69	COD_009	Võ Văn Phúc	0820000009	codriver9@tbus.vn	co_driver	\N	\N	\N	2024-03-01	t	\N	2026-09-29 21:30:15.321+07	2026-09-29 21:30:15.321+07
70	COD_010	Đinh Thị Quỳnh	0820000010	codriver10@tbus.vn	co_driver	\N	\N	\N	2024-03-01	t	\N	2026-09-29 21:30:15.321+07	2026-09-29 21:30:15.321+07
71	COD_011	Tạ Văn Sơn	0820000011	codriver11@tbus.vn	co_driver	\N	\N	\N	2024-03-01	t	\N	2026-09-29 21:30:15.321+07	2026-09-29 21:30:15.321+07
72	COD_012	Lương Thị Tuyết	0820000012	codriver12@tbus.vn	co_driver	\N	\N	\N	2024-03-01	t	\N	2026-09-29 21:30:15.321+07	2026-09-29 21:30:15.321+07
73	COD_013	Hồ Văn Uy	0820000013	codriver13@tbus.vn	co_driver	\N	\N	\N	2024-03-01	t	\N	2026-09-29 21:30:15.321+07	2026-09-29 21:30:15.321+07
74	COD_014	Mai Thị Vân	0820000014	codriver14@tbus.vn	co_driver	\N	\N	\N	2024-03-01	t	\N	2026-09-29 21:30:15.321+07	2026-09-29 21:30:15.321+07
75	COD_015	Cao Văn Xuân	0820000015	codriver15@tbus.vn	co_driver	\N	\N	\N	2024-03-01	t	\N	2026-09-29 21:30:15.321+07	2026-09-29 21:30:15.321+07
76	COD_016	Tô Thị Yến	0820000016	codriver16@tbus.vn	co_driver	\N	\N	\N	2024-03-01	t	\N	2026-09-29 21:30:15.321+07	2026-09-29 21:30:15.321+07
77	COD_017	Chu Văn An	0820000017	codriver17@tbus.vn	co_driver	\N	\N	\N	2024-03-01	t	\N	2026-09-29 21:30:15.321+07	2026-09-29 21:30:15.321+07
78	COD_018	Vương Thị Bích	0820000018	codriver18@tbus.vn	co_driver	\N	\N	\N	2024-03-01	t	\N	2026-09-29 21:30:15.321+07	2026-09-29 21:30:15.321+07
79	COD_019	Kiều Văn Cảnh	0820000019	codriver19@tbus.vn	co_driver	\N	\N	\N	2024-03-01	t	\N	2026-09-29 21:30:15.321+07	2026-09-29 21:30:15.321+07
80	COD_020	Âu Thị Diệp	0820000020	codriver20@tbus.vn	co_driver	\N	\N	\N	2024-03-01	t	\N	2026-09-29 21:30:15.321+07	2026-09-29 21:30:15.321+07
81	DEP_001	Nhân viên depot 1	0730000001	depot1@tbus.vn	depot_staff	\N	\N	\N	2024-06-01	t	\N	2026-09-29 21:30:15.321+07	2026-09-29 21:30:15.321+07
82	DEP_002	Nhân viên depot 2	0730000002	depot2@tbus.vn	depot_staff	\N	\N	\N	2024-06-01	t	\N	2026-09-29 21:30:15.321+07	2026-09-29 21:30:15.321+07
83	DEP_003	Nhân viên depot 3	0730000003	depot3@tbus.vn	depot_staff	\N	\N	\N	2024-06-01	t	\N	2026-09-29 21:30:15.321+07	2026-09-29 21:30:15.321+07
84	DEP_004	Nhân viên depot 4	0730000004	depot4@tbus.vn	depot_staff	\N	\N	\N	2024-06-01	t	\N	2026-09-29 21:30:15.321+07	2026-09-29 21:30:15.321+07
85	DEP_005	Nhân viên depot 5	0730000005	depot5@tbus.vn	depot_staff	\N	\N	\N	2024-06-01	t	\N	2026-09-29 21:30:15.321+07	2026-09-29 21:30:15.321+07
86	DSP_001	Điều độ viên 1	0640000001	dispatcher1@tbus.vn	dispatcher	\N	\N	\N	2023-05-01	t	\N	2026-09-29 21:30:15.321+07	2026-09-29 21:30:15.321+07
87	DSP_002	Điều độ viên 2	0640000002	dispatcher2@tbus.vn	dispatcher	\N	\N	\N	2023-05-01	t	\N	2026-09-29 21:30:15.321+07	2026-09-29 21:30:15.321+07
88	DSP_003	Điều độ viên 3	0640000003	dispatcher3@tbus.vn	dispatcher	\N	\N	\N	2023-05-01	t	\N	2026-09-29 21:30:15.321+07	2026-09-29 21:30:15.321+07
\.


--
-- Data for Name: incident_actions; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.incident_actions (id, incident_id, action_type, performed_by, notes, created_at) FROM stdin;
\.


--
-- Data for Name: incidents; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.incidents (id, incident_code, trip_id, route_id, vehicle_id, driver_id, type, severity, description, latitude, longitude, status, admin_action, admin_action_notes, affects_otp, reported_by, acknowledged_by, acknowledged_at, resolved_at, created_at) FROM stdin;
\.


--
-- Data for Name: rosters; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.rosters (id, date, employee_id, shift_template_id, depot_id, is_backup, status, notes, created_at, updated_at) FROM stdin;
1	2026-10-01	1	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2	2026-10-01	2	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3	2026-10-01	3	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4	2026-10-01	4	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5	2026-10-01	5	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
6	2026-10-01	6	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
7	2026-10-01	7	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
8	2026-10-01	8	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
9	2026-10-01	9	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
10	2026-10-01	10	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
11	2026-10-01	11	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
12	2026-10-01	12	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
13	2026-10-01	13	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
14	2026-10-01	14	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
15	2026-10-01	15	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
16	2026-10-02	1	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
17	2026-10-02	2	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
18	2026-10-02	3	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
19	2026-10-02	4	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
20	2026-10-02	5	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
21	2026-10-02	6	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
22	2026-10-02	7	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
23	2026-10-02	8	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
24	2026-10-02	9	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
25	2026-10-02	10	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
26	2026-10-02	11	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
27	2026-10-02	12	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
28	2026-10-02	13	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
29	2026-10-02	14	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
30	2026-10-02	15	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
31	2026-10-03	1	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
32	2026-10-03	2	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
33	2026-10-03	3	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
34	2026-10-03	4	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
35	2026-10-03	5	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
36	2026-10-03	6	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
37	2026-10-03	7	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
38	2026-10-03	8	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
39	2026-10-03	9	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
40	2026-10-03	10	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
41	2026-10-03	11	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
42	2026-10-03	12	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
43	2026-10-03	13	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
44	2026-10-03	14	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
45	2026-10-03	15	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
46	2026-10-04	1	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
47	2026-10-04	2	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
48	2026-10-04	3	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
49	2026-10-04	4	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
50	2026-10-04	5	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
51	2026-10-04	6	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
52	2026-10-04	7	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
53	2026-10-04	8	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
54	2026-10-04	9	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
55	2026-10-04	10	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
56	2026-10-04	11	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
57	2026-10-04	12	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
58	2026-10-04	13	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
59	2026-10-04	14	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
60	2026-10-04	15	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
61	2026-10-05	1	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
62	2026-10-05	2	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
63	2026-10-05	3	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
64	2026-10-05	4	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
65	2026-10-05	5	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
66	2026-10-05	6	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
67	2026-10-05	7	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
68	2026-10-05	8	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
69	2026-10-05	9	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
70	2026-10-05	10	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
71	2026-10-05	11	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
72	2026-10-05	12	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
73	2026-10-05	13	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
74	2026-10-05	14	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
75	2026-10-05	15	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
76	2026-10-06	1	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
77	2026-10-06	2	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
78	2026-10-06	3	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
79	2026-10-06	4	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
80	2026-10-06	5	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
81	2026-10-06	6	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
82	2026-10-06	7	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
83	2026-10-06	8	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
84	2026-10-06	9	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
85	2026-10-06	10	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
86	2026-10-06	11	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
87	2026-10-06	12	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
88	2026-10-06	13	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
89	2026-10-06	14	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
90	2026-10-06	15	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
91	2026-10-07	1	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
92	2026-10-07	2	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
93	2026-10-07	3	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
94	2026-10-07	4	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
95	2026-10-07	5	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
96	2026-10-07	6	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
97	2026-10-07	7	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
98	2026-10-07	8	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
99	2026-10-07	9	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
100	2026-10-07	10	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
101	2026-10-07	11	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
102	2026-10-07	12	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
103	2026-10-07	13	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
104	2026-10-07	14	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
105	2026-10-07	15	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
106	2026-10-08	1	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
107	2026-10-08	2	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
108	2026-10-08	3	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
109	2026-10-08	4	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
110	2026-10-08	5	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
111	2026-10-08	6	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
112	2026-10-08	7	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
113	2026-10-08	8	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
114	2026-10-08	9	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
115	2026-10-08	10	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
116	2026-10-08	11	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
117	2026-10-08	12	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
118	2026-10-08	13	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
119	2026-10-08	14	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
120	2026-10-08	15	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
121	2026-10-09	1	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
122	2026-10-09	2	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
123	2026-10-09	3	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
124	2026-10-09	4	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
125	2026-10-09	5	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
126	2026-10-09	6	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
127	2026-10-09	7	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
128	2026-10-09	8	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
129	2026-10-09	9	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
130	2026-10-09	10	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
131	2026-10-09	11	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
132	2026-10-09	12	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
133	2026-10-09	13	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
134	2026-10-09	14	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
135	2026-10-09	15	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
136	2026-10-10	1	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
137	2026-10-10	2	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
138	2026-10-10	3	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
139	2026-10-10	4	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
140	2026-10-10	5	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
141	2026-10-10	6	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
142	2026-10-10	7	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
143	2026-10-10	8	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
144	2026-10-10	9	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
145	2026-10-10	10	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
146	2026-10-10	11	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
147	2026-10-10	12	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
148	2026-10-10	13	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
149	2026-10-10	14	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
150	2026-10-10	15	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
151	2026-10-11	1	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
152	2026-10-11	2	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
153	2026-10-11	3	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
154	2026-10-11	4	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
155	2026-10-11	5	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
156	2026-10-11	6	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
157	2026-10-11	7	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
158	2026-10-11	8	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
159	2026-10-11	9	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
160	2026-10-11	10	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
161	2026-10-11	11	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
162	2026-10-11	12	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
163	2026-10-11	13	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
164	2026-10-11	14	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
165	2026-10-11	15	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
166	2026-10-12	1	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
167	2026-10-12	2	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
168	2026-10-12	3	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
169	2026-10-12	4	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
170	2026-10-12	5	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
171	2026-10-12	6	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
172	2026-10-12	7	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
173	2026-10-12	8	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
174	2026-10-12	9	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
176	2026-10-12	11	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
177	2026-10-12	12	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
178	2026-10-12	13	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
179	2026-10-12	14	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
180	2026-10-12	15	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
181	2026-10-13	1	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
182	2026-10-13	2	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
183	2026-10-13	3	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
184	2026-10-13	4	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
185	2026-10-13	5	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
186	2026-10-13	6	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
187	2026-10-13	7	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
188	2026-10-13	8	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
189	2026-10-13	9	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
190	2026-10-13	10	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
191	2026-10-13	11	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
192	2026-10-13	12	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
193	2026-10-13	13	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
194	2026-10-13	14	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
195	2026-10-13	15	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
196	2026-10-14	1	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
197	2026-10-14	2	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
198	2026-10-14	3	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
199	2026-10-14	4	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
200	2026-10-14	5	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
201	2026-10-14	6	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
202	2026-10-14	7	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
203	2026-10-14	8	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
204	2026-10-14	9	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
205	2026-10-14	10	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
206	2026-10-14	11	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
207	2026-10-14	12	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
208	2026-10-14	13	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
209	2026-10-14	14	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
210	2026-10-14	15	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
211	2026-10-15	1	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
212	2026-10-15	2	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
213	2026-10-15	3	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
214	2026-10-15	4	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
215	2026-10-15	5	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
216	2026-10-15	6	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
217	2026-10-15	7	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
218	2026-10-15	8	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
219	2026-10-15	9	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
220	2026-10-15	10	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
221	2026-10-15	11	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
222	2026-10-15	12	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
223	2026-10-15	13	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
224	2026-10-15	14	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
225	2026-10-15	15	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
226	2026-10-16	1	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
227	2026-10-16	2	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
228	2026-10-16	3	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
229	2026-10-16	4	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
230	2026-10-16	5	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
231	2026-10-16	6	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
232	2026-10-16	7	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
233	2026-10-16	8	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
234	2026-10-16	9	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
235	2026-10-16	10	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
236	2026-10-16	11	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
237	2026-10-16	12	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
238	2026-10-16	13	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
239	2026-10-16	14	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
240	2026-10-16	15	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
241	2026-10-17	1	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
242	2026-10-17	2	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
243	2026-10-17	3	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
244	2026-10-17	4	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
245	2026-10-17	5	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
246	2026-10-17	6	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
247	2026-10-17	7	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
248	2026-10-17	8	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
249	2026-10-17	9	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
250	2026-10-17	10	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
251	2026-10-17	11	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
252	2026-10-17	12	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
253	2026-10-17	13	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
254	2026-10-17	14	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
255	2026-10-17	15	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
256	2026-10-18	1	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
257	2026-10-18	2	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
258	2026-10-18	3	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
259	2026-10-18	4	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
260	2026-10-18	5	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
261	2026-10-18	6	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
262	2026-10-18	7	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
263	2026-10-18	8	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
264	2026-10-18	9	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
265	2026-10-18	10	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
266	2026-10-18	11	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
267	2026-10-18	12	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
268	2026-10-18	13	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
269	2026-10-18	14	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
270	2026-10-18	15	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
271	2026-10-19	1	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
272	2026-10-19	2	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
273	2026-10-19	3	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
274	2026-10-19	4	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
275	2026-10-19	5	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
276	2026-10-19	6	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
277	2026-10-19	7	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
278	2026-10-19	8	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
279	2026-10-19	9	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
280	2026-10-19	10	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
281	2026-10-19	11	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
282	2026-10-19	12	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
283	2026-10-19	13	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
284	2026-10-19	14	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
285	2026-10-19	15	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
286	2026-10-20	1	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
287	2026-10-20	2	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
288	2026-10-20	3	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
289	2026-10-20	4	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
290	2026-10-20	5	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
291	2026-10-20	6	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
292	2026-10-20	7	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
293	2026-10-20	8	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
294	2026-10-20	9	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
295	2026-10-20	10	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
296	2026-10-20	11	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
297	2026-10-20	12	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
298	2026-10-20	13	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
299	2026-10-20	14	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
300	2026-10-20	15	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
301	2026-10-21	1	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
302	2026-10-21	2	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
303	2026-10-21	3	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
304	2026-10-21	4	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
305	2026-10-21	5	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
306	2026-10-21	6	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
307	2026-10-21	7	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
308	2026-10-21	8	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
309	2026-10-21	9	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
310	2026-10-21	10	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
311	2026-10-21	11	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
312	2026-10-21	12	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
313	2026-10-21	13	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
314	2026-10-21	14	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
315	2026-10-21	15	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
316	2026-10-22	1	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
317	2026-10-22	2	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
318	2026-10-22	3	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
319	2026-10-22	4	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
320	2026-10-22	5	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
321	2026-10-22	6	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
322	2026-10-22	7	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
323	2026-10-22	8	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
324	2026-10-22	9	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
325	2026-10-22	10	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
326	2026-10-22	11	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
327	2026-10-22	12	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
328	2026-10-22	13	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
329	2026-10-22	14	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
330	2026-10-22	15	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
331	2026-10-23	1	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
332	2026-10-23	2	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
333	2026-10-23	3	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
334	2026-10-23	4	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
335	2026-10-23	5	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
336	2026-10-23	6	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
337	2026-10-23	7	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
338	2026-10-23	8	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
339	2026-10-23	9	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
340	2026-10-23	10	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
341	2026-10-23	11	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
342	2026-10-23	12	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
343	2026-10-23	13	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
344	2026-10-23	14	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
345	2026-10-23	15	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
346	2026-10-24	1	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
347	2026-10-24	2	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
348	2026-10-24	3	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
349	2026-10-24	4	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
350	2026-10-24	5	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
351	2026-10-24	6	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
352	2026-10-24	7	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
353	2026-10-24	8	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
354	2026-10-24	9	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
355	2026-10-24	10	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
356	2026-10-24	11	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
357	2026-10-24	12	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
358	2026-10-24	13	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
359	2026-10-24	14	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
360	2026-10-24	15	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
361	2026-10-25	1	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
362	2026-10-25	2	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
363	2026-10-25	3	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
364	2026-10-25	4	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
365	2026-10-25	5	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
366	2026-10-25	6	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
367	2026-10-25	7	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
368	2026-10-25	8	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
369	2026-10-25	9	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
370	2026-10-25	10	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
371	2026-10-25	11	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
372	2026-10-25	12	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
373	2026-10-25	13	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
374	2026-10-25	14	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
375	2026-10-25	15	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
376	2026-10-26	1	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
377	2026-10-26	2	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
378	2026-10-26	3	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
379	2026-10-26	4	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
380	2026-10-26	5	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
381	2026-10-26	6	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
382	2026-10-26	7	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
383	2026-10-26	8	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
384	2026-10-26	9	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
385	2026-10-26	10	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
386	2026-10-26	11	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
387	2026-10-26	12	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
388	2026-10-26	13	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
389	2026-10-26	14	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
390	2026-10-26	15	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
391	2026-10-27	1	\N	\N	f	off	Xoay ca nhóm A (MORNING → EVENING)	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
392	2026-10-27	2	\N	\N	f	off	Xoay ca nhóm A (MORNING → EVENING)	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
393	2026-10-27	3	\N	\N	f	off	Xoay ca nhóm A (MORNING → EVENING)	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
394	2026-10-27	4	\N	\N	f	off	Xoay ca nhóm A (MORNING → EVENING)	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
395	2026-10-27	5	\N	\N	f	off	Xoay ca nhóm A (MORNING → EVENING)	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
396	2026-10-27	6	\N	\N	f	off	Xoay ca nhóm A (MORNING → EVENING)	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
397	2026-10-27	7	\N	\N	f	off	Xoay ca nhóm A (MORNING → EVENING)	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
398	2026-10-27	8	\N	\N	f	off	Xoay ca nhóm A (MORNING → EVENING)	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
399	2026-10-27	9	\N	\N	f	off	Xoay ca nhóm A (MORNING → EVENING)	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
400	2026-10-27	10	\N	\N	f	off	Xoay ca nhóm A (MORNING → EVENING)	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
401	2026-10-27	11	\N	\N	f	off	Xoay ca nhóm A (MORNING → EVENING)	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
402	2026-10-27	12	\N	\N	f	off	Xoay ca nhóm A (MORNING → EVENING)	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
403	2026-10-27	13	\N	\N	f	off	Xoay ca nhóm A (MORNING → EVENING)	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
404	2026-10-27	14	\N	\N	f	off	Xoay ca nhóm A (MORNING → EVENING)	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
405	2026-10-27	15	\N	\N	f	off	Xoay ca nhóm A (MORNING → EVENING)	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
406	2026-10-28	1	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
407	2026-10-28	2	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
408	2026-10-28	3	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
409	2026-10-28	4	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
410	2026-10-28	5	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
411	2026-10-28	6	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
412	2026-10-28	7	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
413	2026-10-28	8	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
414	2026-10-28	9	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
415	2026-10-28	10	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
416	2026-10-28	11	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
417	2026-10-28	12	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
418	2026-10-28	13	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
419	2026-10-28	14	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
420	2026-10-28	15	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
421	2026-10-29	1	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
422	2026-10-29	2	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
423	2026-10-29	3	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
424	2026-10-29	4	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
425	2026-10-29	5	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
426	2026-10-29	6	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
427	2026-10-29	7	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
428	2026-10-29	8	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
429	2026-10-29	9	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
430	2026-10-29	10	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
431	2026-10-29	11	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
432	2026-10-29	12	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
433	2026-10-29	13	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
434	2026-10-29	14	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
435	2026-10-29	15	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
436	2026-10-30	1	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
437	2026-10-30	2	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
438	2026-10-30	3	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
439	2026-10-30	4	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
440	2026-10-30	5	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
441	2026-10-30	6	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
442	2026-10-30	7	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
443	2026-10-30	8	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
444	2026-10-30	9	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
445	2026-10-30	10	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
446	2026-10-30	11	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
447	2026-10-30	12	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
448	2026-10-30	13	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
449	2026-10-30	14	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
450	2026-10-30	15	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
451	2026-10-31	1	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
452	2026-10-31	2	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
453	2026-10-31	3	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
454	2026-10-31	4	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
455	2026-10-31	5	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
456	2026-10-31	6	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
457	2026-10-31	7	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
458	2026-10-31	8	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
459	2026-10-31	9	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
460	2026-10-31	10	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
461	2026-10-31	11	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
462	2026-10-31	12	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
463	2026-10-31	13	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
464	2026-10-31	14	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
465	2026-10-31	15	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
466	2026-10-01	16	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
467	2026-10-01	17	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
468	2026-10-01	18	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
469	2026-10-01	19	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
470	2026-10-01	20	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
471	2026-10-01	21	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
472	2026-10-01	22	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
473	2026-10-01	23	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
474	2026-10-01	24	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
475	2026-10-01	25	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
476	2026-10-01	26	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
477	2026-10-01	27	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
478	2026-10-01	28	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
479	2026-10-01	29	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
480	2026-10-01	30	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
481	2026-10-02	16	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
482	2026-10-02	17	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
483	2026-10-02	18	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
484	2026-10-02	19	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
485	2026-10-02	20	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
486	2026-10-02	21	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
487	2026-10-02	22	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
488	2026-10-02	23	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
489	2026-10-02	24	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
490	2026-10-02	25	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
491	2026-10-02	26	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
492	2026-10-02	27	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
493	2026-10-02	28	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
494	2026-10-02	29	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
495	2026-10-02	30	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
496	2026-10-03	16	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
497	2026-10-03	17	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
498	2026-10-03	18	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
499	2026-10-03	19	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
500	2026-10-03	20	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
501	2026-10-03	21	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
502	2026-10-03	22	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
503	2026-10-03	23	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
504	2026-10-03	24	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
505	2026-10-03	25	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
506	2026-10-03	26	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
507	2026-10-03	27	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
508	2026-10-03	28	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
509	2026-10-03	29	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
510	2026-10-03	30	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
511	2026-10-04	16	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
512	2026-10-04	17	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
513	2026-10-04	18	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
514	2026-10-04	19	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
515	2026-10-04	20	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
516	2026-10-04	21	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
517	2026-10-04	22	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
518	2026-10-04	23	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
519	2026-10-04	24	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
520	2026-10-04	25	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
521	2026-10-04	26	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
522	2026-10-04	27	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
523	2026-10-04	28	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
524	2026-10-04	29	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
525	2026-10-04	30	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
526	2026-10-05	16	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
527	2026-10-05	17	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
528	2026-10-05	18	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
529	2026-10-05	19	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
530	2026-10-05	20	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
531	2026-10-05	21	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
532	2026-10-05	22	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
533	2026-10-05	23	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
534	2026-10-05	24	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
535	2026-10-05	25	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
536	2026-10-05	26	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
537	2026-10-05	27	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
538	2026-10-05	28	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
539	2026-10-05	29	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
540	2026-10-05	30	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
541	2026-10-06	16	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
542	2026-10-06	17	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
543	2026-10-06	18	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
544	2026-10-06	19	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
545	2026-10-06	20	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
546	2026-10-06	21	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
547	2026-10-06	22	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
548	2026-10-06	23	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
549	2026-10-06	24	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
550	2026-10-06	25	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
551	2026-10-06	26	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
552	2026-10-06	27	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
553	2026-10-06	28	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
554	2026-10-06	29	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
555	2026-10-06	30	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
556	2026-10-07	16	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
557	2026-10-07	17	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
558	2026-10-07	18	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
559	2026-10-07	19	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
560	2026-10-07	20	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
561	2026-10-07	21	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
562	2026-10-07	22	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
563	2026-10-07	23	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
564	2026-10-07	24	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
565	2026-10-07	25	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
566	2026-10-07	26	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
567	2026-10-07	27	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
568	2026-10-07	28	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
569	2026-10-07	29	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
570	2026-10-07	30	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
571	2026-10-08	16	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
572	2026-10-08	17	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
573	2026-10-08	18	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
574	2026-10-08	19	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
575	2026-10-08	20	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
576	2026-10-08	21	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
577	2026-10-08	22	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
578	2026-10-08	23	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
579	2026-10-08	24	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
580	2026-10-08	25	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
581	2026-10-08	26	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
582	2026-10-08	27	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
583	2026-10-08	28	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
584	2026-10-08	29	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
585	2026-10-08	30	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
586	2026-10-09	16	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
587	2026-10-09	17	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
588	2026-10-09	18	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
589	2026-10-09	19	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
590	2026-10-09	20	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
591	2026-10-09	21	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
592	2026-10-09	22	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
593	2026-10-09	23	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
594	2026-10-09	24	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
595	2026-10-09	25	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
596	2026-10-09	26	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
597	2026-10-09	27	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
598	2026-10-09	28	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
599	2026-10-09	29	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
600	2026-10-09	30	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
601	2026-10-10	16	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
602	2026-10-10	17	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
603	2026-10-10	18	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
604	2026-10-10	19	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
605	2026-10-10	20	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
606	2026-10-10	21	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
607	2026-10-10	22	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
608	2026-10-10	23	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
609	2026-10-10	24	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
610	2026-10-10	25	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
611	2026-10-10	26	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
612	2026-10-10	27	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
613	2026-10-10	28	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
614	2026-10-10	29	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
615	2026-10-10	30	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
616	2026-10-11	16	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
617	2026-10-11	17	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
618	2026-10-11	18	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
619	2026-10-11	19	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
620	2026-10-11	20	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
621	2026-10-11	21	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
622	2026-10-11	22	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
623	2026-10-11	23	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
624	2026-10-11	24	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
625	2026-10-11	25	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
626	2026-10-11	26	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
627	2026-10-11	27	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
628	2026-10-11	28	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
629	2026-10-11	29	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
630	2026-10-11	30	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
631	2026-10-12	16	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
632	2026-10-12	17	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
633	2026-10-12	18	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
634	2026-10-12	19	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
635	2026-10-12	20	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
636	2026-10-12	21	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
637	2026-10-12	22	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
638	2026-10-12	23	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
640	2026-10-12	25	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
641	2026-10-12	26	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
642	2026-10-12	27	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
643	2026-10-12	28	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
644	2026-10-12	29	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
645	2026-10-12	30	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
646	2026-10-13	16	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
647	2026-10-13	17	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
648	2026-10-13	18	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
649	2026-10-13	19	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
650	2026-10-13	20	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
651	2026-10-13	21	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
652	2026-10-13	22	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
653	2026-10-13	23	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
654	2026-10-13	24	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
655	2026-10-13	25	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
656	2026-10-13	26	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
657	2026-10-13	27	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
658	2026-10-13	28	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
659	2026-10-13	29	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
660	2026-10-13	30	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
661	2026-10-14	16	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
662	2026-10-14	17	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
663	2026-10-14	18	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
664	2026-10-14	19	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
665	2026-10-14	20	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
666	2026-10-14	21	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
667	2026-10-14	22	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
668	2026-10-14	23	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
669	2026-10-14	24	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
670	2026-10-14	25	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
671	2026-10-14	26	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
672	2026-10-14	27	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
673	2026-10-14	28	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
674	2026-10-14	29	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
675	2026-10-14	30	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
676	2026-10-15	16	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
677	2026-10-15	17	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
678	2026-10-15	18	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
679	2026-10-15	19	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
680	2026-10-15	20	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
681	2026-10-15	21	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
682	2026-10-15	22	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
683	2026-10-15	23	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
684	2026-10-15	24	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
685	2026-10-15	25	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
686	2026-10-15	26	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
687	2026-10-15	27	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
688	2026-10-15	28	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
689	2026-10-15	29	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
690	2026-10-15	30	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
691	2026-10-16	16	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
692	2026-10-16	17	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
693	2026-10-16	18	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
694	2026-10-16	19	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
695	2026-10-16	20	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
696	2026-10-16	21	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
697	2026-10-16	22	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
698	2026-10-16	23	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
699	2026-10-16	24	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
700	2026-10-16	25	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
701	2026-10-16	26	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
702	2026-10-16	27	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
703	2026-10-16	28	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
704	2026-10-16	29	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
705	2026-10-16	30	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
706	2026-10-17	16	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
707	2026-10-17	17	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
708	2026-10-17	18	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
709	2026-10-17	19	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
710	2026-10-17	20	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
711	2026-10-17	21	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
712	2026-10-17	22	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
713	2026-10-17	23	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
714	2026-10-17	24	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
715	2026-10-17	25	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
716	2026-10-17	26	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
717	2026-10-17	27	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
718	2026-10-17	28	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
719	2026-10-17	29	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
720	2026-10-17	30	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
721	2026-10-18	16	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
722	2026-10-18	17	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
723	2026-10-18	18	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
724	2026-10-18	19	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
725	2026-10-18	20	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
726	2026-10-18	21	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
727	2026-10-18	22	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
728	2026-10-18	23	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
729	2026-10-18	24	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
730	2026-10-18	25	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
731	2026-10-18	26	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
732	2026-10-18	27	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
733	2026-10-18	28	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
734	2026-10-18	29	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
735	2026-10-18	30	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
736	2026-10-19	16	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
737	2026-10-19	17	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
738	2026-10-19	18	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
739	2026-10-19	19	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
740	2026-10-19	20	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
741	2026-10-19	21	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
742	2026-10-19	22	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
743	2026-10-19	23	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
744	2026-10-19	24	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
745	2026-10-19	25	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
746	2026-10-19	26	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
747	2026-10-19	27	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
748	2026-10-19	28	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
749	2026-10-19	29	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
750	2026-10-19	30	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
751	2026-10-20	16	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
752	2026-10-20	17	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
753	2026-10-20	18	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
754	2026-10-20	19	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
755	2026-10-20	20	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
756	2026-10-20	21	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
757	2026-10-20	22	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
758	2026-10-20	23	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
759	2026-10-20	24	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
760	2026-10-20	25	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
761	2026-10-20	26	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
762	2026-10-20	27	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
763	2026-10-20	28	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
764	2026-10-20	29	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
765	2026-10-20	30	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
766	2026-10-21	16	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
767	2026-10-21	17	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
768	2026-10-21	18	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
769	2026-10-21	19	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
770	2026-10-21	20	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
771	2026-10-21	21	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
772	2026-10-21	22	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
773	2026-10-21	23	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
774	2026-10-21	24	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
775	2026-10-21	25	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
776	2026-10-21	26	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
777	2026-10-21	27	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
778	2026-10-21	28	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
779	2026-10-21	29	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
780	2026-10-21	30	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
781	2026-10-22	16	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
782	2026-10-22	17	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
783	2026-10-22	18	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
784	2026-10-22	19	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
785	2026-10-22	20	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
786	2026-10-22	21	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
787	2026-10-22	22	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
788	2026-10-22	23	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
789	2026-10-22	24	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
790	2026-10-22	25	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
791	2026-10-22	26	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
792	2026-10-22	27	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
793	2026-10-22	28	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
794	2026-10-22	29	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
795	2026-10-22	30	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
796	2026-10-23	16	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
797	2026-10-23	17	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
798	2026-10-23	18	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
799	2026-10-23	19	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
800	2026-10-23	20	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
801	2026-10-23	21	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
802	2026-10-23	22	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
803	2026-10-23	23	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
804	2026-10-23	24	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
805	2026-10-23	25	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
806	2026-10-23	26	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
807	2026-10-23	27	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
808	2026-10-23	28	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
809	2026-10-23	29	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
810	2026-10-23	30	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
811	2026-10-24	16	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
812	2026-10-24	17	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
813	2026-10-24	18	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
814	2026-10-24	19	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
815	2026-10-24	20	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
816	2026-10-24	21	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
817	2026-10-24	22	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
818	2026-10-24	23	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
819	2026-10-24	24	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
820	2026-10-24	25	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
821	2026-10-24	26	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
822	2026-10-24	27	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
823	2026-10-24	28	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
824	2026-10-24	29	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
825	2026-10-24	30	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
826	2026-10-25	16	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
827	2026-10-25	17	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
828	2026-10-25	18	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
829	2026-10-25	19	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
830	2026-10-25	20	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
831	2026-10-25	21	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
832	2026-10-25	22	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
833	2026-10-25	23	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
834	2026-10-25	24	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
835	2026-10-25	25	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
836	2026-10-25	26	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
837	2026-10-25	27	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
838	2026-10-25	28	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
839	2026-10-25	29	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
840	2026-10-25	30	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
841	2026-10-26	16	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
842	2026-10-26	17	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
843	2026-10-26	18	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
844	2026-10-26	19	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
845	2026-10-26	20	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
846	2026-10-26	21	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
847	2026-10-26	22	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
848	2026-10-26	23	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
849	2026-10-26	24	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
850	2026-10-26	25	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
851	2026-10-26	26	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
852	2026-10-26	27	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
853	2026-10-26	28	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
854	2026-10-26	29	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
855	2026-10-26	30	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
856	2026-10-27	16	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
857	2026-10-27	17	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
858	2026-10-27	18	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
859	2026-10-27	19	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
860	2026-10-27	20	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
861	2026-10-27	21	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
862	2026-10-27	22	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
863	2026-10-27	23	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
864	2026-10-27	24	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
865	2026-10-27	25	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
866	2026-10-27	26	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
867	2026-10-27	27	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
868	2026-10-27	28	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
869	2026-10-27	29	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
870	2026-10-27	30	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
871	2026-10-28	16	\N	\N	f	off	Xoay ca nhóm B (MORNING → EVENING)	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
872	2026-10-28	17	\N	\N	f	off	Xoay ca nhóm B (MORNING → EVENING)	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
873	2026-10-28	18	\N	\N	f	off	Xoay ca nhóm B (MORNING → EVENING)	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
874	2026-10-28	19	\N	\N	f	off	Xoay ca nhóm B (MORNING → EVENING)	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
875	2026-10-28	20	\N	\N	f	off	Xoay ca nhóm B (MORNING → EVENING)	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
876	2026-10-28	21	\N	\N	f	off	Xoay ca nhóm B (MORNING → EVENING)	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
877	2026-10-28	22	\N	\N	f	off	Xoay ca nhóm B (MORNING → EVENING)	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
878	2026-10-28	23	\N	\N	f	off	Xoay ca nhóm B (MORNING → EVENING)	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
879	2026-10-28	24	\N	\N	f	off	Xoay ca nhóm B (MORNING → EVENING)	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
880	2026-10-28	25	\N	\N	f	off	Xoay ca nhóm B (MORNING → EVENING)	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
881	2026-10-28	26	\N	\N	f	off	Xoay ca nhóm B (MORNING → EVENING)	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
882	2026-10-28	27	\N	\N	f	off	Xoay ca nhóm B (MORNING → EVENING)	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
883	2026-10-28	28	\N	\N	f	off	Xoay ca nhóm B (MORNING → EVENING)	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
884	2026-10-28	29	\N	\N	f	off	Xoay ca nhóm B (MORNING → EVENING)	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
885	2026-10-28	30	\N	\N	f	off	Xoay ca nhóm B (MORNING → EVENING)	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
886	2026-10-29	16	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
887	2026-10-29	17	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
888	2026-10-29	18	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
889	2026-10-29	19	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
890	2026-10-29	20	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
891	2026-10-29	21	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
892	2026-10-29	22	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
893	2026-10-29	23	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
894	2026-10-29	24	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
895	2026-10-29	25	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
896	2026-10-29	26	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
897	2026-10-29	27	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
898	2026-10-29	28	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
899	2026-10-29	29	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
900	2026-10-29	30	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
901	2026-10-30	16	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
902	2026-10-30	17	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
903	2026-10-30	18	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
904	2026-10-30	19	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
905	2026-10-30	20	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
906	2026-10-30	21	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
907	2026-10-30	22	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
908	2026-10-30	23	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
909	2026-10-30	24	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
910	2026-10-30	25	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
911	2026-10-30	26	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
912	2026-10-30	27	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
913	2026-10-30	28	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
914	2026-10-30	29	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
915	2026-10-30	30	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
916	2026-10-31	16	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
917	2026-10-31	17	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
918	2026-10-31	18	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
919	2026-10-31	19	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
920	2026-10-31	20	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
921	2026-10-31	21	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
922	2026-10-31	22	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
923	2026-10-31	23	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
924	2026-10-31	24	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
925	2026-10-31	25	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
926	2026-10-31	26	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
927	2026-10-31	27	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
928	2026-10-31	28	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
929	2026-10-31	29	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
930	2026-10-31	30	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
931	2026-10-01	31	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
932	2026-10-01	32	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
933	2026-10-01	33	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
934	2026-10-01	34	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
935	2026-10-01	35	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
936	2026-10-01	36	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
937	2026-10-01	37	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
938	2026-10-01	38	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
939	2026-10-01	39	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
940	2026-10-01	40	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
941	2026-10-01	41	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
942	2026-10-01	42	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
943	2026-10-01	43	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
944	2026-10-01	44	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
945	2026-10-01	45	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
946	2026-10-02	31	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
947	2026-10-02	32	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
948	2026-10-02	33	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
949	2026-10-02	34	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
950	2026-10-02	35	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
951	2026-10-02	36	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
952	2026-10-02	37	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
953	2026-10-02	38	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
954	2026-10-02	39	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
955	2026-10-02	40	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
956	2026-10-02	41	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
957	2026-10-02	42	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
958	2026-10-02	43	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
959	2026-10-02	44	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
960	2026-10-02	45	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
961	2026-10-03	31	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
962	2026-10-03	32	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
963	2026-10-03	33	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
964	2026-10-03	34	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
965	2026-10-03	35	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
966	2026-10-03	36	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
967	2026-10-03	37	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
968	2026-10-03	38	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
969	2026-10-03	39	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
970	2026-10-03	40	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
971	2026-10-03	41	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
972	2026-10-03	42	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
973	2026-10-03	43	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
974	2026-10-03	44	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
975	2026-10-03	45	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
976	2026-10-04	31	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
977	2026-10-04	32	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
978	2026-10-04	33	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
979	2026-10-04	34	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
980	2026-10-04	35	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
981	2026-10-04	36	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
982	2026-10-04	37	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
983	2026-10-04	38	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
984	2026-10-04	39	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
985	2026-10-04	40	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
986	2026-10-04	41	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
987	2026-10-04	42	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
988	2026-10-04	43	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
989	2026-10-04	44	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
990	2026-10-04	45	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
991	2026-10-05	31	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
992	2026-10-05	32	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
993	2026-10-05	33	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
994	2026-10-05	34	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
995	2026-10-05	35	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
996	2026-10-05	36	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
997	2026-10-05	37	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
998	2026-10-05	38	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
999	2026-10-05	39	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1000	2026-10-05	40	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1001	2026-10-05	41	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1002	2026-10-05	42	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1003	2026-10-05	43	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1004	2026-10-05	44	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1005	2026-10-05	45	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1006	2026-10-06	31	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1007	2026-10-06	32	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1008	2026-10-06	33	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1009	2026-10-06	34	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1010	2026-10-06	35	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1011	2026-10-06	36	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1012	2026-10-06	37	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1013	2026-10-06	38	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1014	2026-10-06	39	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1015	2026-10-06	40	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1016	2026-10-06	41	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1017	2026-10-06	42	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1018	2026-10-06	43	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1019	2026-10-06	44	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1020	2026-10-06	45	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1021	2026-10-07	31	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1022	2026-10-07	32	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1023	2026-10-07	33	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1024	2026-10-07	34	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1025	2026-10-07	35	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1026	2026-10-07	36	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1027	2026-10-07	37	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1028	2026-10-07	38	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1029	2026-10-07	39	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1030	2026-10-07	40	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1031	2026-10-07	41	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1032	2026-10-07	42	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1033	2026-10-07	43	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1034	2026-10-07	44	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1035	2026-10-07	45	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1036	2026-10-08	31	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1037	2026-10-08	32	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1038	2026-10-08	33	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1039	2026-10-08	34	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1040	2026-10-08	35	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1041	2026-10-08	36	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1042	2026-10-08	37	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1043	2026-10-08	38	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1044	2026-10-08	39	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1045	2026-10-08	40	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1046	2026-10-08	41	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1047	2026-10-08	42	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1048	2026-10-08	43	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1049	2026-10-08	44	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1050	2026-10-08	45	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1051	2026-10-09	31	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1052	2026-10-09	32	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1053	2026-10-09	33	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1054	2026-10-09	34	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1055	2026-10-09	35	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1056	2026-10-09	36	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1057	2026-10-09	37	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1058	2026-10-09	38	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1059	2026-10-09	39	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1060	2026-10-09	40	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1061	2026-10-09	41	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1062	2026-10-09	42	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1063	2026-10-09	43	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1064	2026-10-09	44	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1065	2026-10-09	45	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1066	2026-10-10	31	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1067	2026-10-10	32	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1068	2026-10-10	33	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1069	2026-10-10	34	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1070	2026-10-10	35	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1071	2026-10-10	36	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1072	2026-10-10	37	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1073	2026-10-10	38	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1074	2026-10-10	39	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1075	2026-10-10	40	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1076	2026-10-10	41	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1077	2026-10-10	42	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1078	2026-10-10	43	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1079	2026-10-10	44	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1080	2026-10-10	45	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1081	2026-10-11	31	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1082	2026-10-11	32	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1083	2026-10-11	33	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1084	2026-10-11	34	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1085	2026-10-11	35	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1086	2026-10-11	36	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1087	2026-10-11	37	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1088	2026-10-11	38	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1089	2026-10-11	39	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1090	2026-10-11	40	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1091	2026-10-11	41	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1092	2026-10-11	42	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1093	2026-10-11	43	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1094	2026-10-11	44	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1095	2026-10-11	45	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1096	2026-10-12	31	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1097	2026-10-12	32	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1098	2026-10-12	33	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1099	2026-10-12	34	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1100	2026-10-12	35	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1101	2026-10-12	36	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1102	2026-10-12	37	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1103	2026-10-12	38	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1104	2026-10-12	39	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1105	2026-10-12	40	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1106	2026-10-12	41	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1107	2026-10-12	42	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1108	2026-10-12	43	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1109	2026-10-12	44	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1110	2026-10-12	45	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1111	2026-10-13	31	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1112	2026-10-13	32	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1113	2026-10-13	33	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1114	2026-10-13	34	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1115	2026-10-13	35	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1116	2026-10-13	36	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1117	2026-10-13	37	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1118	2026-10-13	38	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1119	2026-10-13	39	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1120	2026-10-13	40	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1121	2026-10-13	41	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1122	2026-10-13	42	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1123	2026-10-13	43	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1124	2026-10-13	44	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1125	2026-10-13	45	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1126	2026-10-14	31	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1127	2026-10-14	32	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1128	2026-10-14	33	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1129	2026-10-14	34	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1130	2026-10-14	35	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1131	2026-10-14	36	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1132	2026-10-14	37	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1133	2026-10-14	38	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1134	2026-10-14	39	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1135	2026-10-14	40	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1136	2026-10-14	41	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1137	2026-10-14	42	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1138	2026-10-14	43	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1139	2026-10-14	44	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1140	2026-10-14	45	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1141	2026-10-15	31	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1142	2026-10-15	32	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1143	2026-10-15	33	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1144	2026-10-15	34	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1145	2026-10-15	35	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1146	2026-10-15	36	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1147	2026-10-15	37	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1148	2026-10-15	38	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1149	2026-10-15	39	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1150	2026-10-15	40	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1151	2026-10-15	41	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1152	2026-10-15	42	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1153	2026-10-15	43	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1154	2026-10-15	44	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1155	2026-10-15	45	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1156	2026-10-16	31	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1157	2026-10-16	32	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1158	2026-10-16	33	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1159	2026-10-16	34	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1160	2026-10-16	35	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1161	2026-10-16	36	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1162	2026-10-16	37	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1163	2026-10-16	38	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1164	2026-10-16	39	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1165	2026-10-16	40	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1166	2026-10-16	41	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1167	2026-10-16	42	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1168	2026-10-16	43	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1169	2026-10-16	44	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1170	2026-10-16	45	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1171	2026-10-17	31	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1172	2026-10-17	32	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1173	2026-10-17	33	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1174	2026-10-17	34	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1175	2026-10-17	35	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1176	2026-10-17	36	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1177	2026-10-17	37	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1178	2026-10-17	38	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1179	2026-10-17	39	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1180	2026-10-17	40	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1181	2026-10-17	41	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1182	2026-10-17	42	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1183	2026-10-17	43	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1184	2026-10-17	44	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1185	2026-10-17	45	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1186	2026-10-18	31	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1187	2026-10-18	32	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1188	2026-10-18	33	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1189	2026-10-18	34	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1190	2026-10-18	35	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1191	2026-10-18	36	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1192	2026-10-18	37	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1193	2026-10-18	38	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1194	2026-10-18	39	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1195	2026-10-18	40	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1196	2026-10-18	41	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1197	2026-10-18	42	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1198	2026-10-18	43	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1199	2026-10-18	44	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1200	2026-10-18	45	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1201	2026-10-19	31	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1202	2026-10-19	32	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1203	2026-10-19	33	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1204	2026-10-19	34	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1205	2026-10-19	35	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1206	2026-10-19	36	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1207	2026-10-19	37	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1208	2026-10-19	38	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1209	2026-10-19	39	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1210	2026-10-19	40	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1211	2026-10-19	41	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1212	2026-10-19	42	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1213	2026-10-19	43	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1214	2026-10-19	44	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1215	2026-10-19	45	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1216	2026-10-20	31	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1217	2026-10-20	32	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1218	2026-10-20	33	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1219	2026-10-20	34	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1220	2026-10-20	35	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1221	2026-10-20	36	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1222	2026-10-20	37	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1223	2026-10-20	38	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1224	2026-10-20	39	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1225	2026-10-20	40	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1226	2026-10-20	41	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1227	2026-10-20	42	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1228	2026-10-20	43	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1229	2026-10-20	44	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1230	2026-10-20	45	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1231	2026-10-21	31	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1232	2026-10-21	32	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1233	2026-10-21	33	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1234	2026-10-21	34	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1235	2026-10-21	35	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1236	2026-10-21	36	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1237	2026-10-21	37	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1238	2026-10-21	38	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1239	2026-10-21	39	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1240	2026-10-21	40	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1241	2026-10-21	41	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1242	2026-10-21	42	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1243	2026-10-21	43	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1244	2026-10-21	44	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1245	2026-10-21	45	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1246	2026-10-22	31	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1247	2026-10-22	32	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1248	2026-10-22	33	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1249	2026-10-22	34	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1250	2026-10-22	35	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1251	2026-10-22	36	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1252	2026-10-22	37	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1253	2026-10-22	38	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1254	2026-10-22	39	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1255	2026-10-22	40	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1256	2026-10-22	41	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1257	2026-10-22	42	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1258	2026-10-22	43	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1259	2026-10-22	44	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1260	2026-10-22	45	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1261	2026-10-23	31	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1262	2026-10-23	32	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1263	2026-10-23	33	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1264	2026-10-23	34	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1265	2026-10-23	35	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1266	2026-10-23	36	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1267	2026-10-23	37	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1268	2026-10-23	38	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1269	2026-10-23	39	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1270	2026-10-23	40	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1271	2026-10-23	41	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1272	2026-10-23	42	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1273	2026-10-23	43	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1274	2026-10-23	44	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1275	2026-10-23	45	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1276	2026-10-24	31	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1277	2026-10-24	32	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1278	2026-10-24	33	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1279	2026-10-24	34	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1280	2026-10-24	35	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1281	2026-10-24	36	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1282	2026-10-24	37	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1283	2026-10-24	38	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1284	2026-10-24	39	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1285	2026-10-24	40	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1286	2026-10-24	41	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1287	2026-10-24	42	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1288	2026-10-24	43	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1289	2026-10-24	44	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1290	2026-10-24	45	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1291	2026-10-25	31	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1292	2026-10-25	32	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1293	2026-10-25	33	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1294	2026-10-25	34	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1295	2026-10-25	35	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1296	2026-10-25	36	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1297	2026-10-25	37	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1298	2026-10-25	38	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1299	2026-10-25	39	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1300	2026-10-25	40	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1301	2026-10-25	41	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1302	2026-10-25	42	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1303	2026-10-25	43	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1304	2026-10-25	44	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1305	2026-10-25	45	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1306	2026-10-26	31	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1307	2026-10-26	32	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1308	2026-10-26	33	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1309	2026-10-26	34	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1310	2026-10-26	35	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1311	2026-10-26	36	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1312	2026-10-26	37	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1313	2026-10-26	38	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1314	2026-10-26	39	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1315	2026-10-26	40	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1316	2026-10-26	41	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1317	2026-10-26	42	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1318	2026-10-26	43	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1319	2026-10-26	44	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1320	2026-10-26	45	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1321	2026-10-27	31	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1322	2026-10-27	32	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1323	2026-10-27	33	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1324	2026-10-27	34	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1325	2026-10-27	35	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1326	2026-10-27	36	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1327	2026-10-27	37	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1328	2026-10-27	38	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1329	2026-10-27	39	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1330	2026-10-27	40	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1331	2026-10-27	41	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1332	2026-10-27	42	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1333	2026-10-27	43	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1334	2026-10-27	44	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1335	2026-10-27	45	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1336	2026-10-28	31	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1337	2026-10-28	32	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1338	2026-10-28	33	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1339	2026-10-28	34	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1340	2026-10-28	35	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1341	2026-10-28	36	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1342	2026-10-28	37	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1343	2026-10-28	38	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1344	2026-10-28	39	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1345	2026-10-28	40	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1346	2026-10-28	41	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1347	2026-10-28	42	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1348	2026-10-28	43	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1349	2026-10-28	44	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1350	2026-10-28	45	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1351	2026-10-29	31	\N	\N	f	off	Xoay ca nhóm C (MORNING → EVENING)	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1352	2026-10-29	32	\N	\N	f	off	Xoay ca nhóm C (MORNING → EVENING)	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1353	2026-10-29	33	\N	\N	f	off	Xoay ca nhóm C (MORNING → EVENING)	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1354	2026-10-29	34	\N	\N	f	off	Xoay ca nhóm C (MORNING → EVENING)	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1355	2026-10-29	35	\N	\N	f	off	Xoay ca nhóm C (MORNING → EVENING)	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1356	2026-10-29	36	\N	\N	f	off	Xoay ca nhóm C (MORNING → EVENING)	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1357	2026-10-29	37	\N	\N	f	off	Xoay ca nhóm C (MORNING → EVENING)	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1358	2026-10-29	38	\N	\N	f	off	Xoay ca nhóm C (MORNING → EVENING)	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1359	2026-10-29	39	\N	\N	f	off	Xoay ca nhóm C (MORNING → EVENING)	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1360	2026-10-29	40	\N	\N	f	off	Xoay ca nhóm C (MORNING → EVENING)	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1361	2026-10-29	41	\N	\N	f	off	Xoay ca nhóm C (MORNING → EVENING)	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1362	2026-10-29	42	\N	\N	f	off	Xoay ca nhóm C (MORNING → EVENING)	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1363	2026-10-29	43	\N	\N	f	off	Xoay ca nhóm C (MORNING → EVENING)	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1364	2026-10-29	44	\N	\N	f	off	Xoay ca nhóm C (MORNING → EVENING)	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1365	2026-10-29	45	\N	\N	f	off	Xoay ca nhóm C (MORNING → EVENING)	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1366	2026-10-30	31	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1367	2026-10-30	32	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1368	2026-10-30	33	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1369	2026-10-30	34	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1370	2026-10-30	35	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1371	2026-10-30	36	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1372	2026-10-30	37	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1373	2026-10-30	38	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1374	2026-10-30	39	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1375	2026-10-30	40	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1376	2026-10-30	41	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1377	2026-10-30	42	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1378	2026-10-30	43	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1379	2026-10-30	44	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1380	2026-10-30	45	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1381	2026-10-31	31	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1382	2026-10-31	32	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1383	2026-10-31	33	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1384	2026-10-31	34	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1385	2026-10-31	35	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1386	2026-10-31	36	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1387	2026-10-31	37	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1388	2026-10-31	38	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1389	2026-10-31	39	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1390	2026-10-31	40	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1391	2026-10-31	41	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1392	2026-10-31	42	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1393	2026-10-31	43	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1394	2026-10-31	44	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1395	2026-10-31	45	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1396	2026-10-01	46	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1397	2026-10-01	47	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1398	2026-10-01	48	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1399	2026-10-01	49	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1400	2026-10-01	50	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1401	2026-10-01	51	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1402	2026-10-01	52	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1403	2026-10-01	53	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1404	2026-10-01	54	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1405	2026-10-01	55	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1406	2026-10-01	56	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1407	2026-10-01	57	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1408	2026-10-01	58	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1409	2026-10-01	59	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1410	2026-10-01	60	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1411	2026-10-02	46	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1412	2026-10-02	47	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1413	2026-10-02	48	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1414	2026-10-02	49	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1415	2026-10-02	50	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1416	2026-10-02	51	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1417	2026-10-02	52	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1418	2026-10-02	53	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1419	2026-10-02	54	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1420	2026-10-02	55	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1421	2026-10-02	56	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1422	2026-10-02	57	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1423	2026-10-02	58	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1424	2026-10-02	59	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1425	2026-10-02	60	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1426	2026-10-03	46	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1427	2026-10-03	47	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1428	2026-10-03	48	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1429	2026-10-03	49	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1430	2026-10-03	50	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1431	2026-10-03	51	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1432	2026-10-03	52	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1433	2026-10-03	53	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1434	2026-10-03	54	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1435	2026-10-03	55	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1436	2026-10-03	56	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1437	2026-10-03	57	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1438	2026-10-03	58	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1439	2026-10-03	59	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1440	2026-10-03	60	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1441	2026-10-04	46	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1442	2026-10-04	47	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1443	2026-10-04	48	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1444	2026-10-04	49	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1445	2026-10-04	50	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1446	2026-10-04	51	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1447	2026-10-04	52	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1448	2026-10-04	53	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1449	2026-10-04	54	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1450	2026-10-04	55	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1451	2026-10-04	56	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1452	2026-10-04	57	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1453	2026-10-04	58	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1454	2026-10-04	59	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1455	2026-10-04	60	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1456	2026-10-05	46	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1457	2026-10-05	47	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1458	2026-10-05	48	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1459	2026-10-05	49	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1460	2026-10-05	50	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1461	2026-10-05	51	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1462	2026-10-05	52	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1463	2026-10-05	53	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1464	2026-10-05	54	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1465	2026-10-05	55	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1466	2026-10-05	56	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1467	2026-10-05	57	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1468	2026-10-05	58	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1469	2026-10-05	59	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1470	2026-10-05	60	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1471	2026-10-06	46	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1472	2026-10-06	47	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1473	2026-10-06	48	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1474	2026-10-06	49	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1475	2026-10-06	50	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1476	2026-10-06	51	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1477	2026-10-06	52	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1478	2026-10-06	53	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1479	2026-10-06	54	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1480	2026-10-06	55	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1481	2026-10-06	56	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1482	2026-10-06	57	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1483	2026-10-06	58	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1484	2026-10-06	59	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1485	2026-10-06	60	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1486	2026-10-07	46	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1487	2026-10-07	47	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1488	2026-10-07	48	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1489	2026-10-07	49	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1490	2026-10-07	50	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1491	2026-10-07	51	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1492	2026-10-07	52	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1493	2026-10-07	53	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1494	2026-10-07	54	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1495	2026-10-07	55	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1496	2026-10-07	56	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1497	2026-10-07	57	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1498	2026-10-07	58	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1499	2026-10-07	59	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1500	2026-10-07	60	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1501	2026-10-08	46	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1502	2026-10-08	47	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1503	2026-10-08	48	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1504	2026-10-08	49	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1505	2026-10-08	50	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1506	2026-10-08	51	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1507	2026-10-08	52	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1508	2026-10-08	53	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1509	2026-10-08	54	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1510	2026-10-08	55	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1511	2026-10-08	56	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1512	2026-10-08	57	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1513	2026-10-08	58	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1514	2026-10-08	59	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1515	2026-10-08	60	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1516	2026-10-09	46	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1517	2026-10-09	47	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1518	2026-10-09	48	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1519	2026-10-09	49	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1520	2026-10-09	50	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1521	2026-10-09	51	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1522	2026-10-09	52	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1523	2026-10-09	53	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1524	2026-10-09	54	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1525	2026-10-09	55	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1526	2026-10-09	56	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1527	2026-10-09	57	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1528	2026-10-09	58	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1529	2026-10-09	59	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1530	2026-10-09	60	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1531	2026-10-10	46	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1532	2026-10-10	47	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1533	2026-10-10	48	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1534	2026-10-10	49	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1535	2026-10-10	50	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1536	2026-10-10	51	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1537	2026-10-10	52	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1538	2026-10-10	53	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1539	2026-10-10	54	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1540	2026-10-10	55	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1541	2026-10-10	56	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1542	2026-10-10	57	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1543	2026-10-10	58	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1544	2026-10-10	59	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1545	2026-10-10	60	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1546	2026-10-11	46	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1547	2026-10-11	47	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1548	2026-10-11	48	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1549	2026-10-11	49	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1550	2026-10-11	50	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1551	2026-10-11	51	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1552	2026-10-11	52	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1553	2026-10-11	53	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1554	2026-10-11	54	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1555	2026-10-11	55	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1556	2026-10-11	56	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1557	2026-10-11	57	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1558	2026-10-11	58	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1559	2026-10-11	59	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1560	2026-10-11	60	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1561	2026-10-12	46	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1562	2026-10-12	47	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1563	2026-10-12	48	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1564	2026-10-12	49	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1565	2026-10-12	50	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1566	2026-10-12	51	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1567	2026-10-12	52	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1568	2026-10-12	53	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1569	2026-10-12	54	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1570	2026-10-12	55	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1571	2026-10-12	56	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1572	2026-10-12	57	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1573	2026-10-12	58	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1574	2026-10-12	59	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1575	2026-10-12	60	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1576	2026-10-13	46	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1577	2026-10-13	47	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1578	2026-10-13	48	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1579	2026-10-13	49	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1580	2026-10-13	50	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1581	2026-10-13	51	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1582	2026-10-13	52	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1583	2026-10-13	53	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1584	2026-10-13	54	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1585	2026-10-13	55	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1586	2026-10-13	56	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1587	2026-10-13	57	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1588	2026-10-13	58	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1589	2026-10-13	59	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1590	2026-10-13	60	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1591	2026-10-14	46	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1592	2026-10-14	47	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1593	2026-10-14	48	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1594	2026-10-14	49	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1595	2026-10-14	50	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1596	2026-10-14	51	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1597	2026-10-14	52	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1598	2026-10-14	53	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1599	2026-10-14	54	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1600	2026-10-14	55	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1601	2026-10-14	56	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1602	2026-10-14	57	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1603	2026-10-14	58	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1604	2026-10-14	59	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1605	2026-10-14	60	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1606	2026-10-15	46	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1607	2026-10-15	47	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1608	2026-10-15	48	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1609	2026-10-15	49	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1610	2026-10-15	50	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1611	2026-10-15	51	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1612	2026-10-15	52	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1613	2026-10-15	53	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1614	2026-10-15	54	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1615	2026-10-15	55	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1616	2026-10-15	56	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1617	2026-10-15	57	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1618	2026-10-15	58	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1619	2026-10-15	59	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1620	2026-10-15	60	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1621	2026-10-16	46	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1622	2026-10-16	47	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1623	2026-10-16	48	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1624	2026-10-16	49	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1625	2026-10-16	50	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1626	2026-10-16	51	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1627	2026-10-16	52	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1628	2026-10-16	53	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1629	2026-10-16	54	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1630	2026-10-16	55	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1631	2026-10-16	56	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1632	2026-10-16	57	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1633	2026-10-16	58	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1634	2026-10-16	59	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1635	2026-10-16	60	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1636	2026-10-17	46	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1637	2026-10-17	47	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1638	2026-10-17	48	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1639	2026-10-17	49	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1640	2026-10-17	50	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1641	2026-10-17	51	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1642	2026-10-17	52	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1643	2026-10-17	53	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1644	2026-10-17	54	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1645	2026-10-17	55	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1646	2026-10-17	56	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1647	2026-10-17	57	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1648	2026-10-17	58	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1649	2026-10-17	59	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1650	2026-10-17	60	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1651	2026-10-18	46	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1652	2026-10-18	47	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1653	2026-10-18	48	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1654	2026-10-18	49	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1655	2026-10-18	50	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1656	2026-10-18	51	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1657	2026-10-18	52	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1658	2026-10-18	53	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1659	2026-10-18	54	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1660	2026-10-18	55	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1661	2026-10-18	56	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1662	2026-10-18	57	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1663	2026-10-18	58	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1664	2026-10-18	59	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1665	2026-10-18	60	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1666	2026-10-19	46	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1667	2026-10-19	47	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1668	2026-10-19	48	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1669	2026-10-19	49	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1670	2026-10-19	50	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1671	2026-10-19	51	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1672	2026-10-19	52	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1673	2026-10-19	53	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1674	2026-10-19	54	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1675	2026-10-19	55	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1676	2026-10-19	56	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1677	2026-10-19	57	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1678	2026-10-19	58	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1679	2026-10-19	59	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1680	2026-10-19	60	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1681	2026-10-20	46	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1682	2026-10-20	47	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1683	2026-10-20	48	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1684	2026-10-20	49	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1685	2026-10-20	50	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1686	2026-10-20	51	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1687	2026-10-20	52	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1688	2026-10-20	53	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1689	2026-10-20	54	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1690	2026-10-20	55	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1691	2026-10-20	56	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1692	2026-10-20	57	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1693	2026-10-20	58	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1694	2026-10-20	59	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1695	2026-10-20	60	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1696	2026-10-21	46	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1697	2026-10-21	47	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1698	2026-10-21	48	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1699	2026-10-21	49	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1700	2026-10-21	50	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1701	2026-10-21	51	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1702	2026-10-21	52	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1703	2026-10-21	53	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1704	2026-10-21	54	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1705	2026-10-21	55	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1706	2026-10-21	56	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1707	2026-10-21	57	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1708	2026-10-21	58	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1709	2026-10-21	59	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1710	2026-10-21	60	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1711	2026-10-22	46	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1712	2026-10-22	47	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1713	2026-10-22	48	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1714	2026-10-22	49	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1715	2026-10-22	50	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1716	2026-10-22	51	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1717	2026-10-22	52	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1718	2026-10-22	53	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1719	2026-10-22	54	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1720	2026-10-22	55	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1721	2026-10-22	56	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1722	2026-10-22	57	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1723	2026-10-22	58	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1724	2026-10-22	59	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1725	2026-10-22	60	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1726	2026-10-23	46	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1727	2026-10-23	47	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1728	2026-10-23	48	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1729	2026-10-23	49	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1730	2026-10-23	50	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1731	2026-10-23	51	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1732	2026-10-23	52	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1733	2026-10-23	53	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1734	2026-10-23	54	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1735	2026-10-23	55	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1736	2026-10-23	56	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1737	2026-10-23	57	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1738	2026-10-23	58	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1739	2026-10-23	59	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1740	2026-10-23	60	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1741	2026-10-24	46	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1742	2026-10-24	47	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1743	2026-10-24	48	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1744	2026-10-24	49	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1745	2026-10-24	50	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1746	2026-10-24	51	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1747	2026-10-24	52	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1748	2026-10-24	53	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1749	2026-10-24	54	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1750	2026-10-24	55	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1751	2026-10-24	56	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1752	2026-10-24	57	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1753	2026-10-24	58	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1754	2026-10-24	59	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1755	2026-10-24	60	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1756	2026-10-25	46	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1757	2026-10-25	47	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1758	2026-10-25	48	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1759	2026-10-25	49	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1760	2026-10-25	50	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1761	2026-10-25	51	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1762	2026-10-25	52	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1763	2026-10-25	53	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1764	2026-10-25	54	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1765	2026-10-25	55	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1766	2026-10-25	56	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1767	2026-10-25	57	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1768	2026-10-25	58	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1769	2026-10-25	59	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1770	2026-10-25	60	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1771	2026-10-26	46	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1772	2026-10-26	47	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1773	2026-10-26	48	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1774	2026-10-26	49	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1775	2026-10-26	50	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1776	2026-10-26	51	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1777	2026-10-26	52	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1778	2026-10-26	53	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1779	2026-10-26	54	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1780	2026-10-26	55	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1781	2026-10-26	56	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1782	2026-10-26	57	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1783	2026-10-26	58	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1784	2026-10-26	59	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1785	2026-10-26	60	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1786	2026-10-27	46	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1787	2026-10-27	47	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1788	2026-10-27	48	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1789	2026-10-27	49	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1790	2026-10-27	50	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1791	2026-10-27	51	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1792	2026-10-27	52	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1793	2026-10-27	53	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1794	2026-10-27	54	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1795	2026-10-27	55	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1796	2026-10-27	56	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1797	2026-10-27	57	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1798	2026-10-27	58	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1799	2026-10-27	59	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1800	2026-10-27	60	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1801	2026-10-28	46	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1802	2026-10-28	47	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1803	2026-10-28	48	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1804	2026-10-28	49	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1805	2026-10-28	50	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1806	2026-10-28	51	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1807	2026-10-28	52	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1808	2026-10-28	53	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1809	2026-10-28	54	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1810	2026-10-28	55	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1811	2026-10-28	56	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1812	2026-10-28	57	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1813	2026-10-28	58	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1814	2026-10-28	59	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1815	2026-10-28	60	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1816	2026-10-29	46	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1817	2026-10-29	47	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1818	2026-10-29	48	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1819	2026-10-29	49	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1820	2026-10-29	50	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1821	2026-10-29	51	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1822	2026-10-29	52	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1823	2026-10-29	53	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1824	2026-10-29	54	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1825	2026-10-29	55	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1826	2026-10-29	56	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1827	2026-10-29	57	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1828	2026-10-29	58	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1829	2026-10-29	59	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1830	2026-10-29	60	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1831	2026-10-30	46	\N	\N	f	off	Xoay ca nhóm D (MORNING → EVENING)	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1832	2026-10-30	47	\N	\N	f	off	Xoay ca nhóm D (MORNING → EVENING)	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1833	2026-10-30	48	\N	\N	f	off	Xoay ca nhóm D (MORNING → EVENING)	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1834	2026-10-30	49	\N	\N	f	off	Xoay ca nhóm D (MORNING → EVENING)	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1835	2026-10-30	50	\N	\N	f	off	Xoay ca nhóm D (MORNING → EVENING)	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1836	2026-10-30	51	\N	\N	f	off	Xoay ca nhóm D (MORNING → EVENING)	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1837	2026-10-30	52	\N	\N	f	off	Xoay ca nhóm D (MORNING → EVENING)	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1838	2026-10-30	53	\N	\N	f	off	Xoay ca nhóm D (MORNING → EVENING)	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1839	2026-10-30	54	\N	\N	f	off	Xoay ca nhóm D (MORNING → EVENING)	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1840	2026-10-30	55	\N	\N	f	off	Xoay ca nhóm D (MORNING → EVENING)	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1841	2026-10-30	56	\N	\N	f	off	Xoay ca nhóm D (MORNING → EVENING)	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1842	2026-10-30	57	\N	\N	f	off	Xoay ca nhóm D (MORNING → EVENING)	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1843	2026-10-30	58	\N	\N	f	off	Xoay ca nhóm D (MORNING → EVENING)	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1844	2026-10-30	59	\N	\N	f	off	Xoay ca nhóm D (MORNING → EVENING)	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1845	2026-10-30	60	\N	\N	f	off	Xoay ca nhóm D (MORNING → EVENING)	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1846	2026-10-31	46	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1847	2026-10-31	47	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1848	2026-10-31	48	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1849	2026-10-31	49	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1850	2026-10-31	50	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1851	2026-10-31	51	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1852	2026-10-31	52	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1853	2026-10-31	53	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1854	2026-10-31	54	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1855	2026-10-31	55	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1856	2026-10-31	56	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1857	2026-10-31	57	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1858	2026-10-31	58	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1859	2026-10-31	59	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1860	2026-10-31	60	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1861	2026-11-01	1	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1862	2026-11-01	2	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1863	2026-11-01	3	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1864	2026-11-01	4	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1865	2026-11-01	5	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1866	2026-11-01	6	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1867	2026-11-01	7	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1868	2026-11-01	8	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1869	2026-11-01	9	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1870	2026-11-01	10	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1871	2026-11-01	11	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1872	2026-11-01	12	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1873	2026-11-01	13	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1874	2026-11-01	14	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1875	2026-11-01	15	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1876	2026-11-02	1	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1877	2026-11-02	2	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1878	2026-11-02	3	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1879	2026-11-02	4	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1880	2026-11-02	5	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1881	2026-11-02	6	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1882	2026-11-02	7	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1883	2026-11-02	8	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1884	2026-11-02	9	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1885	2026-11-02	10	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1886	2026-11-02	11	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1887	2026-11-02	12	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1888	2026-11-02	13	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1889	2026-11-02	14	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1890	2026-11-02	15	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1891	2026-11-03	1	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1892	2026-11-03	2	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1893	2026-11-03	3	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1894	2026-11-03	4	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1895	2026-11-03	5	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1896	2026-11-03	6	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1897	2026-11-03	7	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1898	2026-11-03	8	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1899	2026-11-03	9	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1900	2026-11-03	10	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1901	2026-11-03	11	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1902	2026-11-03	12	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1903	2026-11-03	13	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1904	2026-11-03	14	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1905	2026-11-03	15	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1906	2026-11-04	1	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1907	2026-11-04	2	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1908	2026-11-04	3	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1909	2026-11-04	4	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1910	2026-11-04	5	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1911	2026-11-04	6	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1912	2026-11-04	7	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1913	2026-11-04	8	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1914	2026-11-04	9	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1915	2026-11-04	10	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1916	2026-11-04	11	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1917	2026-11-04	12	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1918	2026-11-04	13	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1919	2026-11-04	14	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1920	2026-11-04	15	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1921	2026-11-05	1	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1922	2026-11-05	2	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1923	2026-11-05	3	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1924	2026-11-05	4	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1925	2026-11-05	5	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1926	2026-11-05	6	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1927	2026-11-05	7	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1928	2026-11-05	8	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1929	2026-11-05	9	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1930	2026-11-05	10	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1931	2026-11-05	11	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1932	2026-11-05	12	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1933	2026-11-05	13	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1934	2026-11-05	14	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1935	2026-11-05	15	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1936	2026-11-06	1	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1937	2026-11-06	2	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1938	2026-11-06	3	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1939	2026-11-06	4	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1940	2026-11-06	5	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1941	2026-11-06	6	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1942	2026-11-06	7	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1943	2026-11-06	8	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1944	2026-11-06	9	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1945	2026-11-06	10	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1946	2026-11-06	11	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1947	2026-11-06	12	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1948	2026-11-06	13	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1949	2026-11-06	14	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1950	2026-11-06	15	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1951	2026-11-07	1	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1952	2026-11-07	2	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1953	2026-11-07	3	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1954	2026-11-07	4	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1955	2026-11-07	5	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1956	2026-11-07	6	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1957	2026-11-07	7	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1958	2026-11-07	8	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1959	2026-11-07	9	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1960	2026-11-07	10	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1961	2026-11-07	11	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1962	2026-11-07	12	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1963	2026-11-07	13	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1964	2026-11-07	14	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1965	2026-11-07	15	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1966	2026-11-08	1	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1967	2026-11-08	2	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1968	2026-11-08	3	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1969	2026-11-08	4	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1970	2026-11-08	5	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1971	2026-11-08	6	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1972	2026-11-08	7	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1973	2026-11-08	8	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1974	2026-11-08	9	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1975	2026-11-08	10	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1976	2026-11-08	11	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1977	2026-11-08	12	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1978	2026-11-08	13	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1979	2026-11-08	14	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1980	2026-11-08	15	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1981	2026-11-09	1	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1982	2026-11-09	2	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1983	2026-11-09	3	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1984	2026-11-09	4	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1985	2026-11-09	5	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1986	2026-11-09	6	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1987	2026-11-09	7	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1988	2026-11-09	8	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1989	2026-11-09	9	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1990	2026-11-09	10	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1991	2026-11-09	11	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1992	2026-11-09	12	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1993	2026-11-09	13	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1994	2026-11-09	14	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1995	2026-11-09	15	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1996	2026-11-10	1	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1997	2026-11-10	2	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1998	2026-11-10	3	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
1999	2026-11-10	4	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2000	2026-11-10	5	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2001	2026-11-10	6	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2002	2026-11-10	7	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2003	2026-11-10	8	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2004	2026-11-10	9	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2005	2026-11-10	10	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2006	2026-11-10	11	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2007	2026-11-10	12	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2008	2026-11-10	13	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2009	2026-11-10	14	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2010	2026-11-10	15	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2011	2026-11-11	1	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2012	2026-11-11	2	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2013	2026-11-11	3	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2014	2026-11-11	4	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2015	2026-11-11	5	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2016	2026-11-11	6	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2017	2026-11-11	7	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2018	2026-11-11	8	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2019	2026-11-11	9	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2020	2026-11-11	10	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2021	2026-11-11	11	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2022	2026-11-11	12	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2023	2026-11-11	13	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2024	2026-11-11	14	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2025	2026-11-11	15	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2026	2026-11-12	1	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2027	2026-11-12	2	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2028	2026-11-12	3	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2029	2026-11-12	4	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2030	2026-11-12	5	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2031	2026-11-12	6	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2032	2026-11-12	7	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2033	2026-11-12	8	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2034	2026-11-12	9	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2035	2026-11-12	10	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2036	2026-11-12	11	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2037	2026-11-12	12	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2038	2026-11-12	13	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2039	2026-11-12	14	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2040	2026-11-12	15	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2041	2026-11-13	1	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2042	2026-11-13	2	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2043	2026-11-13	3	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2044	2026-11-13	4	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2045	2026-11-13	5	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2046	2026-11-13	6	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2047	2026-11-13	7	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2048	2026-11-13	8	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2049	2026-11-13	9	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2050	2026-11-13	10	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2051	2026-11-13	11	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2052	2026-11-13	12	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2053	2026-11-13	13	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2054	2026-11-13	14	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2055	2026-11-13	15	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2056	2026-11-14	1	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2057	2026-11-14	2	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2058	2026-11-14	3	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2059	2026-11-14	4	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2060	2026-11-14	5	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2061	2026-11-14	6	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2062	2026-11-14	7	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2063	2026-11-14	8	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2064	2026-11-14	9	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2065	2026-11-14	10	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2066	2026-11-14	11	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2067	2026-11-14	12	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2068	2026-11-14	13	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2069	2026-11-14	14	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2070	2026-11-14	15	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2071	2026-11-15	1	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2072	2026-11-15	2	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2073	2026-11-15	3	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2074	2026-11-15	4	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2075	2026-11-15	5	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2076	2026-11-15	6	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2077	2026-11-15	7	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2078	2026-11-15	8	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2079	2026-11-15	9	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2080	2026-11-15	10	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2081	2026-11-15	11	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2082	2026-11-15	12	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2083	2026-11-15	13	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2084	2026-11-15	14	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2085	2026-11-15	15	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2086	2026-11-16	1	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2087	2026-11-16	2	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2088	2026-11-16	3	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2089	2026-11-16	4	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2090	2026-11-16	5	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2091	2026-11-16	6	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2092	2026-11-16	7	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2093	2026-11-16	8	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2094	2026-11-16	9	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2095	2026-11-16	10	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2096	2026-11-16	11	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2097	2026-11-16	12	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2098	2026-11-16	13	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2099	2026-11-16	14	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2100	2026-11-16	15	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2101	2026-11-17	1	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2102	2026-11-17	2	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2103	2026-11-17	3	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2104	2026-11-17	4	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2105	2026-11-17	5	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2106	2026-11-17	6	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2107	2026-11-17	7	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2108	2026-11-17	8	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2109	2026-11-17	9	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2110	2026-11-17	10	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2111	2026-11-17	11	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2112	2026-11-17	12	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2113	2026-11-17	13	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2114	2026-11-17	14	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2115	2026-11-17	15	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2116	2026-11-18	1	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2117	2026-11-18	2	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2118	2026-11-18	3	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2119	2026-11-18	4	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2120	2026-11-18	5	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2121	2026-11-18	6	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2122	2026-11-18	7	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2123	2026-11-18	8	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2124	2026-11-18	9	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2125	2026-11-18	10	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2126	2026-11-18	11	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2127	2026-11-18	12	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2128	2026-11-18	13	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2129	2026-11-18	14	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2130	2026-11-18	15	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2131	2026-11-19	1	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2132	2026-11-19	2	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2133	2026-11-19	3	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2134	2026-11-19	4	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2135	2026-11-19	5	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2136	2026-11-19	6	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2137	2026-11-19	7	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2138	2026-11-19	8	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2139	2026-11-19	9	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2140	2026-11-19	10	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2141	2026-11-19	11	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2142	2026-11-19	12	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2143	2026-11-19	13	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2144	2026-11-19	14	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2145	2026-11-19	15	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2146	2026-11-20	1	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2147	2026-11-20	2	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2148	2026-11-20	3	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2149	2026-11-20	4	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2150	2026-11-20	5	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2151	2026-11-20	6	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2152	2026-11-20	7	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2153	2026-11-20	8	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2154	2026-11-20	9	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2155	2026-11-20	10	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2156	2026-11-20	11	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2157	2026-11-20	12	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2158	2026-11-20	13	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2159	2026-11-20	14	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2160	2026-11-20	15	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2161	2026-11-21	1	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2162	2026-11-21	2	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2163	2026-11-21	3	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2164	2026-11-21	4	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2165	2026-11-21	5	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2166	2026-11-21	6	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2167	2026-11-21	7	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2168	2026-11-21	8	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2169	2026-11-21	9	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2170	2026-11-21	10	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2171	2026-11-21	11	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2172	2026-11-21	12	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2173	2026-11-21	13	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2174	2026-11-21	14	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2175	2026-11-21	15	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2176	2026-11-22	1	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2177	2026-11-22	2	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2178	2026-11-22	3	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2179	2026-11-22	4	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2180	2026-11-22	5	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2181	2026-11-22	6	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2182	2026-11-22	7	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2183	2026-11-22	8	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2184	2026-11-22	9	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2185	2026-11-22	10	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2186	2026-11-22	11	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2187	2026-11-22	12	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2188	2026-11-22	13	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2189	2026-11-22	14	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2190	2026-11-22	15	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2191	2026-11-23	1	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2192	2026-11-23	2	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2193	2026-11-23	3	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2194	2026-11-23	4	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2195	2026-11-23	5	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2196	2026-11-23	6	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2197	2026-11-23	7	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2198	2026-11-23	8	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2199	2026-11-23	9	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2200	2026-11-23	10	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2201	2026-11-23	11	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2202	2026-11-23	12	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2203	2026-11-23	13	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2204	2026-11-23	14	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2205	2026-11-23	15	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2206	2026-11-24	1	\N	\N	f	off	Xoay ca nhóm A (EVENING → MORNING)	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2207	2026-11-24	2	\N	\N	f	off	Xoay ca nhóm A (EVENING → MORNING)	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2208	2026-11-24	3	\N	\N	f	off	Xoay ca nhóm A (EVENING → MORNING)	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2209	2026-11-24	4	\N	\N	f	off	Xoay ca nhóm A (EVENING → MORNING)	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2210	2026-11-24	5	\N	\N	f	off	Xoay ca nhóm A (EVENING → MORNING)	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2211	2026-11-24	6	\N	\N	f	off	Xoay ca nhóm A (EVENING → MORNING)	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2314	2026-11-01	19	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2212	2026-11-24	7	\N	\N	f	off	Xoay ca nhóm A (EVENING → MORNING)	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2213	2026-11-24	8	\N	\N	f	off	Xoay ca nhóm A (EVENING → MORNING)	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2214	2026-11-24	9	\N	\N	f	off	Xoay ca nhóm A (EVENING → MORNING)	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2215	2026-11-24	10	\N	\N	f	off	Xoay ca nhóm A (EVENING → MORNING)	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2216	2026-11-24	11	\N	\N	f	off	Xoay ca nhóm A (EVENING → MORNING)	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2217	2026-11-24	12	\N	\N	f	off	Xoay ca nhóm A (EVENING → MORNING)	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2218	2026-11-24	13	\N	\N	f	off	Xoay ca nhóm A (EVENING → MORNING)	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2219	2026-11-24	14	\N	\N	f	off	Xoay ca nhóm A (EVENING → MORNING)	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2220	2026-11-24	15	\N	\N	f	off	Xoay ca nhóm A (EVENING → MORNING)	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2221	2026-11-25	1	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2222	2026-11-25	2	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2223	2026-11-25	3	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2224	2026-11-25	4	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2225	2026-11-25	5	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2226	2026-11-25	6	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2227	2026-11-25	7	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2228	2026-11-25	8	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2229	2026-11-25	9	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2230	2026-11-25	10	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2231	2026-11-25	11	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2232	2026-11-25	12	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2233	2026-11-25	13	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2234	2026-11-25	14	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2235	2026-11-25	15	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2236	2026-11-26	1	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2237	2026-11-26	2	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2238	2026-11-26	3	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2239	2026-11-26	4	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2240	2026-11-26	5	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2241	2026-11-26	6	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2242	2026-11-26	7	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2243	2026-11-26	8	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2244	2026-11-26	9	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2245	2026-11-26	10	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2246	2026-11-26	11	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2247	2026-11-26	12	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2248	2026-11-26	13	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2249	2026-11-26	14	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2250	2026-11-26	15	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2251	2026-11-27	1	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2252	2026-11-27	2	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2253	2026-11-27	3	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2254	2026-11-27	4	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2255	2026-11-27	5	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2256	2026-11-27	6	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2257	2026-11-27	7	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2258	2026-11-27	8	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2259	2026-11-27	9	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2260	2026-11-27	10	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2261	2026-11-27	11	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2262	2026-11-27	12	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2263	2026-11-27	13	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2264	2026-11-27	14	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2265	2026-11-27	15	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2266	2026-11-28	1	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2267	2026-11-28	2	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2268	2026-11-28	3	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2269	2026-11-28	4	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2270	2026-11-28	5	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2271	2026-11-28	6	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2272	2026-11-28	7	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2273	2026-11-28	8	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2274	2026-11-28	9	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2275	2026-11-28	10	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2276	2026-11-28	11	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2277	2026-11-28	12	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2278	2026-11-28	13	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2279	2026-11-28	14	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2280	2026-11-28	15	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2281	2026-11-29	1	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2282	2026-11-29	2	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2283	2026-11-29	3	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2284	2026-11-29	4	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2285	2026-11-29	5	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2286	2026-11-29	6	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2287	2026-11-29	7	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2288	2026-11-29	8	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2289	2026-11-29	9	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2290	2026-11-29	10	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2291	2026-11-29	11	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2292	2026-11-29	12	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2293	2026-11-29	13	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2294	2026-11-29	14	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2295	2026-11-29	15	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2296	2026-11-30	1	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2297	2026-11-30	2	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2298	2026-11-30	3	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2299	2026-11-30	4	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2300	2026-11-30	5	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2301	2026-11-30	6	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2302	2026-11-30	7	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2303	2026-11-30	8	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2304	2026-11-30	9	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2305	2026-11-30	10	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2306	2026-11-30	11	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2307	2026-11-30	12	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2308	2026-11-30	13	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2309	2026-11-30	14	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2310	2026-11-30	15	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2311	2026-11-01	16	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2312	2026-11-01	17	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2313	2026-11-01	18	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2315	2026-11-01	20	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2316	2026-11-01	21	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2317	2026-11-01	22	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2318	2026-11-01	23	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2319	2026-11-01	24	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2320	2026-11-01	25	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2321	2026-11-01	26	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2322	2026-11-01	27	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2323	2026-11-01	28	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2324	2026-11-01	29	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2325	2026-11-01	30	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2326	2026-11-02	16	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2327	2026-11-02	17	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2328	2026-11-02	18	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2329	2026-11-02	19	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2330	2026-11-02	20	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2331	2026-11-02	21	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2332	2026-11-02	22	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2333	2026-11-02	23	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2334	2026-11-02	24	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2335	2026-11-02	25	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2336	2026-11-02	26	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2337	2026-11-02	27	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2338	2026-11-02	28	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2339	2026-11-02	29	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2340	2026-11-02	30	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2341	2026-11-03	16	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2342	2026-11-03	17	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2343	2026-11-03	18	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2344	2026-11-03	19	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2345	2026-11-03	20	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2346	2026-11-03	21	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2347	2026-11-03	22	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2348	2026-11-03	23	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2349	2026-11-03	24	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2350	2026-11-03	25	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2351	2026-11-03	26	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2352	2026-11-03	27	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2353	2026-11-03	28	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2354	2026-11-03	29	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2355	2026-11-03	30	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2356	2026-11-04	16	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2357	2026-11-04	17	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2358	2026-11-04	18	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2359	2026-11-04	19	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2360	2026-11-04	20	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2361	2026-11-04	21	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2362	2026-11-04	22	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2363	2026-11-04	23	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2364	2026-11-04	24	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2365	2026-11-04	25	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2366	2026-11-04	26	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2367	2026-11-04	27	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2368	2026-11-04	28	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2369	2026-11-04	29	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2370	2026-11-04	30	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2371	2026-11-05	16	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2372	2026-11-05	17	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2373	2026-11-05	18	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2374	2026-11-05	19	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2375	2026-11-05	20	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2376	2026-11-05	21	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2377	2026-11-05	22	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2378	2026-11-05	23	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2379	2026-11-05	24	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2380	2026-11-05	25	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2381	2026-11-05	26	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2382	2026-11-05	27	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2383	2026-11-05	28	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2384	2026-11-05	29	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2385	2026-11-05	30	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2386	2026-11-06	16	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2387	2026-11-06	17	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2388	2026-11-06	18	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2389	2026-11-06	19	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2390	2026-11-06	20	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2391	2026-11-06	21	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2392	2026-11-06	22	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2393	2026-11-06	23	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2394	2026-11-06	24	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2395	2026-11-06	25	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2396	2026-11-06	26	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2397	2026-11-06	27	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2398	2026-11-06	28	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2399	2026-11-06	29	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2400	2026-11-06	30	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2401	2026-11-07	16	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2402	2026-11-07	17	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2403	2026-11-07	18	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2404	2026-11-07	19	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2405	2026-11-07	20	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2406	2026-11-07	21	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2407	2026-11-07	22	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2408	2026-11-07	23	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2409	2026-11-07	24	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2410	2026-11-07	25	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2411	2026-11-07	26	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2412	2026-11-07	27	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2413	2026-11-07	28	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2414	2026-11-07	29	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2415	2026-11-07	30	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2416	2026-11-08	16	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2417	2026-11-08	17	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2418	2026-11-08	18	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2419	2026-11-08	19	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2420	2026-11-08	20	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2421	2026-11-08	21	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2422	2026-11-08	22	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2423	2026-11-08	23	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2424	2026-11-08	24	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2425	2026-11-08	25	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2426	2026-11-08	26	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2427	2026-11-08	27	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2428	2026-11-08	28	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2429	2026-11-08	29	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2430	2026-11-08	30	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2431	2026-11-09	16	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2432	2026-11-09	17	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2433	2026-11-09	18	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2434	2026-11-09	19	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2435	2026-11-09	20	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2436	2026-11-09	21	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2437	2026-11-09	22	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2438	2026-11-09	23	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2439	2026-11-09	24	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2440	2026-11-09	25	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2441	2026-11-09	26	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2442	2026-11-09	27	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2443	2026-11-09	28	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2444	2026-11-09	29	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2445	2026-11-09	30	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2446	2026-11-10	16	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2447	2026-11-10	17	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2448	2026-11-10	18	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2449	2026-11-10	19	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2450	2026-11-10	20	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2451	2026-11-10	21	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2452	2026-11-10	22	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2453	2026-11-10	23	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2454	2026-11-10	24	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2455	2026-11-10	25	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2456	2026-11-10	26	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2457	2026-11-10	27	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2458	2026-11-10	28	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2459	2026-11-10	29	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2460	2026-11-10	30	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2461	2026-11-11	16	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2462	2026-11-11	17	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2463	2026-11-11	18	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2464	2026-11-11	19	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2465	2026-11-11	20	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2466	2026-11-11	21	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2467	2026-11-11	22	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2468	2026-11-11	23	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2469	2026-11-11	24	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2470	2026-11-11	25	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2471	2026-11-11	26	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2472	2026-11-11	27	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2473	2026-11-11	28	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2474	2026-11-11	29	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2475	2026-11-11	30	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2476	2026-11-12	16	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2477	2026-11-12	17	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2478	2026-11-12	18	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2479	2026-11-12	19	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2480	2026-11-12	20	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2481	2026-11-12	21	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2482	2026-11-12	22	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2483	2026-11-12	23	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2484	2026-11-12	24	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2485	2026-11-12	25	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2486	2026-11-12	26	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2487	2026-11-12	27	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2488	2026-11-12	28	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2489	2026-11-12	29	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2490	2026-11-12	30	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2491	2026-11-13	16	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2492	2026-11-13	17	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2493	2026-11-13	18	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2494	2026-11-13	19	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2495	2026-11-13	20	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2496	2026-11-13	21	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2497	2026-11-13	22	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2498	2026-11-13	23	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2499	2026-11-13	24	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2500	2026-11-13	25	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2501	2026-11-13	26	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2502	2026-11-13	27	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2503	2026-11-13	28	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2504	2026-11-13	29	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2505	2026-11-13	30	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2506	2026-11-14	16	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2507	2026-11-14	17	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2508	2026-11-14	18	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2509	2026-11-14	19	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2510	2026-11-14	20	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2511	2026-11-14	21	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2512	2026-11-14	22	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2513	2026-11-14	23	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2514	2026-11-14	24	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2515	2026-11-14	25	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2516	2026-11-14	26	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2517	2026-11-14	27	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2518	2026-11-14	28	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2519	2026-11-14	29	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2520	2026-11-14	30	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2521	2026-11-15	16	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2522	2026-11-15	17	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2523	2026-11-15	18	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2524	2026-11-15	19	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2525	2026-11-15	20	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2526	2026-11-15	21	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2527	2026-11-15	22	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2528	2026-11-15	23	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2529	2026-11-15	24	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2530	2026-11-15	25	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2531	2026-11-15	26	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2532	2026-11-15	27	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2533	2026-11-15	28	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2534	2026-11-15	29	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2535	2026-11-15	30	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2536	2026-11-16	16	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2537	2026-11-16	17	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2538	2026-11-16	18	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2539	2026-11-16	19	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2540	2026-11-16	20	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2541	2026-11-16	21	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2542	2026-11-16	22	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2543	2026-11-16	23	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2544	2026-11-16	24	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2545	2026-11-16	25	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2546	2026-11-16	26	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2547	2026-11-16	27	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2548	2026-11-16	28	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2549	2026-11-16	29	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2550	2026-11-16	30	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2551	2026-11-17	16	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2552	2026-11-17	17	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2553	2026-11-17	18	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2554	2026-11-17	19	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2555	2026-11-17	20	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2556	2026-11-17	21	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2557	2026-11-17	22	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2558	2026-11-17	23	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2559	2026-11-17	24	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2560	2026-11-17	25	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2561	2026-11-17	26	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2562	2026-11-17	27	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2563	2026-11-17	28	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2564	2026-11-17	29	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2565	2026-11-17	30	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2566	2026-11-18	16	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2567	2026-11-18	17	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2568	2026-11-18	18	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2569	2026-11-18	19	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2570	2026-11-18	20	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2571	2026-11-18	21	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2572	2026-11-18	22	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2573	2026-11-18	23	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2574	2026-11-18	24	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2575	2026-11-18	25	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2576	2026-11-18	26	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2577	2026-11-18	27	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2578	2026-11-18	28	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2579	2026-11-18	29	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2580	2026-11-18	30	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2581	2026-11-19	16	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2582	2026-11-19	17	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2583	2026-11-19	18	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2584	2026-11-19	19	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2585	2026-11-19	20	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2586	2026-11-19	21	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2587	2026-11-19	22	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2588	2026-11-19	23	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2589	2026-11-19	24	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2590	2026-11-19	25	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2591	2026-11-19	26	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2592	2026-11-19	27	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2593	2026-11-19	28	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2594	2026-11-19	29	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2595	2026-11-19	30	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2596	2026-11-20	16	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2597	2026-11-20	17	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2598	2026-11-20	18	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2599	2026-11-20	19	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2600	2026-11-20	20	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2601	2026-11-20	21	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2602	2026-11-20	22	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2603	2026-11-20	23	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2604	2026-11-20	24	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2605	2026-11-20	25	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2606	2026-11-20	26	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2607	2026-11-20	27	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2608	2026-11-20	28	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2609	2026-11-20	29	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2610	2026-11-20	30	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2611	2026-11-21	16	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2612	2026-11-21	17	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2613	2026-11-21	18	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2614	2026-11-21	19	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2615	2026-11-21	20	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2616	2026-11-21	21	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2617	2026-11-21	22	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2618	2026-11-21	23	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2619	2026-11-21	24	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2620	2026-11-21	25	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2621	2026-11-21	26	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2622	2026-11-21	27	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2623	2026-11-21	28	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2624	2026-11-21	29	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2625	2026-11-21	30	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2626	2026-11-22	16	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2627	2026-11-22	17	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2628	2026-11-22	18	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2629	2026-11-22	19	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2630	2026-11-22	20	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2631	2026-11-22	21	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2632	2026-11-22	22	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2633	2026-11-22	23	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2634	2026-11-22	24	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2635	2026-11-22	25	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2636	2026-11-22	26	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2637	2026-11-22	27	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2638	2026-11-22	28	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2639	2026-11-22	29	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2640	2026-11-22	30	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2641	2026-11-23	16	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2642	2026-11-23	17	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2643	2026-11-23	18	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2644	2026-11-23	19	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2645	2026-11-23	20	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2646	2026-11-23	21	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2647	2026-11-23	22	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2648	2026-11-23	23	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2649	2026-11-23	24	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2650	2026-11-23	25	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2651	2026-11-23	26	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2652	2026-11-23	27	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2653	2026-11-23	28	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2654	2026-11-23	29	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2655	2026-11-23	30	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2656	2026-11-24	16	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2657	2026-11-24	17	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2658	2026-11-24	18	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2659	2026-11-24	19	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2660	2026-11-24	20	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2661	2026-11-24	21	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2662	2026-11-24	22	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2663	2026-11-24	23	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2664	2026-11-24	24	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2665	2026-11-24	25	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2666	2026-11-24	26	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2667	2026-11-24	27	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2668	2026-11-24	28	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2669	2026-11-24	29	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2670	2026-11-24	30	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2671	2026-11-25	16	\N	\N	f	off	Xoay ca nhóm B (EVENING → MORNING)	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2672	2026-11-25	17	\N	\N	f	off	Xoay ca nhóm B (EVENING → MORNING)	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2673	2026-11-25	18	\N	\N	f	off	Xoay ca nhóm B (EVENING → MORNING)	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2674	2026-11-25	19	\N	\N	f	off	Xoay ca nhóm B (EVENING → MORNING)	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2675	2026-11-25	20	\N	\N	f	off	Xoay ca nhóm B (EVENING → MORNING)	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2676	2026-11-25	21	\N	\N	f	off	Xoay ca nhóm B (EVENING → MORNING)	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2677	2026-11-25	22	\N	\N	f	off	Xoay ca nhóm B (EVENING → MORNING)	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2678	2026-11-25	23	\N	\N	f	off	Xoay ca nhóm B (EVENING → MORNING)	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2679	2026-11-25	24	\N	\N	f	off	Xoay ca nhóm B (EVENING → MORNING)	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2680	2026-11-25	25	\N	\N	f	off	Xoay ca nhóm B (EVENING → MORNING)	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2681	2026-11-25	26	\N	\N	f	off	Xoay ca nhóm B (EVENING → MORNING)	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2682	2026-11-25	27	\N	\N	f	off	Xoay ca nhóm B (EVENING → MORNING)	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2683	2026-11-25	28	\N	\N	f	off	Xoay ca nhóm B (EVENING → MORNING)	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2684	2026-11-25	29	\N	\N	f	off	Xoay ca nhóm B (EVENING → MORNING)	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2685	2026-11-25	30	\N	\N	f	off	Xoay ca nhóm B (EVENING → MORNING)	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2686	2026-11-26	16	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2687	2026-11-26	17	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2688	2026-11-26	18	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2689	2026-11-26	19	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2690	2026-11-26	20	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2691	2026-11-26	21	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2692	2026-11-26	22	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2693	2026-11-26	23	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2694	2026-11-26	24	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2695	2026-11-26	25	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2696	2026-11-26	26	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2697	2026-11-26	27	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2698	2026-11-26	28	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2699	2026-11-26	29	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2700	2026-11-26	30	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2701	2026-11-27	16	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2702	2026-11-27	17	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2703	2026-11-27	18	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2704	2026-11-27	19	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2705	2026-11-27	20	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2706	2026-11-27	21	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2707	2026-11-27	22	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2708	2026-11-27	23	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2709	2026-11-27	24	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2710	2026-11-27	25	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2711	2026-11-27	26	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2712	2026-11-27	27	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2713	2026-11-27	28	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2714	2026-11-27	29	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2715	2026-11-27	30	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2716	2026-11-28	16	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2717	2026-11-28	17	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2718	2026-11-28	18	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2719	2026-11-28	19	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2720	2026-11-28	20	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2721	2026-11-28	21	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2722	2026-11-28	22	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2723	2026-11-28	23	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2724	2026-11-28	24	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2725	2026-11-28	25	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2726	2026-11-28	26	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2727	2026-11-28	27	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2728	2026-11-28	28	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2729	2026-11-28	29	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2730	2026-11-28	30	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2731	2026-11-29	16	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2732	2026-11-29	17	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2733	2026-11-29	18	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2734	2026-11-29	19	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2735	2026-11-29	20	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2736	2026-11-29	21	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2737	2026-11-29	22	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2738	2026-11-29	23	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2739	2026-11-29	24	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2740	2026-11-29	25	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2741	2026-11-29	26	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2742	2026-11-29	27	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2743	2026-11-29	28	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2744	2026-11-29	29	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2745	2026-11-29	30	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2746	2026-11-30	16	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2747	2026-11-30	17	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2748	2026-11-30	18	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2749	2026-11-30	19	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2750	2026-11-30	20	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2751	2026-11-30	21	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2752	2026-11-30	22	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2753	2026-11-30	23	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2754	2026-11-30	24	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2755	2026-11-30	25	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2756	2026-11-30	26	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2757	2026-11-30	27	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2758	2026-11-30	28	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2759	2026-11-30	29	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2760	2026-11-30	30	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2761	2026-11-01	31	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2762	2026-11-01	32	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2763	2026-11-01	33	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2764	2026-11-01	34	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2765	2026-11-01	35	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2766	2026-11-01	36	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2767	2026-11-01	37	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2768	2026-11-01	38	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2769	2026-11-01	39	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2770	2026-11-01	40	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2771	2026-11-01	41	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2772	2026-11-01	42	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2773	2026-11-01	43	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2774	2026-11-01	44	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2775	2026-11-01	45	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2776	2026-11-02	31	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2777	2026-11-02	32	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2778	2026-11-02	33	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2779	2026-11-02	34	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2780	2026-11-02	35	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2781	2026-11-02	36	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2782	2026-11-02	37	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2783	2026-11-02	38	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2784	2026-11-02	39	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2785	2026-11-02	40	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2786	2026-11-02	41	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2787	2026-11-02	42	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2788	2026-11-02	43	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2789	2026-11-02	44	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2790	2026-11-02	45	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2791	2026-11-03	31	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2792	2026-11-03	32	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2793	2026-11-03	33	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2794	2026-11-03	34	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2795	2026-11-03	35	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2796	2026-11-03	36	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2797	2026-11-03	37	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2798	2026-11-03	38	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2799	2026-11-03	39	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2800	2026-11-03	40	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2801	2026-11-03	41	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2802	2026-11-03	42	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2803	2026-11-03	43	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2804	2026-11-03	44	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2805	2026-11-03	45	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2806	2026-11-04	31	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2807	2026-11-04	32	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2808	2026-11-04	33	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2809	2026-11-04	34	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2810	2026-11-04	35	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2811	2026-11-04	36	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2812	2026-11-04	37	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2813	2026-11-04	38	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2814	2026-11-04	39	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2815	2026-11-04	40	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2816	2026-11-04	41	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2817	2026-11-04	42	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2818	2026-11-04	43	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2819	2026-11-04	44	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2820	2026-11-04	45	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2821	2026-11-05	31	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2822	2026-11-05	32	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2823	2026-11-05	33	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2824	2026-11-05	34	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2825	2026-11-05	35	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2826	2026-11-05	36	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2827	2026-11-05	37	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2828	2026-11-05	38	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2829	2026-11-05	39	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2830	2026-11-05	40	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2831	2026-11-05	41	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2832	2026-11-05	42	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2833	2026-11-05	43	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2834	2026-11-05	44	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2835	2026-11-05	45	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2836	2026-11-06	31	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2837	2026-11-06	32	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2838	2026-11-06	33	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2839	2026-11-06	34	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2840	2026-11-06	35	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2841	2026-11-06	36	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2842	2026-11-06	37	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2843	2026-11-06	38	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2844	2026-11-06	39	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2845	2026-11-06	40	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2846	2026-11-06	41	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2847	2026-11-06	42	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2848	2026-11-06	43	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2849	2026-11-06	44	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2850	2026-11-06	45	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2851	2026-11-07	31	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2852	2026-11-07	32	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2853	2026-11-07	33	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2854	2026-11-07	34	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2855	2026-11-07	35	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2856	2026-11-07	36	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2857	2026-11-07	37	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2858	2026-11-07	38	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2859	2026-11-07	39	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2860	2026-11-07	40	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2861	2026-11-07	41	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2862	2026-11-07	42	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2863	2026-11-07	43	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2864	2026-11-07	44	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2865	2026-11-07	45	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2866	2026-11-08	31	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2867	2026-11-08	32	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2868	2026-11-08	33	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2869	2026-11-08	34	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2870	2026-11-08	35	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2871	2026-11-08	36	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2872	2026-11-08	37	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2873	2026-11-08	38	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2874	2026-11-08	39	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2875	2026-11-08	40	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2876	2026-11-08	41	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2877	2026-11-08	42	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2878	2026-11-08	43	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2879	2026-11-08	44	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2880	2026-11-08	45	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2881	2026-11-09	31	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2882	2026-11-09	32	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2883	2026-11-09	33	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2884	2026-11-09	34	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2885	2026-11-09	35	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2886	2026-11-09	36	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2887	2026-11-09	37	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2888	2026-11-09	38	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2889	2026-11-09	39	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2890	2026-11-09	40	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2891	2026-11-09	41	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2892	2026-11-09	42	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2893	2026-11-09	43	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2894	2026-11-09	44	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2895	2026-11-09	45	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2896	2026-11-10	31	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2897	2026-11-10	32	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2898	2026-11-10	33	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2899	2026-11-10	34	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2900	2026-11-10	35	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2901	2026-11-10	36	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2902	2026-11-10	37	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2903	2026-11-10	38	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2904	2026-11-10	39	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2905	2026-11-10	40	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2906	2026-11-10	41	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2907	2026-11-10	42	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2908	2026-11-10	43	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2909	2026-11-10	44	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2910	2026-11-10	45	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2911	2026-11-11	31	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2912	2026-11-11	32	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2913	2026-11-11	33	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2914	2026-11-11	34	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2915	2026-11-11	35	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2916	2026-11-11	36	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2917	2026-11-11	37	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2918	2026-11-11	38	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2919	2026-11-11	39	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2920	2026-11-11	40	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2921	2026-11-11	41	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2922	2026-11-11	42	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2923	2026-11-11	43	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2924	2026-11-11	44	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2925	2026-11-11	45	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2926	2026-11-12	31	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2927	2026-11-12	32	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2928	2026-11-12	33	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2929	2026-11-12	34	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2930	2026-11-12	35	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2931	2026-11-12	36	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2932	2026-11-12	37	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2933	2026-11-12	38	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2934	2026-11-12	39	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2935	2026-11-12	40	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2936	2026-11-12	41	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2937	2026-11-12	42	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2938	2026-11-12	43	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2939	2026-11-12	44	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2940	2026-11-12	45	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2941	2026-11-13	31	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2942	2026-11-13	32	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2943	2026-11-13	33	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2944	2026-11-13	34	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2945	2026-11-13	35	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2946	2026-11-13	36	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2947	2026-11-13	37	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2948	2026-11-13	38	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2949	2026-11-13	39	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2950	2026-11-13	40	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2951	2026-11-13	41	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2952	2026-11-13	42	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2953	2026-11-13	43	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2954	2026-11-13	44	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2955	2026-11-13	45	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2956	2026-11-14	31	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2957	2026-11-14	32	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2958	2026-11-14	33	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2959	2026-11-14	34	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2960	2026-11-14	35	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2961	2026-11-14	36	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2962	2026-11-14	37	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2963	2026-11-14	38	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2964	2026-11-14	39	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2965	2026-11-14	40	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2966	2026-11-14	41	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2967	2026-11-14	42	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2968	2026-11-14	43	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2969	2026-11-14	44	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2970	2026-11-14	45	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2971	2026-11-15	31	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2972	2026-11-15	32	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2973	2026-11-15	33	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2974	2026-11-15	34	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2975	2026-11-15	35	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2976	2026-11-15	36	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2977	2026-11-15	37	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2978	2026-11-15	38	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2979	2026-11-15	39	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2980	2026-11-15	40	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2981	2026-11-15	41	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2982	2026-11-15	42	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2983	2026-11-15	43	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2984	2026-11-15	44	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2985	2026-11-15	45	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2986	2026-11-16	31	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2987	2026-11-16	32	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2988	2026-11-16	33	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2989	2026-11-16	34	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2990	2026-11-16	35	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2991	2026-11-16	36	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2992	2026-11-16	37	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2993	2026-11-16	38	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2994	2026-11-16	39	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2995	2026-11-16	40	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2996	2026-11-16	41	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2997	2026-11-16	42	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2998	2026-11-16	43	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
2999	2026-11-16	44	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3000	2026-11-16	45	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3001	2026-11-17	31	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3002	2026-11-17	32	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3003	2026-11-17	33	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3004	2026-11-17	34	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3005	2026-11-17	35	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3006	2026-11-17	36	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3007	2026-11-17	37	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3008	2026-11-17	38	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3009	2026-11-17	39	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3010	2026-11-17	40	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3011	2026-11-17	41	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3012	2026-11-17	42	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3013	2026-11-17	43	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3014	2026-11-17	44	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3015	2026-11-17	45	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3016	2026-11-18	31	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3017	2026-11-18	32	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3018	2026-11-18	33	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3019	2026-11-18	34	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3020	2026-11-18	35	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3021	2026-11-18	36	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3022	2026-11-18	37	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3023	2026-11-18	38	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3024	2026-11-18	39	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3025	2026-11-18	40	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3026	2026-11-18	41	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3027	2026-11-18	42	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3028	2026-11-18	43	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3029	2026-11-18	44	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3030	2026-11-18	45	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3031	2026-11-19	31	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3032	2026-11-19	32	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3033	2026-11-19	33	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3034	2026-11-19	34	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3035	2026-11-19	35	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3036	2026-11-19	36	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3037	2026-11-19	37	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3038	2026-11-19	38	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3039	2026-11-19	39	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3040	2026-11-19	40	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3041	2026-11-19	41	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3042	2026-11-19	42	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3043	2026-11-19	43	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3044	2026-11-19	44	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3045	2026-11-19	45	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3046	2026-11-20	31	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3047	2026-11-20	32	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3048	2026-11-20	33	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3049	2026-11-20	34	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3050	2026-11-20	35	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3051	2026-11-20	36	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3052	2026-11-20	37	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3053	2026-11-20	38	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3054	2026-11-20	39	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3055	2026-11-20	40	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3056	2026-11-20	41	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3057	2026-11-20	42	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3058	2026-11-20	43	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3059	2026-11-20	44	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3060	2026-11-20	45	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3061	2026-11-21	31	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3062	2026-11-21	32	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3063	2026-11-21	33	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3064	2026-11-21	34	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3065	2026-11-21	35	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3066	2026-11-21	36	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3067	2026-11-21	37	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3068	2026-11-21	38	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3069	2026-11-21	39	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3070	2026-11-21	40	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3071	2026-11-21	41	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3072	2026-11-21	42	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3073	2026-11-21	43	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3074	2026-11-21	44	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3075	2026-11-21	45	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3076	2026-11-22	31	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3077	2026-11-22	32	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3078	2026-11-22	33	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3079	2026-11-22	34	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3080	2026-11-22	35	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3081	2026-11-22	36	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3082	2026-11-22	37	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3083	2026-11-22	38	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3084	2026-11-22	39	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3085	2026-11-22	40	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3086	2026-11-22	41	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3087	2026-11-22	42	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3088	2026-11-22	43	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3089	2026-11-22	44	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3090	2026-11-22	45	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3091	2026-11-23	31	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3092	2026-11-23	32	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3093	2026-11-23	33	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3094	2026-11-23	34	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3095	2026-11-23	35	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3096	2026-11-23	36	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3097	2026-11-23	37	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3098	2026-11-23	38	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3099	2026-11-23	39	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3100	2026-11-23	40	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3101	2026-11-23	41	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3102	2026-11-23	42	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3103	2026-11-23	43	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3104	2026-11-23	44	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3105	2026-11-23	45	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3106	2026-11-24	31	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3107	2026-11-24	32	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3108	2026-11-24	33	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3109	2026-11-24	34	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3110	2026-11-24	35	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3111	2026-11-24	36	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3112	2026-11-24	37	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3113	2026-11-24	38	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3114	2026-11-24	39	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3115	2026-11-24	40	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3116	2026-11-24	41	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3117	2026-11-24	42	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3118	2026-11-24	43	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3119	2026-11-24	44	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3120	2026-11-24	45	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3121	2026-11-25	31	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3122	2026-11-25	32	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3123	2026-11-25	33	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3124	2026-11-25	34	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3125	2026-11-25	35	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3126	2026-11-25	36	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3127	2026-11-25	37	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3128	2026-11-25	38	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3129	2026-11-25	39	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3130	2026-11-25	40	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3131	2026-11-25	41	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3132	2026-11-25	42	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3133	2026-11-25	43	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3134	2026-11-25	44	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3135	2026-11-25	45	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3136	2026-11-26	31	\N	\N	f	off	Xoay ca nhóm C (EVENING → MORNING)	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3137	2026-11-26	32	\N	\N	f	off	Xoay ca nhóm C (EVENING → MORNING)	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3138	2026-11-26	33	\N	\N	f	off	Xoay ca nhóm C (EVENING → MORNING)	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3139	2026-11-26	34	\N	\N	f	off	Xoay ca nhóm C (EVENING → MORNING)	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3140	2026-11-26	35	\N	\N	f	off	Xoay ca nhóm C (EVENING → MORNING)	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3141	2026-11-26	36	\N	\N	f	off	Xoay ca nhóm C (EVENING → MORNING)	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3142	2026-11-26	37	\N	\N	f	off	Xoay ca nhóm C (EVENING → MORNING)	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3143	2026-11-26	38	\N	\N	f	off	Xoay ca nhóm C (EVENING → MORNING)	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3144	2026-11-26	39	\N	\N	f	off	Xoay ca nhóm C (EVENING → MORNING)	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3145	2026-11-26	40	\N	\N	f	off	Xoay ca nhóm C (EVENING → MORNING)	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3146	2026-11-26	41	\N	\N	f	off	Xoay ca nhóm C (EVENING → MORNING)	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3147	2026-11-26	42	\N	\N	f	off	Xoay ca nhóm C (EVENING → MORNING)	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3148	2026-11-26	43	\N	\N	f	off	Xoay ca nhóm C (EVENING → MORNING)	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3149	2026-11-26	44	\N	\N	f	off	Xoay ca nhóm C (EVENING → MORNING)	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3150	2026-11-26	45	\N	\N	f	off	Xoay ca nhóm C (EVENING → MORNING)	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3151	2026-11-27	31	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3152	2026-11-27	32	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3153	2026-11-27	33	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3154	2026-11-27	34	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3155	2026-11-27	35	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3156	2026-11-27	36	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3157	2026-11-27	37	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3158	2026-11-27	38	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3159	2026-11-27	39	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3160	2026-11-27	40	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3161	2026-11-27	41	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3162	2026-11-27	42	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3163	2026-11-27	43	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3164	2026-11-27	44	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3165	2026-11-27	45	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3166	2026-11-28	31	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3167	2026-11-28	32	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3168	2026-11-28	33	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3169	2026-11-28	34	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3170	2026-11-28	35	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3171	2026-11-28	36	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3172	2026-11-28	37	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3173	2026-11-28	38	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3174	2026-11-28	39	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3175	2026-11-28	40	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3176	2026-11-28	41	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3177	2026-11-28	42	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3178	2026-11-28	43	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3179	2026-11-28	44	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3180	2026-11-28	45	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3181	2026-11-29	31	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3182	2026-11-29	32	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3183	2026-11-29	33	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3184	2026-11-29	34	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3185	2026-11-29	35	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3186	2026-11-29	36	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3187	2026-11-29	37	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3188	2026-11-29	38	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3189	2026-11-29	39	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3190	2026-11-29	40	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3191	2026-11-29	41	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3192	2026-11-29	42	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3193	2026-11-29	43	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3194	2026-11-29	44	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3195	2026-11-29	45	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3196	2026-11-30	31	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3197	2026-11-30	32	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3198	2026-11-30	33	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3199	2026-11-30	34	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3200	2026-11-30	35	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3201	2026-11-30	36	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3202	2026-11-30	37	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3203	2026-11-30	38	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3204	2026-11-30	39	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3205	2026-11-30	40	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3206	2026-11-30	41	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3207	2026-11-30	42	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3208	2026-11-30	43	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3209	2026-11-30	44	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3210	2026-11-30	45	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3211	2026-11-01	46	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3212	2026-11-01	47	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3213	2026-11-01	48	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3214	2026-11-01	49	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3215	2026-11-01	50	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3216	2026-11-01	51	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3217	2026-11-01	52	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3218	2026-11-01	53	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3219	2026-11-01	54	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3220	2026-11-01	55	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3221	2026-11-01	56	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3222	2026-11-01	57	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3223	2026-11-01	58	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3224	2026-11-01	59	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3225	2026-11-01	60	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3226	2026-11-02	46	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3227	2026-11-02	47	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3228	2026-11-02	48	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3229	2026-11-02	49	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3230	2026-11-02	50	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3231	2026-11-02	51	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3232	2026-11-02	52	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3233	2026-11-02	53	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3234	2026-11-02	54	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3235	2026-11-02	55	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3236	2026-11-02	56	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3237	2026-11-02	57	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3238	2026-11-02	58	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3239	2026-11-02	59	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3240	2026-11-02	60	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3241	2026-11-03	46	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3242	2026-11-03	47	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3243	2026-11-03	48	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3244	2026-11-03	49	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3245	2026-11-03	50	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3246	2026-11-03	51	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3247	2026-11-03	52	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3248	2026-11-03	53	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3249	2026-11-03	54	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3250	2026-11-03	55	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3251	2026-11-03	56	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3252	2026-11-03	57	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3253	2026-11-03	58	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3254	2026-11-03	59	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3255	2026-11-03	60	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3256	2026-11-04	46	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3257	2026-11-04	47	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3258	2026-11-04	48	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3259	2026-11-04	49	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3260	2026-11-04	50	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3261	2026-11-04	51	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3262	2026-11-04	52	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3263	2026-11-04	53	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3264	2026-11-04	54	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3265	2026-11-04	55	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3266	2026-11-04	56	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3267	2026-11-04	57	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3268	2026-11-04	58	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3269	2026-11-04	59	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3270	2026-11-04	60	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3271	2026-11-05	46	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3272	2026-11-05	47	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3273	2026-11-05	48	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3274	2026-11-05	49	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3275	2026-11-05	50	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3276	2026-11-05	51	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3277	2026-11-05	52	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3278	2026-11-05	53	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3279	2026-11-05	54	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3280	2026-11-05	55	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3281	2026-11-05	56	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3282	2026-11-05	57	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3283	2026-11-05	58	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3284	2026-11-05	59	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3285	2026-11-05	60	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3286	2026-11-06	46	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3287	2026-11-06	47	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3288	2026-11-06	48	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3289	2026-11-06	49	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3290	2026-11-06	50	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3291	2026-11-06	51	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3292	2026-11-06	52	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3293	2026-11-06	53	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3294	2026-11-06	54	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3295	2026-11-06	55	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3296	2026-11-06	56	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3297	2026-11-06	57	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3298	2026-11-06	58	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3299	2026-11-06	59	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3300	2026-11-06	60	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3301	2026-11-07	46	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3302	2026-11-07	47	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3303	2026-11-07	48	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3304	2026-11-07	49	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3305	2026-11-07	50	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3306	2026-11-07	51	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3307	2026-11-07	52	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3308	2026-11-07	53	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3309	2026-11-07	54	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3310	2026-11-07	55	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3311	2026-11-07	56	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3312	2026-11-07	57	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3313	2026-11-07	58	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3314	2026-11-07	59	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3315	2026-11-07	60	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3316	2026-11-08	46	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3317	2026-11-08	47	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3318	2026-11-08	48	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3319	2026-11-08	49	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3320	2026-11-08	50	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3321	2026-11-08	51	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3322	2026-11-08	52	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3323	2026-11-08	53	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3324	2026-11-08	54	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3325	2026-11-08	55	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3326	2026-11-08	56	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3327	2026-11-08	57	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3328	2026-11-08	58	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3329	2026-11-08	59	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3330	2026-11-08	60	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3331	2026-11-09	46	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3332	2026-11-09	47	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3333	2026-11-09	48	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3334	2026-11-09	49	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3335	2026-11-09	50	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3336	2026-11-09	51	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3337	2026-11-09	52	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3338	2026-11-09	53	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3339	2026-11-09	54	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3340	2026-11-09	55	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3341	2026-11-09	56	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3342	2026-11-09	57	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3343	2026-11-09	58	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3344	2026-11-09	59	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3345	2026-11-09	60	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3346	2026-11-10	46	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3347	2026-11-10	47	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3348	2026-11-10	48	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3349	2026-11-10	49	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3350	2026-11-10	50	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3351	2026-11-10	51	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3352	2026-11-10	52	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3353	2026-11-10	53	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3354	2026-11-10	54	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3355	2026-11-10	55	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3356	2026-11-10	56	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3357	2026-11-10	57	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3358	2026-11-10	58	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3359	2026-11-10	59	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3360	2026-11-10	60	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3361	2026-11-11	46	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3362	2026-11-11	47	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3363	2026-11-11	48	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3364	2026-11-11	49	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3365	2026-11-11	50	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3366	2026-11-11	51	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3367	2026-11-11	52	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3368	2026-11-11	53	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3369	2026-11-11	54	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3370	2026-11-11	55	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3371	2026-11-11	56	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3372	2026-11-11	57	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3373	2026-11-11	58	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3374	2026-11-11	59	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3375	2026-11-11	60	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3376	2026-11-12	46	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3377	2026-11-12	47	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3378	2026-11-12	48	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3379	2026-11-12	49	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3380	2026-11-12	50	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3381	2026-11-12	51	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3382	2026-11-12	52	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3383	2026-11-12	53	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3384	2026-11-12	54	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3385	2026-11-12	55	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3386	2026-11-12	56	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3387	2026-11-12	57	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3388	2026-11-12	58	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3389	2026-11-12	59	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3390	2026-11-12	60	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3391	2026-11-13	46	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3392	2026-11-13	47	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3393	2026-11-13	48	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3394	2026-11-13	49	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3395	2026-11-13	50	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3396	2026-11-13	51	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3397	2026-11-13	52	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3398	2026-11-13	53	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3399	2026-11-13	54	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3400	2026-11-13	55	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3401	2026-11-13	56	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3402	2026-11-13	57	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3403	2026-11-13	58	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3404	2026-11-13	59	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3405	2026-11-13	60	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3406	2026-11-14	46	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3407	2026-11-14	47	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3408	2026-11-14	48	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3409	2026-11-14	49	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3410	2026-11-14	50	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3411	2026-11-14	51	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3412	2026-11-14	52	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3413	2026-11-14	53	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3414	2026-11-14	54	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3415	2026-11-14	55	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3416	2026-11-14	56	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3417	2026-11-14	57	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3418	2026-11-14	58	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3419	2026-11-14	59	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3420	2026-11-14	60	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3421	2026-11-15	46	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3422	2026-11-15	47	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3423	2026-11-15	48	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3424	2026-11-15	49	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3425	2026-11-15	50	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3426	2026-11-15	51	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3427	2026-11-15	52	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3428	2026-11-15	53	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3429	2026-11-15	54	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3430	2026-11-15	55	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3431	2026-11-15	56	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3432	2026-11-15	57	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3433	2026-11-15	58	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3434	2026-11-15	59	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3435	2026-11-15	60	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3436	2026-11-16	46	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3437	2026-11-16	47	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3438	2026-11-16	48	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3439	2026-11-16	49	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3440	2026-11-16	50	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3441	2026-11-16	51	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3442	2026-11-16	52	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3443	2026-11-16	53	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3444	2026-11-16	54	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3445	2026-11-16	55	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3446	2026-11-16	56	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3447	2026-11-16	57	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3448	2026-11-16	58	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3449	2026-11-16	59	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3450	2026-11-16	60	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3451	2026-11-17	46	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3452	2026-11-17	47	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3453	2026-11-17	48	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3454	2026-11-17	49	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3455	2026-11-17	50	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3456	2026-11-17	51	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3457	2026-11-17	52	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3458	2026-11-17	53	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3459	2026-11-17	54	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3460	2026-11-17	55	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3461	2026-11-17	56	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3462	2026-11-17	57	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3463	2026-11-17	58	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3464	2026-11-17	59	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3465	2026-11-17	60	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3466	2026-11-18	46	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3467	2026-11-18	47	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3468	2026-11-18	48	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3469	2026-11-18	49	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3470	2026-11-18	50	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3471	2026-11-18	51	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3472	2026-11-18	52	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3473	2026-11-18	53	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3474	2026-11-18	54	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3475	2026-11-18	55	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3476	2026-11-18	56	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3477	2026-11-18	57	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3478	2026-11-18	58	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3479	2026-11-18	59	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3480	2026-11-18	60	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3481	2026-11-19	46	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3482	2026-11-19	47	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3483	2026-11-19	48	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3484	2026-11-19	49	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3485	2026-11-19	50	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3486	2026-11-19	51	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3487	2026-11-19	52	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3488	2026-11-19	53	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3489	2026-11-19	54	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3490	2026-11-19	55	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3491	2026-11-19	56	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3492	2026-11-19	57	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3493	2026-11-19	58	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3494	2026-11-19	59	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3495	2026-11-19	60	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3496	2026-11-20	46	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3497	2026-11-20	47	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3498	2026-11-20	48	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3499	2026-11-20	49	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3500	2026-11-20	50	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3501	2026-11-20	51	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3502	2026-11-20	52	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3503	2026-11-20	53	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3504	2026-11-20	54	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3505	2026-11-20	55	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3506	2026-11-20	56	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3507	2026-11-20	57	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3508	2026-11-20	58	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3509	2026-11-20	59	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3510	2026-11-20	60	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3511	2026-11-21	46	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3512	2026-11-21	47	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3513	2026-11-21	48	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3514	2026-11-21	49	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3515	2026-11-21	50	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3516	2026-11-21	51	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3517	2026-11-21	52	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3518	2026-11-21	53	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3519	2026-11-21	54	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3520	2026-11-21	55	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3521	2026-11-21	56	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3522	2026-11-21	57	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3523	2026-11-21	58	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3524	2026-11-21	59	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3525	2026-11-21	60	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3526	2026-11-22	46	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3527	2026-11-22	47	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3528	2026-11-22	48	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3529	2026-11-22	49	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3530	2026-11-22	50	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3531	2026-11-22	51	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3532	2026-11-22	52	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3533	2026-11-22	53	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3534	2026-11-22	54	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3535	2026-11-22	55	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3536	2026-11-22	56	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3537	2026-11-22	57	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3538	2026-11-22	58	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3539	2026-11-22	59	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3540	2026-11-22	60	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3541	2026-11-23	46	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3542	2026-11-23	47	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3543	2026-11-23	48	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3544	2026-11-23	49	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3545	2026-11-23	50	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3546	2026-11-23	51	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3547	2026-11-23	52	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3548	2026-11-23	53	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3549	2026-11-23	54	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3550	2026-11-23	55	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3551	2026-11-23	56	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3552	2026-11-23	57	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3553	2026-11-23	58	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3554	2026-11-23	59	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3555	2026-11-23	60	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3556	2026-11-24	46	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3557	2026-11-24	47	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3558	2026-11-24	48	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3559	2026-11-24	49	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3560	2026-11-24	50	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3561	2026-11-24	51	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3562	2026-11-24	52	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3563	2026-11-24	53	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3564	2026-11-24	54	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3565	2026-11-24	55	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3566	2026-11-24	56	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3567	2026-11-24	57	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3568	2026-11-24	58	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3569	2026-11-24	59	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3570	2026-11-24	60	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3571	2026-11-25	46	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3572	2026-11-25	47	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3573	2026-11-25	48	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3574	2026-11-25	49	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3575	2026-11-25	50	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3576	2026-11-25	51	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3577	2026-11-25	52	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3578	2026-11-25	53	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3579	2026-11-25	54	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3580	2026-11-25	55	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3581	2026-11-25	56	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3582	2026-11-25	57	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3583	2026-11-25	58	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3584	2026-11-25	59	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3585	2026-11-25	60	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3586	2026-11-26	46	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3587	2026-11-26	47	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3588	2026-11-26	48	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3589	2026-11-26	49	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3590	2026-11-26	50	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3591	2026-11-26	51	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3592	2026-11-26	52	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3593	2026-11-26	53	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3594	2026-11-26	54	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3595	2026-11-26	55	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3596	2026-11-26	56	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3597	2026-11-26	57	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3598	2026-11-26	58	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3599	2026-11-26	59	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3600	2026-11-26	60	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3601	2026-11-27	46	\N	\N	f	off	Xoay ca nhóm D (EVENING → MORNING)	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3602	2026-11-27	47	\N	\N	f	off	Xoay ca nhóm D (EVENING → MORNING)	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3603	2026-11-27	48	\N	\N	f	off	Xoay ca nhóm D (EVENING → MORNING)	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3604	2026-11-27	49	\N	\N	f	off	Xoay ca nhóm D (EVENING → MORNING)	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3605	2026-11-27	50	\N	\N	f	off	Xoay ca nhóm D (EVENING → MORNING)	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3606	2026-11-27	51	\N	\N	f	off	Xoay ca nhóm D (EVENING → MORNING)	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3607	2026-11-27	52	\N	\N	f	off	Xoay ca nhóm D (EVENING → MORNING)	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3608	2026-11-27	53	\N	\N	f	off	Xoay ca nhóm D (EVENING → MORNING)	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3609	2026-11-27	54	\N	\N	f	off	Xoay ca nhóm D (EVENING → MORNING)	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3610	2026-11-27	55	\N	\N	f	off	Xoay ca nhóm D (EVENING → MORNING)	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3611	2026-11-27	56	\N	\N	f	off	Xoay ca nhóm D (EVENING → MORNING)	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3612	2026-11-27	57	\N	\N	f	off	Xoay ca nhóm D (EVENING → MORNING)	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3613	2026-11-27	58	\N	\N	f	off	Xoay ca nhóm D (EVENING → MORNING)	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3614	2026-11-27	59	\N	\N	f	off	Xoay ca nhóm D (EVENING → MORNING)	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3615	2026-11-27	60	\N	\N	f	off	Xoay ca nhóm D (EVENING → MORNING)	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3616	2026-11-28	46	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3617	2026-11-28	47	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3618	2026-11-28	48	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3619	2026-11-28	49	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3620	2026-11-28	50	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3621	2026-11-28	51	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3622	2026-11-28	52	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3623	2026-11-28	53	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3624	2026-11-28	54	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3625	2026-11-28	55	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3626	2026-11-28	56	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3627	2026-11-28	57	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3628	2026-11-28	58	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3629	2026-11-28	59	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3630	2026-11-28	60	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3631	2026-11-29	46	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3632	2026-11-29	47	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3633	2026-11-29	48	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3634	2026-11-29	49	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3635	2026-11-29	50	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3636	2026-11-29	51	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3637	2026-11-29	52	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3638	2026-11-29	53	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3639	2026-11-29	54	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3640	2026-11-29	55	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3641	2026-11-29	56	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3642	2026-11-29	57	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3643	2026-11-29	58	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3644	2026-11-29	59	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3645	2026-11-29	60	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3646	2026-11-30	46	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3647	2026-11-30	47	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3648	2026-11-30	48	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3649	2026-11-30	49	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3650	2026-11-30	50	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3651	2026-11-30	51	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3652	2026-11-30	52	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3653	2026-11-30	53	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3654	2026-11-30	54	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3655	2026-11-30	55	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3656	2026-11-30	56	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3657	2026-11-30	57	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3658	2026-11-30	58	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3659	2026-11-30	59	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3660	2026-11-30	60	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3661	2026-12-01	1	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3662	2026-12-01	2	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3663	2026-12-01	3	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3664	2026-12-01	4	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3665	2026-12-01	5	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3666	2026-12-01	6	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3667	2026-12-01	7	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3668	2026-12-01	8	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3669	2026-12-01	9	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3670	2026-12-01	10	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3671	2026-12-01	11	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3672	2026-12-01	12	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3673	2026-12-01	13	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3674	2026-12-01	14	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3675	2026-12-01	15	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3676	2026-12-02	1	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3677	2026-12-02	2	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3678	2026-12-02	3	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3679	2026-12-02	4	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3680	2026-12-02	5	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3681	2026-12-02	6	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3682	2026-12-02	7	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3683	2026-12-02	8	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3684	2026-12-02	9	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3685	2026-12-02	10	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3686	2026-12-02	11	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3687	2026-12-02	12	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3688	2026-12-02	13	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3689	2026-12-02	14	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3690	2026-12-02	15	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3691	2026-12-03	1	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3692	2026-12-03	2	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3693	2026-12-03	3	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3694	2026-12-03	4	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3695	2026-12-03	5	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3696	2026-12-03	6	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3697	2026-12-03	7	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3698	2026-12-03	8	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3699	2026-12-03	9	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3700	2026-12-03	10	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3701	2026-12-03	11	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3702	2026-12-03	12	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3703	2026-12-03	13	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3704	2026-12-03	14	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3705	2026-12-03	15	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3706	2026-12-04	1	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3707	2026-12-04	2	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3708	2026-12-04	3	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3709	2026-12-04	4	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3710	2026-12-04	5	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3711	2026-12-04	6	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3712	2026-12-04	7	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3713	2026-12-04	8	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3714	2026-12-04	9	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3715	2026-12-04	10	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3716	2026-12-04	11	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3717	2026-12-04	12	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3718	2026-12-04	13	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3719	2026-12-04	14	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3720	2026-12-04	15	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3721	2026-12-05	1	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3722	2026-12-05	2	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3723	2026-12-05	3	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3724	2026-12-05	4	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3725	2026-12-05	5	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3726	2026-12-05	6	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3727	2026-12-05	7	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3728	2026-12-05	8	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3729	2026-12-05	9	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3730	2026-12-05	10	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3731	2026-12-05	11	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3732	2026-12-05	12	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3733	2026-12-05	13	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3734	2026-12-05	14	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3735	2026-12-05	15	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3736	2026-12-06	1	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3737	2026-12-06	2	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3738	2026-12-06	3	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3739	2026-12-06	4	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3740	2026-12-06	5	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3741	2026-12-06	6	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3742	2026-12-06	7	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3743	2026-12-06	8	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3744	2026-12-06	9	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3745	2026-12-06	10	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3746	2026-12-06	11	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3747	2026-12-06	12	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3748	2026-12-06	13	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3749	2026-12-06	14	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3750	2026-12-06	15	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3751	2026-12-07	1	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3752	2026-12-07	2	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3753	2026-12-07	3	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3754	2026-12-07	4	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3755	2026-12-07	5	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3756	2026-12-07	6	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3757	2026-12-07	7	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3758	2026-12-07	8	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3759	2026-12-07	9	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3760	2026-12-07	10	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3761	2026-12-07	11	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3762	2026-12-07	12	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3763	2026-12-07	13	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3764	2026-12-07	14	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3765	2026-12-07	15	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3766	2026-12-08	1	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3767	2026-12-08	2	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3768	2026-12-08	3	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3769	2026-12-08	4	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3770	2026-12-08	5	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3771	2026-12-08	6	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3772	2026-12-08	7	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3773	2026-12-08	8	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3774	2026-12-08	9	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3775	2026-12-08	10	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3776	2026-12-08	11	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3777	2026-12-08	12	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3778	2026-12-08	13	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3779	2026-12-08	14	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3780	2026-12-08	15	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3781	2026-12-09	1	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3782	2026-12-09	2	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3783	2026-12-09	3	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3784	2026-12-09	4	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3785	2026-12-09	5	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3786	2026-12-09	6	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3787	2026-12-09	7	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3788	2026-12-09	8	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3789	2026-12-09	9	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3790	2026-12-09	10	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3791	2026-12-09	11	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3792	2026-12-09	12	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3793	2026-12-09	13	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3794	2026-12-09	14	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3795	2026-12-09	15	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3796	2026-12-10	1	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3797	2026-12-10	2	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3798	2026-12-10	3	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3799	2026-12-10	4	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3800	2026-12-10	5	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3801	2026-12-10	6	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3802	2026-12-10	7	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3803	2026-12-10	8	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3804	2026-12-10	9	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3805	2026-12-10	10	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3806	2026-12-10	11	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3807	2026-12-10	12	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3808	2026-12-10	13	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3809	2026-12-10	14	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3810	2026-12-10	15	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3811	2026-12-11	1	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3812	2026-12-11	2	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3813	2026-12-11	3	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3814	2026-12-11	4	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3815	2026-12-11	5	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3816	2026-12-11	6	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3817	2026-12-11	7	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3818	2026-12-11	8	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3819	2026-12-11	9	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3820	2026-12-11	10	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3821	2026-12-11	11	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3822	2026-12-11	12	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3823	2026-12-11	13	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3824	2026-12-11	14	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3825	2026-12-11	15	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3826	2026-12-12	1	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3827	2026-12-12	2	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3828	2026-12-12	3	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3829	2026-12-12	4	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3830	2026-12-12	5	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3831	2026-12-12	6	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3832	2026-12-12	7	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3833	2026-12-12	8	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3834	2026-12-12	9	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3835	2026-12-12	10	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3836	2026-12-12	11	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3837	2026-12-12	12	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3838	2026-12-12	13	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3839	2026-12-12	14	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3840	2026-12-12	15	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3841	2026-12-13	1	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3842	2026-12-13	2	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3843	2026-12-13	3	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3844	2026-12-13	4	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3845	2026-12-13	5	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3846	2026-12-13	6	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3847	2026-12-13	7	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3848	2026-12-13	8	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3849	2026-12-13	9	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3850	2026-12-13	10	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3851	2026-12-13	11	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3852	2026-12-13	12	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3853	2026-12-13	13	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3854	2026-12-13	14	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3855	2026-12-13	15	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3856	2026-12-14	1	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3857	2026-12-14	2	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3858	2026-12-14	3	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3859	2026-12-14	4	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3860	2026-12-14	5	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3861	2026-12-14	6	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3862	2026-12-14	7	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3863	2026-12-14	8	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3864	2026-12-14	9	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3865	2026-12-14	10	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3866	2026-12-14	11	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3867	2026-12-14	12	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3868	2026-12-14	13	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3869	2026-12-14	14	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3870	2026-12-14	15	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3871	2026-12-15	1	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3872	2026-12-15	2	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3873	2026-12-15	3	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3874	2026-12-15	4	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3875	2026-12-15	5	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3876	2026-12-15	6	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3877	2026-12-15	7	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3878	2026-12-15	8	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3879	2026-12-15	9	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3880	2026-12-15	10	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3881	2026-12-15	11	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3882	2026-12-15	12	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3883	2026-12-15	13	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3884	2026-12-15	14	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3885	2026-12-15	15	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3886	2026-12-16	1	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3887	2026-12-16	2	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3888	2026-12-16	3	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3889	2026-12-16	4	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3890	2026-12-16	5	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3891	2026-12-16	6	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3892	2026-12-16	7	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3893	2026-12-16	8	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3894	2026-12-16	9	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3895	2026-12-16	10	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3896	2026-12-16	11	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3897	2026-12-16	12	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3898	2026-12-16	13	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3899	2026-12-16	14	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3900	2026-12-16	15	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3901	2026-12-17	1	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3902	2026-12-17	2	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3903	2026-12-17	3	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3904	2026-12-17	4	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3905	2026-12-17	5	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3906	2026-12-17	6	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3907	2026-12-17	7	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3908	2026-12-17	8	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3909	2026-12-17	9	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3910	2026-12-17	10	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3911	2026-12-17	11	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3912	2026-12-17	12	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3913	2026-12-17	13	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3914	2026-12-17	14	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3915	2026-12-17	15	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3916	2026-12-18	1	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3917	2026-12-18	2	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3918	2026-12-18	3	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3919	2026-12-18	4	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3920	2026-12-18	5	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3921	2026-12-18	6	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3922	2026-12-18	7	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3923	2026-12-18	8	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3924	2026-12-18	9	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3925	2026-12-18	10	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3926	2026-12-18	11	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3927	2026-12-18	12	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3928	2026-12-18	13	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3929	2026-12-18	14	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3930	2026-12-18	15	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3931	2026-12-19	1	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3932	2026-12-19	2	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3933	2026-12-19	3	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3934	2026-12-19	4	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3935	2026-12-19	5	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3936	2026-12-19	6	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3937	2026-12-19	7	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3938	2026-12-19	8	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3939	2026-12-19	9	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3940	2026-12-19	10	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3941	2026-12-19	11	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3942	2026-12-19	12	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3943	2026-12-19	13	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3944	2026-12-19	14	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3945	2026-12-19	15	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3946	2026-12-20	1	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3947	2026-12-20	2	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3948	2026-12-20	3	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3949	2026-12-20	4	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3950	2026-12-20	5	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3951	2026-12-20	6	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3952	2026-12-20	7	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3953	2026-12-20	8	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3954	2026-12-20	9	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3955	2026-12-20	10	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3956	2026-12-20	11	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3957	2026-12-20	12	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3958	2026-12-20	13	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3959	2026-12-20	14	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3960	2026-12-20	15	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3962	2026-12-21	2	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3963	2026-12-21	3	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3964	2026-12-21	4	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3965	2026-12-21	5	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3966	2026-12-21	6	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3967	2026-12-21	7	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3968	2026-12-21	8	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3969	2026-12-21	9	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3970	2026-12-21	10	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3971	2026-12-21	11	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3972	2026-12-21	12	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3973	2026-12-21	13	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3974	2026-12-21	14	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3975	2026-12-21	15	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3976	2026-12-22	1	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3977	2026-12-22	2	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3978	2026-12-22	3	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3979	2026-12-22	4	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3980	2026-12-22	5	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3981	2026-12-22	6	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3982	2026-12-22	7	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3983	2026-12-22	8	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3984	2026-12-22	9	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3985	2026-12-22	10	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3986	2026-12-22	11	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3987	2026-12-22	12	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3988	2026-12-22	13	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3989	2026-12-22	14	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3990	2026-12-22	15	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3991	2026-12-23	1	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3992	2026-12-23	2	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3993	2026-12-23	3	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3994	2026-12-23	4	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3995	2026-12-23	5	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3996	2026-12-23	6	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3997	2026-12-23	7	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3998	2026-12-23	8	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3999	2026-12-23	9	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4000	2026-12-23	10	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4001	2026-12-23	11	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4002	2026-12-23	12	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4003	2026-12-23	13	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4004	2026-12-23	14	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4005	2026-12-23	15	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4006	2026-12-24	1	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4007	2026-12-24	2	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4008	2026-12-24	3	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4009	2026-12-24	4	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4010	2026-12-24	5	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4011	2026-12-24	6	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4012	2026-12-24	7	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4013	2026-12-24	8	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4014	2026-12-24	9	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4015	2026-12-24	10	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4016	2026-12-24	11	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4017	2026-12-24	12	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4018	2026-12-24	13	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4019	2026-12-24	14	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4020	2026-12-24	15	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4021	2026-12-25	1	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4022	2026-12-25	2	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4023	2026-12-25	3	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4024	2026-12-25	4	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4025	2026-12-25	5	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4026	2026-12-25	6	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4027	2026-12-25	7	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4028	2026-12-25	8	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4029	2026-12-25	9	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4030	2026-12-25	10	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4031	2026-12-25	11	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4032	2026-12-25	12	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4033	2026-12-25	13	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4034	2026-12-25	14	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4035	2026-12-25	15	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4036	2026-12-26	1	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4037	2026-12-26	2	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4038	2026-12-26	3	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4039	2026-12-26	4	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4040	2026-12-26	5	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4041	2026-12-26	6	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4042	2026-12-26	7	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4043	2026-12-26	8	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4044	2026-12-26	9	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4045	2026-12-26	10	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4046	2026-12-26	11	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4047	2026-12-26	12	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4048	2026-12-26	13	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4049	2026-12-26	14	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4050	2026-12-26	15	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4051	2026-12-27	1	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4052	2026-12-27	2	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4053	2026-12-27	3	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4054	2026-12-27	4	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4055	2026-12-27	5	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4056	2026-12-27	6	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4057	2026-12-27	7	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4058	2026-12-27	8	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4059	2026-12-27	9	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4060	2026-12-27	10	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4061	2026-12-27	11	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4062	2026-12-27	12	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4063	2026-12-27	13	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4064	2026-12-27	14	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4065	2026-12-27	15	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4066	2026-12-28	1	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4067	2026-12-28	2	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4068	2026-12-28	3	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4069	2026-12-28	4	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4070	2026-12-28	5	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4071	2026-12-28	6	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4072	2026-12-28	7	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4073	2026-12-28	8	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4074	2026-12-28	9	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4075	2026-12-28	10	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4076	2026-12-28	11	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4077	2026-12-28	12	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4078	2026-12-28	13	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4079	2026-12-28	14	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4080	2026-12-28	15	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4081	2026-12-29	1	\N	\N	f	off	Xoay ca nhóm A (MORNING → EVENING)	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4082	2026-12-29	2	\N	\N	f	off	Xoay ca nhóm A (MORNING → EVENING)	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4083	2026-12-29	3	\N	\N	f	off	Xoay ca nhóm A (MORNING → EVENING)	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4084	2026-12-29	4	\N	\N	f	off	Xoay ca nhóm A (MORNING → EVENING)	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4085	2026-12-29	5	\N	\N	f	off	Xoay ca nhóm A (MORNING → EVENING)	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4086	2026-12-29	6	\N	\N	f	off	Xoay ca nhóm A (MORNING → EVENING)	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4087	2026-12-29	7	\N	\N	f	off	Xoay ca nhóm A (MORNING → EVENING)	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4088	2026-12-29	8	\N	\N	f	off	Xoay ca nhóm A (MORNING → EVENING)	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4089	2026-12-29	9	\N	\N	f	off	Xoay ca nhóm A (MORNING → EVENING)	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4090	2026-12-29	10	\N	\N	f	off	Xoay ca nhóm A (MORNING → EVENING)	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4091	2026-12-29	11	\N	\N	f	off	Xoay ca nhóm A (MORNING → EVENING)	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4092	2026-12-29	12	\N	\N	f	off	Xoay ca nhóm A (MORNING → EVENING)	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4093	2026-12-29	13	\N	\N	f	off	Xoay ca nhóm A (MORNING → EVENING)	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4094	2026-12-29	14	\N	\N	f	off	Xoay ca nhóm A (MORNING → EVENING)	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4095	2026-12-29	15	\N	\N	f	off	Xoay ca nhóm A (MORNING → EVENING)	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4096	2026-12-30	1	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4097	2026-12-30	2	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4098	2026-12-30	3	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4099	2026-12-30	4	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4100	2026-12-30	5	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4101	2026-12-30	6	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4102	2026-12-30	7	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4103	2026-12-30	8	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4104	2026-12-30	9	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4105	2026-12-30	10	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4106	2026-12-30	11	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4107	2026-12-30	12	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4108	2026-12-30	13	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4109	2026-12-30	14	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4110	2026-12-30	15	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4111	2026-12-31	1	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4112	2026-12-31	2	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4113	2026-12-31	3	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4114	2026-12-31	4	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4115	2026-12-31	5	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4116	2026-12-31	6	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4117	2026-12-31	7	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4118	2026-12-31	8	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4119	2026-12-31	9	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4120	2026-12-31	10	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4121	2026-12-31	11	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4122	2026-12-31	12	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4123	2026-12-31	13	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4124	2026-12-31	14	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4125	2026-12-31	15	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4126	2026-12-01	16	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4127	2026-12-01	17	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4128	2026-12-01	18	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4129	2026-12-01	19	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4130	2026-12-01	20	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4131	2026-12-01	21	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4132	2026-12-01	22	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4133	2026-12-01	23	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4134	2026-12-01	24	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4135	2026-12-01	25	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4136	2026-12-01	26	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4137	2026-12-01	27	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4138	2026-12-01	28	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4139	2026-12-01	29	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4140	2026-12-01	30	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4141	2026-12-02	16	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4142	2026-12-02	17	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4143	2026-12-02	18	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4144	2026-12-02	19	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4145	2026-12-02	20	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4146	2026-12-02	21	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4147	2026-12-02	22	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4148	2026-12-02	23	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4149	2026-12-02	24	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4150	2026-12-02	25	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4151	2026-12-02	26	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4152	2026-12-02	27	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4153	2026-12-02	28	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4154	2026-12-02	29	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4155	2026-12-02	30	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4156	2026-12-03	16	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4157	2026-12-03	17	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4158	2026-12-03	18	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4159	2026-12-03	19	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4160	2026-12-03	20	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4161	2026-12-03	21	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4162	2026-12-03	22	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4163	2026-12-03	23	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4164	2026-12-03	24	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4165	2026-12-03	25	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4166	2026-12-03	26	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4167	2026-12-03	27	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4168	2026-12-03	28	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4169	2026-12-03	29	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4170	2026-12-03	30	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4171	2026-12-04	16	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4172	2026-12-04	17	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4173	2026-12-04	18	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4174	2026-12-04	19	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4175	2026-12-04	20	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4176	2026-12-04	21	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4177	2026-12-04	22	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4178	2026-12-04	23	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4179	2026-12-04	24	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4180	2026-12-04	25	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4181	2026-12-04	26	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4182	2026-12-04	27	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4183	2026-12-04	28	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4184	2026-12-04	29	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4185	2026-12-04	30	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4186	2026-12-05	16	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4187	2026-12-05	17	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4188	2026-12-05	18	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4189	2026-12-05	19	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4190	2026-12-05	20	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4191	2026-12-05	21	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4192	2026-12-05	22	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4193	2026-12-05	23	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4194	2026-12-05	24	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4195	2026-12-05	25	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4196	2026-12-05	26	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4197	2026-12-05	27	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4198	2026-12-05	28	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4199	2026-12-05	29	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4200	2026-12-05	30	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4201	2026-12-06	16	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4202	2026-12-06	17	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4203	2026-12-06	18	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4204	2026-12-06	19	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4205	2026-12-06	20	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4206	2026-12-06	21	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4207	2026-12-06	22	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4208	2026-12-06	23	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4209	2026-12-06	24	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4210	2026-12-06	25	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4211	2026-12-06	26	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4212	2026-12-06	27	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4213	2026-12-06	28	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4214	2026-12-06	29	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4215	2026-12-06	30	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4216	2026-12-07	16	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4217	2026-12-07	17	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4218	2026-12-07	18	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4219	2026-12-07	19	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4220	2026-12-07	20	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4221	2026-12-07	21	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4222	2026-12-07	22	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4223	2026-12-07	23	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4224	2026-12-07	24	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4225	2026-12-07	25	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4226	2026-12-07	26	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4227	2026-12-07	27	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4228	2026-12-07	28	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4229	2026-12-07	29	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4230	2026-12-07	30	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4231	2026-12-08	16	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4232	2026-12-08	17	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4233	2026-12-08	18	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4234	2026-12-08	19	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4235	2026-12-08	20	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4236	2026-12-08	21	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4237	2026-12-08	22	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4238	2026-12-08	23	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4239	2026-12-08	24	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4240	2026-12-08	25	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4241	2026-12-08	26	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4242	2026-12-08	27	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4243	2026-12-08	28	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4244	2026-12-08	29	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4245	2026-12-08	30	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4246	2026-12-09	16	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4247	2026-12-09	17	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4248	2026-12-09	18	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4249	2026-12-09	19	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4250	2026-12-09	20	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4251	2026-12-09	21	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4252	2026-12-09	22	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4253	2026-12-09	23	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4254	2026-12-09	24	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4255	2026-12-09	25	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4256	2026-12-09	26	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4257	2026-12-09	27	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4258	2026-12-09	28	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4259	2026-12-09	29	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4260	2026-12-09	30	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4261	2026-12-10	16	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4262	2026-12-10	17	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4263	2026-12-10	18	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4264	2026-12-10	19	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4265	2026-12-10	20	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4266	2026-12-10	21	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4267	2026-12-10	22	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4268	2026-12-10	23	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4269	2026-12-10	24	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4270	2026-12-10	25	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4271	2026-12-10	26	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4272	2026-12-10	27	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4273	2026-12-10	28	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4274	2026-12-10	29	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4275	2026-12-10	30	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4276	2026-12-11	16	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4277	2026-12-11	17	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4278	2026-12-11	18	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4279	2026-12-11	19	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4280	2026-12-11	20	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4281	2026-12-11	21	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4282	2026-12-11	22	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4283	2026-12-11	23	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4284	2026-12-11	24	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4285	2026-12-11	25	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4286	2026-12-11	26	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4287	2026-12-11	27	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4288	2026-12-11	28	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4289	2026-12-11	29	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4290	2026-12-11	30	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4291	2026-12-12	16	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4292	2026-12-12	17	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4293	2026-12-12	18	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4294	2026-12-12	19	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4295	2026-12-12	20	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4296	2026-12-12	21	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4297	2026-12-12	22	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4298	2026-12-12	23	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4299	2026-12-12	24	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4300	2026-12-12	25	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4301	2026-12-12	26	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4302	2026-12-12	27	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4303	2026-12-12	28	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4304	2026-12-12	29	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4305	2026-12-12	30	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4306	2026-12-13	16	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4307	2026-12-13	17	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4308	2026-12-13	18	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4309	2026-12-13	19	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4310	2026-12-13	20	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4311	2026-12-13	21	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4312	2026-12-13	22	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4313	2026-12-13	23	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4314	2026-12-13	24	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4315	2026-12-13	25	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4316	2026-12-13	26	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4317	2026-12-13	27	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4318	2026-12-13	28	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4319	2026-12-13	29	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4320	2026-12-13	30	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4321	2026-12-14	16	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4322	2026-12-14	17	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4323	2026-12-14	18	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4324	2026-12-14	19	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4325	2026-12-14	20	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4326	2026-12-14	21	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4327	2026-12-14	22	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4328	2026-12-14	23	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4329	2026-12-14	24	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4330	2026-12-14	25	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4331	2026-12-14	26	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4332	2026-12-14	27	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4333	2026-12-14	28	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4334	2026-12-14	29	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4335	2026-12-14	30	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4336	2026-12-15	16	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4337	2026-12-15	17	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4338	2026-12-15	18	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4339	2026-12-15	19	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4340	2026-12-15	20	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4341	2026-12-15	21	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4342	2026-12-15	22	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4343	2026-12-15	23	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4344	2026-12-15	24	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4345	2026-12-15	25	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4346	2026-12-15	26	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4347	2026-12-15	27	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4348	2026-12-15	28	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4349	2026-12-15	29	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4350	2026-12-15	30	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4351	2026-12-16	16	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4352	2026-12-16	17	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4353	2026-12-16	18	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4354	2026-12-16	19	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4355	2026-12-16	20	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4356	2026-12-16	21	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4357	2026-12-16	22	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4358	2026-12-16	23	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4359	2026-12-16	24	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4360	2026-12-16	25	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4361	2026-12-16	26	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4362	2026-12-16	27	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4363	2026-12-16	28	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4364	2026-12-16	29	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4365	2026-12-16	30	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4366	2026-12-17	16	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4367	2026-12-17	17	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4368	2026-12-17	18	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4369	2026-12-17	19	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4370	2026-12-17	20	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4371	2026-12-17	21	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4372	2026-12-17	22	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4373	2026-12-17	23	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4374	2026-12-17	24	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4375	2026-12-17	25	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4376	2026-12-17	26	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4377	2026-12-17	27	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4378	2026-12-17	28	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4379	2026-12-17	29	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4380	2026-12-17	30	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4381	2026-12-18	16	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4382	2026-12-18	17	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4383	2026-12-18	18	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4384	2026-12-18	19	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4385	2026-12-18	20	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4386	2026-12-18	21	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4387	2026-12-18	22	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4388	2026-12-18	23	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4389	2026-12-18	24	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4390	2026-12-18	25	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4391	2026-12-18	26	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4392	2026-12-18	27	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4393	2026-12-18	28	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4394	2026-12-18	29	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4395	2026-12-18	30	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4396	2026-12-19	16	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4397	2026-12-19	17	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4398	2026-12-19	18	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4399	2026-12-19	19	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4400	2026-12-19	20	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4401	2026-12-19	21	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4402	2026-12-19	22	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4403	2026-12-19	23	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4404	2026-12-19	24	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4405	2026-12-19	25	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4406	2026-12-19	26	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4407	2026-12-19	27	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4408	2026-12-19	28	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4409	2026-12-19	29	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4410	2026-12-19	30	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4411	2026-12-20	16	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4412	2026-12-20	17	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4413	2026-12-20	18	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4414	2026-12-20	19	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4415	2026-12-20	20	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4416	2026-12-20	21	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4417	2026-12-20	22	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4418	2026-12-20	23	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4419	2026-12-20	24	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4420	2026-12-20	25	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4421	2026-12-20	26	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4422	2026-12-20	27	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4423	2026-12-20	28	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4424	2026-12-20	29	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4425	2026-12-20	30	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4426	2026-12-21	16	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4427	2026-12-21	17	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4428	2026-12-21	18	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4429	2026-12-21	19	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4430	2026-12-21	20	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4431	2026-12-21	21	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4432	2026-12-21	22	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4433	2026-12-21	23	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4434	2026-12-21	24	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4435	2026-12-21	25	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4436	2026-12-21	26	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4437	2026-12-21	27	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4438	2026-12-21	28	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4439	2026-12-21	29	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4440	2026-12-21	30	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4441	2026-12-22	16	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4442	2026-12-22	17	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4443	2026-12-22	18	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4444	2026-12-22	19	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4445	2026-12-22	20	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4446	2026-12-22	21	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4447	2026-12-22	22	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4448	2026-12-22	23	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4449	2026-12-22	24	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4450	2026-12-22	25	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4451	2026-12-22	26	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4452	2026-12-22	27	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4453	2026-12-22	28	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4454	2026-12-22	29	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4455	2026-12-22	30	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4456	2026-12-23	16	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4457	2026-12-23	17	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4458	2026-12-23	18	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4459	2026-12-23	19	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4460	2026-12-23	20	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4461	2026-12-23	21	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4462	2026-12-23	22	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4463	2026-12-23	23	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4464	2026-12-23	24	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4465	2026-12-23	25	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4466	2026-12-23	26	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4467	2026-12-23	27	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4468	2026-12-23	28	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4469	2026-12-23	29	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4470	2026-12-23	30	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4471	2026-12-24	16	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4472	2026-12-24	17	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4473	2026-12-24	18	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4474	2026-12-24	19	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4475	2026-12-24	20	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4476	2026-12-24	21	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4477	2026-12-24	22	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4478	2026-12-24	23	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4479	2026-12-24	24	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4480	2026-12-24	25	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4481	2026-12-24	26	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4482	2026-12-24	27	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4483	2026-12-24	28	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4484	2026-12-24	29	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4485	2026-12-24	30	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4486	2026-12-25	16	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4487	2026-12-25	17	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4488	2026-12-25	18	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4489	2026-12-25	19	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4490	2026-12-25	20	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4491	2026-12-25	21	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4492	2026-12-25	22	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4493	2026-12-25	23	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4494	2026-12-25	24	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4495	2026-12-25	25	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4496	2026-12-25	26	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4497	2026-12-25	27	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4498	2026-12-25	28	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4499	2026-12-25	29	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4500	2026-12-25	30	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4501	2026-12-26	16	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4502	2026-12-26	17	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4503	2026-12-26	18	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4504	2026-12-26	19	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4505	2026-12-26	20	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4506	2026-12-26	21	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4507	2026-12-26	22	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4508	2026-12-26	23	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4509	2026-12-26	24	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4510	2026-12-26	25	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4511	2026-12-26	26	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4512	2026-12-26	27	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4513	2026-12-26	28	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4514	2026-12-26	29	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4515	2026-12-26	30	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4516	2026-12-27	16	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4517	2026-12-27	17	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4518	2026-12-27	18	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4519	2026-12-27	19	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4520	2026-12-27	20	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4521	2026-12-27	21	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4522	2026-12-27	22	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4523	2026-12-27	23	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4524	2026-12-27	24	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4525	2026-12-27	25	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4526	2026-12-27	26	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4527	2026-12-27	27	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4528	2026-12-27	28	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4529	2026-12-27	29	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4530	2026-12-27	30	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4531	2026-12-28	16	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4532	2026-12-28	17	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4533	2026-12-28	18	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4534	2026-12-28	19	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4535	2026-12-28	20	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4536	2026-12-28	21	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4537	2026-12-28	22	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4538	2026-12-28	23	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4539	2026-12-28	24	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4540	2026-12-28	25	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4541	2026-12-28	26	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4542	2026-12-28	27	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4543	2026-12-28	28	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4544	2026-12-28	29	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4545	2026-12-28	30	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4546	2026-12-29	16	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4547	2026-12-29	17	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4548	2026-12-29	18	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4549	2026-12-29	19	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4550	2026-12-29	20	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4551	2026-12-29	21	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4552	2026-12-29	22	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4553	2026-12-29	23	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4554	2026-12-29	24	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4555	2026-12-29	25	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4556	2026-12-29	26	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4557	2026-12-29	27	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4558	2026-12-29	28	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4559	2026-12-29	29	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4560	2026-12-29	30	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4561	2026-12-30	16	\N	\N	f	off	Xoay ca nhóm B (MORNING → EVENING)	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4562	2026-12-30	17	\N	\N	f	off	Xoay ca nhóm B (MORNING → EVENING)	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4563	2026-12-30	18	\N	\N	f	off	Xoay ca nhóm B (MORNING → EVENING)	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4564	2026-12-30	19	\N	\N	f	off	Xoay ca nhóm B (MORNING → EVENING)	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4565	2026-12-30	20	\N	\N	f	off	Xoay ca nhóm B (MORNING → EVENING)	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4566	2026-12-30	21	\N	\N	f	off	Xoay ca nhóm B (MORNING → EVENING)	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4567	2026-12-30	22	\N	\N	f	off	Xoay ca nhóm B (MORNING → EVENING)	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4568	2026-12-30	23	\N	\N	f	off	Xoay ca nhóm B (MORNING → EVENING)	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4569	2026-12-30	24	\N	\N	f	off	Xoay ca nhóm B (MORNING → EVENING)	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4570	2026-12-30	25	\N	\N	f	off	Xoay ca nhóm B (MORNING → EVENING)	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4571	2026-12-30	26	\N	\N	f	off	Xoay ca nhóm B (MORNING → EVENING)	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4572	2026-12-30	27	\N	\N	f	off	Xoay ca nhóm B (MORNING → EVENING)	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4573	2026-12-30	28	\N	\N	f	off	Xoay ca nhóm B (MORNING → EVENING)	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4574	2026-12-30	29	\N	\N	f	off	Xoay ca nhóm B (MORNING → EVENING)	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4575	2026-12-30	30	\N	\N	f	off	Xoay ca nhóm B (MORNING → EVENING)	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4576	2026-12-31	16	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4577	2026-12-31	17	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4578	2026-12-31	18	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4579	2026-12-31	19	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4580	2026-12-31	20	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4581	2026-12-31	21	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4582	2026-12-31	22	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4583	2026-12-31	23	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4584	2026-12-31	24	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4585	2026-12-31	25	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4586	2026-12-31	26	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4587	2026-12-31	27	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4588	2026-12-31	28	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4589	2026-12-31	29	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4590	2026-12-31	30	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4591	2026-12-01	31	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4592	2026-12-01	32	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4593	2026-12-01	33	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4594	2026-12-01	34	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4595	2026-12-01	35	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4596	2026-12-01	36	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4597	2026-12-01	37	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4598	2026-12-01	38	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4599	2026-12-01	39	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4600	2026-12-01	40	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4601	2026-12-01	41	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4602	2026-12-01	42	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4603	2026-12-01	43	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4604	2026-12-01	44	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4605	2026-12-01	45	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4606	2026-12-02	31	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4607	2026-12-02	32	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4608	2026-12-02	33	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4609	2026-12-02	34	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4610	2026-12-02	35	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4611	2026-12-02	36	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4612	2026-12-02	37	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4613	2026-12-02	38	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4614	2026-12-02	39	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4615	2026-12-02	40	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4616	2026-12-02	41	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4617	2026-12-02	42	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4618	2026-12-02	43	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4619	2026-12-02	44	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4620	2026-12-02	45	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4621	2026-12-03	31	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4622	2026-12-03	32	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4623	2026-12-03	33	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4624	2026-12-03	34	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4625	2026-12-03	35	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4626	2026-12-03	36	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4627	2026-12-03	37	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4628	2026-12-03	38	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4629	2026-12-03	39	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4630	2026-12-03	40	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4631	2026-12-03	41	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4632	2026-12-03	42	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4633	2026-12-03	43	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4634	2026-12-03	44	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4635	2026-12-03	45	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4636	2026-12-04	31	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4637	2026-12-04	32	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4638	2026-12-04	33	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4639	2026-12-04	34	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4640	2026-12-04	35	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4641	2026-12-04	36	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4642	2026-12-04	37	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4643	2026-12-04	38	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4644	2026-12-04	39	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4645	2026-12-04	40	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4646	2026-12-04	41	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4647	2026-12-04	42	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4648	2026-12-04	43	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4649	2026-12-04	44	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4650	2026-12-04	45	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4651	2026-12-05	31	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4652	2026-12-05	32	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4653	2026-12-05	33	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4654	2026-12-05	34	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4655	2026-12-05	35	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4656	2026-12-05	36	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4657	2026-12-05	37	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4658	2026-12-05	38	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4659	2026-12-05	39	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4660	2026-12-05	40	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4661	2026-12-05	41	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4662	2026-12-05	42	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4663	2026-12-05	43	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4664	2026-12-05	44	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4665	2026-12-05	45	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4666	2026-12-06	31	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4667	2026-12-06	32	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4668	2026-12-06	33	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4669	2026-12-06	34	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4670	2026-12-06	35	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4671	2026-12-06	36	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4672	2026-12-06	37	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4673	2026-12-06	38	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4674	2026-12-06	39	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4675	2026-12-06	40	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4676	2026-12-06	41	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4677	2026-12-06	42	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4678	2026-12-06	43	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4679	2026-12-06	44	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4680	2026-12-06	45	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4681	2026-12-07	31	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4682	2026-12-07	32	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4683	2026-12-07	33	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4684	2026-12-07	34	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4685	2026-12-07	35	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4686	2026-12-07	36	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4687	2026-12-07	37	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4688	2026-12-07	38	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4689	2026-12-07	39	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4690	2026-12-07	40	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4691	2026-12-07	41	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4692	2026-12-07	42	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4693	2026-12-07	43	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4694	2026-12-07	44	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4695	2026-12-07	45	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4696	2026-12-08	31	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4697	2026-12-08	32	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4698	2026-12-08	33	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4699	2026-12-08	34	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4700	2026-12-08	35	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4701	2026-12-08	36	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4702	2026-12-08	37	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4703	2026-12-08	38	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4704	2026-12-08	39	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4705	2026-12-08	40	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4706	2026-12-08	41	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4707	2026-12-08	42	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4708	2026-12-08	43	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4709	2026-12-08	44	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4710	2026-12-08	45	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4711	2026-12-09	31	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4712	2026-12-09	32	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4713	2026-12-09	33	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4714	2026-12-09	34	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4715	2026-12-09	35	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4716	2026-12-09	36	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4717	2026-12-09	37	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4718	2026-12-09	38	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4719	2026-12-09	39	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4720	2026-12-09	40	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4721	2026-12-09	41	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4722	2026-12-09	42	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4723	2026-12-09	43	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4724	2026-12-09	44	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4725	2026-12-09	45	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4726	2026-12-10	31	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4727	2026-12-10	32	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4728	2026-12-10	33	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4729	2026-12-10	34	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4730	2026-12-10	35	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4731	2026-12-10	36	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4732	2026-12-10	37	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4733	2026-12-10	38	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4734	2026-12-10	39	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4735	2026-12-10	40	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4736	2026-12-10	41	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4737	2026-12-10	42	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4738	2026-12-10	43	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4739	2026-12-10	44	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4740	2026-12-10	45	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4741	2026-12-11	31	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4742	2026-12-11	32	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4743	2026-12-11	33	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4744	2026-12-11	34	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4745	2026-12-11	35	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4746	2026-12-11	36	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4747	2026-12-11	37	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4748	2026-12-11	38	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4749	2026-12-11	39	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4750	2026-12-11	40	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4751	2026-12-11	41	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4752	2026-12-11	42	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4753	2026-12-11	43	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4754	2026-12-11	44	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4755	2026-12-11	45	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4756	2026-12-12	31	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4757	2026-12-12	32	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4758	2026-12-12	33	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4759	2026-12-12	34	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4760	2026-12-12	35	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4761	2026-12-12	36	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4762	2026-12-12	37	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4763	2026-12-12	38	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4764	2026-12-12	39	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4765	2026-12-12	40	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4766	2026-12-12	41	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4767	2026-12-12	42	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4768	2026-12-12	43	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4769	2026-12-12	44	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4770	2026-12-12	45	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4771	2026-12-13	31	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4772	2026-12-13	32	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4773	2026-12-13	33	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4774	2026-12-13	34	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4775	2026-12-13	35	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4776	2026-12-13	36	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4777	2026-12-13	37	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4778	2026-12-13	38	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4779	2026-12-13	39	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4780	2026-12-13	40	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4781	2026-12-13	41	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4782	2026-12-13	42	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4783	2026-12-13	43	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4784	2026-12-13	44	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4785	2026-12-13	45	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4786	2026-12-14	31	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4787	2026-12-14	32	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4788	2026-12-14	33	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4789	2026-12-14	34	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4790	2026-12-14	35	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4791	2026-12-14	36	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4792	2026-12-14	37	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4793	2026-12-14	38	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4794	2026-12-14	39	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4795	2026-12-14	40	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4796	2026-12-14	41	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4797	2026-12-14	42	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4798	2026-12-14	43	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4799	2026-12-14	44	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4800	2026-12-14	45	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4801	2026-12-15	31	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4802	2026-12-15	32	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4803	2026-12-15	33	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4804	2026-12-15	34	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4805	2026-12-15	35	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4806	2026-12-15	36	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4807	2026-12-15	37	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4808	2026-12-15	38	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4809	2026-12-15	39	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4810	2026-12-15	40	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4811	2026-12-15	41	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4812	2026-12-15	42	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4813	2026-12-15	43	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4814	2026-12-15	44	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4815	2026-12-15	45	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4816	2026-12-16	31	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4817	2026-12-16	32	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4818	2026-12-16	33	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4819	2026-12-16	34	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4820	2026-12-16	35	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4821	2026-12-16	36	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4822	2026-12-16	37	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4823	2026-12-16	38	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4824	2026-12-16	39	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4825	2026-12-16	40	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4826	2026-12-16	41	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4827	2026-12-16	42	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4828	2026-12-16	43	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4829	2026-12-16	44	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4830	2026-12-16	45	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4831	2026-12-17	31	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4832	2026-12-17	32	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4833	2026-12-17	33	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4834	2026-12-17	34	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4835	2026-12-17	35	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4836	2026-12-17	36	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4837	2026-12-17	37	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4838	2026-12-17	38	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4839	2026-12-17	39	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4840	2026-12-17	40	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4841	2026-12-17	41	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4842	2026-12-17	42	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4843	2026-12-17	43	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4844	2026-12-17	44	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4845	2026-12-17	45	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4846	2026-12-18	31	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4847	2026-12-18	32	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4848	2026-12-18	33	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4849	2026-12-18	34	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4850	2026-12-18	35	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4851	2026-12-18	36	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4852	2026-12-18	37	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4853	2026-12-18	38	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4854	2026-12-18	39	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4855	2026-12-18	40	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4856	2026-12-18	41	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4857	2026-12-18	42	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4858	2026-12-18	43	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4859	2026-12-18	44	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4860	2026-12-18	45	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4861	2026-12-19	31	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4862	2026-12-19	32	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4863	2026-12-19	33	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4864	2026-12-19	34	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4865	2026-12-19	35	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4866	2026-12-19	36	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4867	2026-12-19	37	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4868	2026-12-19	38	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4869	2026-12-19	39	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4870	2026-12-19	40	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4871	2026-12-19	41	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4872	2026-12-19	42	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4873	2026-12-19	43	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4874	2026-12-19	44	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4875	2026-12-19	45	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4876	2026-12-20	31	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4877	2026-12-20	32	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4878	2026-12-20	33	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4879	2026-12-20	34	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4880	2026-12-20	35	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4881	2026-12-20	36	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4882	2026-12-20	37	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4883	2026-12-20	38	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4884	2026-12-20	39	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4885	2026-12-20	40	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4886	2026-12-20	41	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4887	2026-12-20	42	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4888	2026-12-20	43	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4889	2026-12-20	44	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4890	2026-12-20	45	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4891	2026-12-21	31	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4892	2026-12-21	32	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4893	2026-12-21	33	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4894	2026-12-21	34	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4895	2026-12-21	35	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4896	2026-12-21	36	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4897	2026-12-21	37	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4898	2026-12-21	38	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4899	2026-12-21	39	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4900	2026-12-21	40	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4901	2026-12-21	41	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4902	2026-12-21	42	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4903	2026-12-21	43	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4904	2026-12-21	44	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4905	2026-12-21	45	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4906	2026-12-22	31	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4907	2026-12-22	32	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4908	2026-12-22	33	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4909	2026-12-22	34	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4910	2026-12-22	35	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4911	2026-12-22	36	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4912	2026-12-22	37	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4913	2026-12-22	38	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4914	2026-12-22	39	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4915	2026-12-22	40	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4916	2026-12-22	41	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4917	2026-12-22	42	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4918	2026-12-22	43	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4919	2026-12-22	44	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4920	2026-12-22	45	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4921	2026-12-23	31	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4922	2026-12-23	32	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4923	2026-12-23	33	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4924	2026-12-23	34	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4925	2026-12-23	35	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4926	2026-12-23	36	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4927	2026-12-23	37	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4928	2026-12-23	38	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4929	2026-12-23	39	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4930	2026-12-23	40	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4931	2026-12-23	41	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4932	2026-12-23	42	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4933	2026-12-23	43	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4934	2026-12-23	44	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4935	2026-12-23	45	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4936	2026-12-24	31	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4937	2026-12-24	32	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4938	2026-12-24	33	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4939	2026-12-24	34	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4940	2026-12-24	35	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4941	2026-12-24	36	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4942	2026-12-24	37	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4943	2026-12-24	38	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4944	2026-12-24	39	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4945	2026-12-24	40	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4946	2026-12-24	41	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4947	2026-12-24	42	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4948	2026-12-24	43	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4949	2026-12-24	44	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4950	2026-12-24	45	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4951	2026-12-25	31	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4952	2026-12-25	32	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4953	2026-12-25	33	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4954	2026-12-25	34	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4955	2026-12-25	35	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4956	2026-12-25	36	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4957	2026-12-25	37	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4958	2026-12-25	38	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4959	2026-12-25	39	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4960	2026-12-25	40	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4961	2026-12-25	41	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4962	2026-12-25	42	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4963	2026-12-25	43	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4964	2026-12-25	44	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4965	2026-12-25	45	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4966	2026-12-26	31	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4967	2026-12-26	32	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4968	2026-12-26	33	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4969	2026-12-26	34	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4970	2026-12-26	35	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4971	2026-12-26	36	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4972	2026-12-26	37	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4973	2026-12-26	38	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4974	2026-12-26	39	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4975	2026-12-26	40	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4976	2026-12-26	41	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4977	2026-12-26	42	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4978	2026-12-26	43	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4979	2026-12-26	44	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4980	2026-12-26	45	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4981	2026-12-27	31	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4982	2026-12-27	32	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4983	2026-12-27	33	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4984	2026-12-27	34	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4985	2026-12-27	35	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4986	2026-12-27	36	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4987	2026-12-27	37	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4988	2026-12-27	38	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4989	2026-12-27	39	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4990	2026-12-27	40	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4991	2026-12-27	41	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4992	2026-12-27	42	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4993	2026-12-27	43	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4994	2026-12-27	44	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4995	2026-12-27	45	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4996	2026-12-28	31	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4997	2026-12-28	32	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4998	2026-12-28	33	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
4999	2026-12-28	34	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5000	2026-12-28	35	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5001	2026-12-28	36	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5002	2026-12-28	37	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5003	2026-12-28	38	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5004	2026-12-28	39	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5005	2026-12-28	40	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5006	2026-12-28	41	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5007	2026-12-28	42	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5008	2026-12-28	43	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5009	2026-12-28	44	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5010	2026-12-28	45	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5011	2026-12-29	31	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5012	2026-12-29	32	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5013	2026-12-29	33	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5014	2026-12-29	34	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5015	2026-12-29	35	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5016	2026-12-29	36	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5017	2026-12-29	37	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5018	2026-12-29	38	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5019	2026-12-29	39	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5020	2026-12-29	40	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5021	2026-12-29	41	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5022	2026-12-29	42	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5023	2026-12-29	43	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5024	2026-12-29	44	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5025	2026-12-29	45	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5026	2026-12-30	31	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5027	2026-12-30	32	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5028	2026-12-30	33	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5029	2026-12-30	34	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5030	2026-12-30	35	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5031	2026-12-30	36	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5032	2026-12-30	37	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5033	2026-12-30	38	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5034	2026-12-30	39	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5035	2026-12-30	40	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5036	2026-12-30	41	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5037	2026-12-30	42	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5038	2026-12-30	43	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5039	2026-12-30	44	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5040	2026-12-30	45	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5041	2026-12-31	31	\N	\N	f	off	Xoay ca nhóm C (MORNING → EVENING)	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5042	2026-12-31	32	\N	\N	f	off	Xoay ca nhóm C (MORNING → EVENING)	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5043	2026-12-31	33	\N	\N	f	off	Xoay ca nhóm C (MORNING → EVENING)	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5044	2026-12-31	34	\N	\N	f	off	Xoay ca nhóm C (MORNING → EVENING)	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5045	2026-12-31	35	\N	\N	f	off	Xoay ca nhóm C (MORNING → EVENING)	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5046	2026-12-31	36	\N	\N	f	off	Xoay ca nhóm C (MORNING → EVENING)	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5047	2026-12-31	37	\N	\N	f	off	Xoay ca nhóm C (MORNING → EVENING)	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5048	2026-12-31	38	\N	\N	f	off	Xoay ca nhóm C (MORNING → EVENING)	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5049	2026-12-31	39	\N	\N	f	off	Xoay ca nhóm C (MORNING → EVENING)	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5050	2026-12-31	40	\N	\N	f	off	Xoay ca nhóm C (MORNING → EVENING)	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5051	2026-12-31	41	\N	\N	f	off	Xoay ca nhóm C (MORNING → EVENING)	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5052	2026-12-31	42	\N	\N	f	off	Xoay ca nhóm C (MORNING → EVENING)	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5053	2026-12-31	43	\N	\N	f	off	Xoay ca nhóm C (MORNING → EVENING)	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5054	2026-12-31	44	\N	\N	f	off	Xoay ca nhóm C (MORNING → EVENING)	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5055	2026-12-31	45	\N	\N	f	off	Xoay ca nhóm C (MORNING → EVENING)	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5056	2026-12-01	46	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5057	2026-12-01	47	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5058	2026-12-01	48	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5059	2026-12-01	49	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5060	2026-12-01	50	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5061	2026-12-01	51	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5062	2026-12-01	52	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5063	2026-12-01	53	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5064	2026-12-01	54	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5065	2026-12-01	55	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5066	2026-12-01	56	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5067	2026-12-01	57	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5068	2026-12-01	58	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5069	2026-12-01	59	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5070	2026-12-01	60	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5071	2026-12-02	46	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5072	2026-12-02	47	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5073	2026-12-02	48	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5074	2026-12-02	49	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5075	2026-12-02	50	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5076	2026-12-02	51	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5077	2026-12-02	52	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5078	2026-12-02	53	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5079	2026-12-02	54	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5080	2026-12-02	55	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5081	2026-12-02	56	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5082	2026-12-02	57	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5083	2026-12-02	58	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5084	2026-12-02	59	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5085	2026-12-02	60	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5086	2026-12-03	46	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5087	2026-12-03	47	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5088	2026-12-03	48	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5089	2026-12-03	49	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5090	2026-12-03	50	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5091	2026-12-03	51	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5092	2026-12-03	52	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5093	2026-12-03	53	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5094	2026-12-03	54	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5095	2026-12-03	55	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5096	2026-12-03	56	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5097	2026-12-03	57	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5098	2026-12-03	58	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5099	2026-12-03	59	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5100	2026-12-03	60	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5101	2026-12-04	46	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5102	2026-12-04	47	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5103	2026-12-04	48	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5104	2026-12-04	49	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5105	2026-12-04	50	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5106	2026-12-04	51	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5107	2026-12-04	52	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5108	2026-12-04	53	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5109	2026-12-04	54	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5110	2026-12-04	55	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5111	2026-12-04	56	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5112	2026-12-04	57	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5113	2026-12-04	58	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5114	2026-12-04	59	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5115	2026-12-04	60	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5116	2026-12-05	46	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5117	2026-12-05	47	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5118	2026-12-05	48	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5119	2026-12-05	49	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5120	2026-12-05	50	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5121	2026-12-05	51	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5122	2026-12-05	52	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5123	2026-12-05	53	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5124	2026-12-05	54	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5125	2026-12-05	55	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5126	2026-12-05	56	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5127	2026-12-05	57	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5128	2026-12-05	58	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5129	2026-12-05	59	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5130	2026-12-05	60	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5131	2026-12-06	46	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5132	2026-12-06	47	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5133	2026-12-06	48	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5134	2026-12-06	49	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5135	2026-12-06	50	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5136	2026-12-06	51	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5137	2026-12-06	52	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5138	2026-12-06	53	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5139	2026-12-06	54	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5140	2026-12-06	55	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5141	2026-12-06	56	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5142	2026-12-06	57	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5143	2026-12-06	58	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5144	2026-12-06	59	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5145	2026-12-06	60	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5146	2026-12-07	46	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5147	2026-12-07	47	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5148	2026-12-07	48	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5149	2026-12-07	49	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5150	2026-12-07	50	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5151	2026-12-07	51	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5152	2026-12-07	52	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5153	2026-12-07	53	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5154	2026-12-07	54	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5155	2026-12-07	55	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5156	2026-12-07	56	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5157	2026-12-07	57	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5158	2026-12-07	58	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5159	2026-12-07	59	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5160	2026-12-07	60	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5161	2026-12-08	46	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5162	2026-12-08	47	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5163	2026-12-08	48	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5164	2026-12-08	49	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5165	2026-12-08	50	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5166	2026-12-08	51	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5167	2026-12-08	52	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5168	2026-12-08	53	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5169	2026-12-08	54	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5170	2026-12-08	55	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5171	2026-12-08	56	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5172	2026-12-08	57	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5173	2026-12-08	58	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5174	2026-12-08	59	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5175	2026-12-08	60	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5176	2026-12-09	46	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5177	2026-12-09	47	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5178	2026-12-09	48	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5179	2026-12-09	49	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5180	2026-12-09	50	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5181	2026-12-09	51	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5182	2026-12-09	52	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5183	2026-12-09	53	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5184	2026-12-09	54	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5185	2026-12-09	55	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5186	2026-12-09	56	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5187	2026-12-09	57	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5188	2026-12-09	58	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5189	2026-12-09	59	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5190	2026-12-09	60	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5191	2026-12-10	46	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5192	2026-12-10	47	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5193	2026-12-10	48	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5194	2026-12-10	49	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5195	2026-12-10	50	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5196	2026-12-10	51	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5197	2026-12-10	52	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5198	2026-12-10	53	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5199	2026-12-10	54	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5200	2026-12-10	55	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5201	2026-12-10	56	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5202	2026-12-10	57	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5203	2026-12-10	58	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5204	2026-12-10	59	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5205	2026-12-10	60	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5206	2026-12-11	46	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5207	2026-12-11	47	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5208	2026-12-11	48	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5209	2026-12-11	49	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5210	2026-12-11	50	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5211	2026-12-11	51	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5212	2026-12-11	52	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5213	2026-12-11	53	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5214	2026-12-11	54	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5215	2026-12-11	55	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5216	2026-12-11	56	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5217	2026-12-11	57	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5218	2026-12-11	58	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5219	2026-12-11	59	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5220	2026-12-11	60	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5221	2026-12-12	46	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5222	2026-12-12	47	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5223	2026-12-12	48	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5224	2026-12-12	49	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5225	2026-12-12	50	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5226	2026-12-12	51	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5227	2026-12-12	52	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5228	2026-12-12	53	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5229	2026-12-12	54	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5230	2026-12-12	55	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5231	2026-12-12	56	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5232	2026-12-12	57	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5233	2026-12-12	58	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5234	2026-12-12	59	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5235	2026-12-12	60	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5236	2026-12-13	46	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5237	2026-12-13	47	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5238	2026-12-13	48	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5239	2026-12-13	49	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5240	2026-12-13	50	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5241	2026-12-13	51	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5242	2026-12-13	52	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5243	2026-12-13	53	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5244	2026-12-13	54	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5245	2026-12-13	55	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5246	2026-12-13	56	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5247	2026-12-13	57	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5248	2026-12-13	58	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5249	2026-12-13	59	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5250	2026-12-13	60	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5251	2026-12-14	46	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5252	2026-12-14	47	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5253	2026-12-14	48	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5254	2026-12-14	49	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5255	2026-12-14	50	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5256	2026-12-14	51	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5257	2026-12-14	52	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5258	2026-12-14	53	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5259	2026-12-14	54	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5260	2026-12-14	55	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5261	2026-12-14	56	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5262	2026-12-14	57	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5263	2026-12-14	58	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5264	2026-12-14	59	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5265	2026-12-14	60	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5266	2026-12-15	46	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5267	2026-12-15	47	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5268	2026-12-15	48	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5269	2026-12-15	49	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5270	2026-12-15	50	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5271	2026-12-15	51	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5272	2026-12-15	52	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5273	2026-12-15	53	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5274	2026-12-15	54	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5275	2026-12-15	55	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5276	2026-12-15	56	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5277	2026-12-15	57	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5278	2026-12-15	58	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5279	2026-12-15	59	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5280	2026-12-15	60	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5281	2026-12-16	46	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5282	2026-12-16	47	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5283	2026-12-16	48	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5284	2026-12-16	49	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5285	2026-12-16	50	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5286	2026-12-16	51	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5287	2026-12-16	52	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5288	2026-12-16	53	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5289	2026-12-16	54	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5290	2026-12-16	55	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5291	2026-12-16	56	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5292	2026-12-16	57	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5293	2026-12-16	58	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5294	2026-12-16	59	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5295	2026-12-16	60	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5296	2026-12-17	46	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5297	2026-12-17	47	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5298	2026-12-17	48	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5299	2026-12-17	49	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5300	2026-12-17	50	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5301	2026-12-17	51	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5302	2026-12-17	52	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5303	2026-12-17	53	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5304	2026-12-17	54	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5305	2026-12-17	55	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5306	2026-12-17	56	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5307	2026-12-17	57	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5308	2026-12-17	58	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5309	2026-12-17	59	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5310	2026-12-17	60	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5311	2026-12-18	46	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5312	2026-12-18	47	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5313	2026-12-18	48	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5314	2026-12-18	49	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5315	2026-12-18	50	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5316	2026-12-18	51	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5317	2026-12-18	52	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5318	2026-12-18	53	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5319	2026-12-18	54	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5320	2026-12-18	55	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5321	2026-12-18	56	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5322	2026-12-18	57	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5323	2026-12-18	58	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5324	2026-12-18	59	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5325	2026-12-18	60	\N	\N	f	off	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5326	2026-12-19	46	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5327	2026-12-19	47	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5328	2026-12-19	48	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5329	2026-12-19	49	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5330	2026-12-19	50	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5331	2026-12-19	51	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5332	2026-12-19	52	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5333	2026-12-19	53	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5334	2026-12-19	54	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5335	2026-12-19	55	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5336	2026-12-19	56	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5337	2026-12-19	57	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5338	2026-12-19	58	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5339	2026-12-19	59	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5340	2026-12-19	60	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5341	2026-12-20	46	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5342	2026-12-20	47	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5343	2026-12-20	48	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5344	2026-12-20	49	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5345	2026-12-20	50	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5346	2026-12-20	51	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5347	2026-12-20	52	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5348	2026-12-20	53	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5349	2026-12-20	54	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5350	2026-12-20	55	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5351	2026-12-20	56	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5352	2026-12-20	57	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5353	2026-12-20	58	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5354	2026-12-20	59	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5355	2026-12-20	60	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5356	2026-12-21	46	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5357	2026-12-21	47	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5358	2026-12-21	48	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5359	2026-12-21	49	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5360	2026-12-21	50	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5361	2026-12-21	51	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5362	2026-12-21	52	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5363	2026-12-21	53	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5364	2026-12-21	54	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5365	2026-12-21	55	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5366	2026-12-21	56	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5367	2026-12-21	57	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5368	2026-12-21	58	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5369	2026-12-21	59	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5370	2026-12-21	60	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5371	2026-12-22	46	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5372	2026-12-22	47	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5373	2026-12-22	48	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5374	2026-12-22	49	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5375	2026-12-22	50	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5376	2026-12-22	51	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5377	2026-12-22	52	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5378	2026-12-22	53	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5379	2026-12-22	54	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5380	2026-12-22	55	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5381	2026-12-22	56	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5382	2026-12-22	57	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5383	2026-12-22	58	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5384	2026-12-22	59	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5385	2026-12-22	60	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5386	2026-12-23	46	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5387	2026-12-23	47	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5388	2026-12-23	48	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5389	2026-12-23	49	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5390	2026-12-23	50	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5391	2026-12-23	51	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5392	2026-12-23	52	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5393	2026-12-23	53	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5394	2026-12-23	54	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5395	2026-12-23	55	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5396	2026-12-23	56	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5397	2026-12-23	57	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5398	2026-12-23	58	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5399	2026-12-23	59	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5400	2026-12-23	60	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5401	2026-12-24	46	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5402	2026-12-24	47	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5403	2026-12-24	48	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5404	2026-12-24	49	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5405	2026-12-24	50	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5406	2026-12-24	51	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5407	2026-12-24	52	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5408	2026-12-24	53	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5409	2026-12-24	54	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5410	2026-12-24	55	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5411	2026-12-24	56	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5412	2026-12-24	57	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5413	2026-12-24	58	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5414	2026-12-24	59	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5415	2026-12-24	60	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5416	2026-12-25	46	\N	\N	f	off	Xoay ca nhóm D (MORNING → EVENING)	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5417	2026-12-25	47	\N	\N	f	off	Xoay ca nhóm D (MORNING → EVENING)	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5418	2026-12-25	48	\N	\N	f	off	Xoay ca nhóm D (MORNING → EVENING)	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5419	2026-12-25	49	\N	\N	f	off	Xoay ca nhóm D (MORNING → EVENING)	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5420	2026-12-25	50	\N	\N	f	off	Xoay ca nhóm D (MORNING → EVENING)	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5421	2026-12-25	51	\N	\N	f	off	Xoay ca nhóm D (MORNING → EVENING)	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5422	2026-12-25	52	\N	\N	f	off	Xoay ca nhóm D (MORNING → EVENING)	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5423	2026-12-25	53	\N	\N	f	off	Xoay ca nhóm D (MORNING → EVENING)	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5424	2026-12-25	54	\N	\N	f	off	Xoay ca nhóm D (MORNING → EVENING)	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5425	2026-12-25	55	\N	\N	f	off	Xoay ca nhóm D (MORNING → EVENING)	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5426	2026-12-25	56	\N	\N	f	off	Xoay ca nhóm D (MORNING → EVENING)	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5427	2026-12-25	57	\N	\N	f	off	Xoay ca nhóm D (MORNING → EVENING)	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5428	2026-12-25	58	\N	\N	f	off	Xoay ca nhóm D (MORNING → EVENING)	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5429	2026-12-25	59	\N	\N	f	off	Xoay ca nhóm D (MORNING → EVENING)	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5430	2026-12-25	60	\N	\N	f	off	Xoay ca nhóm D (MORNING → EVENING)	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5431	2026-12-26	46	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5432	2026-12-26	47	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5433	2026-12-26	48	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5434	2026-12-26	49	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5435	2026-12-26	50	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5436	2026-12-26	51	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5437	2026-12-26	52	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5438	2026-12-26	53	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5439	2026-12-26	54	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5440	2026-12-26	55	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5441	2026-12-26	56	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5442	2026-12-26	57	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5443	2026-12-26	58	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5444	2026-12-26	59	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5445	2026-12-26	60	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5446	2026-12-27	46	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5447	2026-12-27	47	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5448	2026-12-27	48	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5449	2026-12-27	49	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5450	2026-12-27	50	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5451	2026-12-27	51	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5452	2026-12-27	52	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5453	2026-12-27	53	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5454	2026-12-27	54	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5455	2026-12-27	55	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5456	2026-12-27	56	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5457	2026-12-27	57	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5458	2026-12-27	58	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5459	2026-12-27	59	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5460	2026-12-27	60	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5461	2026-12-28	46	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5462	2026-12-28	47	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5463	2026-12-28	48	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5464	2026-12-28	49	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5465	2026-12-28	50	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5466	2026-12-28	51	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5467	2026-12-28	52	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5468	2026-12-28	53	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5469	2026-12-28	54	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5470	2026-12-28	55	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5471	2026-12-28	56	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5472	2026-12-28	57	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5473	2026-12-28	58	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5474	2026-12-28	59	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5475	2026-12-28	60	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5476	2026-12-29	46	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5477	2026-12-29	47	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5478	2026-12-29	48	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5479	2026-12-29	49	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5480	2026-12-29	50	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5481	2026-12-29	51	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5482	2026-12-29	52	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5483	2026-12-29	53	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5484	2026-12-29	54	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5485	2026-12-29	55	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5486	2026-12-29	56	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5487	2026-12-29	57	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5488	2026-12-29	58	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5489	2026-12-29	59	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5490	2026-12-29	60	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5491	2026-12-30	46	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5492	2026-12-30	47	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5493	2026-12-30	48	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5494	2026-12-30	49	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5495	2026-12-30	50	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5496	2026-12-30	51	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5497	2026-12-30	52	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5498	2026-12-30	53	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5499	2026-12-30	54	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5500	2026-12-30	55	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5501	2026-12-30	56	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5502	2026-12-30	57	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5503	2026-12-30	58	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5504	2026-12-30	59	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5505	2026-12-30	60	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5506	2026-12-31	46	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5507	2026-12-31	47	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5508	2026-12-31	48	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5509	2026-12-31	49	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5510	2026-12-31	50	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5511	2026-12-31	51	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5512	2026-12-31	52	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5513	2026-12-31	53	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5514	2026-12-31	54	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5515	2026-12-31	55	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5516	2026-12-31	56	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5517	2026-12-31	57	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5518	2026-12-31	58	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5519	2026-12-31	59	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
5520	2026-12-31	60	1	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:30:46.999+07
3961	2026-12-21	1	2	\N	f	scheduled	\N	2026-10-06 22:30:46.999+07	2026-10-06 22:47:48.165+07
175	2026-10-12	10	2	\N	f	swapped	Đã swap sang DRV_024. Lý do: ốm	2026-10-06 22:30:46.999+07	2026-10-11 15:30:41.22+07
639	2026-10-12	24	2	\N	f	scheduled	Thay ca cho N/A. Lý do: ốm	2026-10-06 22:30:46.999+07	2026-10-11 15:30:41.22+07
\.


--
-- Data for Name: shift_swap_requests; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.shift_swap_requests (id, original_employee_id, substitute_employee_id, duty_assignment_id, swap_date, reason, requested_by, status, created_at, completed_at) FROM stdin;
1	10	24	19	2026-10-12	ốm	1	completed	2026-10-11 15:30:41.22+07	2026-10-11 15:30:41.22+07
\.


--
-- Data for Name: shift_templates; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.shift_templates (id, code, name, prep_start, prep_end, drive_start, drive_end, handover_start, handover_end, buffer_minutes, is_active) FROM stdin;
2	EVENING	Ca tối (13:30 - 23:30)	13:30:00	14:00:00	14:00:00	22:00:00	23:15:00	23:30:00	45	t
1	MORNING	Ca sáng (4:30 - 14:00)	04:30:00	05:00:00	05:00:00	14:00:00	14:00:00	14:15:00	45	t
\.


--
-- Data for Name: vehicle_types; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.vehicle_types (id, type_code, name, capacity_seated, capacity_standing, is_accessible) FROM stdin;
1	BUS_45	Xe buýt 45 chỗ	45	0	f
2	BUS_65	Xe buýt 65 chỗ	65	0	f
3	EBUS_60	Xe buýt điện 60 chỗ	60	0	t
\.


--
-- Data for Name: vehicles; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.vehicles (id, vehicle_code, license_plate, vehicle_type_id, capacity_seated, capacity_standing, battery_capacity_kwh, range_km, depot_id, is_active, created_at, updated_at) FROM stdin;
10	XE_010	51B-10010	3	60	0	350.00	280	5909	t	2026-09-29 22:15:15.23+07	2026-09-29 22:15:15.23+07
11	XE_011	51B-10011	2	65	0	\N	\N	5909	t	2026-09-29 22:15:15.23+07	2026-09-29 22:15:15.23+07
12	XE_012	51B-10012	1	45	0	\N	\N	5909	t	2026-09-29 22:15:15.23+07	2026-09-29 22:15:15.23+07
13	XE_013	51B-10013	3	60	0	350.00	280	5909	t	2026-09-29 22:15:15.23+07	2026-09-29 22:15:15.23+07
14	XE_014	51B-10014	1	45	0	\N	\N	5909	t	2026-09-29 22:15:15.23+07	2026-09-29 22:15:15.23+07
15	XE_015	51B-10015	2	65	0	\N	\N	5909	t	2026-09-29 22:15:15.23+07	2026-09-29 22:15:15.23+07
16	XE_016	51B-10016	3	60	0	350.00	280	5909	t	2026-09-29 22:15:15.23+07	2026-09-29 22:15:15.23+07
1	XE_001	51B-10001	3	60	0	350.00	280	5909	t	2026-09-29 22:15:15.23+07	2026-09-29 22:15:15.23+07
2	XE_002	51B-10002	1	45	0	\N	\N	5909	t	2026-09-29 22:15:15.23+07	2026-09-29 22:15:15.23+07
3	XE_003	51B-10003	2	65	0	\N	\N	5909	t	2026-09-29 22:15:15.23+07	2026-09-29 22:15:15.23+07
17	XE_017	51B-10017	1	45	0	\N	\N	5920	t	2026-09-29 22:15:15.23+07	2026-09-29 22:15:15.23+07
18	XE_018	51B-10018	2	65	0	\N	\N	5920	t	2026-09-29 22:15:15.23+07	2026-09-29 22:15:15.23+07
19	XE_019	51B-10019	3	60	0	350.00	280	5920	t	2026-09-29 22:15:15.23+07	2026-09-29 22:15:15.23+07
20	XE_020	51B-10020	2	65	0	\N	\N	5920	t	2026-09-29 22:15:15.23+07	2026-09-29 22:15:15.23+07
21	XE_021	51B-10021	1	45	0	\N	\N	5920	t	2026-09-29 22:15:15.23+07	2026-09-29 22:15:15.23+07
22	XE_022	51B-10022	3	60	0	350.00	280	5920	t	2026-09-29 22:15:15.23+07	2026-09-29 22:15:15.23+07
23	XE_023	51B-10023	1	45	0	\N	\N	5920	t	2026-09-29 22:15:15.23+07	2026-09-29 22:15:15.23+07
4	XE_004	51B-10004	3	60	0	350.00	280	5920	t	2026-09-29 22:15:15.23+07	2026-09-29 22:15:15.23+07
5	XE_005	51B-10005	2	65	0	\N	\N	5920	t	2026-09-29 22:15:15.23+07	2026-09-29 22:15:15.23+07
6	XE_006	51B-10006	1	45	0	\N	\N	5920	t	2026-09-29 22:15:15.23+07	2026-09-29 22:15:15.23+07
24	XE_024	51B-10024	2	65	0	\N	\N	5929	t	2026-09-29 22:15:15.23+07	2026-09-29 22:15:15.23+07
25	XE_025	51B-10025	3	60	0	350.00	280	5929	t	2026-09-29 22:15:15.23+07	2026-09-29 22:15:15.23+07
26	XE_026	51B-10026	3	60	0	350.00	280	5929	t	2026-09-29 22:15:15.23+07	2026-09-29 22:15:15.23+07
27	XE_027	51B-10027	1	45	0	\N	\N	5929	t	2026-09-29 22:15:15.23+07	2026-09-29 22:15:15.23+07
28	XE_028	51B-10028	2	65	0	\N	\N	5929	t	2026-09-29 22:15:15.23+07	2026-09-29 22:15:15.23+07
29	XE_029	51B-10029	3	60	0	350.00	280	5929	t	2026-09-29 22:15:15.23+07	2026-09-29 22:15:15.23+07
30	XE_030	51B-10030	2	65	0	\N	\N	5929	t	2026-09-29 22:15:15.23+07	2026-09-29 22:15:15.23+07
7	XE_007	51B-10007	3	60	0	350.00	280	5929	t	2026-09-29 22:15:15.23+07	2026-09-29 22:15:15.23+07
8	XE_008	51B-10008	1	45	0	\N	\N	5929	t	2026-09-29 22:15:15.23+07	2026-09-29 22:15:15.23+07
9	XE_009	51B-10009	2	65	0	\N	\N	5929	t	2026-09-29 22:15:15.23+07	2026-09-29 22:15:15.23+07
\.


--
-- Name: driver_unavailability_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.driver_unavailability_id_seq', 1, true);


--
-- Name: duty_assignments_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.duty_assignments_id_seq', 68, true);


--
-- Name: employees_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.employees_id_seq', 88, true);


--
-- Name: incident_actions_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.incident_actions_id_seq', 1, false);


--
-- Name: incidents_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.incidents_id_seq', 1, false);


--
-- Name: rosters_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.rosters_id_seq', 5520, true);


--
-- Name: shift_swap_requests_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.shift_swap_requests_id_seq', 1, true);


--
-- Name: shift_templates_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.shift_templates_id_seq', 5, true);


--
-- Name: vehicle_types_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.vehicle_types_id_seq', 3, true);


--
-- Name: vehicles_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.vehicles_id_seq', 31, true);


--
-- Name: SequelizeMeta SequelizeMeta_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."SequelizeMeta"
    ADD CONSTRAINT "SequelizeMeta_pkey" PRIMARY KEY (name);


--
-- Name: driver_unavailability driver_unavailability_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.driver_unavailability
    ADD CONSTRAINT driver_unavailability_pkey PRIMARY KEY (id);


--
-- Name: duty_assignments duty_assignments_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.duty_assignments
    ADD CONSTRAINT duty_assignments_pkey PRIMARY KEY (id);


--
-- Name: employees employees_employee_code_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.employees
    ADD CONSTRAINT employees_employee_code_key UNIQUE (employee_code);


--
-- Name: employees employees_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.employees
    ADD CONSTRAINT employees_pkey PRIMARY KEY (id);


--
-- Name: incident_actions incident_actions_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.incident_actions
    ADD CONSTRAINT incident_actions_pkey PRIMARY KEY (id);


--
-- Name: incidents incidents_incident_code_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.incidents
    ADD CONSTRAINT incidents_incident_code_key UNIQUE (incident_code);


--
-- Name: incidents incidents_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.incidents
    ADD CONSTRAINT incidents_pkey PRIMARY KEY (id);


--
-- Name: rosters rosters_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.rosters
    ADD CONSTRAINT rosters_pkey PRIMARY KEY (id);


--
-- Name: shift_swap_requests shift_swap_requests_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.shift_swap_requests
    ADD CONSTRAINT shift_swap_requests_pkey PRIMARY KEY (id);


--
-- Name: shift_templates shift_templates_code_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.shift_templates
    ADD CONSTRAINT shift_templates_code_key UNIQUE (code);


--
-- Name: shift_templates shift_templates_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.shift_templates
    ADD CONSTRAINT shift_templates_pkey PRIMARY KEY (id);


--
-- Name: vehicle_types vehicle_types_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.vehicle_types
    ADD CONSTRAINT vehicle_types_pkey PRIMARY KEY (id);


--
-- Name: vehicle_types vehicle_types_type_code_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.vehicle_types
    ADD CONSTRAINT vehicle_types_type_code_key UNIQUE (type_code);


--
-- Name: vehicles vehicles_license_plate_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.vehicles
    ADD CONSTRAINT vehicles_license_plate_key UNIQUE (license_plate);


--
-- Name: vehicles vehicles_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.vehicles
    ADD CONSTRAINT vehicles_pkey PRIMARY KEY (id);


--
-- Name: vehicles vehicles_vehicle_code_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.vehicles
    ADD CONSTRAINT vehicles_vehicle_code_key UNIQUE (vehicle_code);


--
-- Name: driver_unavailability_driver_id_date_from_date_to; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX driver_unavailability_driver_id_date_from_date_to ON public.driver_unavailability USING btree (driver_id, date_from, date_to);


--
-- Name: duty_assignments_date; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX duty_assignments_date ON public.duty_assignments USING btree (date);


--
-- Name: duty_assignments_employee_id_date; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX duty_assignments_employee_id_date ON public.duty_assignments USING btree (employee_id, date);


--
-- Name: duty_assignments_vehicle_id_date; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX duty_assignments_vehicle_id_date ON public.duty_assignments USING btree (vehicle_id, date);


--
-- Name: employees_is_active; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX employees_is_active ON public.employees USING btree (is_active);


--
-- Name: employees_type; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX employees_type ON public.employees USING btree (type);


--
-- Name: incident_actions_incident_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX incident_actions_incident_id ON public.incident_actions USING btree (incident_id);


--
-- Name: incidents_created_at; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX incidents_created_at ON public.incidents USING btree (created_at);


--
-- Name: incidents_status; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX incidents_status ON public.incidents USING btree (status);


--
-- Name: incidents_trip_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX incidents_trip_id ON public.incidents USING btree (trip_id);


--
-- Name: rosters_date; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX rosters_date ON public.rosters USING btree (date);


--
-- Name: rosters_employee_id_date; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX rosters_employee_id_date ON public.rosters USING btree (employee_id, date);


--
-- Name: shift_swap_requests_duty_assignment_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX shift_swap_requests_duty_assignment_id ON public.shift_swap_requests USING btree (duty_assignment_id);


--
-- Name: vehicles_depot_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX vehicles_depot_id ON public.vehicles USING btree (depot_id);


--
-- Name: vehicles_is_active; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX vehicles_is_active ON public.vehicles USING btree (is_active);


--
-- Name: duty_assignments duty_assignments_co_driver_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.duty_assignments
    ADD CONSTRAINT duty_assignments_co_driver_id_fkey FOREIGN KEY (co_driver_id) REFERENCES public.employees(id);


--
-- Name: duty_assignments duty_assignments_employee_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.duty_assignments
    ADD CONSTRAINT duty_assignments_employee_id_fkey FOREIGN KEY (employee_id) REFERENCES public.employees(id);


--
-- Name: duty_assignments duty_assignments_shift_template_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.duty_assignments
    ADD CONSTRAINT duty_assignments_shift_template_id_fkey FOREIGN KEY (shift_template_id) REFERENCES public.shift_templates(id);


--
-- Name: duty_assignments duty_assignments_vehicle_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.duty_assignments
    ADD CONSTRAINT duty_assignments_vehicle_id_fkey FOREIGN KEY (vehicle_id) REFERENCES public.vehicles(id);


--
-- Name: incident_actions incident_actions_incident_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.incident_actions
    ADD CONSTRAINT incident_actions_incident_id_fkey FOREIGN KEY (incident_id) REFERENCES public.incidents(id) ON DELETE CASCADE;


--
-- Name: rosters rosters_employee_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.rosters
    ADD CONSTRAINT rosters_employee_id_fkey FOREIGN KEY (employee_id) REFERENCES public.employees(id) ON DELETE CASCADE;


--
-- Name: rosters rosters_shift_template_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.rosters
    ADD CONSTRAINT rosters_shift_template_id_fkey FOREIGN KEY (shift_template_id) REFERENCES public.shift_templates(id);


--
-- Name: vehicles vehicles_vehicle_type_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.vehicles
    ADD CONSTRAINT vehicles_vehicle_type_id_fkey FOREIGN KEY (vehicle_type_id) REFERENCES public.vehicle_types(id) ON DELETE SET NULL;


--
-- PostgreSQL database dump complete
--

\unrestrict A9vmXn63n7jGkwDzQhNBEoSBKGiRJBjOSWKIVCgGrdl1b2eFrnSJDFWcXjlkuxs

