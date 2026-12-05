--
-- PostgreSQL database dump
--

\restrict rFs1F9kNc3E3A1tun5yjjXDOlkuTmsqBUDrp0jYCpgpCEhdWklB3OhVpvdymjup

-- Dumped from database version 17.12
-- Dumped by pg_dump version 17.12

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
-- Name: public; Type: SCHEMA; Schema: -; Owner: -
--

CREATE SCHEMA public;


--
-- Name: SCHEMA public; Type: COMMENT; Schema: -; Owner: -
--

COMMENT ON SCHEMA public IS 'standard public schema';


SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: app_settings; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.app_settings (
    key text NOT NULL,
    value numeric NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL,
    text_value text
);


--
-- Name: bot_button_locks; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.bot_button_locks (
    context_id text NOT NULL,
    choice text,
    phone text,
    created_at timestamp with time zone DEFAULT now() NOT NULL
);


--
-- Name: bot_sessions; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.bot_sessions (
    phone text NOT NULL,
    data jsonb DEFAULT '{}'::jsonb NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL
);


--
-- Name: bot_steps; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.bot_steps (
    id text DEFAULT substr(md5((random())::text), 1, 8) NOT NULL,
    trigger_key text,
    trigger_id text,
    trigger_title text,
    section text,
    body text DEFAULT ''::text NOT NULL,
    kind text DEFAULT 'buttons'::text NOT NULL,
    list_button text,
    options jsonb DEFAULT '[]'::jsonb NOT NULL,
    active boolean DEFAULT true NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL
);


--
-- Name: bot_texts; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.bot_texts (
    key text NOT NULL,
    msg_key text NOT NULL,
    kind text DEFAULT 'text'::text NOT NULL,
    section text DEFAULT 'رسائل أخرى'::text NOT NULL,
    place text,
    sort integer DEFAULT 0 NOT NULL,
    original text NOT NULL,
    value text,
    btn_id text,
    btn_desc text,
    desc_value text,
    updated_at timestamp with time zone DEFAULT now() NOT NULL
);


--
-- Name: catalog_items; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.catalog_items (
    key text NOT NULL,
    kind text DEFAULT 'item'::text NOT NULL,
    category text DEFAULT 'other'::text NOT NULL,
    category_title text,
    name text NOT NULL,
    unit text,
    price numeric,
    label text,
    pdf_url text,
    specs jsonb DEFAULT '[]'::jsonb NOT NULL,
    active boolean DEFAULT true NOT NULL,
    sort integer DEFAULT 0 NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL,
    auto_rules jsonb DEFAULT '[]'::jsonb NOT NULL
);


--
-- Name: customers; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.customers (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    phone text NOT NULL,
    name text,
    city text,
    notes text,
    system text,
    last_message text,
    stage text DEFAULT 'new'::text NOT NULL,
    unread integer DEFAULT 0 NOT NULL,
    last_at timestamp with time zone DEFAULT now() NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    bot_paused boolean DEFAULT false NOT NULL,
    channel text DEFAULT 'whatsapp'::text NOT NULL
);


--
-- Name: COLUMN customers.channel; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.customers.channel IS 'Conversation channel: whatsapp or telegram';


--
-- Name: messages; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.messages (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    customer_id uuid NOT NULL,
    direction text DEFAULT 'customer'::text NOT NULL,
    kind text DEFAULT 'text'::text NOT NULL,
    text text DEFAULT ''::text NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    file_name text,
    media_id text,
    media_url text,
    mime text
);


--
-- Name: orders; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.orders (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    customer_id uuid,
    phone text NOT NULL,
    name text,
    city text,
    amount text,
    details text,
    invoice_no text,
    method text,
    status text DEFAULT 'pending'::text NOT NULL,
    decided_at timestamp with time zone,
    created_at timestamp with time zone DEFAULT now() NOT NULL
);


--
-- Name: preset_reports; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.preset_reports (
    preset_title text NOT NULL,
    kind text NOT NULL,
    path text NOT NULL,
    file_name text NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL
);


--
-- Name: quotes; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.quotes (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    quote_no text DEFAULT ('ACTES-Q-'::text || to_char(now(), 'YYMMDD-HH24MISS'::text)) NOT NULL,
    customer_id uuid,
    customer_name text,
    phone text,
    city text,
    items jsonb DEFAULT '[]'::jsonb NOT NULL,
    total numeric DEFAULT 0 NOT NULL,
    notes text,
    created_at timestamp with time zone DEFAULT now() NOT NULL
);


--
-- Name: report_requests; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.report_requests (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    customer_id uuid,
    phone text NOT NULL,
    name text,
    system_label text,
    kind text DEFAULT 'pvsyst'::text NOT NULL,
    status text DEFAULT 'pending'::text NOT NULL,
    sent_at timestamp with time zone,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    file_path text,
    file_name text,
    city text,
    lat double precision,
    lon double precision,
    tilt double precision,
    azimuth text
);


--
-- Name: support_ticket_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.support_ticket_seq
    START WITH 1001
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: support_tickets; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.support_tickets (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    ticket_no text DEFAULT ('ACTES-SUP-'::text || (nextval('public.support_ticket_seq'::regclass))::text) NOT NULL,
    customer_id uuid,
    phone text NOT NULL,
    name text,
    city text,
    device text,
    issue_type text,
    description text,
    media_id text,
    media_type text,
    status text DEFAULT 'open'::text NOT NULL,
    assigned_to text,
    resolved_at timestamp with time zone,
    created_at timestamp with time zone DEFAULT now() NOT NULL
);


--
-- Name: app_settings app_settings_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.app_settings
    ADD CONSTRAINT app_settings_pkey PRIMARY KEY (key);


--
-- Name: bot_button_locks bot_button_locks_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.bot_button_locks
    ADD CONSTRAINT bot_button_locks_pkey PRIMARY KEY (context_id);


--
-- Name: bot_sessions bot_sessions_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.bot_sessions
    ADD CONSTRAINT bot_sessions_pkey PRIMARY KEY (phone);


--
-- Name: bot_steps bot_steps_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.bot_steps
    ADD CONSTRAINT bot_steps_pkey PRIMARY KEY (id);


--
-- Name: bot_texts bot_texts_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.bot_texts
    ADD CONSTRAINT bot_texts_pkey PRIMARY KEY (key);


--
-- Name: catalog_items catalog_items_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.catalog_items
    ADD CONSTRAINT catalog_items_pkey PRIMARY KEY (key);


--
-- Name: customers customers_phone_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.customers
    ADD CONSTRAINT customers_phone_key UNIQUE (phone);


--
-- Name: customers customers_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.customers
    ADD CONSTRAINT customers_pkey PRIMARY KEY (id);


--
-- Name: messages messages_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.messages
    ADD CONSTRAINT messages_pkey PRIMARY KEY (id);


--
-- Name: orders orders_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.orders
    ADD CONSTRAINT orders_pkey PRIMARY KEY (id);


--
-- Name: preset_reports preset_reports_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.preset_reports
    ADD CONSTRAINT preset_reports_pkey PRIMARY KEY (preset_title, kind);


--
-- Name: quotes quotes_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.quotes
    ADD CONSTRAINT quotes_pkey PRIMARY KEY (id);


--
-- Name: report_requests report_requests_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.report_requests
    ADD CONSTRAINT report_requests_pkey PRIMARY KEY (id);


--
-- Name: support_tickets support_tickets_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.support_tickets
    ADD CONSTRAINT support_tickets_pkey PRIMARY KEY (id);


--
-- Name: support_tickets support_tickets_ticket_no_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.support_tickets
    ADD CONSTRAINT support_tickets_ticket_no_key UNIQUE (ticket_no);


--
-- Name: messages_customer_created_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX messages_customer_created_idx ON public.messages USING btree (customer_id, created_at);


--
-- Name: messages messages_customer_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.messages
    ADD CONSTRAINT messages_customer_id_fkey FOREIGN KEY (customer_id) REFERENCES public.customers(id) ON DELETE CASCADE;


--
-- Name: orders orders_customer_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.orders
    ADD CONSTRAINT orders_customer_id_fkey FOREIGN KEY (customer_id) REFERENCES public.customers(id) ON DELETE SET NULL;


--
-- Name: quotes quotes_customer_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.quotes
    ADD CONSTRAINT quotes_customer_id_fkey FOREIGN KEY (customer_id) REFERENCES public.customers(id) ON DELETE SET NULL;


--
-- Name: report_requests report_requests_customer_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.report_requests
    ADD CONSTRAINT report_requests_customer_id_fkey FOREIGN KEY (customer_id) REFERENCES public.customers(id);


--
-- Name: support_tickets support_tickets_customer_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.support_tickets
    ADD CONSTRAINT support_tickets_customer_id_fkey FOREIGN KEY (customer_id) REFERENCES public.customers(id);


--
-- Name: app_settings; Type: ROW SECURITY; Schema: public; Owner: -
--

ALTER TABLE public.app_settings ENABLE ROW LEVEL SECURITY;

--
-- Name: bot_button_locks; Type: ROW SECURITY; Schema: public; Owner: -
--

ALTER TABLE public.bot_button_locks ENABLE ROW LEVEL SECURITY;

--
-- Name: bot_sessions; Type: ROW SECURITY; Schema: public; Owner: -
--

ALTER TABLE public.bot_sessions ENABLE ROW LEVEL SECURITY;

--
-- Name: bot_steps; Type: ROW SECURITY; Schema: public; Owner: -
--

ALTER TABLE public.bot_steps ENABLE ROW LEVEL SECURITY;

--
-- Name: bot_texts; Type: ROW SECURITY; Schema: public; Owner: -
--

ALTER TABLE public.bot_texts ENABLE ROW LEVEL SECURITY;

--
-- Name: catalog_items; Type: ROW SECURITY; Schema: public; Owner: -
--

ALTER TABLE public.catalog_items ENABLE ROW LEVEL SECURITY;

--
-- Name: customers; Type: ROW SECURITY; Schema: public; Owner: -
--

ALTER TABLE public.customers ENABLE ROW LEVEL SECURITY;

--
-- Name: messages; Type: ROW SECURITY; Schema: public; Owner: -
--

ALTER TABLE public.messages ENABLE ROW LEVEL SECURITY;

--
-- Name: orders; Type: ROW SECURITY; Schema: public; Owner: -
--

ALTER TABLE public.orders ENABLE ROW LEVEL SECURITY;

--
-- Name: preset_reports; Type: ROW SECURITY; Schema: public; Owner: -
--

ALTER TABLE public.preset_reports ENABLE ROW LEVEL SECURITY;

--
-- Name: quotes; Type: ROW SECURITY; Schema: public; Owner: -
--

ALTER TABLE public.quotes ENABLE ROW LEVEL SECURITY;

--
-- Name: report_requests; Type: ROW SECURITY; Schema: public; Owner: -
--

ALTER TABLE public.report_requests ENABLE ROW LEVEL SECURITY;

--
-- Name: support_tickets; Type: ROW SECURITY; Schema: public; Owner: -
--

ALTER TABLE public.support_tickets ENABLE ROW LEVEL SECURITY;

--
-- PostgreSQL database dump complete
--

\unrestrict rFs1F9kNc3E3A1tun5yjjXDOlkuTmsqBUDrp0jYCpgpCEhdWklB3OhVpvdymjup

