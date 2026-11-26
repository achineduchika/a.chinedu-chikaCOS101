--
-- PostgreSQL database dump
--

\restrict Y0kqFjJgevXNb4HLtZfcMqcNdpFelX6s3kVt6SvAV2HKPGyt3AgjawIghj8y8Qi

-- Dumped from database version 18.6
-- Dumped by pg_dump version 18.6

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
-- Name: department; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.department (
    dept_managerid integer CONSTRAINT "Department_Dept_Managerid_not_null" NOT NULL,
    dno integer CONSTRAINT "Department_Dno_not_null" NOT NULL,
    dname text CONSTRAINT "Department_Dname_not_null" NOT NULL,
    dlocation text CONSTRAINT "Department_Dlocation_not_null" NOT NULL,
    pno integer CONSTRAINT "Department_Pno_not_null" NOT NULL
);


ALTER TABLE public.department OWNER TO postgres;

--
-- Data for Name: department; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.department (dept_managerid, dno, dname, dlocation, pno) FROM stdin;
108	1	Adminstration	Ikeja	44
101	2	Account	Egbeda	11
100	2	Packaging	Ajah	44
120	4	Research	V.I	33
97	5	Account	Magbodo	22
122	6	Operations	Mile 2	44
107	7	Packaging	Ketu	55
\.


--
-- Name: department Department_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.department
    ADD CONSTRAINT "Department_pkey" PRIMARY KEY (dept_managerid);


--
-- PostgreSQL database dump complete
--

\unrestrict Y0kqFjJgevXNb4HLtZfcMqcNdpFelX6s3kVt6SvAV2HKPGyt3AgjawIghj8y8Qi

