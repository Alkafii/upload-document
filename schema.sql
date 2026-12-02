--
-- PostgreSQL database dump
--

\restrict m7pbWfI928MMqWGEkek8b2awGCQs9tnn6yxbW3IG0NJ2xDqnP9rMLpXhcBfgQwz

-- Dumped from database version 18.6
-- Dumped by pg_dump version 18.6

-- Started on 2026-12-02 15:30:15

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
-- TOC entry 226 (class 1259 OID 17130)
-- Name: api_name; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.api_name (
    id bigint NOT NULL,
    api_name character varying(150) NOT NULL,
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT api_name_not_empty CHECK ((TRIM(BOTH FROM api_name) <> ''::text))
);


ALTER TABLE public.api_name OWNER TO postgres;

--
-- TOC entry 225 (class 1259 OID 17129)
-- Name: api_name_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

ALTER TABLE public.api_name ALTER COLUMN id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.api_name_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 228 (class 1259 OID 17142)
-- Name: upload_allowed_extensions; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.upload_allowed_extensions (
    id integer NOT NULL,
    extension character varying(20) NOT NULL,
    mime_types text[] NOT NULL,
    is_active boolean DEFAULT true NOT NULL,
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    CONSTRAINT check_upload_extension_format CHECK (((extension)::text ~ '^\.[a-zA-Z0-9]+$'::text))
);


ALTER TABLE public.upload_allowed_extensions OWNER TO postgres;

--
-- TOC entry 227 (class 1259 OID 17141)
-- Name: upload_allowed_extensions_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.upload_allowed_extensions_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.upload_allowed_extensions_id_seq OWNER TO postgres;

--
-- TOC entry 5078 (class 0 OID 0)
-- Dependencies: 227
-- Name: upload_allowed_extensions_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.upload_allowed_extensions_id_seq OWNED BY public.upload_allowed_extensions.id;


--
-- TOC entry 229 (class 1259 OID 17160)
-- Name: upload_config; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.upload_config (
    id smallint DEFAULT 1 CONSTRAINT upload_settings_id_not_null NOT NULL,
    max_file_mb integer DEFAULT 3 CONSTRAINT upload_settings_max_file_mb_not_null NOT NULL,
    max_files integer DEFAULT 20 CONSTRAINT upload_settings_max_files_not_null NOT NULL,
    max_total_mb integer DEFAULT 60 CONSTRAINT upload_settings_max_total_mb_not_null NOT NULL,
    updated_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP CONSTRAINT upload_settings_updated_at_not_null NOT NULL,
    CONSTRAINT check_max_file_mb CHECK ((max_file_mb > 0)),
    CONSTRAINT check_max_files CHECK ((max_files > 0)),
    CONSTRAINT check_max_total_mb CHECK ((max_total_mb > 0)),
    CONSTRAINT check_total_size CHECK ((max_total_mb >= max_file_mb)),
    CONSTRAINT check_upload_settings_single_row CHECK ((id = 1))
);


ALTER TABLE public.upload_config OWNER TO postgres;

--
-- TOC entry 221 (class 1259 OID 17088)
-- Name: upload_document; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.upload_document (
    id integer NOT NULL,
    name character varying(100) NOT NULL,
    api_name character varying(100) NOT NULL,
    folder_name character varying(255) NOT NULL,
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    uploaded_files text,
    user_id integer
);


ALTER TABLE public.upload_document OWNER TO postgres;

--
-- TOC entry 223 (class 1259 OID 17125)
-- Name: upload_document_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.upload_document_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.upload_document_id_seq OWNER TO postgres;

--
-- TOC entry 5079 (class 0 OID 0)
-- Dependencies: 223
-- Name: upload_document_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.upload_document_id_seq OWNED BY public.upload_document.id;


--
-- TOC entry 222 (class 1259 OID 17106)
-- Name: uploaded_documents; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.uploaded_documents (
    id integer CONSTRAINT document_name_id_not_null NOT NULL,
    upload_document_id integer,
    document_name character varying(255) CONSTRAINT document_name_document_name_not_null NOT NULL,
    original_filename character varying(255) CONSTRAINT document_name_original_filename_not_null NOT NULL,
    stored_filename character varying(255) CONSTRAINT document_name_stored_filename_not_null NOT NULL,
    mime_type character varying(100) CONSTRAINT document_name_mime_type_not_null NOT NULL,
    file_size integer CONSTRAINT document_name_file_size_not_null NOT NULL,
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


ALTER TABLE public.uploaded_documents OWNER TO postgres;

--
-- TOC entry 224 (class 1259 OID 17127)
-- Name: uploaded_documents_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.uploaded_documents_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.uploaded_documents_id_seq OWNER TO postgres;

--
-- TOC entry 5080 (class 0 OID 0)
-- Dependencies: 224
-- Name: uploaded_documents_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.uploaded_documents_id_seq OWNED BY public.uploaded_documents.id;


--
-- TOC entry 220 (class 1259 OID 17078)
-- Name: user_sessions; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.user_sessions (
    sid character varying(255) NOT NULL,
    sess text NOT NULL,
    expire timestamp without time zone NOT NULL
);


ALTER TABLE public.user_sessions OWNER TO postgres;

--
-- TOC entry 219 (class 1259 OID 17068)
-- Name: users; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.users (
    id integer NOT NULL,
    username character varying(50) NOT NULL,
    password character varying(255) NOT NULL,
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    role character varying(20) NOT NULL
);


ALTER TABLE public.users OWNER TO postgres;

--
-- TOC entry 230 (class 1259 OID 17180)
-- Name: users_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

ALTER TABLE public.users ALTER COLUMN id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.users_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 4892 (class 2604 OID 17145)
-- Name: upload_allowed_extensions id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.upload_allowed_extensions ALTER COLUMN id SET DEFAULT nextval('public.upload_allowed_extensions_id_seq'::regclass);


--
-- TOC entry 4885 (class 2604 OID 17126)
-- Name: upload_document id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.upload_document ALTER COLUMN id SET DEFAULT nextval('public.upload_document_id_seq'::regclass);


--
-- TOC entry 4888 (class 2604 OID 17128)
-- Name: uploaded_documents id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.uploaded_documents ALTER COLUMN id SET DEFAULT nextval('public.uploaded_documents_id_seq'::regclass);


--
-- TOC entry 4916 (class 2606 OID 17139)
-- Name: api_name api_name_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.api_name
    ADD CONSTRAINT api_name_pkey PRIMARY KEY (id);


--
-- TOC entry 4914 (class 2606 OID 17119)
-- Name: uploaded_documents document_name_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.uploaded_documents
    ADD CONSTRAINT document_name_pkey PRIMARY KEY (id);


--
-- TOC entry 4919 (class 2606 OID 17159)
-- Name: upload_allowed_extensions upload_allowed_extensions_extension_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.upload_allowed_extensions
    ADD CONSTRAINT upload_allowed_extensions_extension_key UNIQUE (extension);


--
-- TOC entry 4921 (class 2606 OID 17157)
-- Name: upload_allowed_extensions upload_allowed_extensions_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.upload_allowed_extensions
    ADD CONSTRAINT upload_allowed_extensions_pkey PRIMARY KEY (id);


--
-- TOC entry 4912 (class 2606 OID 17100)
-- Name: upload_document upload_document_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.upload_document
    ADD CONSTRAINT upload_document_pkey PRIMARY KEY (id);


--
-- TOC entry 4923 (class 2606 OID 17179)
-- Name: upload_config upload_settings_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.upload_config
    ADD CONSTRAINT upload_settings_pkey PRIMARY KEY (id);


--
-- TOC entry 4910 (class 2606 OID 17087)
-- Name: user_sessions user_sessions_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.user_sessions
    ADD CONSTRAINT user_sessions_pkey PRIMARY KEY (sid);


--
-- TOC entry 4908 (class 2606 OID 17077)
-- Name: users users_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_pkey PRIMARY KEY (id);


--
-- TOC entry 4917 (class 1259 OID 17140)
-- Name: unique_api_name_lower; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX unique_api_name_lower ON public.api_name USING btree (lower(TRIM(BOTH FROM api_name)));


--
-- TOC entry 4925 (class 2606 OID 17120)
-- Name: uploaded_documents document_name_upload_document_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.uploaded_documents
    ADD CONSTRAINT document_name_upload_document_id_fkey FOREIGN KEY (upload_document_id) REFERENCES public.upload_document(id) ON DELETE CASCADE;


--
-- TOC entry 4924 (class 2606 OID 17101)
-- Name: upload_document upload_document_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.upload_document
    ADD CONSTRAINT upload_document_user_id_fkey FOREIGN KEY (user_id) REFERENCES public.users(id) ON DELETE CASCADE;


-- Completed on 2026-12-02 15:30:15

--
-- PostgreSQL database dump complete
--

\unrestrict m7pbWfI928MMqWGEkek8b2awGCQs9tnn6yxbW3IG0NJ2xDqnP9rMLpXhcBfgQwz

