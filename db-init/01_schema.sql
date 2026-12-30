--
-- PostgreSQL database dump
--

-- Dumped from database version 16.1
-- Dumped by pg_dump version 16.1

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

--
-- Name: did; Type: SCHEMA; Schema: -; Owner: -
--

CREATE SCHEMA did;


SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: access_conf; Type: TABLE; Schema: did; Owner: -
--

CREATE TABLE did.access_conf (
    user_name character varying(512),
    access character varying(512)
);


--
-- Name: account_group_rels; Type: TABLE; Schema: did; Owner: -
--

CREATE TABLE did.account_group_rels (
    id bigint NOT NULL,
    service_account_id integer NOT NULL,
    endpoint_group_id integer NOT NULL
);


--
-- Name: account_group_rels_id_seq; Type: SEQUENCE; Schema: did; Owner: -
--

CREATE SEQUENCE did.account_group_rels_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: account_group_rels_id_seq; Type: SEQUENCE OWNED BY; Schema: did; Owner: -
--

ALTER SEQUENCE did.account_group_rels_id_seq OWNED BY did.account_group_rels.id;


--
-- Name: active_directories; Type: TABLE; Schema: did; Owner: -
--

CREATE TABLE did.active_directories (
    id integer NOT NULL,
    domain_id bigint NOT NULL,
    domain_name character varying(255) NOT NULL,
    directory_name character varying(255) NOT NULL,
    dc1 character varying(255),
    dc2 character varying(255),
    policy_id integer,
    "serviceAccountDomain" character varying,
    credential_rotation_policy_id integer,
    status character varying,
    created_at timestamp without time zone,
    last_sync_time timestamp without time zone,
    updated_at timestamp without time zone,
    port integer,
    password character varying(255),
    dc character varying(255),
    ad_host character varying(255),
    last_password_updated_time timestamp without time zone,
    ad_mfa integer,
    ad_admin_username character varying,
    identity_source character varying(50),
    integration_type character varying(50),
    sync_filter_groups character varying,
    sync_filter_ous character varying
);


--
-- Name: active_directories_id_seq; Type: SEQUENCE; Schema: did; Owner: -
--

CREATE SEQUENCE did.active_directories_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: active_directories_id_seq; Type: SEQUENCE OWNED BY; Schema: did; Owner: -
--

ALTER SEQUENCE did.active_directories_id_seq OWNED BY did.active_directories.id;


--
-- Name: active_directory; Type: TABLE; Schema: did; Owner: -
--

CREATE TABLE did.active_directory (
    id integer NOT NULL,
    directory_name character varying(255) NOT NULL,
    integration_type character varying(255) DEFAULT ''::character varying NOT NULL,
    domain_id integer DEFAULT 0 NOT NULL,
    account_name character varying(255) DEFAULT ''::character varying NOT NULL,
    proxy_url text,
    app_url text,
    user_app_id integer DEFAULT 0 NOT NULL,
    org_unit_id integer DEFAULT 0 NOT NULL,
    device_id integer DEFAULT 0 NOT NULL,
    users_count integer DEFAULT 0 NOT NULL,
    group_count integer DEFAULT 0 NOT NULL,
    status_agent character varying(255) DEFAULT ''::character varying NOT NULL,
    status_groups character varying(255) DEFAULT ''::character varying NOT NULL,
    status_users character varying(255) DEFAULT ''::character varying NOT NULL
);


--
-- Name: active_directory_id_seq; Type: SEQUENCE; Schema: did; Owner: -
--

CREATE SEQUENCE did.active_directory_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: active_directory_id_seq; Type: SEQUENCE OWNED BY; Schema: did; Owner: -
--

ALTER SEQUENCE did.active_directory_id_seq OWNED BY did.active_directory.id;


--
-- Name: ad_access_logs; Type: TABLE; Schema: did; Owner: -
--

CREATE TABLE did.ad_access_logs (
    id integer NOT NULL,
    org_id integer,
    tenant_id integer,
    user_name character varying(255),
    domain_name character varying(255),
    log_description text,
    destination_ip character varying(45),
    component character varying(255),
    status character varying(45),
    created_at bigint DEFAULT EXTRACT(epoch FROM now()),
    source_ip character varying(45),
    sub_component character varying(255)
);


--
-- Name: ad_access_logs_id_seq; Type: SEQUENCE; Schema: did; Owner: -
--

CREATE SEQUENCE did.ad_access_logs_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: ad_access_logs_id_seq; Type: SEQUENCE OWNED BY; Schema: did; Owner: -
--

ALTER SEQUENCE did.ad_access_logs_id_seq OWNED BY did.ad_access_logs.id;


--
-- Name: ad_attributes; Type: TABLE; Schema: did; Owner: -
--

CREATE TABLE did.ad_attributes (
    id integer NOT NULL,
    ad_id bigint NOT NULL,
    directory_name character varying(255) DEFAULT ''::character varying NOT NULL,
    integration_type character varying(255) DEFAULT ''::character varying NOT NULL,
    account_name character varying(255) DEFAULT ''::character varying NOT NULL,
    proxy_url character varying(255) DEFAULT ''::character varying NOT NULL,
    app_url character varying(255) DEFAULT ''::character varying NOT NULL,
    user_app_id integer DEFAULT 0 NOT NULL,
    org_unit_id integer DEFAULT 0 NOT NULL,
    device_id integer DEFAULT 0 NOT NULL,
    users_count integer DEFAULT 0 NOT NULL,
    group_count integer DEFAULT 0 NOT NULL,
    status_agent character varying(255) DEFAULT ''::character varying,
    status_groups character varying(255) DEFAULT ''::character varying,
    status_users character varying(255) DEFAULT ''::character varying
);


--
-- Name: ad_attributes_id_seq; Type: SEQUENCE; Schema: did; Owner: -
--

CREATE SEQUENCE did.ad_attributes_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: ad_attributes_id_seq; Type: SEQUENCE OWNED BY; Schema: did; Owner: -
--

ALTER SEQUENCE did.ad_attributes_id_seq OWNED BY did.ad_attributes.id;


--
-- Name: ad_gateways; Type: TABLE; Schema: did; Owner: -
--

CREATE TABLE did.ad_gateways (
    id integer NOT NULL,
    org_id integer,
    tenant_id integer,
    domain_id integer,
    gateway_name character varying(255),
    gateway_ip character varying(255),
    gateway_port integer,
    status character varying(50) DEFAULT 'Active'::character varying,
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


--
-- Name: ad_gateways_id_seq; Type: SEQUENCE; Schema: did; Owner: -
--

CREATE SEQUENCE did.ad_gateways_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: ad_gateways_id_seq; Type: SEQUENCE OWNED BY; Schema: did; Owner: -
--

ALTER SEQUENCE did.ad_gateways_id_seq OWNED BY did.ad_gateways.id;


--
-- Name: ad_group_jobs; Type: TABLE; Schema: did; Owner: -
--

CREATE TABLE did.ad_group_jobs (
    id integer NOT NULL,
    ad_id character varying,
    ou character varying,
    username character varying,
    created_at character varying,
    permission_type character varying,
    permission_status character varying
);


--
-- Name: ad_group_jobs_id_seq; Type: SEQUENCE; Schema: did; Owner: -
--

CREATE SEQUENCE did.ad_group_jobs_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: ad_group_jobs_id_seq; Type: SEQUENCE OWNED BY; Schema: did; Owner: -
--

ALTER SEQUENCE did.ad_group_jobs_id_seq OWNED BY did.ad_group_jobs.id;


--
-- Name: ad_group_policy_events; Type: TABLE; Schema: did; Owner: -
--

CREATE TABLE did.ad_group_policy_events (
    id integer NOT NULL,
    org_id integer NOT NULL,
    tenant_id integer NOT NULL,
    domain_id integer NOT NULL,
    policy_id uuid NOT NULL,
    action character varying(255) NOT NULL,
    status character varying(255) NOT NULL,
    wallet_user character varying(255) NOT NULL,
    created_at timestamp without time zone,
    updated_at timestamp without time zone
);


--
-- Name: ad_group_policy_events_id_seq; Type: SEQUENCE; Schema: did; Owner: -
--

CREATE SEQUENCE did.ad_group_policy_events_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: ad_group_policy_events_id_seq; Type: SEQUENCE OWNED BY; Schema: did; Owner: -
--

ALTER SEQUENCE did.ad_group_policy_events_id_seq OWNED BY did.ad_group_policy_events.id;


--
-- Name: ad_groups; Type: TABLE; Schema: did; Owner: -
--

CREATE TABLE did.ad_groups (
    id integer NOT NULL,
    ad_id bigint NOT NULL,
    parent_id bigint,
    group_name character varying(255) NOT NULL,
    grouptype character varying
);


--
-- Name: ad_groups_id_seq; Type: SEQUENCE; Schema: did; Owner: -
--

CREATE SEQUENCE did.ad_groups_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: ad_groups_id_seq; Type: SEQUENCE OWNED BY; Schema: did; Owner: -
--

ALTER SEQUENCE did.ad_groups_id_seq OWNED BY did.ad_groups.id;


--
-- Name: ad_logs_groups; Type: TABLE; Schema: did; Owner: -
--

CREATE TABLE did.ad_logs_groups (
    id integer NOT NULL,
    ad_id character varying,
    ou character varying,
    username character varying,
    created_at character varying,
    source_ip character varying,
    destination_ip character varying,
    status character varying(512) DEFAULT 'Active'::character varying,
    authentication_status character varying,
    component character varying,
    sub_component character varying
);


--
-- Name: ad_logs_groups_id_seq; Type: SEQUENCE; Schema: did; Owner: -
--

CREATE SEQUENCE did.ad_logs_groups_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: ad_logs_groups_id_seq; Type: SEQUENCE OWNED BY; Schema: did; Owner: -
--

ALTER SEQUENCE did.ad_logs_groups_id_seq OWNED BY did.ad_logs_groups.id;


--
-- Name: ad_mfa_challenges; Type: TABLE; Schema: did; Owner: -
--

CREATE TABLE did.ad_mfa_challenges (
    id integer NOT NULL,
    org_id integer NOT NULL,
    tenant_id integer NOT NULL,
    gateway_id character varying NOT NULL,
    email character varying NOT NULL,
    binding_message character varying NOT NULL,
    status character varying NOT NULL,
    provider character varying NOT NULL,
    external_challenge_id character varying,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    expires_at timestamp with time zone NOT NULL,
    responded_at timestamp with time zone
);


--
-- Name: ad_mfa_challenges_id_seq; Type: SEQUENCE; Schema: did; Owner: -
--

CREATE SEQUENCE did.ad_mfa_challenges_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: ad_mfa_challenges_id_seq; Type: SEQUENCE OWNED BY; Schema: did; Owner: -
--

ALTER SEQUENCE did.ad_mfa_challenges_id_seq OWNED BY did.ad_mfa_challenges.id;


--
-- Name: ad_mfa_enrollments; Type: TABLE; Schema: did; Owner: -
--

CREATE TABLE did.ad_mfa_enrollments (
    id integer NOT NULL,
    org_id integer NOT NULL,
    tenant_id integer NOT NULL,
    user_id integer NOT NULL,
    email character varying NOT NULL,
    token character varying NOT NULL,
    used boolean DEFAULT false NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    expires_at timestamp with time zone NOT NULL
);


--
-- Name: ad_mfa_enrollments_id_seq; Type: SEQUENCE; Schema: did; Owner: -
--

CREATE SEQUENCE did.ad_mfa_enrollments_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: ad_mfa_enrollments_id_seq; Type: SEQUENCE OWNED BY; Schema: did; Owner: -
--

ALTER SEQUENCE did.ad_mfa_enrollments_id_seq OWNED BY did.ad_mfa_enrollments.id;


--
-- Name: ad_mfa_provider_config; Type: TABLE; Schema: did; Owner: -
--

CREATE TABLE did.ad_mfa_provider_config (
    id integer NOT NULL,
    org_id integer,
    tenant_id integer,
    provider character varying(255) DEFAULT 'expo'::character varying,
    config jsonb,
    status character varying(50) DEFAULT 'Active'::character varying,
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


--
-- Name: ad_mfa_provider_config_id_seq; Type: SEQUENCE; Schema: did; Owner: -
--

CREATE SEQUENCE did.ad_mfa_provider_config_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: ad_mfa_provider_config_id_seq; Type: SEQUENCE OWNED BY; Schema: did; Owner: -
--

ALTER SEQUENCE did.ad_mfa_provider_config_id_seq OWNED BY did.ad_mfa_provider_config.id;


--
-- Name: ad_ous; Type: TABLE; Schema: did; Owner: -
--

CREATE TABLE did.ad_ous (
    id integer NOT NULL,
    ad_id bigint NOT NULL,
    ou_name character varying(255) NOT NULL
);


--
-- Name: ad_ous_id_seq; Type: SEQUENCE; Schema: did; Owner: -
--

CREATE SEQUENCE did.ad_ous_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: ad_ous_id_seq; Type: SEQUENCE OWNED BY; Schema: did; Owner: -
--

ALTER SEQUENCE did.ad_ous_id_seq OWNED BY did.ad_ous.id;


--
-- Name: ad_shadow_group_mapping; Type: TABLE; Schema: did; Owner: -
--

CREATE TABLE did.ad_shadow_group_mapping (
    id integer NOT NULL,
    orgid integer NOT NULL,
    tenantid integer NOT NULL,
    adid integer NOT NULL,
    wallet_id integer NOT NULL,
    group_source character varying(255) NOT NULL,
    shadow_group_name character varying(255) NOT NULL,
    group_name character varying(255) NOT NULL,
    policy_id uuid
);


--
-- Name: ad_shadow_group_mapping_id_seq; Type: SEQUENCE; Schema: did; Owner: -
--

CREATE SEQUENCE did.ad_shadow_group_mapping_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: ad_shadow_group_mapping_id_seq; Type: SEQUENCE OWNED BY; Schema: did; Owner: -
--

ALTER SEQUENCE did.ad_shadow_group_mapping_id_seq OWNED BY did.ad_shadow_group_mapping.id;


--
-- Name: ad_user_devices; Type: TABLE; Schema: did; Owner: -
--

CREATE TABLE did.ad_user_devices (
    id integer NOT NULL,
    org_id integer NOT NULL,
    tenant_id integer NOT NULL,
    user_id integer NOT NULL,
    email character varying NOT NULL,
    expo_push_token character varying NOT NULL,
    platform character varying NOT NULL,
    device_name character varying NOT NULL,
    is_active boolean DEFAULT true NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    last_used_at timestamp with time zone
);


--
-- Name: ad_user_devices_id_seq; Type: SEQUENCE; Schema: did; Owner: -
--

CREATE SEQUENCE did.ad_user_devices_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: ad_user_devices_id_seq; Type: SEQUENCE OWNED BY; Schema: did; Owner: -
--

ALTER SEQUENCE did.ad_user_devices_id_seq OWNED BY did.ad_user_devices.id;


--
-- Name: ad_user_group_mappings; Type: TABLE; Schema: did; Owner: -
--

CREATE TABLE did.ad_user_group_mappings (
    ad_user_id integer NOT NULL,
    ad_group_id integer NOT NULL
);


--
-- Name: ad_user_ou_mappings; Type: TABLE; Schema: did; Owner: -
--

CREATE TABLE did.ad_user_ou_mappings (
    ad_user_id integer NOT NULL,
    ad_ou_id integer NOT NULL
);


--
-- Name: ad_users; Type: TABLE; Schema: did; Owner: -
--

CREATE TABLE did.ad_users (
    id integer NOT NULL,
    email_id text,
    status text,
    domain_id bigint,
    tenant_id bigint,
    cn text,
    username text,
    logoname text,
    user_type text,
    mfa_flag bigint,
    last_password_updated_time timestamp without time zone,
    business_phones text,
    display_name text,
    given_name text,
    job_title text,
    mail text,
    mobile_phone text,
    office_location text,
    preferred_language text,
    surname text,
    user_principal_name text,
    entra_id text,
    org_id bigint,
    groups text
);


--
-- Name: ad_users_id_seq; Type: SEQUENCE; Schema: did; Owner: -
--

CREATE SEQUENCE did.ad_users_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: ad_users_id_seq; Type: SEQUENCE OWNED BY; Schema: did; Owner: -
--

ALTER SEQUENCE did.ad_users_id_seq OWNED BY did.ad_users.id;


--
-- Name: agent_keys; Type: TABLE; Schema: did; Owner: -
--

CREATE TABLE did.agent_keys (
    id integer NOT NULL,
    agent_name character varying(255) DEFAULT ''::character varying NOT NULL,
    agent_key character varying(255) DEFAULT ''::character varying NOT NULL,
    expiry timestamp(0) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    domain_id integer
);


--
-- Name: agent_keys_id_seq; Type: SEQUENCE; Schema: did; Owner: -
--

CREATE SEQUENCE did.agent_keys_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: agent_keys_id_seq; Type: SEQUENCE OWNED BY; Schema: did; Owner: -
--

ALTER SEQUENCE did.agent_keys_id_seq OWNED BY did.agent_keys.id;


--
-- Name: agent_logs; Type: TABLE; Schema: did; Owner: -
--

CREATE TABLE did.agent_logs (
    id integer NOT NULL,
    org_id integer,
    tenant_id integer,
    public_ip character varying(50),
    component character varying(100),
    log_message text,
    host_name character varying,
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    os character varying(255)
);


--
-- Name: agent_logs_id_seq; Type: SEQUENCE; Schema: did; Owner: -
--

CREATE SEQUENCE did.agent_logs_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: agent_logs_id_seq; Type: SEQUENCE OWNED BY; Schema: did; Owner: -
--

ALTER SEQUENCE did.agent_logs_id_seq OWNED BY did.agent_logs.id;


--
-- Name: agents; Type: TABLE; Schema: did; Owner: -
--

CREATE TABLE did.agents (
    id integer NOT NULL,
    machine_id character varying(255) NOT NULL,
    name character varying(255),
    tags jsonb,
    role character varying(100),
    token text,
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


--
-- Name: agents_id_seq; Type: SEQUENCE; Schema: did; Owner: -
--

CREATE SEQUENCE did.agents_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: agents_id_seq; Type: SEQUENCE OWNED BY; Schema: did; Owner: -
--

ALTER SEQUENCE did.agents_id_seq OWNED BY did.agents.id;


--
-- Name: app_group_mapping; Type: TABLE; Schema: did; Owner: -
--

CREATE TABLE did.app_group_mapping (
    id integer NOT NULL,
    group_id integer NOT NULL,
    app_id integer NOT NULL
);


--
-- Name: app_group_mapping_id_seq; Type: SEQUENCE; Schema: did; Owner: -
--

CREATE SEQUENCE did.app_group_mapping_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: app_group_mapping_id_seq; Type: SEQUENCE OWNED BY; Schema: did; Owner: -
--

ALTER SEQUENCE did.app_group_mapping_id_seq OWNED BY did.app_group_mapping.id;


--
-- Name: apps; Type: TABLE; Schema: did; Owner: -
--

CREATE TABLE did.apps (
    app_id integer NOT NULL,
    app_name character varying(255) NOT NULL,
    logo character varying(255) NOT NULL,
    type_of_regn character varying(255) NOT NULL,
    created_at timestamp(0) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    app_url text NOT NULL,
    domain_id character varying(255) DEFAULT ''::character varying NOT NULL,
    fieldmappings text NOT NULL
);


--
-- Name: apps_app_id_seq; Type: SEQUENCE; Schema: did; Owner: -
--

CREATE SEQUENCE did.apps_app_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: apps_app_id_seq; Type: SEQUENCE OWNED BY; Schema: did; Owner: -
--

ALTER SEQUENCE did.apps_app_id_seq OWNED BY did.apps.app_id;


--
-- Name: attribute_types; Type: TABLE; Schema: did; Owner: -
--

CREATE TABLE did.attribute_types (
    id integer NOT NULL,
    attribute_type character varying(50)
);


--
-- Name: attribute_types_id_seq; Type: SEQUENCE; Schema: did; Owner: -
--

CREATE SEQUENCE did.attribute_types_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: attribute_types_id_seq; Type: SEQUENCE OWNED BY; Schema: did; Owner: -
--

ALTER SEQUENCE did.attribute_types_id_seq OWNED BY did.attribute_types.id;


--
-- Name: audit_log; Type: TABLE; Schema: did; Owner: -
--

CREATE TABLE did.audit_log (
    id integer NOT NULL,
    user_id integer NOT NULL,
    email_id character varying(255) NOT NULL,
    browser character varying(255) NOT NULL,
    user_agent character varying(255) NOT NULL,
    session_time character varying(255) NOT NULL,
    session_length character varying(255) NOT NULL,
    auth_type character varying(255) NOT NULL,
    device_id integer NOT NULL
);


--
-- Name: audit_log_id_seq; Type: SEQUENCE; Schema: did; Owner: -
--

CREATE SEQUENCE did.audit_log_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: audit_log_id_seq; Type: SEQUENCE OWNED BY; Schema: did; Owner: -
--

ALTER SEQUENCE did.audit_log_id_seq OWNED BY did.audit_log.id;


--
-- Name: auth_log; Type: TABLE; Schema: did; Owner: -
--

CREATE TABLE did.auth_log (
    id integer NOT NULL,
    tenant_id integer,
    org_id integer,
    username character varying(255),
    domain_name character varying(255),
    log_description text,
    destination_ip character varying(45),
    component character varying(255),
    status character varying(45),
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    source_ip character varying(45),
    sub_component character varying(255),
    ts_unix_ms bigint DEFAULT (EXTRACT(epoch FROM now()))::bigint,
    gateway_id character varying(255),
    correlation_id character varying(255),
    protocol character varying(50),
    principal character varying(255),
    realm character varying(255),
    service_spn character varying(255),
    client_ip character varying(45),
    decision character varying(50),
    reason character varying(255),
    upstream_error_code integer,
    challenge_id character varying(255)
);


--
-- Name: auth_log_entries; Type: TABLE; Schema: did; Owner: -
--

CREATE TABLE did.auth_log_entries (
    id integer NOT NULL,
    "timestamp" character varying,
    source_ip character varying,
    service_name character varying,
    authentication character varying,
    destination_ip character varying,
    "user" character varying,
    protocol character varying
);


--
-- Name: auth_log_entries_id_seq; Type: SEQUENCE; Schema: did; Owner: -
--

CREATE SEQUENCE did.auth_log_entries_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: auth_log_entries_id_seq; Type: SEQUENCE OWNED BY; Schema: did; Owner: -
--

ALTER SEQUENCE did.auth_log_entries_id_seq OWNED BY did.auth_log_entries.id;


--
-- Name: auth_log_id_seq; Type: SEQUENCE; Schema: did; Owner: -
--

CREATE SEQUENCE did.auth_log_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: auth_log_id_seq; Type: SEQUENCE OWNED BY; Schema: did; Owner: -
--

ALTER SEQUENCE did.auth_log_id_seq OWNED BY did.auth_log.id;


--
-- Name: auth_logs; Type: TABLE; Schema: did; Owner: -
--

CREATE TABLE did.auth_logs (
    id integer NOT NULL,
    org_id bigint,
    tenant_id bigint,
    log_type text,
    os text,
    ad_user text,
    ad_user_type text,
    ad_user_match text,
    ad_domain text,
    ad_ou text,
    source_endpoint text,
    source_endpoint_type text,
    source_endpoint_match text,
    destination_endpoint text,
    destination_endpoint_type text,
    destination_endpoint_match text,
    endpoint_user text,
    endpoint_user_type text,
    endpoint_user_match text,
    access_medium text,
    protocol text,
    "timestamp" integer,
    login_status text,
    sam_account_name text,
    destination_endpoint_ip text,
    source_endpoint_ip character varying
);


--
-- Name: auth_logs_id_seq; Type: SEQUENCE; Schema: did; Owner: -
--

ALTER TABLE did.auth_logs ALTER COLUMN id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME did.auth_logs_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: auth_policies; Type: TABLE; Schema: did; Owner: -
--

CREATE TABLE did.auth_policies (
    id integer NOT NULL,
    org_id bigint,
    tenant_id bigint,
    policy_name text,
    policy_type text,
    os text,
    ad_user text,
    ad_user_type text,
    ad_user_match text,
    ad_domain text,
    ad_ou text,
    source_endpoint text,
    source_endpoint_type text,
    source_endpoint_match text,
    destination_endpoint text,
    destination_endpoint_type text,
    destination_endpoint_match text,
    endpoint_user text,
    endpoint_user_type text,
    endpoint_user_match text,
    access_medium text,
    protocol text,
    "timestamp" integer,
    policy_status text,
    sam_account_name boolean,
    created_by bigint,
    updated_by bigint,
    auth_count bigint DEFAULT 1,
    updated_at integer,
    policy_flow character varying(8),
    wallet_users character varying(1024)
);


--
-- Name: auth_policies_id_seq; Type: SEQUENCE; Schema: did; Owner: -
--

ALTER TABLE did.auth_policies ALTER COLUMN id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME did.auth_policies_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: auth_policy_json; Type: TABLE; Schema: did; Owner: -
--

CREATE TABLE did.auth_policy_json (
    id uuid,
    policy_name character varying,
    policy_type character varying,
    policy_json jsonb,
    status character varying,
    policy_invokation_count character varying,
    created_at timestamp without time zone,
    updated_at timestamp without time zone,
    created_by character varying,
    updated_by character varying,
    version integer,
    parent_id uuid,
    generated_by character varying(10) DEFAULT 'Manual'::character varying NOT NULL,
    priority integer,
    is_baseline boolean DEFAULT false,
    policy_scope character varying,
    policy_template_type character varying,
    discovery_source character varying,
    source_ad_group_id uuid
);


--
-- Name: auth_requests; Type: TABLE; Schema: did; Owner: -
--

CREATE TABLE did.auth_requests (
    org_id integer NOT NULL,
    tenant_id integer NOT NULL,
    source_endpoint character varying(255),
    destination_endpoint character varying(255),
    os character varying(16),
    user_type character varying(16),
    username character varying(24),
    protocol character(8),
    access_mode character varying(16),
    login_status character varying(16),
    sam_account_name character varying(24),
    user_ad_domain character varying(48),
    user_ad_ou character varying(64),
    request_count integer,
    "timestamp" bigint,
    platform_user character varying(256),
    destination_endpoint_ip character varying(24),
    status character varying(24),
    source_endpoint_ip character varying
);


--
-- Name: authentication_methods; Type: TABLE; Schema: did; Owner: -
--

CREATE TABLE did.authentication_methods (
    id integer NOT NULL,
    tenant_id integer,
    authentication_method character varying(255),
    sso_url character varying(255),
    module_name character varying(50),
    single_sign_on_url character varying(255),
    single_logout_url character varying(255),
    metadata_url character varying(255),
    api_key character varying(255)
);


--
-- Name: authentication_methods_id_seq; Type: SEQUENCE; Schema: did; Owner: -
--

CREATE SEQUENCE did.authentication_methods_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: authentication_methods_id_seq; Type: SEQUENCE OWNED BY; Schema: did; Owner: -
--

ALTER SEQUENCE did.authentication_methods_id_seq OWNED BY did.authentication_methods.id;


--
-- Name: bc_user_details; Type: TABLE; Schema: did; Owner: -
--

CREATE TABLE did.bc_user_details (
    id integer NOT NULL,
    dn character varying(255) DEFAULT ''::character varying NOT NULL,
    cn character varying(255) DEFAULT ''::character varying NOT NULL,
    sn character varying(255) DEFAULT ''::character varying NOT NULL,
    c character varying(255) DEFAULT ''::character varying NOT NULL,
    l character varying(255) DEFAULT ''::character varying NOT NULL,
    st character varying(255) DEFAULT ''::character varying NOT NULL,
    title character varying(255) DEFAULT ''::character varying NOT NULL,
    description character varying(255) DEFAULT ''::character varying NOT NULL,
    postal_address character varying(255) DEFAULT ''::character varying NOT NULL,
    postal_code character varying(255) DEFAULT ''::character varying NOT NULL,
    physical_delivery_office_name character varying(255) DEFAULT ''::character varying NOT NULL,
    telephone_number character varying(255) DEFAULT ''::character varying NOT NULL,
    given_name character varying(255) DEFAULT ''::character varying NOT NULL,
    generation_qualifier character varying(255) DEFAULT ''::character varying NOT NULL,
    distinguished_name character varying(255) DEFAULT ''::character varying NOT NULL,
    instance_type character varying(255) DEFAULT ''::character varying NOT NULL,
    when_created character varying(255) DEFAULT ''::character varying NOT NULL,
    when_changed character varying(255) DEFAULT ''::character varying NOT NULL,
    display_name character varying(255) DEFAULT ''::character varying NOT NULL,
    usnc_created character varying(255) DEFAULT ''::character varying NOT NULL,
    info character varying(255) DEFAULT ''::character varying NOT NULL,
    usnc_changed character varying(255) DEFAULT ''::character varying NOT NULL,
    co character varying(255) DEFAULT ''::character varying NOT NULL,
    department character varying(255) DEFAULT ''::character varying NOT NULL,
    company character varying(255) DEFAULT ''::character varying NOT NULL,
    admin_display_name character varying(255) DEFAULT ''::character varying NOT NULL,
    admin_description character varying(255) DEFAULT ''::character varying NOT NULL,
    street_address character varying(255) DEFAULT ''::character varying NOT NULL,
    employee_number character varying(255) DEFAULT ''::character varying NOT NULL,
    home_postal_address character varying(255) DEFAULT ''::character varying NOT NULL,
    user_name character varying(255) DEFAULT ''::character varying NOT NULL,
    user_account_control character varying(255) DEFAULT ''::character varying NOT NULL,
    bad_pwd_count character varying(255) DEFAULT ''::character varying NOT NULL,
    code_page text NOT NULL,
    country_code character varying(255) DEFAULT ''::character varying NOT NULL,
    employee_id character varying(255) DEFAULT ''::character varying NOT NULL,
    home_directory character varying(255) DEFAULT ''::character varying NOT NULL,
    bad_password_time character varying(255) DEFAULT ''::character varying NOT NULL,
    last_logon character varying(255) DEFAULT ''::character varying NOT NULL,
    pwd_last_set character varying(255) DEFAULT ''::character varying NOT NULL,
    primary_group_id character varying(255) DEFAULT ''::character varying NOT NULL,
    acount_expires character varying(255) DEFAULT ''::character varying NOT NULL,
    logon_count character varying(255) DEFAULT ''::character varying NOT NULL,
    sam_account_name character varying(255) DEFAULT ''::character varying NOT NULL,
    division character varying(255) DEFAULT ''::character varying NOT NULL,
    sam_account_type character varying(255) DEFAULT ''::character varying NOT NULL,
    desktop_profile character varying(255) DEFAULT ''::character varying NOT NULL,
    primary_telex_number character varying(255) DEFAULT ''::character varying NOT NULL,
    user_principal_name character varying(255) DEFAULT ''::character varying NOT NULL,
    lockout_time character varying(255) DEFAULT ''::character varying NOT NULL,
    object_category character varying(255) DEFAULT ''::character varying NOT NULL,
    account_name_history character varying(255) DEFAULT ''::character varying NOT NULL,
    ds_core_propagation_data character varying(255) DEFAULT ''::character varying NOT NULL,
    last_logon_time character varying(255) DEFAULT ''::character varying NOT NULL,
    ms_ds_last_successful_interactive_logon_time character varying(255) DEFAULT ''::character varying NOT NULL,
    ms_ds_last_failed_interactive_logon_time character varying(255) DEFAULT ''::character varying NOT NULL,
    ms_ds_failed_interactive_logon_count_at_last_successful_logon character varying(255) DEFAULT ''::character varying NOT NULL,
    mail character varying(255) DEFAULT ''::character varying NOT NULL,
    manager character varying(255) DEFAULT ''::character varying NOT NULL,
    mobile character varying(255) DEFAULT ''::character varying NOT NULL,
    department_number character varying(255) DEFAULT ''::character varying NOT NULL,
    uid_number character varying(255) DEFAULT ''::character varying NOT NULL,
    gid_number character varying(255) DEFAULT ''::character varying NOT NULL,
    gecos character varying(255) DEFAULT ''::character varying NOT NULL,
    login_shell character varying(255) DEFAULT ''::character varying NOT NULL
);


--
-- Name: bc_user_details_id_seq; Type: SEQUENCE; Schema: did; Owner: -
--

CREATE SEQUENCE did.bc_user_details_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: bc_user_details_id_seq; Type: SEQUENCE OWNED BY; Schema: did; Owner: -
--

ALTER SEQUENCE did.bc_user_details_id_seq OWNED BY did.bc_user_details.id;


--
-- Name: business_categories; Type: TABLE; Schema: did; Owner: -
--

CREATE TABLE did.business_categories (
    id integer NOT NULL,
    category character varying(255) NOT NULL
);


--
-- Name: business_categories_id_seq; Type: SEQUENCE; Schema: did; Owner: -
--

CREATE SEQUENCE did.business_categories_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: business_categories_id_seq; Type: SEQUENCE OWNED BY; Schema: did; Owner: -
--

ALTER SEQUENCE did.business_categories_id_seq OWNED BY did.business_categories.id;


--
-- Name: checkout_jobs; Type: TABLE; Schema: did; Owner: -
--

CREATE TABLE did.checkout_jobs (
    id integer NOT NULL,
    job_name character varying(255) NOT NULL,
    status character varying(255) NOT NULL,
    epm_user_id integer NOT NULL,
    epm_machine_id integer NOT NULL,
    domain_id integer DEFAULT 0 NOT NULL,
    issuer_id integer DEFAULT 0 NOT NULL,
    user_id integer NOT NULL,
    issue_verified_credential boolean DEFAULT false NOT NULL,
    shareconnection boolean DEFAULT false NOT NULL,
    protocol character varying,
    port integer,
    credential_id integer,
    jump_server_id integer,
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP,
    assignment_time_limit character varying(255)
);


--
-- Name: checkout_jobs_id_seq; Type: SEQUENCE; Schema: did; Owner: -
--

CREATE SEQUENCE did.checkout_jobs_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: checkout_jobs_id_seq; Type: SEQUENCE OWNED BY; Schema: did; Owner: -
--

ALTER SEQUENCE did.checkout_jobs_id_seq OWNED BY did.checkout_jobs.id;


--
-- Name: client_apps; Type: TABLE; Schema: did; Owner: -
--

CREATE TABLE did.client_apps (
    id character varying(64) NOT NULL,
    tenant_id integer,
    org_id integer,
    user_id integer,
    app_name character varying(255),
    description character varying(1024),
    auth_method character varying(255),
    client_id character varying(128),
    client_secret character varying(128),
    app_url character varying(1024),
    auth_url character varying(1024),
    login_url character varying(1024),
    logout_url character varying(1024),
    metadata_url character varying(1024),
    app_logo character varying(1024),
    status character varying(255),
    created_at timestamp without time zone,
    updated_at timestamp without time zone
);


--
-- Name: client_details; Type: TABLE; Schema: did; Owner: -
--

CREATE TABLE did.client_details (
    id integer NOT NULL,
    org_id integer NOT NULL,
    tenant_id integer NOT NULL,
    client_name character varying(255) NOT NULL,
    client_type character varying(255) NOT NULL,
    client_id character varying(512) NOT NULL,
    client_secret character varying(512) NOT NULL,
    created_by character varying(255) NOT NULL,
    status character varying(255) DEFAULT 'pending'::character varying,
    created_at bigint NOT NULL
);


--
-- Name: client_details_id_seq; Type: SEQUENCE; Schema: did; Owner: -
--

CREATE SEQUENCE did.client_details_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: client_details_id_seq; Type: SEQUENCE OWNED BY; Schema: did; Owner: -
--

ALTER SEQUENCE did.client_details_id_seq OWNED BY did.client_details.id;


--
-- Name: credential_policies; Type: TABLE; Schema: did; Owner: -
--

CREATE TABLE did.credential_policies (
    id integer NOT NULL,
    policy_name character varying(255) NOT NULL,
    user_type character varying(255) NOT NULL,
    rules_rotate_every character varying(255) NOT NULL,
    rules_access_credential character varying(255) NOT NULL
);


--
-- Name: credential_policies_id_seq; Type: SEQUENCE; Schema: did; Owner: -
--

CREATE SEQUENCE did.credential_policies_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: credential_policies_id_seq; Type: SEQUENCE OWNED BY; Schema: did; Owner: -
--

ALTER SEQUENCE did.credential_policies_id_seq OWNED BY did.credential_policies.id;


--
-- Name: credential_policy_endpoints_mapping; Type: TABLE; Schema: did; Owner: -
--

CREATE TABLE did.credential_policy_endpoints_mapping (
    credential_policy_id integer NOT NULL,
    machine_id integer NOT NULL
);


--
-- Name: credential_policy_epm_server_group_mapping; Type: TABLE; Schema: did; Owner: -
--

CREATE TABLE did.credential_policy_epm_server_group_mapping (
    credential_policy_id integer NOT NULL,
    epm_server_group_id integer NOT NULL
);


--
-- Name: credential_rotation_jobs; Type: TABLE; Schema: did; Owner: -
--

CREATE TABLE did.credential_rotation_jobs (
    id bigint NOT NULL,
    job_date character varying,
    job_hour integer,
    job_type character varying,
    credential_address character varying,
    no_of_credential_processed integer,
    processed_time bigint,
    job_status character varying,
    org_id integer,
    tenant_id integer
);


--
-- Name: credential_rotation_jobs_id_seq; Type: SEQUENCE; Schema: did; Owner: -
--

CREATE SEQUENCE did.credential_rotation_jobs_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: credential_rotation_jobs_id_seq; Type: SEQUENCE OWNED BY; Schema: did; Owner: -
--

ALTER SEQUENCE did.credential_rotation_jobs_id_seq OWNED BY did.credential_rotation_jobs.id;


--
-- Name: credential_rotation_policy; Type: TABLE; Schema: did; Owner: -
--

CREATE TABLE did.credential_rotation_policy (
    policy_id integer NOT NULL,
    policy_name character varying(255) NOT NULL,
    rotation_timeframe_days integer DEFAULT 0 NOT NULL,
    credential_medium character varying(255) DEFAULT ''::character varying NOT NULL,
    session_expiry_time integer DEFAULT 0 NOT NULL,
    user_type character varying(255) NOT NULL,
    domain_id bigint DEFAULT 0 NOT NULL,
    key_format character varying,
    key_encryption character varying,
    public_key_folder_path character varying,
    credential_type character varying,
    new_server_group_id integer,
    status character varying(255) DEFAULT 'Active'::character varying NOT NULL,
    last_modified timestamp without time zone DEFAULT now() NOT NULL,
    pwd_complexity integer,
    pwd_length integer,
    pwd_upper_case integer,
    pwd_lower_case integer,
    pwd_numeric integer,
    pwd_spl_char integer
);


--
-- Name: credential_rotation_policy_policy_id_seq; Type: SEQUENCE; Schema: did; Owner: -
--

CREATE SEQUENCE did.credential_rotation_policy_policy_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: credential_rotation_policy_policy_id_seq; Type: SEQUENCE OWNED BY; Schema: did; Owner: -
--

ALTER SEQUENCE did.credential_rotation_policy_policy_id_seq OWNED BY did.credential_rotation_policy.policy_id;


--
-- Name: credential_submission_queue; Type: TABLE; Schema: did; Owner: -
--

CREATE TABLE did.credential_submission_queue (
    id integer NOT NULL,
    wallet_id integer NOT NULL,
    credential_id integer NOT NULL,
    status character varying(255) NOT NULL,
    created_at timestamp(0) without time zone DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp(0) without time zone DEFAULT CURRENT_TIMESTAMP
);


--
-- Name: credential_submission_queue_id_seq; Type: SEQUENCE; Schema: did; Owner: -
--

CREATE SEQUENCE did.credential_submission_queue_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: credential_submission_queue_id_seq; Type: SEQUENCE OWNED BY; Schema: did; Owner: -
--

ALTER SEQUENCE did.credential_submission_queue_id_seq OWNED BY did.credential_submission_queue.id;


--
-- Name: csv_jobs; Type: TABLE; Schema: did; Owner: -
--

CREATE TABLE did.csv_jobs (
    id integer NOT NULL,
    domain_id bigint NOT NULL,
    file_name character varying(255) DEFAULT ''::character varying NOT NULL,
    file_path character varying(255) DEFAULT ''::character varying NOT NULL,
    status character varying(255) DEFAULT 'QUEUED'::character varying NOT NULL,
    created_at timestamp(0) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


--
-- Name: csv_jobs_id_seq; Type: SEQUENCE; Schema: did; Owner: -
--

CREATE SEQUENCE did.csv_jobs_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: csv_jobs_id_seq; Type: SEQUENCE OWNED BY; Schema: did; Owner: -
--

ALTER SEQUENCE did.csv_jobs_id_seq OWNED BY did.csv_jobs.id;


--
-- Name: custom_presentation_response_submission_queue; Type: TABLE; Schema: did; Owner: -
--

CREATE TABLE did.custom_presentation_response_submission_queue (
    id integer NOT NULL,
    wallet_id integer NOT NULL,
    presentation_request_submission_id integer NOT NULL,
    presentation_response text NOT NULL,
    status character(10) NOT NULL,
    created_at timestamp(0) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    holder_did text
);


--
-- Name: custom_presentation_response_submission_queue_id_seq; Type: SEQUENCE; Schema: did; Owner: -
--

CREATE SEQUENCE did.custom_presentation_response_submission_queue_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: custom_presentation_response_submission_queue_id_seq; Type: SEQUENCE OWNED BY; Schema: did; Owner: -
--

ALTER SEQUENCE did.custom_presentation_response_submission_queue_id_seq OWNED BY did.custom_presentation_response_submission_queue.id;


--
-- Name: database_job_queue; Type: TABLE; Schema: did; Owner: -
--

CREATE TABLE did.database_job_queue (
    id integer NOT NULL,
    job_name character varying(255) NOT NULL,
    status character varying(255) NOT NULL,
    db_user_id integer NOT NULL,
    db_id integer NOT NULL,
    wallet_user_id integer NOT NULL,
    host character varying NOT NULL,
    domain_id integer DEFAULT 0 NOT NULL,
    issuer_id integer DEFAULT 0 NOT NULL,
    port integer,
    credential_id integer,
    table_name character varying NOT NULL,
    fields character varying NOT NULL,
    updated_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP,
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP,
    privileges character varying,
    policy_id uuid
);


--
-- Name: database_job_queue_id_seq; Type: SEQUENCE; Schema: did; Owner: -
--

CREATE SEQUENCE did.database_job_queue_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: database_job_queue_id_seq; Type: SEQUENCE OWNED BY; Schema: did; Owner: -
--

ALTER SEQUENCE did.database_job_queue_id_seq OWNED BY did.database_job_queue.id;


--
-- Name: db_field; Type: TABLE; Schema: did; Owner: -
--

CREATE TABLE did.db_field (
    id integer NOT NULL,
    org_id integer,
    tenant_id integer,
    db_type character varying(255),
    db_id integer,
    table_name character varying(255),
    field_name character varying(255),
    created_at integer DEFAULT EXTRACT(epoch FROM now()),
    instance_id integer
);


--
-- Name: db_field_id_seq; Type: SEQUENCE; Schema: did; Owner: -
--

CREATE SEQUENCE did.db_field_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: db_field_id_seq; Type: SEQUENCE OWNED BY; Schema: did; Owner: -
--

ALTER SEQUENCE did.db_field_id_seq OWNED BY did.db_field.id;


--
-- Name: db_hosts; Type: TABLE; Schema: did; Owner: -
--

CREATE TABLE did.db_hosts (
    id integer NOT NULL,
    org_id integer NOT NULL,
    tenant_id integer NOT NULL,
    agent_vm_ip character varying(255) NOT NULL,
    host_vm_ip character varying(255) NOT NULL,
    port integer DEFAULT 5432,
    db_type character varying(50) DEFAULT 'postgres'::character varying,
    status character varying(50) DEFAULT 'active'::character varying,
    created_at bigint DEFAULT (EXTRACT(epoch FROM CURRENT_TIMESTAMP))::bigint,
    updated_at bigint DEFAULT (EXTRACT(epoch FROM CURRENT_TIMESTAMP))::bigint
);


--
-- Name: db_hosts_id_seq; Type: SEQUENCE; Schema: did; Owner: -
--

CREATE SEQUENCE did.db_hosts_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: db_hosts_id_seq; Type: SEQUENCE OWNED BY; Schema: did; Owner: -
--

ALTER SEQUENCE did.db_hosts_id_seq OWNED BY did.db_hosts.id;


--
-- Name: db_privilege; Type: TABLE; Schema: did; Owner: -
--

CREATE TABLE did.db_privilege (
    id integer NOT NULL,
    org_id integer,
    tenant_id integer,
    db_id integer,
    user_id integer,
    privilege character varying(255),
    created_at integer DEFAULT EXTRACT(epoch FROM now()),
    instance_id integer
);


--
-- Name: db_privilege_id_seq; Type: SEQUENCE; Schema: did; Owner: -
--

CREATE SEQUENCE did.db_privilege_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: db_privilege_id_seq; Type: SEQUENCE OWNED BY; Schema: did; Owner: -
--

ALTER SEQUENCE did.db_privilege_id_seq OWNED BY did.db_privilege.id;


--
-- Name: db_synchronization; Type: TABLE; Schema: did; Owner: -
--

CREATE TABLE did.db_synchronization (
    id integer NOT NULL,
    org_id integer,
    tenant_id integer,
    db_name character varying(255),
    db_type character varying(255),
    host character varying(255),
    status character varying(45),
    created_at integer DEFAULT EXTRACT(epoch FROM now()),
    port character varying(255),
    uuid character varying(255),
    instance_id integer,
    host_id integer,
    agent_vm_ip character varying(255),
    agent_vm_private_ip character varying(255),
    agent_vm_host_name character varying(255)
);


--
-- Name: db_synchronization_id_seq; Type: SEQUENCE; Schema: did; Owner: -
--

CREATE SEQUENCE did.db_synchronization_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: db_synchronization_id_seq; Type: SEQUENCE OWNED BY; Schema: did; Owner: -
--

ALTER SEQUENCE did.db_synchronization_id_seq OWNED BY did.db_synchronization.id;


--
-- Name: db_table; Type: TABLE; Schema: did; Owner: -
--

CREATE TABLE did.db_table (
    id integer NOT NULL,
    org_id integer,
    tenant_id integer,
    db_type character varying(255),
    db_id integer,
    table_name character varying(255),
    created_at integer DEFAULT EXTRACT(epoch FROM now()),
    instance_id integer
);


--
-- Name: db_table_id_seq; Type: SEQUENCE; Schema: did; Owner: -
--

CREATE SEQUENCE did.db_table_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: db_table_id_seq; Type: SEQUENCE OWNED BY; Schema: did; Owner: -
--

ALTER SEQUENCE did.db_table_id_seq OWNED BY did.db_table.id;


--
-- Name: db_user; Type: TABLE; Schema: did; Owner: -
--

CREATE TABLE did.db_user (
    id integer NOT NULL,
    org_id integer,
    tenant_id integer,
    db_id integer,
    user_name character varying(255),
    status character varying(45),
    created_at integer DEFAULT EXTRACT(epoch FROM now()),
    role character varying(255),
    host character varying(255),
    instance_id integer,
    host_id integer,
    default_hostgroup integer,
    default_schema character varying(255)
);


--
-- Name: db_user_id_seq; Type: SEQUENCE; Schema: did; Owner: -
--

CREATE SEQUENCE did.db_user_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: db_user_id_seq; Type: SEQUENCE OWNED BY; Schema: did; Owner: -
--

ALTER SEQUENCE did.db_user_id_seq OWNED BY did.db_user.id;


--
-- Name: destination_endpoint; Type: TABLE; Schema: did; Owner: -
--

CREATE TABLE did.destination_endpoint (
    id bigint NOT NULL,
    service_account_endpoints_id integer NOT NULL,
    endpoint_id integer NOT NULL
);


--
-- Name: destination_endpoint_group; Type: TABLE; Schema: did; Owner: -
--

CREATE TABLE did.destination_endpoint_group (
    id bigint NOT NULL,
    service_account_endpoints_id integer NOT NULL,
    endpoint_group_id integer NOT NULL
);


--
-- Name: destination_endpoint_group_id_seq; Type: SEQUENCE; Schema: did; Owner: -
--

CREATE SEQUENCE did.destination_endpoint_group_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: destination_endpoint_group_id_seq; Type: SEQUENCE OWNED BY; Schema: did; Owner: -
--

ALTER SEQUENCE did.destination_endpoint_group_id_seq OWNED BY did.destination_endpoint_group.id;


--
-- Name: destination_endpoint_id_seq; Type: SEQUENCE; Schema: did; Owner: -
--

CREATE SEQUENCE did.destination_endpoint_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: destination_endpoint_id_seq; Type: SEQUENCE OWNED BY; Schema: did; Owner: -
--

ALTER SEQUENCE did.destination_endpoint_id_seq OWNED BY did.destination_endpoint.id;


--
-- Name: devices; Type: TABLE; Schema: did; Owner: -
--

CREATE TABLE did.devices (
    device_id integer NOT NULL,
    device_name character varying(255) NOT NULL,
    user_id integer NOT NULL,
    last_accessed timestamp(0) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


--
-- Name: devices_device_id_seq; Type: SEQUENCE; Schema: did; Owner: -
--

CREATE SEQUENCE did.devices_device_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: devices_device_id_seq; Type: SEQUENCE OWNED BY; Schema: did; Owner: -
--

ALTER SEQUENCE did.devices_device_id_seq OWNED BY did.devices.device_id;


--
-- Name: dit_permissions; Type: TABLE; Schema: did; Owner: -
--

CREATE TABLE did.dit_permissions (
    id integer,
    segment_id integer,
    dit_permission character varying,
    status character varying
);


--
-- Name: domain; Type: TABLE; Schema: did; Owner: -
--

CREATE TABLE did.domain (
    domain_id integer NOT NULL,
    domain_name character varying(255) NOT NULL,
    org_unit_id integer NOT NULL
);


--
-- Name: domain_domain_id_seq; Type: SEQUENCE; Schema: did; Owner: -
--

CREATE SEQUENCE did.domain_domain_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: domain_domain_id_seq; Type: SEQUENCE OWNED BY; Schema: did; Owner: -
--

ALTER SEQUENCE did.domain_domain_id_seq OWNED BY did.domain.domain_id;


--
-- Name: domain_tokens; Type: TABLE; Schema: did; Owner: -
--

CREATE TABLE did.domain_tokens (
    domain_id integer NOT NULL,
    domain_name character varying(255) DEFAULT ''::character varying NOT NULL,
    access_token character varying(255) DEFAULT ''::character varying NOT NULL,
    refresh_token character varying(255) DEFAULT ''::character varying NOT NULL,
    refresh_token_expiry character varying(255) DEFAULT ''::character varying NOT NULL,
    access_token_expiry character varying(255) DEFAULT ''::character varying NOT NULL
);


--
-- Name: domain_tokens_domain_id_seq; Type: SEQUENCE; Schema: did; Owner: -
--

CREATE SEQUENCE did.domain_tokens_domain_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: domain_tokens_domain_id_seq; Type: SEQUENCE OWNED BY; Schema: did; Owner: -
--

ALTER SEQUENCE did.domain_tokens_domain_id_seq OWNED BY did.domain_tokens.domain_id;


--
-- Name: domains; Type: TABLE; Schema: did; Owner: -
--

CREATE TABLE did.domains (
    id integer NOT NULL,
    organization_name character varying(255) NOT NULL,
    did_method character varying(10) DEFAULT NULL::character varying
);


--
-- Name: domains_id_seq; Type: SEQUENCE; Schema: did; Owner: -
--

CREATE SEQUENCE did.domains_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: domains_id_seq; Type: SEQUENCE OWNED BY; Schema: did; Owner: -
--

ALTER SEQUENCE did.domains_id_seq OWNED BY did.domains.id;


--
-- Name: endpoint_auth_logs; Type: TABLE; Schema: did; Owner: -
--

CREATE TABLE did.endpoint_auth_logs (
    id integer NOT NULL,
    org_id integer,
    tenant_id integer,
    src_ip character varying(45),
    dest_ip character varying(45),
    user_name character varying(255),
    service character varying(255),
    login_status character varying(45),
    message character varying(255),
    count integer,
    created_at bigint DEFAULT EXTRACT(epoch FROM now()),
    component character varying(45),
    host_name character varying(255)
);


--
-- Name: endpoint_auth_logs_id_seq; Type: SEQUENCE; Schema: did; Owner: -
--

CREATE SEQUENCE did.endpoint_auth_logs_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: endpoint_auth_logs_id_seq; Type: SEQUENCE OWNED BY; Schema: did; Owner: -
--

ALTER SEQUENCE did.endpoint_auth_logs_id_seq OWNED BY did.endpoint_auth_logs.id;


--
-- Name: endpoint_group_mapping; Type: TABLE; Schema: did; Owner: -
--

CREATE TABLE did.endpoint_group_mapping (
    id integer NOT NULL,
    org_id integer NOT NULL,
    tenant_id integer NOT NULL,
    endpoint_name character varying(255) NOT NULL,
    ip_address character varying(255) NOT NULL,
    group_name character varying(255) NOT NULL
);


--
-- Name: endpoint_group_mapping_id_seq; Type: SEQUENCE; Schema: did; Owner: -
--

CREATE SEQUENCE did.endpoint_group_mapping_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: endpoint_group_mapping_id_seq; Type: SEQUENCE OWNED BY; Schema: did; Owner: -
--

ALTER SEQUENCE did.endpoint_group_mapping_id_seq OWNED BY did.endpoint_group_mapping.id;


--
-- Name: endpoint_groups; Type: TABLE; Schema: did; Owner: -
--

CREATE TABLE did.endpoint_groups (
    id bigint NOT NULL,
    group_name character varying(255)
);


--
-- Name: endpoint_groups_id_seq; Type: SEQUENCE; Schema: did; Owner: -
--

CREATE SEQUENCE did.endpoint_groups_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: endpoint_groups_id_seq; Type: SEQUENCE OWNED BY; Schema: did; Owner: -
--

ALTER SEQUENCE did.endpoint_groups_id_seq OWNED BY did.endpoint_groups.id;


--
-- Name: endpoint_rules; Type: TABLE; Schema: did; Owner: -
--

CREATE TABLE did.endpoint_rules (
    id integer NOT NULL,
    rule_name character varying,
    source_ip character varying,
    destination_ip character varying,
    status character varying,
    created_at character varying DEFAULT CURRENT_TIMESTAMP,
    username character varying,
    service character varying,
    has_permission boolean DEFAULT false NOT NULL,
    endpoint_auth_status character varying,
    protocols character varying DEFAULT 'SSH'::character varying
);


--
-- Name: endpoint_rules_conditions; Type: TABLE; Schema: did; Owner: -
--

CREATE TABLE did.endpoint_rules_conditions (
    id integer NOT NULL,
    rule_name character varying,
    rule_conditions character varying,
    rule_permission character varying,
    created_at character varying,
    endpoint_name character varying,
    status character varying DEFAULT 'Active'::character varying
);


--
-- Name: endpoint_rules_conditions_id_seq; Type: SEQUENCE; Schema: did; Owner: -
--

CREATE SEQUENCE did.endpoint_rules_conditions_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: endpoint_rules_conditions_id_seq; Type: SEQUENCE OWNED BY; Schema: did; Owner: -
--

ALTER SEQUENCE did.endpoint_rules_conditions_id_seq OWNED BY did.endpoint_rules_conditions.id;


--
-- Name: endpoint_rules_id_seq; Type: SEQUENCE; Schema: did; Owner: -
--

CREATE SEQUENCE did.endpoint_rules_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: endpoint_rules_id_seq; Type: SEQUENCE OWNED BY; Schema: did; Owner: -
--

ALTER SEQUENCE did.endpoint_rules_id_seq OWNED BY did.endpoint_rules.id;


--
-- Name: endpoint_rules_permission; Type: TABLE; Schema: did; Owner: -
--

CREATE TABLE did.endpoint_rules_permission (
    id integer NOT NULL,
    rule_id character varying,
    endpoint_permission_type character varying,
    endpoint_permission_value character varying,
    created_at character varying DEFAULT CURRENT_TIMESTAMP
);


--
-- Name: endpoint_rules_permission_id_seq; Type: SEQUENCE; Schema: did; Owner: -
--

CREATE SEQUENCE did.endpoint_rules_permission_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: endpoint_rules_permission_id_seq; Type: SEQUENCE OWNED BY; Schema: did; Owner: -
--

ALTER SEQUENCE did.endpoint_rules_permission_id_seq OWNED BY did.endpoint_rules_permission.id;


--
-- Name: entra_config; Type: TABLE; Schema: did; Owner: -
--

CREATE TABLE did.entra_config (
    org_id integer NOT NULL,
    client_id text NOT NULL,
    client_secret text NOT NULL,
    last_synced_at timestamp with time zone,
    entra_tenant_id text NOT NULL,
    tenant_id integer,
    id integer NOT NULL
);


--
-- Name: entra_config_id_seq; Type: SEQUENCE; Schema: did; Owner: -
--

CREATE SEQUENCE did.entra_config_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: entra_config_id_seq; Type: SEQUENCE OWNED BY; Schema: did; Owner: -
--

ALTER SEQUENCE did.entra_config_id_seq OWNED BY did.entra_config.id;


--
-- Name: epm_group_machine_mapping; Type: TABLE; Schema: did; Owner: -
--

CREATE TABLE did.epm_group_machine_mapping (
    group_id integer NOT NULL,
    machine_id bigint NOT NULL,
    group_name character varying(255) DEFAULT ''::character varying NOT NULL
);


--
-- Name: epm_machines; Type: TABLE; Schema: did; Owner: -
--

CREATE TABLE did.epm_machines (
    machine_id integer NOT NULL,
    machine_key text NOT NULL,
    public_ip_address character varying(512) NOT NULL,
    auth_type character varying(255) NOT NULL,
    private_ip_address character varying(255) NOT NULL,
    os_id text NOT NULL,
    status character varying(255) DEFAULT ''::character varying NOT NULL,
    hostname character varying(255) DEFAULT ''::character varying NOT NULL,
    ip_address character varying(255) DEFAULT ''::character varying NOT NULL,
    localuser character varying(255) DEFAULT ''::character varying NOT NULL,
    password_policy_id integer DEFAULT 0,
    auth_code character varying(512) DEFAULT ''::character varying NOT NULL,
    jump_server_id integer DEFAULT 0,
    domain_id integer NOT NULL,
    vnc_password character varying(255) DEFAULT ''::character varying NOT NULL,
    factors character varying(512),
    status_guacd boolean,
    status_services boolean,
    instance_id bigint DEFAULT 0 NOT NULL,
    last_active character varying(255) DEFAULT '1696919403'::character varying NOT NULL,
    created_at integer DEFAULT (EXTRACT(epoch FROM now()))::integer,
    is_jumpserver boolean DEFAULT false,
    uuid character varying(255),
    epm_id integer,
    epm_public_ip_address character varying,
    epm_hostname character varying,
    auto_populate boolean DEFAULT false,
    machine_type character varying(255) DEFAULT 'endpoint'::character varying,
    description character varying(255),
    fqdn character varying(255)
);


--
-- Name: epm_machines_activity; Type: TABLE; Schema: did; Owner: -
--

CREATE TABLE did.epm_machines_activity (
    id integer NOT NULL,
    epm_user_id integer NOT NULL,
    machine_id bigint DEFAULT '0'::bigint NOT NULL,
    session_recorded_time character varying(255) DEFAULT ''::character varying NOT NULL,
    session_record character varying(255) DEFAULT ''::character varying NOT NULL
);


--
-- Name: epm_machines_activity_id_seq; Type: SEQUENCE; Schema: did; Owner: -
--

CREATE SEQUENCE did.epm_machines_activity_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: epm_machines_activity_id_seq; Type: SEQUENCE OWNED BY; Schema: did; Owner: -
--

ALTER SEQUENCE did.epm_machines_activity_id_seq OWNED BY did.epm_machines_activity.id;


--
-- Name: epm_machines_machine_id_seq; Type: SEQUENCE; Schema: did; Owner: -
--

CREATE SEQUENCE did.epm_machines_machine_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: epm_machines_machine_id_seq; Type: SEQUENCE OWNED BY; Schema: did; Owner: -
--

ALTER SEQUENCE did.epm_machines_machine_id_seq OWNED BY did.epm_machines.machine_id;


--
-- Name: epm_machines_password_mapping; Type: TABLE; Schema: did; Owner: -
--

CREATE TABLE did.epm_machines_password_mapping (
    machine_id bigint DEFAULT '0'::bigint,
    policy_id integer DEFAULT 0
);


--
-- Name: epm_machines_users_mapping; Type: TABLE; Schema: did; Owner: -
--

CREATE TABLE did.epm_machines_users_mapping (
    user_id integer NOT NULL,
    machine_id bigint NOT NULL,
    instanceid character varying(255) DEFAULT '0'::character varying NOT NULL
);


--
-- Name: epm_server_group; Type: TABLE; Schema: did; Owner: -
--

CREATE TABLE did.epm_server_group (
    id integer NOT NULL,
    epm_server_group_machine_id character varying(255) DEFAULT ''::character varying NOT NULL,
    epm_server_group_machine_name character varying(255) DEFAULT ''::character varying NOT NULL,
    factors character varying(512),
    auth_type character varying(512),
    domain_id integer
);


--
-- Name: epm_server_group_id_seq; Type: SEQUENCE; Schema: did; Owner: -
--

CREATE SEQUENCE did.epm_server_group_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: epm_server_group_id_seq; Type: SEQUENCE OWNED BY; Schema: did; Owner: -
--

ALTER SEQUENCE did.epm_server_group_id_seq OWNED BY did.epm_server_group.id;


--
-- Name: epm_server_group_mapping; Type: TABLE; Schema: did; Owner: -
--

CREATE TABLE did.epm_server_group_mapping (
    id integer NOT NULL,
    epm_server_group_id integer NOT NULL,
    machine_id bigint NOT NULL,
    server_group_id integer DEFAULT 0 NOT NULL
);


--
-- Name: epm_server_group_mapping_id_seq; Type: SEQUENCE; Schema: did; Owner: -
--

CREATE SEQUENCE did.epm_server_group_mapping_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: epm_server_group_mapping_id_seq; Type: SEQUENCE OWNED BY; Schema: did; Owner: -
--

ALTER SEQUENCE did.epm_server_group_mapping_id_seq OWNED BY did.epm_server_group_mapping.id;


--
-- Name: epm_users; Type: TABLE; Schema: did; Owner: -
--

CREATE TABLE did.epm_users (
    id integer NOT NULL,
    epm_user_name character varying(255) DEFAULT ''::character varying NOT NULL,
    status character varying(255) DEFAULT ''::character varying NOT NULL,
    user_source character varying(255) DEFAULT ''::character varying NOT NULL,
    sync_method character varying(255) DEFAULT ''::character varying NOT NULL,
    user_type character varying(255) DEFAULT ''::character varying NOT NULL,
    password_managed character varying(255) DEFAULT ''::character varying NOT NULL,
    credential_type character varying(255) DEFAULT ''::character varying NOT NULL,
    ttl_user integer DEFAULT 0 NOT NULL,
    ttl_password integer DEFAULT 0 NOT NULL,
    home_dir character varying(255) DEFAULT ''::character varying NOT NULL,
    privileged_user smallint DEFAULT '0'::smallint NOT NULL,
    auth_method character varying(255) DEFAULT ''::character varying NOT NULL,
    custom_mapping character varying(255) DEFAULT ''::character varying NOT NULL,
    domain_id integer DEFAULT 0 NOT NULL,
    epm_user_password character varying(255) DEFAULT ''::character varying NOT NULL,
    sshkey character varying(5000) DEFAULT ''::character varying NOT NULL,
    assign smallint DEFAULT '0'::smallint NOT NULL,
    servername character varying(255) DEFAULT ''::character varying NOT NULL,
    servergroupname character varying(255) DEFAULT ''::character varying NOT NULL,
    authnullusername character varying(255) DEFAULT ''::character varying NOT NULL,
    authnullusergroup character varying(255) DEFAULT ''::character varying NOT NULL,
    motp character varying(255) DEFAULT ''::character varying NOT NULL,
    did character varying(255) DEFAULT ''::character varying NOT NULL,
    escalated_date date,
    credential_expiry character varying(255) DEFAULT ''::character varying NOT NULL,
    assignment_time_limit character varying(255) DEFAULT ''::character varying NOT NULL,
    access_credential boolean DEFAULT false NOT NULL,
    created_at integer DEFAULT (EXTRACT(epoch FROM now()))::integer,
    epm_machine_id integer,
    epm_machine_hostname character varying,
    epm_machine_public_ip_address character varying,
    epm_machine_uuid character varying,
    is_system_admin boolean DEFAULT false
);


--
-- Name: epm_users_buffer; Type: TABLE; Schema: did; Owner: -
--

CREATE TABLE did.epm_users_buffer (
    id integer NOT NULL,
    epm_user_name character varying(255) DEFAULT ''::character varying NOT NULL,
    instance_id integer DEFAULT 0,
    domain_id integer DEFAULT 0 NOT NULL
);


--
-- Name: epm_users_buffer_id_seq; Type: SEQUENCE; Schema: did; Owner: -
--

CREATE SEQUENCE did.epm_users_buffer_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: epm_users_buffer_id_seq; Type: SEQUENCE OWNED BY; Schema: did; Owner: -
--

ALTER SEQUENCE did.epm_users_buffer_id_seq OWNED BY did.epm_users_buffer.id;


--
-- Name: epm_users_cred_management; Type: TABLE; Schema: did; Owner: -
--

CREATE TABLE did.epm_users_cred_management (
    id integer NOT NULL,
    epm_user_id integer DEFAULT 0,
    encrypted_password character varying(255) DEFAULT ''::character varying NOT NULL,
    ssh_key character varying(255) DEFAULT ''::character varying NOT NULL,
    decentralized_id character varying(255) DEFAULT ''::character varying NOT NULL
);


--
-- Name: epm_users_cred_management_id_seq; Type: SEQUENCE; Schema: did; Owner: -
--

CREATE SEQUENCE did.epm_users_cred_management_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: epm_users_cred_management_id_seq; Type: SEQUENCE OWNED BY; Schema: did; Owner: -
--

ALTER SEQUENCE did.epm_users_cred_management_id_seq OWNED BY did.epm_users_cred_management.id;


--
-- Name: epm_users_group_mapping; Type: TABLE; Schema: did; Owner: -
--

CREATE TABLE did.epm_users_group_mapping (
    group_id integer NOT NULL,
    epm_user_id integer NOT NULL
);


--
-- Name: epm_users_id_seq; Type: SEQUENCE; Schema: did; Owner: -
--

CREATE SEQUENCE did.epm_users_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: epm_users_id_seq; Type: SEQUENCE OWNED BY; Schema: did; Owner: -
--

ALTER SEQUENCE did.epm_users_id_seq OWNED BY did.epm_users.id;


--
-- Name: escalate_privilege; Type: TABLE; Schema: did; Owner: -
--

CREATE TABLE did.escalate_privilege (
    id integer NOT NULL,
    active_directory_user character varying(255) DEFAULT ''::character varying NOT NULL,
    active_directory_id integer DEFAULT 0 NOT NULL,
    epm_user_id integer DEFAULT 0,
    privileged_user boolean DEFAULT false,
    credential_expiry character varying DEFAULT '0'::character varying,
    escalation_time_limit integer DEFAULT 0,
    did_credential_expiry integer DEFAULT 0,
    wallet_id integer DEFAULT 0,
    assignment_time_limit integer DEFAULT 0
);


--
-- Name: escalate_privilege_id_seq; Type: SEQUENCE; Schema: did; Owner: -
--

CREATE SEQUENCE did.escalate_privilege_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: escalate_privilege_id_seq; Type: SEQUENCE OWNED BY; Schema: did; Owner: -
--

ALTER SEQUENCE did.escalate_privilege_id_seq OWNED BY did.escalate_privilege.id;


--
-- Name: ethereum_address; Type: TABLE; Schema: did; Owner: -
--

CREATE TABLE did.ethereum_address (
    id integer NOT NULL,
    cid character varying(255) NOT NULL,
    chain_address character varying(255) NOT NULL,
    date character varying(255) NOT NULL,
    hour character varying NOT NULL,
    merkle_hash character varying(255) NOT NULL,
    user_email character varying(255) NOT NULL,
    generated_hour integer,
    "time" character varying(255),
    domain_id character varying DEFAULT '7'::character varying
);


--
-- Name: ethereum_address_id_seq; Type: SEQUENCE; Schema: did; Owner: -
--

CREATE SEQUENCE did.ethereum_address_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: ethereum_address_id_seq; Type: SEQUENCE OWNED BY; Schema: did; Owner: -
--

ALTER SEQUENCE did.ethereum_address_id_seq OWNED BY did.ethereum_address.id;


--
-- Name: field_mapping; Type: TABLE; Schema: did; Owner: -
--

CREATE TABLE did.field_mapping (
    mapping_id integer NOT NULL,
    app_id integer NOT NULL,
    source_fn character varying(255) NOT NULL,
    target_fn character varying(255) NOT NULL
);


--
-- Name: field_mapping_mapping_id_seq; Type: SEQUENCE; Schema: did; Owner: -
--

CREATE SEQUENCE did.field_mapping_mapping_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: field_mapping_mapping_id_seq; Type: SEQUENCE OWNED BY; Schema: did; Owner: -
--

ALTER SEQUENCE did.field_mapping_mapping_id_seq OWNED BY did.field_mapping.mapping_id;


--
-- Name: identity_group_relations; Type: TABLE; Schema: did; Owner: -
--

CREATE TABLE did.identity_group_relations (
    id bigint NOT NULL,
    workload_identity_id integer NOT NULL,
    identity_group_id integer NOT NULL
);


--
-- Name: identity_group_relations_id_seq; Type: SEQUENCE; Schema: did; Owner: -
--

CREATE SEQUENCE did.identity_group_relations_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: identity_group_relations_id_seq; Type: SEQUENCE OWNED BY; Schema: did; Owner: -
--

ALTER SEQUENCE did.identity_group_relations_id_seq OWNED BY did.identity_group_relations.id;


--
-- Name: import_jobs; Type: TABLE; Schema: did; Owner: -
--

CREATE TABLE did.import_jobs (
    job_id integer NOT NULL,
    job_name character varying(255) NOT NULL,
    selected_group character varying(255) NOT NULL,
    status character varying(255) NOT NULL,
    created_at time(0) without time zone DEFAULT NULL::time without time zone
);


--
-- Name: import_jobs_job_id_seq; Type: SEQUENCE; Schema: did; Owner: -
--

CREATE SEQUENCE did.import_jobs_job_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: import_jobs_job_id_seq; Type: SEQUENCE OWNED BY; Schema: did; Owner: -
--

ALTER SEQUENCE did.import_jobs_job_id_seq OWNED BY did.import_jobs.job_id;


--
-- Name: issuer_credential_schema; Type: TABLE; Schema: did; Owner: -
--

CREATE TABLE did.issuer_credential_schema (
    id integer NOT NULL,
    domain_id integer NOT NULL,
    issuer_did character varying(64) NOT NULL,
    schema_id character varying(36) NOT NULL,
    schema_name character varying(255) NOT NULL,
    status character varying(20) NOT NULL,
    created_at time(0) without time zone NOT NULL,
    updated_at time(0) without time zone NOT NULL
);


--
-- Name: issuer_credential_schema_id_seq; Type: SEQUENCE; Schema: did; Owner: -
--

CREATE SEQUENCE did.issuer_credential_schema_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: issuer_credential_schema_id_seq; Type: SEQUENCE OWNED BY; Schema: did; Owner: -
--

ALTER SEQUENCE did.issuer_credential_schema_id_seq OWNED BY did.issuer_credential_schema.id;


--
-- Name: issuer_credentials; Type: TABLE; Schema: did; Owner: -
--

CREATE TABLE did.issuer_credentials (
    id integer NOT NULL,
    domain_id integer NOT NULL,
    issuer_id integer NOT NULL,
    schema_id integer NOT NULL,
    credential_id character varying(255) NOT NULL,
    credential_name character varying(255) NOT NULL,
    status character varying(64) NOT NULL,
    expirationdate character varying(45) NOT NULL,
    created_at timestamp(0) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at timestamp(0) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


--
-- Name: issuer_credentials_id_seq; Type: SEQUENCE; Schema: did; Owner: -
--

CREATE SEQUENCE did.issuer_credentials_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: issuer_credentials_id_seq; Type: SEQUENCE OWNED BY; Schema: did; Owner: -
--

ALTER SEQUENCE did.issuer_credentials_id_seq OWNED BY did.issuer_credentials.id;


--
-- Name: issuer_dids; Type: TABLE; Schema: did; Owner: -
--

CREATE TABLE did.issuer_dids (
    id integer NOT NULL,
    domain_id integer NOT NULL,
    did text NOT NULL,
    private_key character varying(128) NOT NULL,
    created_at timestamp(0) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at timestamp(0) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    issuer_name character varying(45) NOT NULL,
    description character varying(45) NOT NULL,
    status character varying(20) DEFAULT 'ACTIVE'::character varying NOT NULL,
    is_default boolean DEFAULT false
);


--
-- Name: issuer_dids_id_seq; Type: SEQUENCE; Schema: did; Owner: -
--

CREATE SEQUENCE did.issuer_dids_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: issuer_dids_id_seq; Type: SEQUENCE OWNED BY; Schema: did; Owner: -
--

ALTER SEQUENCE did.issuer_dids_id_seq OWNED BY did.issuer_dids.id;


--
-- Name: jobs; Type: TABLE; Schema: did; Owner: -
--

CREATE TABLE did.jobs (
    id integer NOT NULL,
    domain_id bigint NOT NULL,
    job_type character varying(255) DEFAULT ''::character varying NOT NULL,
    file_path character varying(255) DEFAULT ''::character varying NOT NULL,
    status character varying(255) DEFAULT 'QUEUED'::character varying NOT NULL,
    created_at timestamp(0) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    file_name character varying(255) DEFAULT ''::character varying NOT NULL,
    issuer_id integer NOT NULL
);


--
-- Name: jobs_id_seq; Type: SEQUENCE; Schema: did; Owner: -
--

CREATE SEQUENCE did.jobs_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: jobs_id_seq; Type: SEQUENCE OWNED BY; Schema: did; Owner: -
--

ALTER SEQUENCE did.jobs_id_seq OWNED BY did.jobs.id;


--
-- Name: jump_server; Type: TABLE; Schema: did; Owner: -
--

CREATE TABLE did.jump_server (
    id integer NOT NULL,
    server_id character varying(50) DEFAULT ''::character varying NOT NULL,
    public_ip_address character varying(50) DEFAULT ''::character varying NOT NULL,
    region character varying(255) DEFAULT ''::character varying NOT NULL,
    status character varying(20) NOT NULL,
    domain_id integer NOT NULL,
    server_name character varying(255) NOT NULL,
    is_default boolean DEFAULT false,
    private_ip character varying(16),
    connect_by integer DEFAULT 0
);


--
-- Name: jump_server_connection_endpoints; Type: TABLE; Schema: did; Owner: -
--

CREATE TABLE did.jump_server_connection_endpoints (
    jump_server_connection_id integer NOT NULL,
    instance_id integer NOT NULL
);


--
-- Name: jump_server_domains; Type: TABLE; Schema: did; Owner: -
--

CREATE TABLE did.jump_server_domains (
    jump_server_id integer NOT NULL,
    domain_id integer NOT NULL
);


--
-- Name: jump_server_endpoint_jobs; Type: TABLE; Schema: did; Owner: -
--

CREATE TABLE did.jump_server_endpoint_jobs (
    id integer NOT NULL,
    jump_server_id integer NOT NULL,
    epm_machine_id integer NOT NULL,
    status character varying(20) DEFAULT 'QUEUED'::character varying NOT NULL,
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


--
-- Name: jump_server_endpoint_jobs_id_seq; Type: SEQUENCE; Schema: did; Owner: -
--

CREATE SEQUENCE did.jump_server_endpoint_jobs_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: jump_server_endpoint_jobs_id_seq; Type: SEQUENCE OWNED BY; Schema: did; Owner: -
--

ALTER SEQUENCE did.jump_server_endpoint_jobs_id_seq OWNED BY did.jump_server_endpoint_jobs.id;


--
-- Name: jump_server_endpoints; Type: TABLE; Schema: did; Owner: -
--

CREATE TABLE did.jump_server_endpoints (
    jump_server_id integer NOT NULL,
    epm_machine_id integer NOT NULL
);


--
-- Name: jump_server_epm_users; Type: TABLE; Schema: did; Owner: -
--

CREATE TABLE did.jump_server_epm_users (
    jump_server_id integer NOT NULL,
    epm_user_id integer NOT NULL
);


--
-- Name: jump_server_id_seq; Type: SEQUENCE; Schema: did; Owner: -
--

CREATE SEQUENCE did.jump_server_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: jump_server_id_seq; Type: SEQUENCE OWNED BY; Schema: did; Owner: -
--

ALTER SEQUENCE did.jump_server_id_seq OWNED BY did.jump_server.id;


--
-- Name: jump_server_recordings; Type: TABLE; Schema: did; Owner: -
--

CREATE TABLE did.jump_server_recordings (
    id integer NOT NULL,
    jump_server_connection_id integer DEFAULT 0 NOT NULL,
    recording_url character varying(1024) DEFAULT ''::character varying NOT NULL,
    recording_mime_type character varying(255) DEFAULT ''::character varying NOT NULL,
    session_recording_time character varying(255) NOT NULL,
    username character varying(512) NOT NULL,
    recording_length character varying(512) DEFAULT '00'::character varying NOT NULL,
    endpoint character varying(512) DEFAULT '00'::character varying NOT NULL,
    user_id bigint,
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


--
-- Name: jump_server_recordings_id_seq; Type: SEQUENCE; Schema: did; Owner: -
--

CREATE SEQUENCE did.jump_server_recordings_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: jump_server_recordings_id_seq; Type: SEQUENCE OWNED BY; Schema: did; Owner: -
--

ALTER SEQUENCE did.jump_server_recordings_id_seq OWNED BY did.jump_server_recordings.id;


--
-- Name: jump_servers_connections; Type: TABLE; Schema: did; Owner: -
--

CREATE TABLE did.jump_servers_connections (
    id integer NOT NULL,
    jump_server_id integer DEFAULT 0 NOT NULL,
    epm_user_id integer DEFAULT 0 NOT NULL,
    protocol character varying(50) DEFAULT ''::character varying NOT NULL,
    port integer DEFAULT 0 NOT NULL,
    hashed_password character varying(255) NOT NULL,
    user_id bigint,
    machine_id integer,
    status character varying(32),
    expire_at timestamp without time zone
);


--
-- Name: jump_servers_connections_id_seq; Type: SEQUENCE; Schema: did; Owner: -
--

CREATE SEQUENCE did.jump_servers_connections_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: jump_servers_connections_id_seq; Type: SEQUENCE OWNED BY; Schema: did; Owner: -
--

ALTER SEQUENCE did.jump_servers_connections_id_seq OWNED BY did.jump_servers_connections.id;


--
-- Name: linux_commands; Type: TABLE; Schema: did; Owner: -
--

CREATE TABLE did.linux_commands (
    id integer NOT NULL,
    linux_command character varying
);


--
-- Name: linux_commands_id_seq; Type: SEQUENCE; Schema: did; Owner: -
--

CREATE SEQUENCE did.linux_commands_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: linux_commands_id_seq; Type: SEQUENCE OWNED BY; Schema: did; Owner: -
--

ALTER SEQUENCE did.linux_commands_id_seq OWNED BY did.linux_commands.id;


--
-- Name: log_entries; Type: TABLE; Schema: did; Owner: -
--

CREATE TABLE did.log_entries (
    id integer NOT NULL,
    time_created character varying(255) NOT NULL,
    message character varying(255),
    endpoint_id character varying(255),
    event_id integer,
    provider_name character varying(255)
);


--
-- Name: log_entries_id_seq; Type: SEQUENCE; Schema: did; Owner: -
--

CREATE SEQUENCE did.log_entries_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: log_entries_id_seq; Type: SEQUENCE OWNED BY; Schema: did; Owner: -
--

ALTER SEQUENCE did.log_entries_id_seq OWNED BY did.log_entries.id;


--
-- Name: log_output_elasticsearch; Type: TABLE; Schema: did; Owner: -
--

CREATE TABLE did.log_output_elasticsearch (
    id integer NOT NULL,
    tenant_id integer NOT NULL,
    output_name character varying(255) NOT NULL,
    host character varying(255) NOT NULL,
    port integer DEFAULT 9200 NOT NULL,
    log_type character varying(255),
    index_name character varying(255) NOT NULL,
    http_user character varying(255),
    http_passwd character varying(255),
    tls boolean DEFAULT true,
    tls_verify boolean DEFAULT true
);


--
-- Name: log_output_elasticsearch_id_seq; Type: SEQUENCE; Schema: did; Owner: -
--

CREATE SEQUENCE did.log_output_elasticsearch_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: log_output_elasticsearch_id_seq; Type: SEQUENCE OWNED BY; Schema: did; Owner: -
--

ALTER SEQUENCE did.log_output_elasticsearch_id_seq OWNED BY did.log_output_elasticsearch.id;


--
-- Name: log_output_http; Type: TABLE; Schema: did; Owner: -
--

CREATE TABLE did.log_output_http (
    id integer NOT NULL,
    host character varying(255) NOT NULL,
    port integer DEFAULT 443,
    uri character varying(255) DEFAULT '/'::character varying,
    http_method character varying(10) DEFAULT 'POST'::character varying,
    content_type character varying(100) DEFAULT 'application/json'::character varying,
    custom_headers character varying,
    use_tls boolean DEFAULT true,
    tls_verify boolean DEFAULT true,
    json_date_key character varying(50) DEFAULT 'date'::character varying,
    json_date_format character varying(50) DEFAULT 'iso8601'::character varying,
    match_pattern character varying(255) DEFAULT '*'::character varying,
    retry_limit integer DEFAULT 5,
    retry_delay_sec integer DEFAULT 10,
    log_type character varying,
    tenant_id integer
);


--
-- Name: log_output_http_id_seq; Type: SEQUENCE; Schema: did; Owner: -
--

CREATE SEQUENCE did.log_output_http_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: log_output_http_id_seq; Type: SEQUENCE OWNED BY; Schema: did; Owner: -
--

ALTER SEQUENCE did.log_output_http_id_seq OWNED BY did.log_output_http.id;


--
-- Name: log_output_splunk; Type: TABLE; Schema: did; Owner: -
--

CREATE TABLE did.log_output_splunk (
    id integer NOT NULL,
    tenant_id integer NOT NULL,
    output_name character varying(255) NOT NULL,
    host character varying(255) NOT NULL,
    password character varying(255),
    auth_token character varying(255),
    http_username character varying(255),
    http_password character varying(255),
    port integer NOT NULL,
    logtype character varying(255)
);


--
-- Name: log_output_splunk_id_seq; Type: SEQUENCE; Schema: did; Owner: -
--

CREATE SEQUENCE did.log_output_splunk_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: log_output_splunk_id_seq; Type: SEQUENCE OWNED BY; Schema: did; Owner: -
--

ALTER SEQUENCE did.log_output_splunk_id_seq OWNED BY did.log_output_splunk.id;


--
-- Name: log_output_syslog; Type: TABLE; Schema: did; Owner: -
--

CREATE TABLE did.log_output_syslog (
    id integer NOT NULL,
    host character varying(255) NOT NULL,
    port integer DEFAULT 514,
    mode character varying(10) DEFAULT 'tcp'::character varying NOT NULL,
    syslog_format character varying(20) DEFAULT 'rfc3164'::character varying,
    message_key character varying(50) DEFAULT 'message'::character varying,
    tls_verify boolean DEFAULT true,
    match_pattern character varying(255) DEFAULT '*'::character varying,
    workers integer DEFAULT 1,
    retry_limit integer DEFAULT 5,
    retry_delay_sec integer DEFAULT 10,
    log_type character varying,
    tenant_id integer
);


--
-- Name: log_output_syslog_id_seq; Type: SEQUENCE; Schema: did; Owner: -
--

CREATE SEQUENCE did.log_output_syslog_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: log_output_syslog_id_seq; Type: SEQUENCE OWNED BY; Schema: did; Owner: -
--

ALTER SEQUENCE did.log_output_syslog_id_seq OWNED BY did.log_output_syslog.id;


--
-- Name: master_attribute_list; Type: TABLE; Schema: did; Owner: -
--

CREATE TABLE did.master_attribute_list (
    id integer NOT NULL,
    attribute_type_id integer,
    attribute_name character varying(255),
    parent_id character varying(512),
    attribute_label character varying(255),
    is_collected integer
);


--
-- Name: master_attribute_list_id_seq; Type: SEQUENCE; Schema: did; Owner: -
--

CREATE SEQUENCE did.master_attribute_list_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: master_attribute_list_id_seq; Type: SEQUENCE OWNED BY; Schema: did; Owner: -
--

ALTER SEQUENCE did.master_attribute_list_id_seq OWNED BY did.master_attribute_list.id;


--
-- Name: merkle_hash; Type: TABLE; Schema: did; Owner: -
--

CREATE TABLE did.merkle_hash (
    id integer NOT NULL,
    ldap_user character varying(255),
    local_user character varying(255),
    transaction_id character varying(255),
    merkle_hash character varying(64),
    cid character varying(255),
    merkle_status character varying(20),
    created_at character varying(255),
    generated_hour integer,
    "time" character varying(255),
    domain_id character varying DEFAULT '7'::character varying
);


--
-- Name: merkle_hash_id_seq; Type: SEQUENCE; Schema: did; Owner: -
--

CREATE SEQUENCE did.merkle_hash_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: merkle_hash_id_seq; Type: SEQUENCE OWNED BY; Schema: did; Owner: -
--

ALTER SEQUENCE did.merkle_hash_id_seq OWNED BY did.merkle_hash.id;


--
-- Name: mfa_config; Type: TABLE; Schema: did; Owner: -
--

CREATE TABLE did.mfa_config (
    id integer NOT NULL,
    tenant_id integer,
    name character varying(255),
    description character varying(255),
    status character varying(16),
    factor_type character varying(32),
    is_default boolean DEFAULT false
);


--
-- Name: mfa_config_id_seq; Type: SEQUENCE; Schema: did; Owner: -
--

CREATE SEQUENCE did.mfa_config_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: mfa_config_id_seq; Type: SEQUENCE OWNED BY; Schema: did; Owner: -
--

ALTER SEQUENCE did.mfa_config_id_seq OWNED BY did.mfa_config.id;


--
-- Name: mfa_methods; Type: TABLE; Schema: did; Owner: -
--

CREATE TABLE did.mfa_methods (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    client_id text NOT NULL,
    method_type character varying(20) NOT NULL,
    method_data jsonb,
    enabled boolean DEFAULT false,
    verified boolean DEFAULT false,
    backup_codes text[],
    enrolled_at timestamp with time zone,
    last_used_at timestamp with time zone,
    expires_at timestamp with time zone,
    created_at timestamp with time zone DEFAULT now(),
    updated_at timestamp with time zone DEFAULT now(),
    user_id integer
);


--
-- Name: network_devices; Type: TABLE; Schema: did; Owner: -
--

CREATE TABLE did.network_devices (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    device_type character varying NOT NULL,
    name character varying NOT NULL,
    device_id character varying NOT NULL,
    ip_address character varying NOT NULL,
    org_id integer NOT NULL,
    tenant_id integer NOT NULL,
    event_type character varying DEFAULT 'radius_auth'::character varying NOT NULL,
    nas_identifier character varying DEFAULT ''::character varying NOT NULL,
    client_ip character varying DEFAULT ''::character varying NOT NULL,
    nas_port integer NOT NULL,
    nas_port_type character varying NOT NULL,
    nas_port_id character varying(20) NOT NULL,
    created_at timestamp without time zone DEFAULT now()
);


--
-- Name: object_classes; Type: TABLE; Schema: did; Owner: -
--

CREATE TABLE did.object_classes (
    id integer NOT NULL,
    class_name character varying(255) NOT NULL
);


--
-- Name: object_classes_id_seq; Type: SEQUENCE; Schema: did; Owner: -
--

CREATE SEQUENCE did.object_classes_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: object_classes_id_seq; Type: SEQUENCE OWNED BY; Schema: did; Owner: -
--

ALTER SEQUENCE did.object_classes_id_seq OWNED BY did.object_classes.id;


--
-- Name: okta_configuration; Type: TABLE; Schema: did; Owner: -
--

CREATE TABLE did.okta_configuration (
    id integer NOT NULL,
    api character varying,
    token character varying,
    domain_id integer,
    status character varying(50) DEFAULT 'Active'::character varying
);


--
-- Name: oktalog_entries; Type: TABLE; Schema: did; Owner: -
--

CREATE TABLE did.oktalog_entries (
    id integer NOT NULL,
    "timestamp" character varying,
    source_ip character varying,
    user_id character varying,
    user_name character varying,
    browser character varying,
    operating_system character varying,
    city character varying,
    country character varying,
    authentication_result character varying
);


--
-- Name: oktalog_entries_id_seq; Type: SEQUENCE; Schema: did; Owner: -
--

CREATE SEQUENCE did.oktalog_entries_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: oktalog_entries_id_seq; Type: SEQUENCE OWNED BY; Schema: did; Owner: -
--

ALTER SEQUENCE did.oktalog_entries_id_seq OWNED BY did.oktalog_entries.id;


--
-- Name: org_unit; Type: TABLE; Schema: did; Owner: -
--

CREATE TABLE did.org_unit (
    org_unit_id integer NOT NULL,
    org_unit_name character varying(255) NOT NULL
);


--
-- Name: org_unit_org_unit_id_seq; Type: SEQUENCE; Schema: did; Owner: -
--

CREATE SEQUENCE did.org_unit_org_unit_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: org_unit_org_unit_id_seq; Type: SEQUENCE OWNED BY; Schema: did; Owner: -
--

ALTER SEQUENCE did.org_unit_org_unit_id_seq OWNED BY did.org_unit.org_unit_id;


--
-- Name: organizations; Type: TABLE; Schema: did; Owner: -
--

CREATE TABLE did.organizations (
    id bigint NOT NULL,
    organization_name text,
    admin_email text,
    site_url text,
    created_at timestamp with time zone,
    updated_at timestamp with time zone,
    status text,
    authentication_method text,
    database_status character varying,
    database_name character varying
);


--
-- Name: organizations_id_seq; Type: SEQUENCE; Schema: did; Owner: -
--

CREATE SEQUENCE did.organizations_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: organizations_id_seq; Type: SEQUENCE OWNED BY; Schema: did; Owner: -
--

ALTER SEQUENCE did.organizations_id_seq OWNED BY did.organizations.id;


--
-- Name: os_info; Type: TABLE; Schema: did; Owner: -
--

CREATE TABLE did.os_info (
    os_id integer NOT NULL,
    os_name character varying(255) NOT NULL
);


--
-- Name: os_info_os_id_seq; Type: SEQUENCE; Schema: did; Owner: -
--

CREATE SEQUENCE did.os_info_os_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: os_info_os_id_seq; Type: SEQUENCE OWNED BY; Schema: did; Owner: -
--

ALTER SEQUENCE did.os_info_os_id_seq OWNED BY did.os_info.os_id;


--
-- Name: password_policy; Type: TABLE; Schema: did; Owner: -
--

CREATE TABLE did.password_policy (
    policy_id integer NOT NULL,
    policy_name character varying(255) NOT NULL,
    rules_min_length character varying(255) DEFAULT ''::character varying NOT NULL,
    rules_max_length character varying(255) DEFAULT ''::character varying NOT NULL,
    rules_first_character character varying(255) DEFAULT ''::character varying NOT NULL,
    rules_allow_all_upperlower character varying(255) DEFAULT ''::character varying NOT NULL,
    rules_allow_all_special character varying(255) DEFAULT ''::character varying NOT NULL,
    rules_how_many_numeric character varying(255) DEFAULT ''::character varying NOT NULL
);


--
-- Name: password_policy_policy_id_seq; Type: SEQUENCE; Schema: did; Owner: -
--

CREATE SEQUENCE did.password_policy_policy_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: password_policy_policy_id_seq; Type: SEQUENCE OWNED BY; Schema: did; Owner: -
--

ALTER SEQUENCE did.password_policy_policy_id_seq OWNED BY did.password_policy.policy_id;


--
-- Name: permissions; Type: TABLE; Schema: did; Owner: -
--

CREATE TABLE did.permissions (
    id integer NOT NULL,
    permission character varying(255),
    permission_type integer,
    resource_type_id integer
);


--
-- Name: pgina_logs; Type: TABLE; Schema: did; Owner: -
--

CREATE TABLE did.pgina_logs (
    id integer NOT NULL,
    org_id integer,
    tenant_id integer,
    user_name character varying(255),
    domain_name character varying(255),
    group_name character varying(255),
    host_name character varying(255),
    log_description text,
    source_ip character varying(45),
    destination_ip character varying(45),
    component character varying(255),
    status character varying(45),
    created_at bigint DEFAULT EXTRACT(epoch FROM now()),
    sub_component character varying(255)
);


--
-- Name: pgina_logs_id_seq; Type: SEQUENCE; Schema: did; Owner: -
--

CREATE SEQUENCE did.pgina_logs_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: pgina_logs_id_seq; Type: SEQUENCE OWNED BY; Schema: did; Owner: -
--

ALTER SEQUENCE did.pgina_logs_id_seq OWNED BY did.pgina_logs.id;


--
-- Name: platform_ad_user_mapping; Type: TABLE; Schema: did; Owner: -
--

CREATE TABLE did.platform_ad_user_mapping (
    user_id integer NOT NULL,
    wallet_id integer NOT NULL,
    ad_user_id integer NOT NULL,
    epm_user_id integer NOT NULL,
    service_account_id integer NOT NULL,
    credential_id integer NOT NULL,
    credential_schema_id integer NOT NULL,
    issuer_id integer NOT NULL,
    status character varying(50),
    policy_id integer NOT NULL,
    tenant_id integer NOT NULL,
    ou_id integer NOT NULL,
    verifier_id integer NOT NULL,
    endpoint_id integer NOT NULL,
    user_type character varying(256) NOT NULL
);


--
-- Name: platform_ad_user_mapping_user_id_seq; Type: SEQUENCE; Schema: did; Owner: -
--

CREATE SEQUENCE did.platform_ad_user_mapping_user_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: platform_ad_user_mapping_user_id_seq; Type: SEQUENCE OWNED BY; Schema: did; Owner: -
--

ALTER SEQUENCE did.platform_ad_user_mapping_user_id_seq OWNED BY did.platform_ad_user_mapping.user_id;


--
-- Name: policy_credential_mapping; Type: TABLE; Schema: did; Owner: -
--

CREATE TABLE did.policy_credential_mapping (
    policy_id uuid NOT NULL,
    credential_id integer NOT NULL,
    id integer NOT NULL
);


--
-- Name: policy_credential_mapping_id_seq; Type: SEQUENCE; Schema: did; Owner: -
--

CREATE SEQUENCE did.policy_credential_mapping_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: policy_credential_mapping_id_seq; Type: SEQUENCE OWNED BY; Schema: did; Owner: -
--

ALTER SEQUENCE did.policy_credential_mapping_id_seq OWNED BY did.policy_credential_mapping.id;


--
-- Name: presentation_request_submission_queue; Type: TABLE; Schema: did; Owner: -
--

CREATE TABLE did.presentation_request_submission_queue (
    id integer NOT NULL,
    wallet_id integer NOT NULL,
    presentation_request_bytes text,
    status character varying(20) DEFAULT 'RAISED'::character varying NOT NULL,
    created_at timestamp(0) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at timestamp(0) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    verifier_id integer DEFAULT 1 NOT NULL,
    defination_id integer DEFAULT 1 NOT NULL,
    holder_did text,
    presentation_request_json text,
    verifier_did text,
    acknowledged smallint DEFAULT '0'::smallint NOT NULL,
    pr_type character varying,
    user_wallet_ip character varying(50)
);


--
-- Name: presentation_request_submission_queue_id_seq; Type: SEQUENCE; Schema: did; Owner: -
--

CREATE SEQUENCE did.presentation_request_submission_queue_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: presentation_request_submission_queue_id_seq; Type: SEQUENCE OWNED BY; Schema: did; Owner: -
--

ALTER SEQUENCE did.presentation_request_submission_queue_id_seq OWNED BY did.presentation_request_submission_queue.id;


--
-- Name: presentation_response_submission_queue; Type: TABLE; Schema: did; Owner: -
--

CREATE TABLE did.presentation_response_submission_queue (
    id integer NOT NULL,
    wallet_id integer NOT NULL,
    presentation_request_submission_id integer NOT NULL,
    presentation_response_bytes text NOT NULL,
    status character(10) NOT NULL,
    created_at timestamp(0) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    holder_did text,
    user_wallet_ip character varying(50)
);


--
-- Name: presentation_response_submission_queue_id_seq; Type: SEQUENCE; Schema: did; Owner: -
--

CREATE SEQUENCE did.presentation_response_submission_queue_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: presentation_response_submission_queue_id_seq; Type: SEQUENCE OWNED BY; Schema: did; Owner: -
--

ALTER SEQUENCE did.presentation_response_submission_queue_id_seq OWNED BY did.presentation_response_submission_queue.id;


--
-- Name: rules; Type: TABLE; Schema: did; Owner: -
--

CREATE TABLE did.rules (
    id integer NOT NULL,
    rule_name character varying,
    status character varying,
    created_at timestamp without time zone,
    updated_at timestamp without time zone,
    created_by character varying(256)
);


--
-- Name: rules_condition; Type: TABLE; Schema: did; Owner: -
--

CREATE TABLE did.rules_condition (
    id integer NOT NULL,
    rule_id integer NOT NULL,
    attribute character varying,
    operator character varying,
    value character varying
);


--
-- Name: rules_condition_id_seq; Type: SEQUENCE; Schema: did; Owner: -
--

CREATE SEQUENCE did.rules_condition_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: rules_condition_id_seq; Type: SEQUENCE OWNED BY; Schema: did; Owner: -
--

ALTER SEQUENCE did.rules_condition_id_seq OWNED BY did.rules_condition.id;


--
-- Name: rules_id_seq; Type: SEQUENCE; Schema: did; Owner: -
--

CREATE SEQUENCE did.rules_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: rules_id_seq; Type: SEQUENCE OWNED BY; Schema: did; Owner: -
--

ALTER SEQUENCE did.rules_id_seq OWNED BY did.rules.id;


--
-- Name: segment_attribute_values; Type: TABLE; Schema: did; Owner: -
--

CREATE TABLE did.segment_attribute_values (
    id integer NOT NULL,
    segment_attribute_id integer,
    attribute_value character varying(255)
);


--
-- Name: segment_attribute_values_id_seq; Type: SEQUENCE; Schema: did; Owner: -
--

CREATE SEQUENCE did.segment_attribute_values_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: segment_attribute_values_id_seq; Type: SEQUENCE OWNED BY; Schema: did; Owner: -
--

ALTER SEQUENCE did.segment_attribute_values_id_seq OWNED BY did.segment_attribute_values.id;


--
-- Name: segment_attributes; Type: TABLE; Schema: did; Owner: -
--

CREATE TABLE did.segment_attributes (
    id integer NOT NULL,
    segment_id integer,
    attribute_name character varying(255),
    attribute_datatype character varying(50),
    attribute_match_pattern character varying(255),
    attribute_value_occurrence integer,
    attribute_is_must boolean,
    attribute_is_optional boolean
);


--
-- Name: segment_attributes_id_seq; Type: SEQUENCE; Schema: did; Owner: -
--

CREATE SEQUENCE did.segment_attributes_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: segment_attributes_id_seq; Type: SEQUENCE OWNED BY; Schema: did; Owner: -
--

ALTER SEQUENCE did.segment_attributes_id_seq OWNED BY did.segment_attributes.id;


--
-- Name: segments; Type: TABLE; Schema: did; Owner: -
--

CREATE TABLE did.segments (
    id integer NOT NULL,
    segments_name character varying(255),
    status character varying(512),
    created_at timestamp without time zone,
    updated_at timestamp without time zone,
    segments_type character varying(512),
    bu character varying(512),
    is_dynamic character varying(512),
    app_or_endpoint character varying(512)
);


--
-- Name: segments_id_seq; Type: SEQUENCE; Schema: did; Owner: -
--

CREATE SEQUENCE did.segments_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: segments_id_seq; Type: SEQUENCE OWNED BY; Schema: did; Owner: -
--

ALTER SEQUENCE did.segments_id_seq OWNED BY did.segments.id;


--
-- Name: service_account_credential_mapping; Type: TABLE; Schema: did; Owner: -
--

CREATE TABLE did.service_account_credential_mapping (
    id integer NOT NULL,
    source_endpoint_id integer NOT NULL,
    destination_endpoint_id integer NOT NULL,
    destination_epmuser_id integer NOT NULL,
    credential_id integer NOT NULL,
    user_source character varying(255) NOT NULL,
    status character varying(50) NOT NULL,
    user_id integer,
    eth_address character varying,
    created_at character varying,
    updated_at character varying,
    created_hour character varying,
    eth_status character varying,
    org_id integer,
    tenant_id integer,
    issuer_id integer,
    pr_submission character varying DEFAULT 'offline'::character varying NOT NULL,
    user_type character varying
);


--
-- Name: service_account_credential_mapping_id_seq; Type: SEQUENCE; Schema: did; Owner: -
--

CREATE SEQUENCE did.service_account_credential_mapping_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: service_account_credential_mapping_id_seq; Type: SEQUENCE OWNED BY; Schema: did; Owner: -
--

ALTER SEQUENCE did.service_account_credential_mapping_id_seq OWNED BY did.service_account_credential_mapping.id;


--
-- Name: service_account_delegations; Type: TABLE; Schema: did; Owner: -
--

CREATE TABLE did.service_account_delegations (
    id integer NOT NULL,
    user_id integer NOT NULL,
    wallet_id integer NOT NULL,
    token text,
    issuer_id integer
);


--
-- Name: service_account_delegations_id_seq; Type: SEQUENCE; Schema: did; Owner: -
--

CREATE SEQUENCE did.service_account_delegations_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: service_account_delegations_id_seq; Type: SEQUENCE OWNED BY; Schema: did; Owner: -
--

ALTER SEQUENCE did.service_account_delegations_id_seq OWNED BY did.service_account_delegations.id;


--
-- Name: service_accounts; Type: TABLE; Schema: did; Owner: -
--

CREATE TABLE did.service_accounts (
    id bigint NOT NULL,
    domain_id integer NOT NULL,
    username character varying(255) NOT NULL,
    status character varying(255) DEFAULT 'active'::character varying NOT NULL,
    description text
);


--
-- Name: service_accounts_endpoints; Type: TABLE; Schema: did; Owner: -
--

CREATE TABLE did.service_accounts_endpoints (
    id bigint NOT NULL,
    access boolean,
    source_type character varying(100),
    destination_type character varying(100),
    service_account_id bigint NOT NULL,
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    created_by integer,
    wallet_id bigint NOT NULL
);


--
-- Name: service_accounts_endpoints_id_seq; Type: SEQUENCE; Schema: did; Owner: -
--

CREATE SEQUENCE did.service_accounts_endpoints_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: service_accounts_endpoints_id_seq; Type: SEQUENCE OWNED BY; Schema: did; Owner: -
--

ALTER SEQUENCE did.service_accounts_endpoints_id_seq OWNED BY did.service_accounts_endpoints.id;


--
-- Name: service_accounts_id_seq; Type: SEQUENCE; Schema: did; Owner: -
--

CREATE SEQUENCE did.service_accounts_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: service_accounts_id_seq; Type: SEQUENCE OWNED BY; Schema: did; Owner: -
--

ALTER SEQUENCE did.service_accounts_id_seq OWNED BY did.service_accounts.id;


--
-- Name: sid_histories; Type: TABLE; Schema: did; Owner: -
--

CREATE TABLE did.sid_histories (
    sid character varying(255) NOT NULL,
    user_id integer NOT NULL
);


--
-- Name: source_endpoint; Type: TABLE; Schema: did; Owner: -
--

CREATE TABLE did.source_endpoint (
    id bigint NOT NULL,
    service_account_endpoints_id integer NOT NULL,
    endpoint_id integer NOT NULL
);


--
-- Name: source_endpoint_group; Type: TABLE; Schema: did; Owner: -
--

CREATE TABLE did.source_endpoint_group (
    id bigint NOT NULL,
    service_account_endpoints_id integer NOT NULL,
    endpoint_group_id integer NOT NULL
);


--
-- Name: source_endpoint_group_id_seq; Type: SEQUENCE; Schema: did; Owner: -
--

CREATE SEQUENCE did.source_endpoint_group_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: source_endpoint_group_id_seq; Type: SEQUENCE OWNED BY; Schema: did; Owner: -
--

ALTER SEQUENCE did.source_endpoint_group_id_seq OWNED BY did.source_endpoint_group.id;


--
-- Name: source_endpoint_id_seq; Type: SEQUENCE; Schema: did; Owner: -
--

CREATE SEQUENCE did.source_endpoint_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: source_endpoint_id_seq; Type: SEQUENCE OWNED BY; Schema: did; Owner: -
--

ALTER SEQUENCE did.source_endpoint_id_seq OWNED BY did.source_endpoint.id;


--
-- Name: sudoers_permission; Type: TABLE; Schema: did; Owner: -
--

CREATE TABLE did.sudoers_permission (
    alias character varying(512),
    sudoers_user character varying(512),
    sudoers_host character varying(512),
    command character varying(512),
    hostname character varying,
    id integer NOT NULL
);


--
-- Name: sudoers_permission_id_seq; Type: SEQUENCE; Schema: did; Owner: -
--

CREATE SEQUENCE did.sudoers_permission_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: sudoers_permission_id_seq; Type: SEQUENCE OWNED BY; Schema: did; Owner: -
--

ALTER SEQUENCE did.sudoers_permission_id_seq OWNED BY did.sudoers_permission.id;


--
-- Name: system_log_entries; Type: TABLE; Schema: did; Owner: -
--

CREATE TABLE did.system_log_entries (
    id integer NOT NULL,
    time_created character varying(255) NOT NULL,
    message character varying(255),
    endpoint_id character varying(255),
    event_id integer,
    provider_name character varying(255)
);


--
-- Name: system_log_entries_id_seq; Type: SEQUENCE; Schema: did; Owner: -
--

CREATE SEQUENCE did.system_log_entries_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: system_log_entries_id_seq; Type: SEQUENCE OWNED BY; Schema: did; Owner: -
--

ALTER SEQUENCE did.system_log_entries_id_seq OWNED BY did.system_log_entries.id;


--
-- Name: tenant_mfa_config; Type: TABLE; Schema: did; Owner: -
--

CREATE TABLE did.tenant_mfa_config (
    tenant_id character varying(255),
    factor_id integer DEFAULT '-1'::integer,
    factor_order integer DEFAULT '-1'::integer,
    status character varying(16) DEFAULT 'Active'::character varying,
    factor_type character varying(32)
);


--
-- Name: tenant_setup; Type: TABLE; Schema: did; Owner: -
--

CREATE TABLE did.tenant_setup (
    id integer NOT NULL,
    tenant_id character varying(255) NOT NULL,
    setup_name character varying NOT NULL,
    setup_status character varying(255) NOT NULL,
    parent_id integer,
    tenant_status character varying
);


--
-- Name: tenant_setup_id_seq; Type: SEQUENCE; Schema: did; Owner: -
--

CREATE SEQUENCE did.tenant_setup_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: tenant_setup_id_seq; Type: SEQUENCE OWNED BY; Schema: did; Owner: -
--

ALTER SEQUENCE did.tenant_setup_id_seq OWNED BY did.tenant_setup.id;


--
-- Name: tenant_vault_config; Type: TABLE; Schema: did; Owner: -
--

CREATE TABLE did.tenant_vault_config (
    id integer NOT NULL,
    tenant_id character varying(512),
    vault_type character varying(512),
    root_token character varying(1024),
    port character varying(524),
    ip_address character varying(524)
);


--
-- Name: tenant_vault_config_id_seq; Type: SEQUENCE; Schema: did; Owner: -
--

CREATE SEQUENCE did.tenant_vault_config_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: tenant_vault_config_id_seq; Type: SEQUENCE OWNED BY; Schema: did; Owner: -
--

ALTER SEQUENCE did.tenant_vault_config_id_seq OWNED BY did.tenant_vault_config.id;


--
-- Name: tenants; Type: TABLE; Schema: did; Owner: -
--

CREATE TABLE did.tenants (
    id bigint NOT NULL,
    tenant_name text,
    admin_email text,
    site_url text,
    created_at timestamp with time zone,
    updated_at timestamp with time zone,
    organization_id bigint,
    status text,
    authentication_method character varying,
    platform_mfa integer,
    mfa_devices integer,
    authentication_policy integer,
    sso_mfa integer,
    entity_authentication integer,
    connection_mode integer,
    credential_store integer,
    credential_share_mode integer,
    credential_mode integer DEFAULT 0,
    vault_flag character varying,
    sso_mfa_end_user integer DEFAULT 0,
    end_user_mfa_cache integer DEFAULT 0 NOT NULL,
    admin_mfa_cache integer DEFAULT 0 NOT NULL,
    default_issuer character varying,
    is_dit_enabled character varying,
    time_zone character varying,
    log_output_name character varying,
    image_url character varying(100),
    session_recording_key character varying(100),
    session_recording_secret character varying(100),
    session_recording_region character varying(100),
    bucket_name character varying(255),
    disable_root_access boolean DEFAULT true
);


--
-- Name: tenants_id_seq; Type: SEQUENCE; Schema: did; Owner: -
--

CREATE SEQUENCE did.tenants_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: tenants_id_seq; Type: SEQUENCE OWNED BY; Schema: did; Owner: -
--

ALTER SEQUENCE did.tenants_id_seq OWNED BY did.tenants.id;


--
-- Name: transactions; Type: TABLE; Schema: did; Owner: -
--

CREATE TABLE did.transactions (
    id integer NOT NULL,
    cid character varying(512) NOT NULL,
    chain_address character varying(512),
    transaction_type character varying(512) NOT NULL,
    ldap_user character varying(512) NOT NULL,
    local_user character varying(512) NOT NULL,
    resource_type character varying(512) NOT NULL,
    resource_ip character varying(512) NOT NULL,
    user_ip character varying(512) NOT NULL,
    date_time character varying(512) NOT NULL,
    transaction_status character varying(512) NOT NULL,
    merkle_hash character varying(512) NOT NULL,
    merkle_status character varying DEFAULT 'NEW'::character varying NOT NULL,
    domain_id character varying DEFAULT '1'::character varying,
    transaction_message character varying(512),
    generated_hour integer,
    "time" character varying(255)
);


--
-- Name: transactions_id_seq; Type: SEQUENCE; Schema: did; Owner: -
--

CREATE SEQUENCE did.transactions_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: transactions_id_seq; Type: SEQUENCE OWNED BY; Schema: did; Owner: -
--

ALTER SEQUENCE did.transactions_id_seq OWNED BY did.transactions.id;


--
-- Name: trusted_attributes; Type: TABLE; Schema: did; Owner: -
--

CREATE TABLE did.trusted_attributes (
    id integer NOT NULL,
    user_name character varying,
    trusted_device character varying(512),
    trusted_network character varying(255),
    trusted_city character varying(512),
    trusted_state character varying(512),
    trusted_country character varying(512),
    trusted_region character varying,
    last_updated timestamp without time zone
);


--
-- Name: trusted_attributes_id_seq; Type: SEQUENCE; Schema: did; Owner: -
--

CREATE SEQUENCE did.trusted_attributes_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: trusted_attributes_id_seq; Type: SEQUENCE OWNED BY; Schema: did; Owner: -
--

ALTER SEQUENCE did.trusted_attributes_id_seq OWNED BY did.trusted_attributes.id;


--
-- Name: user_access_url; Type: TABLE; Schema: did; Owner: -
--

CREATE TABLE did.user_access_url (
    user_role_id integer,
    url character varying(1024)
);


--
-- Name: user_ad_groups; Type: TABLE; Schema: did; Owner: -
--

CREATE TABLE did.user_ad_groups (
    user_id integer NOT NULL,
    group_id bigint NOT NULL
);


--
-- Name: user_app; Type: TABLE; Schema: did; Owner: -
--

CREATE TABLE did.user_app (
    user_app_id integer NOT NULL,
    user_id integer NOT NULL,
    app_id integer NOT NULL
);


--
-- Name: user_app_user_app_id_seq; Type: SEQUENCE; Schema: did; Owner: -
--

CREATE SEQUENCE did.user_app_user_app_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: user_app_user_app_id_seq; Type: SEQUENCE OWNED BY; Schema: did; Owner: -
--

ALTER SEQUENCE did.user_app_user_app_id_seq OWNED BY did.user_app.user_app_id;


--
-- Name: user_auth_stats_count; Type: TABLE; Schema: did; Owner: -
--

CREATE TABLE did.user_auth_stats_count (
    id integer NOT NULL,
    username character varying,
    groupname character varying,
    identity_type character varying,
    identity character varying,
    auth_status character varying,
    auth_count integer,
    last_updated_time timestamp without time zone
);


--
-- Name: user_auth_stats_count_id_seq; Type: SEQUENCE; Schema: did; Owner: -
--

CREATE SEQUENCE did.user_auth_stats_count_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: user_auth_stats_count_id_seq; Type: SEQUENCE OWNED BY; Schema: did; Owner: -
--

ALTER SEQUENCE did.user_auth_stats_count_id_seq OWNED BY did.user_auth_stats_count.id;


--
-- Name: user_business_categories; Type: TABLE; Schema: did; Owner: -
--

CREATE TABLE did.user_business_categories (
    user_id integer NOT NULL,
    business_category_id bigint NOT NULL
);


--
-- Name: user_credential_mapping; Type: TABLE; Schema: did; Owner: -
--

CREATE TABLE did.user_credential_mapping (
    id integer NOT NULL,
    epm_user_id integer NOT NULL,
    credential_id integer NOT NULL,
    user_source character varying(255) DEFAULT NULL::character varying NOT NULL,
    status character varying(20) DEFAULT 'ACTIVE'::character varying NOT NULL
);


--
-- Name: user_credential_mapping_id_seq; Type: SEQUENCE; Schema: did; Owner: -
--

CREATE SEQUENCE did.user_credential_mapping_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: user_credential_mapping_id_seq; Type: SEQUENCE OWNED BY; Schema: did; Owner: -
--

ALTER SEQUENCE did.user_credential_mapping_id_seq OWNED BY did.user_credential_mapping.id;


--
-- Name: user_creds; Type: TABLE; Schema: did; Owner: -
--

CREATE TABLE did.user_creds (
    id integer NOT NULL,
    user_id integer NOT NULL,
    pub_key text NOT NULL,
    created_at timestamp(0) without time zone DEFAULT CURRENT_TIMESTAMP
);


--
-- Name: user_creds_id_seq; Type: SEQUENCE; Schema: did; Owner: -
--

CREATE SEQUENCE did.user_creds_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: user_creds_id_seq; Type: SEQUENCE OWNED BY; Schema: did; Owner: -
--

ALTER SEQUENCE did.user_creds_id_seq OWNED BY did.user_creds.id;


--
-- Name: user_group; Type: TABLE; Schema: did; Owner: -
--

CREATE TABLE did.user_group (
    group_id integer NOT NULL,
    group_name character varying(255) NOT NULL,
    roles character varying(255) DEFAULT ''::character varying NOT NULL,
    otp_method character varying(255) DEFAULT ''::character varying NOT NULL,
    metadata character varying(255) DEFAULT ''::character varying NOT NULL,
    domain_id character varying(255) DEFAULT ''::character varying NOT NULL,
    base_dn character varying(255) DEFAULT ''::character varying NOT NULL,
    cn character varying(255) DEFAULT ''::character varying NOT NULL,
    ou character varying(255) DEFAULT ''::character varying NOT NULL,
    fieldmappings character varying(255) DEFAULT ''::character varying NOT NULL
);


--
-- Name: user_group_group_id_seq; Type: SEQUENCE; Schema: did; Owner: -
--

CREATE SEQUENCE did.user_group_group_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: user_group_group_id_seq; Type: SEQUENCE OWNED BY; Schema: did; Owner: -
--

ALTER SEQUENCE did.user_group_group_id_seq OWNED BY did.user_group.group_id;


--
-- Name: user_group_mapping; Type: TABLE; Schema: did; Owner: -
--

CREATE TABLE did.user_group_mapping (
    id integer NOT NULL,
    group_id integer NOT NULL,
    user_id integer NOT NULL
);


--
-- Name: user_group_mapping_id_seq; Type: SEQUENCE; Schema: did; Owner: -
--

CREATE SEQUENCE did.user_group_mapping_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: user_group_mapping_id_seq; Type: SEQUENCE OWNED BY; Schema: did; Owner: -
--

ALTER SEQUENCE did.user_group_mapping_id_seq OWNED BY did.user_group_mapping.id;


--
-- Name: user_mfa_config; Type: TABLE; Schema: did; Owner: -
--

CREATE TABLE did.user_mfa_config (
    user_id integer NOT NULL,
    tenant_id integer NOT NULL,
    org_id integer NOT NULL,
    app_id integer NOT NULL,
    mfa_type integer NOT NULL,
    mfa_detail text,
    status character varying(20) DEFAULT 'ACTIVE'::character varying NOT NULL,
    created_at timestamp without time zone DEFAULT now(),
    updated_at timestamp without time zone DEFAULT now()
);


--
-- Name: user_object_classes; Type: TABLE; Schema: did; Owner: -
--

CREATE TABLE did.user_object_classes (
    object_class_id bigint NOT NULL,
    user_id integer NOT NULL
);


--
-- Name: user_privileges; Type: TABLE; Schema: did; Owner: -
--

CREATE TABLE did.user_privileges (
    id integer NOT NULL,
    userid character varying(512) NOT NULL,
    resource_name character varying(512) NOT NULL,
    resource_type character varying(512) NOT NULL,
    status_code character varying(50) NOT NULL,
    approved_by character varying(512),
    created_at timestamp without time zone DEFAULT now(),
    updated_at timestamp without time zone,
    resource_path character varying(512),
    endpoints character varying(512),
    operations character varying(512) NOT NULL,
    user_roles_permission_id integer NOT NULL
);


--
-- Name: user_privileges_id_seq; Type: SEQUENCE; Schema: did; Owner: -
--

CREATE SEQUENCE did.user_privileges_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: user_privileges_id_seq; Type: SEQUENCE OWNED BY; Schema: did; Owner: -
--

ALTER SEQUENCE did.user_privileges_id_seq OWNED BY did.user_privileges.id;


--
-- Name: user_privileges_user_roles_permission_id_seq; Type: SEQUENCE; Schema: did; Owner: -
--

CREATE SEQUENCE did.user_privileges_user_roles_permission_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: user_privileges_user_roles_permission_id_seq; Type: SEQUENCE OWNED BY; Schema: did; Owner: -
--

ALTER SEQUENCE did.user_privileges_user_roles_permission_id_seq OWNED BY did.user_privileges.user_roles_permission_id;


--
-- Name: user_roles_permission; Type: TABLE; Schema: did; Owner: -
--

CREATE TABLE did.user_roles_permission (
    id integer NOT NULL,
    role character varying(255) DEFAULT ''::character varying(1) NOT NULL,
    permissions character varying(255) DEFAULT ''::character varying(1) NOT NULL
);


--
-- Name: user_roles_permission_id_seq; Type: SEQUENCE; Schema: did; Owner: -
--

CREATE SEQUENCE did.user_roles_permission_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: user_roles_permission_id_seq; Type: SEQUENCE OWNED BY; Schema: did; Owner: -
--

ALTER SEQUENCE did.user_roles_permission_id_seq OWNED BY did.user_roles_permission.id;


--
-- Name: user_segment_permission; Type: TABLE; Schema: did; Owner: -
--

CREATE TABLE did.user_segment_permission (
    id integer NOT NULL,
    user_id integer,
    segment_id integer,
    permission_id integer,
    permission_type integer,
    status character varying(50) DEFAULT 'Active'::character varying
);


--
-- Name: user_verifiable_credentials; Type: TABLE; Schema: did; Owner: -
--

CREATE TABLE did.user_verifiable_credentials (
    id integer NOT NULL,
    domain_id integer NOT NULL,
    issuer_did character varying(64) NOT NULL,
    holder_did character varying(64) NOT NULL,
    vc_id character varying(64) DEFAULT NULL::character varying,
    status character varying(45) NOT NULL,
    user_id integer NOT NULL,
    created_at timestamp(0) without time zone DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp(0) without time zone DEFAULT CURRENT_TIMESTAMP
);


--
-- Name: user_verifiable_credentials_id_seq; Type: SEQUENCE; Schema: did; Owner: -
--

CREATE SEQUENCE did.user_verifiable_credentials_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: user_verifiable_credentials_id_seq; Type: SEQUENCE OWNED BY; Schema: did; Owner: -
--

ALTER SEQUENCE did.user_verifiable_credentials_id_seq OWNED BY did.user_verifiable_credentials.id;


--
-- Name: user_wallet_credentials; Type: TABLE; Schema: did; Owner: -
--

CREATE TABLE did.user_wallet_credentials (
    id integer NOT NULL,
    wallet_id integer NOT NULL,
    user_id integer NOT NULL,
    credential_id integer NOT NULL,
    acknowledgement character varying(10) DEFAULT 'ASSIGNED'::character varying NOT NULL
);


--
-- Name: user_wallet_credentials_id_seq; Type: SEQUENCE; Schema: did; Owner: -
--

CREATE SEQUENCE did.user_wallet_credentials_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: user_wallet_credentials_id_seq; Type: SEQUENCE OWNED BY; Schema: did; Owner: -
--

ALTER SEQUENCE did.user_wallet_credentials_id_seq OWNED BY did.user_wallet_credentials.id;


--
-- Name: user_wallets; Type: TABLE; Schema: did; Owner: -
--

CREATE TABLE did.user_wallets (
    id integer NOT NULL,
    domain_id integer NOT NULL,
    wallet_url character varying(64) NOT NULL,
    user_id integer NOT NULL,
    status character varying(64) NOT NULL,
    wallet_key character varying(45) NOT NULL,
    created_at timestamp(0) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at timestamp(0) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    registered_country character varying,
    registered_state character varying,
    registered_city character varying,
    device_id character varying,
    coord character varying,
    biometric_protected boolean,
    device_os character varying,
    network character varying(255)
);


--
-- Name: user_wallets_id_seq; Type: SEQUENCE; Schema: did; Owner: -
--

CREATE SEQUENCE did.user_wallets_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: user_wallets_id_seq; Type: SEQUENCE OWNED BY; Schema: did; Owner: -
--

ALTER SEQUENCE did.user_wallets_id_seq OWNED BY did.user_wallets.id;


--
-- Name: users; Type: TABLE; Schema: did; Owner: -
--

CREATE TABLE did.users (
    user_id integer NOT NULL,
    email_address character varying(255) DEFAULT ''::character varying NOT NULL,
    phone_number character varying(255) DEFAULT ''::character varying NOT NULL,
    city character varying(255) DEFAULT ''::character varying NOT NULL,
    country character varying(255) DEFAULT ''::character varying NOT NULL,
    industry character varying(255) DEFAULT ''::character varying NOT NULL,
    organization character varying(255) DEFAULT ''::character varying NOT NULL,
    company_headcount character varying(255) DEFAULT ''::character varying NOT NULL,
    firstname character varying(255) DEFAULT ''::character varying NOT NULL,
    lastname character varying(255) DEFAULT ''::character varying NOT NULL,
    address character varying(255) DEFAULT ''::character varying NOT NULL,
    user_password character varying(255) DEFAULT ''::character varying NOT NULL,
    domain_id character varying,
    status character varying(255) DEFAULT ''::character varying NOT NULL,
    otp_method character varying(255) DEFAULT ''::character varying NOT NULL,
    metadata character varying(255) DEFAULT ''::character varying NOT NULL,
    dn character varying(255) DEFAULT ''::character varying NOT NULL,
    user_role_id smallint DEFAULT '0'::smallint NOT NULL,
    logon_name character varying(255) DEFAULT ''::character varying NOT NULL,
    org_id integer,
    first_login character varying(255),
    created_at integer DEFAULT (EXTRACT(epoch FROM now()))::integer
);


--
-- Name: users_dids; Type: TABLE; Schema: did; Owner: -
--

CREATE TABLE did.users_dids (
    id integer NOT NULL,
    user_id integer NOT NULL,
    did character varying(64) NOT NULL,
    private_key character varying(128) NOT NULL,
    issuer_did character varying(64) NOT NULL,
    created_at timestamp(0) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at timestamp(0) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    domain_id integer NOT NULL,
    description character varying(45) NOT NULL,
    status character varying(20) DEFAULT 'ACTIVE'::character varying NOT NULL,
    did_name character varying(45) NOT NULL
);


--
-- Name: users_dids_id_seq; Type: SEQUENCE; Schema: did; Owner: -
--

CREATE SEQUENCE did.users_dids_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: users_dids_id_seq; Type: SEQUENCE OWNED BY; Schema: did; Owner: -
--

ALTER SEQUENCE did.users_dids_id_seq OWNED BY did.users_dids.id;


--
-- Name: users_user_id_seq; Type: SEQUENCE; Schema: did; Owner: -
--

CREATE SEQUENCE did.users_user_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: users_user_id_seq; Type: SEQUENCE OWNED BY; Schema: did; Owner: -
--

ALTER SEQUENCE did.users_user_id_seq OWNED BY did.users.user_id;


--
-- Name: verifiable_credentials; Type: TABLE; Schema: did; Owner: -
--

CREATE TABLE did.verifiable_credentials (
    id integer NOT NULL,
    domain_id integer NOT NULL,
    issuer_id integer NOT NULL,
    credential_id character varying(255) NOT NULL,
    status character varying(15) DEFAULT 'INACTIVE'::character varying NOT NULL,
    created_at timestamp(0) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at timestamp(0) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


--
-- Name: verifiable_credentials_id_seq; Type: SEQUENCE; Schema: did; Owner: -
--

CREATE SEQUENCE did.verifiable_credentials_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: verifiable_credentials_id_seq; Type: SEQUENCE OWNED BY; Schema: did; Owner: -
--

ALTER SEQUENCE did.verifiable_credentials_id_seq OWNED BY did.verifiable_credentials.id;


--
-- Name: verifier_dids; Type: TABLE; Schema: did; Owner: -
--

CREATE TABLE did.verifier_dids (
    id integer NOT NULL,
    did character varying(64) NOT NULL,
    domain_id integer NOT NULL,
    issuer_id integer NOT NULL,
    private_key character varying(128) DEFAULT NULL::character varying
);


--
-- Name: verifier_dids_id_seq; Type: SEQUENCE; Schema: did; Owner: -
--

CREATE SEQUENCE did.verifier_dids_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: verifier_dids_id_seq; Type: SEQUENCE OWNED BY; Schema: did; Owner: -
--

ALTER SEQUENCE did.verifier_dids_id_seq OWNED BY did.verifier_dids.id;


--
-- Name: wallet_user_ad_mapping; Type: TABLE; Schema: did; Owner: -
--

CREATE TABLE did.wallet_user_ad_mapping (
    ad_id integer NOT NULL,
    wallet_user_id integer NOT NULL,
    tenant_id integer NOT NULL,
    ad_domain_id integer NOT NULL
);


--
-- Name: wallet_user_ad_mapping_ad_id_seq; Type: SEQUENCE; Schema: did; Owner: -
--

CREATE SEQUENCE did.wallet_user_ad_mapping_ad_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: wallet_user_ad_mapping_ad_id_seq; Type: SEQUENCE OWNED BY; Schema: did; Owner: -
--

ALTER SEQUENCE did.wallet_user_ad_mapping_ad_id_seq OWNED BY did.wallet_user_ad_mapping.ad_id;


--
-- Name: workload_identities; Type: TABLE; Schema: did; Owner: -
--

CREATE TABLE did.workload_identities (
    id bigint NOT NULL,
    domain_id integer NOT NULL,
    name character varying(255) NOT NULL,
    type character varying(255) NOT NULL,
    created_by character varying(255) NOT NULL
);


--
-- Name: workload_identities_id_seq; Type: SEQUENCE; Schema: did; Owner: -
--

CREATE SEQUENCE did.workload_identities_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: workload_identities_id_seq; Type: SEQUENCE OWNED BY; Schema: did; Owner: -
--

ALTER SEQUENCE did.workload_identities_id_seq OWNED BY did.workload_identities.id;


--
-- Name: workload_identity_groups; Type: TABLE; Schema: did; Owner: -
--

CREATE TABLE did.workload_identity_groups (
    id bigint NOT NULL,
    domain_id integer NOT NULL,
    name character varying(255) NOT NULL
);


--
-- Name: workload_identity_groups_id_seq; Type: SEQUENCE; Schema: did; Owner: -
--

CREATE SEQUENCE did.workload_identity_groups_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: workload_identity_groups_id_seq; Type: SEQUENCE OWNED BY; Schema: did; Owner: -
--

ALTER SEQUENCE did.workload_identity_groups_id_seq OWNED BY did.workload_identity_groups.id;


--
-- Name: account_group_rels id; Type: DEFAULT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.account_group_rels ALTER COLUMN id SET DEFAULT nextval('did.account_group_rels_id_seq'::regclass);


--
-- Name: active_directories id; Type: DEFAULT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.active_directories ALTER COLUMN id SET DEFAULT nextval('did.active_directories_id_seq'::regclass);


--
-- Name: active_directory id; Type: DEFAULT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.active_directory ALTER COLUMN id SET DEFAULT nextval('did.active_directory_id_seq'::regclass);


--
-- Name: ad_access_logs id; Type: DEFAULT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.ad_access_logs ALTER COLUMN id SET DEFAULT nextval('did.ad_access_logs_id_seq'::regclass);


--
-- Name: ad_attributes id; Type: DEFAULT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.ad_attributes ALTER COLUMN id SET DEFAULT nextval('did.ad_attributes_id_seq'::regclass);


--
-- Name: ad_gateways id; Type: DEFAULT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.ad_gateways ALTER COLUMN id SET DEFAULT nextval('did.ad_gateways_id_seq'::regclass);


--
-- Name: ad_group_jobs id; Type: DEFAULT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.ad_group_jobs ALTER COLUMN id SET DEFAULT nextval('did.ad_group_jobs_id_seq'::regclass);


--
-- Name: ad_group_policy_events id; Type: DEFAULT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.ad_group_policy_events ALTER COLUMN id SET DEFAULT nextval('did.ad_group_policy_events_id_seq'::regclass);


--
-- Name: ad_groups id; Type: DEFAULT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.ad_groups ALTER COLUMN id SET DEFAULT nextval('did.ad_groups_id_seq'::regclass);


--
-- Name: ad_logs_groups id; Type: DEFAULT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.ad_logs_groups ALTER COLUMN id SET DEFAULT nextval('did.ad_logs_groups_id_seq'::regclass);


--
-- Name: ad_mfa_challenges id; Type: DEFAULT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.ad_mfa_challenges ALTER COLUMN id SET DEFAULT nextval('did.ad_mfa_challenges_id_seq'::regclass);


--
-- Name: ad_mfa_enrollments id; Type: DEFAULT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.ad_mfa_enrollments ALTER COLUMN id SET DEFAULT nextval('did.ad_mfa_enrollments_id_seq'::regclass);


--
-- Name: ad_mfa_provider_config id; Type: DEFAULT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.ad_mfa_provider_config ALTER COLUMN id SET DEFAULT nextval('did.ad_mfa_provider_config_id_seq'::regclass);


--
-- Name: ad_ous id; Type: DEFAULT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.ad_ous ALTER COLUMN id SET DEFAULT nextval('did.ad_ous_id_seq'::regclass);


--
-- Name: ad_shadow_group_mapping id; Type: DEFAULT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.ad_shadow_group_mapping ALTER COLUMN id SET DEFAULT nextval('did.ad_shadow_group_mapping_id_seq'::regclass);


--
-- Name: ad_user_devices id; Type: DEFAULT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.ad_user_devices ALTER COLUMN id SET DEFAULT nextval('did.ad_user_devices_id_seq'::regclass);


--
-- Name: ad_users id; Type: DEFAULT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.ad_users ALTER COLUMN id SET DEFAULT nextval('did.ad_users_id_seq'::regclass);


--
-- Name: agent_keys id; Type: DEFAULT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.agent_keys ALTER COLUMN id SET DEFAULT nextval('did.agent_keys_id_seq'::regclass);


--
-- Name: agent_logs id; Type: DEFAULT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.agent_logs ALTER COLUMN id SET DEFAULT nextval('did.agent_logs_id_seq'::regclass);


--
-- Name: agents id; Type: DEFAULT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.agents ALTER COLUMN id SET DEFAULT nextval('did.agents_id_seq'::regclass);


--
-- Name: app_group_mapping id; Type: DEFAULT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.app_group_mapping ALTER COLUMN id SET DEFAULT nextval('did.app_group_mapping_id_seq'::regclass);


--
-- Name: apps app_id; Type: DEFAULT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.apps ALTER COLUMN app_id SET DEFAULT nextval('did.apps_app_id_seq'::regclass);


--
-- Name: attribute_types id; Type: DEFAULT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.attribute_types ALTER COLUMN id SET DEFAULT nextval('did.attribute_types_id_seq'::regclass);


--
-- Name: audit_log id; Type: DEFAULT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.audit_log ALTER COLUMN id SET DEFAULT nextval('did.audit_log_id_seq'::regclass);


--
-- Name: auth_log id; Type: DEFAULT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.auth_log ALTER COLUMN id SET DEFAULT nextval('did.auth_log_id_seq'::regclass);


--
-- Name: auth_log_entries id; Type: DEFAULT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.auth_log_entries ALTER COLUMN id SET DEFAULT nextval('did.auth_log_entries_id_seq'::regclass);


--
-- Name: authentication_methods id; Type: DEFAULT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.authentication_methods ALTER COLUMN id SET DEFAULT nextval('did.authentication_methods_id_seq'::regclass);


--
-- Name: bc_user_details id; Type: DEFAULT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.bc_user_details ALTER COLUMN id SET DEFAULT nextval('did.bc_user_details_id_seq'::regclass);


--
-- Name: business_categories id; Type: DEFAULT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.business_categories ALTER COLUMN id SET DEFAULT nextval('did.business_categories_id_seq'::regclass);


--
-- Name: checkout_jobs id; Type: DEFAULT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.checkout_jobs ALTER COLUMN id SET DEFAULT nextval('did.checkout_jobs_id_seq'::regclass);


--
-- Name: client_details id; Type: DEFAULT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.client_details ALTER COLUMN id SET DEFAULT nextval('did.client_details_id_seq'::regclass);


--
-- Name: credential_policies id; Type: DEFAULT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.credential_policies ALTER COLUMN id SET DEFAULT nextval('did.credential_policies_id_seq'::regclass);


--
-- Name: credential_rotation_jobs id; Type: DEFAULT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.credential_rotation_jobs ALTER COLUMN id SET DEFAULT nextval('did.credential_rotation_jobs_id_seq'::regclass);


--
-- Name: credential_rotation_policy policy_id; Type: DEFAULT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.credential_rotation_policy ALTER COLUMN policy_id SET DEFAULT nextval('did.credential_rotation_policy_policy_id_seq'::regclass);


--
-- Name: credential_submission_queue id; Type: DEFAULT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.credential_submission_queue ALTER COLUMN id SET DEFAULT nextval('did.credential_submission_queue_id_seq'::regclass);


--
-- Name: csv_jobs id; Type: DEFAULT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.csv_jobs ALTER COLUMN id SET DEFAULT nextval('did.csv_jobs_id_seq'::regclass);


--
-- Name: custom_presentation_response_submission_queue id; Type: DEFAULT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.custom_presentation_response_submission_queue ALTER COLUMN id SET DEFAULT nextval('did.custom_presentation_response_submission_queue_id_seq'::regclass);


--
-- Name: database_job_queue id; Type: DEFAULT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.database_job_queue ALTER COLUMN id SET DEFAULT nextval('did.database_job_queue_id_seq'::regclass);


--
-- Name: db_field id; Type: DEFAULT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.db_field ALTER COLUMN id SET DEFAULT nextval('did.db_field_id_seq'::regclass);


--
-- Name: db_hosts id; Type: DEFAULT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.db_hosts ALTER COLUMN id SET DEFAULT nextval('did.db_hosts_id_seq'::regclass);


--
-- Name: db_privilege id; Type: DEFAULT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.db_privilege ALTER COLUMN id SET DEFAULT nextval('did.db_privilege_id_seq'::regclass);


--
-- Name: db_synchronization id; Type: DEFAULT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.db_synchronization ALTER COLUMN id SET DEFAULT nextval('did.db_synchronization_id_seq'::regclass);


--
-- Name: db_table id; Type: DEFAULT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.db_table ALTER COLUMN id SET DEFAULT nextval('did.db_table_id_seq'::regclass);


--
-- Name: db_user id; Type: DEFAULT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.db_user ALTER COLUMN id SET DEFAULT nextval('did.db_user_id_seq'::regclass);


--
-- Name: destination_endpoint id; Type: DEFAULT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.destination_endpoint ALTER COLUMN id SET DEFAULT nextval('did.destination_endpoint_id_seq'::regclass);


--
-- Name: destination_endpoint_group id; Type: DEFAULT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.destination_endpoint_group ALTER COLUMN id SET DEFAULT nextval('did.destination_endpoint_group_id_seq'::regclass);


--
-- Name: devices device_id; Type: DEFAULT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.devices ALTER COLUMN device_id SET DEFAULT nextval('did.devices_device_id_seq'::regclass);


--
-- Name: domain domain_id; Type: DEFAULT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.domain ALTER COLUMN domain_id SET DEFAULT nextval('did.domain_domain_id_seq'::regclass);


--
-- Name: domain_tokens domain_id; Type: DEFAULT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.domain_tokens ALTER COLUMN domain_id SET DEFAULT nextval('did.domain_tokens_domain_id_seq'::regclass);


--
-- Name: domains id; Type: DEFAULT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.domains ALTER COLUMN id SET DEFAULT nextval('did.domains_id_seq'::regclass);


--
-- Name: endpoint_auth_logs id; Type: DEFAULT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.endpoint_auth_logs ALTER COLUMN id SET DEFAULT nextval('did.endpoint_auth_logs_id_seq'::regclass);


--
-- Name: endpoint_group_mapping id; Type: DEFAULT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.endpoint_group_mapping ALTER COLUMN id SET DEFAULT nextval('did.endpoint_group_mapping_id_seq'::regclass);


--
-- Name: endpoint_groups id; Type: DEFAULT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.endpoint_groups ALTER COLUMN id SET DEFAULT nextval('did.endpoint_groups_id_seq'::regclass);


--
-- Name: endpoint_rules id; Type: DEFAULT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.endpoint_rules ALTER COLUMN id SET DEFAULT nextval('did.endpoint_rules_id_seq'::regclass);


--
-- Name: endpoint_rules_conditions id; Type: DEFAULT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.endpoint_rules_conditions ALTER COLUMN id SET DEFAULT nextval('did.endpoint_rules_conditions_id_seq'::regclass);


--
-- Name: endpoint_rules_permission id; Type: DEFAULT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.endpoint_rules_permission ALTER COLUMN id SET DEFAULT nextval('did.endpoint_rules_permission_id_seq'::regclass);


--
-- Name: entra_config id; Type: DEFAULT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.entra_config ALTER COLUMN id SET DEFAULT nextval('did.entra_config_id_seq'::regclass);


--
-- Name: epm_machines machine_id; Type: DEFAULT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.epm_machines ALTER COLUMN machine_id SET DEFAULT nextval('did.epm_machines_machine_id_seq'::regclass);


--
-- Name: epm_machines_activity id; Type: DEFAULT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.epm_machines_activity ALTER COLUMN id SET DEFAULT nextval('did.epm_machines_activity_id_seq'::regclass);


--
-- Name: epm_server_group id; Type: DEFAULT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.epm_server_group ALTER COLUMN id SET DEFAULT nextval('did.epm_server_group_id_seq'::regclass);


--
-- Name: epm_server_group_mapping id; Type: DEFAULT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.epm_server_group_mapping ALTER COLUMN id SET DEFAULT nextval('did.epm_server_group_mapping_id_seq'::regclass);


--
-- Name: epm_users id; Type: DEFAULT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.epm_users ALTER COLUMN id SET DEFAULT nextval('did.epm_users_id_seq'::regclass);


--
-- Name: epm_users_buffer id; Type: DEFAULT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.epm_users_buffer ALTER COLUMN id SET DEFAULT nextval('did.epm_users_buffer_id_seq'::regclass);


--
-- Name: epm_users_cred_management id; Type: DEFAULT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.epm_users_cred_management ALTER COLUMN id SET DEFAULT nextval('did.epm_users_cred_management_id_seq'::regclass);


--
-- Name: escalate_privilege id; Type: DEFAULT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.escalate_privilege ALTER COLUMN id SET DEFAULT nextval('did.escalate_privilege_id_seq'::regclass);


--
-- Name: ethereum_address id; Type: DEFAULT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.ethereum_address ALTER COLUMN id SET DEFAULT nextval('did.ethereum_address_id_seq'::regclass);


--
-- Name: field_mapping mapping_id; Type: DEFAULT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.field_mapping ALTER COLUMN mapping_id SET DEFAULT nextval('did.field_mapping_mapping_id_seq'::regclass);


--
-- Name: identity_group_relations id; Type: DEFAULT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.identity_group_relations ALTER COLUMN id SET DEFAULT nextval('did.identity_group_relations_id_seq'::regclass);


--
-- Name: import_jobs job_id; Type: DEFAULT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.import_jobs ALTER COLUMN job_id SET DEFAULT nextval('did.import_jobs_job_id_seq'::regclass);


--
-- Name: issuer_credential_schema id; Type: DEFAULT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.issuer_credential_schema ALTER COLUMN id SET DEFAULT nextval('did.issuer_credential_schema_id_seq'::regclass);


--
-- Name: issuer_credentials id; Type: DEFAULT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.issuer_credentials ALTER COLUMN id SET DEFAULT nextval('did.issuer_credentials_id_seq'::regclass);


--
-- Name: issuer_dids id; Type: DEFAULT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.issuer_dids ALTER COLUMN id SET DEFAULT nextval('did.issuer_dids_id_seq'::regclass);


--
-- Name: jobs id; Type: DEFAULT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.jobs ALTER COLUMN id SET DEFAULT nextval('did.jobs_id_seq'::regclass);


--
-- Name: jump_server id; Type: DEFAULT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.jump_server ALTER COLUMN id SET DEFAULT nextval('did.jump_server_id_seq'::regclass);


--
-- Name: jump_server_endpoint_jobs id; Type: DEFAULT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.jump_server_endpoint_jobs ALTER COLUMN id SET DEFAULT nextval('did.jump_server_endpoint_jobs_id_seq'::regclass);


--
-- Name: jump_server_recordings id; Type: DEFAULT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.jump_server_recordings ALTER COLUMN id SET DEFAULT nextval('did.jump_server_recordings_id_seq'::regclass);


--
-- Name: jump_servers_connections id; Type: DEFAULT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.jump_servers_connections ALTER COLUMN id SET DEFAULT nextval('did.jump_servers_connections_id_seq'::regclass);


--
-- Name: linux_commands id; Type: DEFAULT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.linux_commands ALTER COLUMN id SET DEFAULT nextval('did.linux_commands_id_seq'::regclass);


--
-- Name: log_entries id; Type: DEFAULT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.log_entries ALTER COLUMN id SET DEFAULT nextval('did.log_entries_id_seq'::regclass);


--
-- Name: log_output_elasticsearch id; Type: DEFAULT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.log_output_elasticsearch ALTER COLUMN id SET DEFAULT nextval('did.log_output_elasticsearch_id_seq'::regclass);


--
-- Name: log_output_http id; Type: DEFAULT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.log_output_http ALTER COLUMN id SET DEFAULT nextval('did.log_output_http_id_seq'::regclass);


--
-- Name: log_output_splunk id; Type: DEFAULT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.log_output_splunk ALTER COLUMN id SET DEFAULT nextval('did.log_output_splunk_id_seq'::regclass);


--
-- Name: log_output_syslog id; Type: DEFAULT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.log_output_syslog ALTER COLUMN id SET DEFAULT nextval('did.log_output_syslog_id_seq'::regclass);


--
-- Name: master_attribute_list id; Type: DEFAULT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.master_attribute_list ALTER COLUMN id SET DEFAULT nextval('did.master_attribute_list_id_seq'::regclass);


--
-- Name: merkle_hash id; Type: DEFAULT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.merkle_hash ALTER COLUMN id SET DEFAULT nextval('did.merkle_hash_id_seq'::regclass);


--
-- Name: mfa_config id; Type: DEFAULT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.mfa_config ALTER COLUMN id SET DEFAULT nextval('did.mfa_config_id_seq'::regclass);


--
-- Name: object_classes id; Type: DEFAULT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.object_classes ALTER COLUMN id SET DEFAULT nextval('did.object_classes_id_seq'::regclass);


--
-- Name: oktalog_entries id; Type: DEFAULT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.oktalog_entries ALTER COLUMN id SET DEFAULT nextval('did.oktalog_entries_id_seq'::regclass);


--
-- Name: org_unit org_unit_id; Type: DEFAULT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.org_unit ALTER COLUMN org_unit_id SET DEFAULT nextval('did.org_unit_org_unit_id_seq'::regclass);


--
-- Name: organizations id; Type: DEFAULT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.organizations ALTER COLUMN id SET DEFAULT nextval('did.organizations_id_seq'::regclass);


--
-- Name: os_info os_id; Type: DEFAULT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.os_info ALTER COLUMN os_id SET DEFAULT nextval('did.os_info_os_id_seq'::regclass);


--
-- Name: password_policy policy_id; Type: DEFAULT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.password_policy ALTER COLUMN policy_id SET DEFAULT nextval('did.password_policy_policy_id_seq'::regclass);


--
-- Name: pgina_logs id; Type: DEFAULT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.pgina_logs ALTER COLUMN id SET DEFAULT nextval('did.pgina_logs_id_seq'::regclass);


--
-- Name: platform_ad_user_mapping user_id; Type: DEFAULT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.platform_ad_user_mapping ALTER COLUMN user_id SET DEFAULT nextval('did.platform_ad_user_mapping_user_id_seq'::regclass);


--
-- Name: policy_credential_mapping id; Type: DEFAULT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.policy_credential_mapping ALTER COLUMN id SET DEFAULT nextval('did.policy_credential_mapping_id_seq'::regclass);


--
-- Name: presentation_request_submission_queue id; Type: DEFAULT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.presentation_request_submission_queue ALTER COLUMN id SET DEFAULT nextval('did.presentation_request_submission_queue_id_seq'::regclass);


--
-- Name: presentation_response_submission_queue id; Type: DEFAULT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.presentation_response_submission_queue ALTER COLUMN id SET DEFAULT nextval('did.presentation_response_submission_queue_id_seq'::regclass);


--
-- Name: rules id; Type: DEFAULT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.rules ALTER COLUMN id SET DEFAULT nextval('did.rules_id_seq'::regclass);


--
-- Name: rules_condition id; Type: DEFAULT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.rules_condition ALTER COLUMN id SET DEFAULT nextval('did.rules_condition_id_seq'::regclass);


--
-- Name: segment_attribute_values id; Type: DEFAULT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.segment_attribute_values ALTER COLUMN id SET DEFAULT nextval('did.segment_attribute_values_id_seq'::regclass);


--
-- Name: segment_attributes id; Type: DEFAULT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.segment_attributes ALTER COLUMN id SET DEFAULT nextval('did.segment_attributes_id_seq'::regclass);


--
-- Name: segments id; Type: DEFAULT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.segments ALTER COLUMN id SET DEFAULT nextval('did.segments_id_seq'::regclass);


--
-- Name: service_account_credential_mapping id; Type: DEFAULT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.service_account_credential_mapping ALTER COLUMN id SET DEFAULT nextval('did.service_account_credential_mapping_id_seq'::regclass);


--
-- Name: service_account_delegations id; Type: DEFAULT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.service_account_delegations ALTER COLUMN id SET DEFAULT nextval('did.service_account_delegations_id_seq'::regclass);


--
-- Name: service_accounts id; Type: DEFAULT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.service_accounts ALTER COLUMN id SET DEFAULT nextval('did.service_accounts_id_seq'::regclass);


--
-- Name: service_accounts_endpoints id; Type: DEFAULT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.service_accounts_endpoints ALTER COLUMN id SET DEFAULT nextval('did.service_accounts_endpoints_id_seq'::regclass);


--
-- Name: source_endpoint id; Type: DEFAULT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.source_endpoint ALTER COLUMN id SET DEFAULT nextval('did.source_endpoint_id_seq'::regclass);


--
-- Name: source_endpoint_group id; Type: DEFAULT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.source_endpoint_group ALTER COLUMN id SET DEFAULT nextval('did.source_endpoint_group_id_seq'::regclass);


--
-- Name: sudoers_permission id; Type: DEFAULT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.sudoers_permission ALTER COLUMN id SET DEFAULT nextval('did.sudoers_permission_id_seq'::regclass);


--
-- Name: system_log_entries id; Type: DEFAULT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.system_log_entries ALTER COLUMN id SET DEFAULT nextval('did.system_log_entries_id_seq'::regclass);


--
-- Name: tenant_setup id; Type: DEFAULT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.tenant_setup ALTER COLUMN id SET DEFAULT nextval('did.tenant_setup_id_seq'::regclass);


--
-- Name: tenant_vault_config id; Type: DEFAULT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.tenant_vault_config ALTER COLUMN id SET DEFAULT nextval('did.tenant_vault_config_id_seq'::regclass);


--
-- Name: tenants id; Type: DEFAULT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.tenants ALTER COLUMN id SET DEFAULT nextval('did.tenants_id_seq'::regclass);


--
-- Name: transactions id; Type: DEFAULT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.transactions ALTER COLUMN id SET DEFAULT nextval('did.transactions_id_seq'::regclass);


--
-- Name: trusted_attributes id; Type: DEFAULT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.trusted_attributes ALTER COLUMN id SET DEFAULT nextval('did.trusted_attributes_id_seq'::regclass);


--
-- Name: user_app user_app_id; Type: DEFAULT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.user_app ALTER COLUMN user_app_id SET DEFAULT nextval('did.user_app_user_app_id_seq'::regclass);


--
-- Name: user_auth_stats_count id; Type: DEFAULT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.user_auth_stats_count ALTER COLUMN id SET DEFAULT nextval('did.user_auth_stats_count_id_seq'::regclass);


--
-- Name: user_credential_mapping id; Type: DEFAULT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.user_credential_mapping ALTER COLUMN id SET DEFAULT nextval('did.user_credential_mapping_id_seq'::regclass);


--
-- Name: user_creds id; Type: DEFAULT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.user_creds ALTER COLUMN id SET DEFAULT nextval('did.user_creds_id_seq'::regclass);


--
-- Name: user_group group_id; Type: DEFAULT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.user_group ALTER COLUMN group_id SET DEFAULT nextval('did.user_group_group_id_seq'::regclass);


--
-- Name: user_group_mapping id; Type: DEFAULT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.user_group_mapping ALTER COLUMN id SET DEFAULT nextval('did.user_group_mapping_id_seq'::regclass);


--
-- Name: user_privileges id; Type: DEFAULT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.user_privileges ALTER COLUMN id SET DEFAULT nextval('did.user_privileges_id_seq'::regclass);


--
-- Name: user_privileges user_roles_permission_id; Type: DEFAULT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.user_privileges ALTER COLUMN user_roles_permission_id SET DEFAULT nextval('did.user_privileges_user_roles_permission_id_seq'::regclass);


--
-- Name: user_roles_permission id; Type: DEFAULT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.user_roles_permission ALTER COLUMN id SET DEFAULT nextval('did.user_roles_permission_id_seq'::regclass);


--
-- Name: user_verifiable_credentials id; Type: DEFAULT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.user_verifiable_credentials ALTER COLUMN id SET DEFAULT nextval('did.user_verifiable_credentials_id_seq'::regclass);


--
-- Name: user_wallet_credentials id; Type: DEFAULT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.user_wallet_credentials ALTER COLUMN id SET DEFAULT nextval('did.user_wallet_credentials_id_seq'::regclass);


--
-- Name: user_wallets id; Type: DEFAULT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.user_wallets ALTER COLUMN id SET DEFAULT nextval('did.user_wallets_id_seq'::regclass);


--
-- Name: users user_id; Type: DEFAULT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.users ALTER COLUMN user_id SET DEFAULT nextval('did.users_user_id_seq'::regclass);


--
-- Name: users_dids id; Type: DEFAULT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.users_dids ALTER COLUMN id SET DEFAULT nextval('did.users_dids_id_seq'::regclass);


--
-- Name: verifiable_credentials id; Type: DEFAULT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.verifiable_credentials ALTER COLUMN id SET DEFAULT nextval('did.verifiable_credentials_id_seq'::regclass);


--
-- Name: verifier_dids id; Type: DEFAULT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.verifier_dids ALTER COLUMN id SET DEFAULT nextval('did.verifier_dids_id_seq'::regclass);


--
-- Name: wallet_user_ad_mapping ad_id; Type: DEFAULT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.wallet_user_ad_mapping ALTER COLUMN ad_id SET DEFAULT nextval('did.wallet_user_ad_mapping_ad_id_seq'::regclass);


--
-- Name: workload_identities id; Type: DEFAULT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.workload_identities ALTER COLUMN id SET DEFAULT nextval('did.workload_identities_id_seq'::regclass);


--
-- Name: workload_identity_groups id; Type: DEFAULT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.workload_identity_groups ALTER COLUMN id SET DEFAULT nextval('did.workload_identity_groups_id_seq'::regclass);


--
-- Name: account_group_rels account_group_rels_pkey; Type: CONSTRAINT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.account_group_rels
    ADD CONSTRAINT account_group_rels_pkey PRIMARY KEY (id);


--
-- Name: account_group_rels account_group_rels_service_account_id_key; Type: CONSTRAINT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.account_group_rels
    ADD CONSTRAINT account_group_rels_service_account_id_key UNIQUE (service_account_id);


--
-- Name: active_directories active_directories_pkey; Type: CONSTRAINT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.active_directories
    ADD CONSTRAINT active_directories_pkey PRIMARY KEY (id);


--
-- Name: active_directory active_directory_pkey; Type: CONSTRAINT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.active_directory
    ADD CONSTRAINT active_directory_pkey PRIMARY KEY (id);


--
-- Name: ad_access_logs ad_access_logs_pkey; Type: CONSTRAINT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.ad_access_logs
    ADD CONSTRAINT ad_access_logs_pkey PRIMARY KEY (id);


--
-- Name: ad_attributes ad_attributes_pkey; Type: CONSTRAINT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.ad_attributes
    ADD CONSTRAINT ad_attributes_pkey PRIMARY KEY (id);


--
-- Name: ad_gateways ad_gateways_pkey; Type: CONSTRAINT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.ad_gateways
    ADD CONSTRAINT ad_gateways_pkey PRIMARY KEY (id);


--
-- Name: ad_group_jobs ad_group_jobs_pkey; Type: CONSTRAINT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.ad_group_jobs
    ADD CONSTRAINT ad_group_jobs_pkey PRIMARY KEY (id);


--
-- Name: ad_groups ad_groups_pkey; Type: CONSTRAINT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.ad_groups
    ADD CONSTRAINT ad_groups_pkey PRIMARY KEY (id);


--
-- Name: ad_logs_groups ad_logs_groups_pkey; Type: CONSTRAINT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.ad_logs_groups
    ADD CONSTRAINT ad_logs_groups_pkey PRIMARY KEY (id);


--
-- Name: ad_mfa_challenges ad_mfa_challenges_pkey; Type: CONSTRAINT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.ad_mfa_challenges
    ADD CONSTRAINT ad_mfa_challenges_pkey PRIMARY KEY (id);


--
-- Name: ad_mfa_enrollments ad_mfa_enrollments_pkey; Type: CONSTRAINT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.ad_mfa_enrollments
    ADD CONSTRAINT ad_mfa_enrollments_pkey PRIMARY KEY (id);


--
-- Name: ad_mfa_provider_config ad_mfa_provider_config_pkey; Type: CONSTRAINT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.ad_mfa_provider_config
    ADD CONSTRAINT ad_mfa_provider_config_pkey PRIMARY KEY (id);


--
-- Name: ad_ous ad_ous_pkey; Type: CONSTRAINT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.ad_ous
    ADD CONSTRAINT ad_ous_pkey PRIMARY KEY (id);


--
-- Name: ad_shadow_group_mapping ad_shadow_group_mapping_pkey; Type: CONSTRAINT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.ad_shadow_group_mapping
    ADD CONSTRAINT ad_shadow_group_mapping_pkey PRIMARY KEY (id);


--
-- Name: ad_user_devices ad_user_devices_pkey; Type: CONSTRAINT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.ad_user_devices
    ADD CONSTRAINT ad_user_devices_pkey PRIMARY KEY (id);


--
-- Name: ad_users ad_users_entra_id_key; Type: CONSTRAINT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.ad_users
    ADD CONSTRAINT ad_users_entra_id_key UNIQUE (entra_id);


--
-- Name: ad_users aduser_pkey; Type: CONSTRAINT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.ad_users
    ADD CONSTRAINT aduser_pkey PRIMARY KEY (id);


--
-- Name: agent_keys agent_keys_pkey; Type: CONSTRAINT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.agent_keys
    ADD CONSTRAINT agent_keys_pkey PRIMARY KEY (id);


--
-- Name: agent_logs agent_logs_pkey; Type: CONSTRAINT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.agent_logs
    ADD CONSTRAINT agent_logs_pkey PRIMARY KEY (id);


--
-- Name: agents agents_machine_id_key; Type: CONSTRAINT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.agents
    ADD CONSTRAINT agents_machine_id_key UNIQUE (machine_id);


--
-- Name: agents agents_pkey; Type: CONSTRAINT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.agents
    ADD CONSTRAINT agents_pkey PRIMARY KEY (id);


--
-- Name: app_group_mapping app_group_mapping_pkey; Type: CONSTRAINT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.app_group_mapping
    ADD CONSTRAINT app_group_mapping_pkey PRIMARY KEY (id);


--
-- Name: apps apps_pkey; Type: CONSTRAINT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.apps
    ADD CONSTRAINT apps_pkey PRIMARY KEY (app_id);


--
-- Name: attribute_types attribute_types_pkey; Type: CONSTRAINT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.attribute_types
    ADD CONSTRAINT attribute_types_pkey PRIMARY KEY (id);


--
-- Name: audit_log audit_log_pkey; Type: CONSTRAINT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.audit_log
    ADD CONSTRAINT audit_log_pkey PRIMARY KEY (id);


--
-- Name: auth_log_entries auth_log_entries_pkey; Type: CONSTRAINT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.auth_log_entries
    ADD CONSTRAINT auth_log_entries_pkey PRIMARY KEY (id);


--
-- Name: auth_log auth_log_pkey; Type: CONSTRAINT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.auth_log
    ADD CONSTRAINT auth_log_pkey PRIMARY KEY (id);


--
-- Name: auth_log auth_log_unique; Type: CONSTRAINT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.auth_log
    ADD CONSTRAINT auth_log_unique UNIQUE (gateway_id, correlation_id, decision);


--
-- Name: auth_logs auth_logs_pkey; Type: CONSTRAINT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.auth_logs
    ADD CONSTRAINT auth_logs_pkey PRIMARY KEY (id);


--
-- Name: auth_policies auth_policies_pkey; Type: CONSTRAINT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.auth_policies
    ADD CONSTRAINT auth_policies_pkey PRIMARY KEY (id);


--
-- Name: authentication_methods authentication_methods_pkey; Type: CONSTRAINT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.authentication_methods
    ADD CONSTRAINT authentication_methods_pkey PRIMARY KEY (id);


--
-- Name: bc_user_details bc_user_details_pkey; Type: CONSTRAINT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.bc_user_details
    ADD CONSTRAINT bc_user_details_pkey PRIMARY KEY (id);


--
-- Name: business_categories business_categories_pkey; Type: CONSTRAINT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.business_categories
    ADD CONSTRAINT business_categories_pkey PRIMARY KEY (id);


--
-- Name: checkout_jobs checkout_jobs_pkey; Type: CONSTRAINT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.checkout_jobs
    ADD CONSTRAINT checkout_jobs_pkey PRIMARY KEY (id);


--
-- Name: client_apps client_apps_pkey; Type: CONSTRAINT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.client_apps
    ADD CONSTRAINT client_apps_pkey PRIMARY KEY (id);


--
-- Name: client_details client_details_pkey; Type: CONSTRAINT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.client_details
    ADD CONSTRAINT client_details_pkey PRIMARY KEY (id);


--
-- Name: network_devices client_ip; Type: CONSTRAINT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.network_devices
    ADD CONSTRAINT client_ip UNIQUE (client_ip);


--
-- Name: credential_policies credential_policies_pkey; Type: CONSTRAINT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.credential_policies
    ADD CONSTRAINT credential_policies_pkey PRIMARY KEY (id);


--
-- Name: credential_rotation_jobs credential_rotation_jobs_pkey; Type: CONSTRAINT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.credential_rotation_jobs
    ADD CONSTRAINT credential_rotation_jobs_pkey PRIMARY KEY (id);


--
-- Name: credential_rotation_policy credential_rotation_policy_pkey; Type: CONSTRAINT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.credential_rotation_policy
    ADD CONSTRAINT credential_rotation_policy_pkey PRIMARY KEY (policy_id);


--
-- Name: credential_submission_queue credential_submission_queue_pkey; Type: CONSTRAINT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.credential_submission_queue
    ADD CONSTRAINT credential_submission_queue_pkey PRIMARY KEY (id);


--
-- Name: csv_jobs csv_jobs_pkey; Type: CONSTRAINT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.csv_jobs
    ADD CONSTRAINT csv_jobs_pkey PRIMARY KEY (id);


--
-- Name: custom_presentation_response_submission_queue custom_presentation_response_submission_queue_pkey; Type: CONSTRAINT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.custom_presentation_response_submission_queue
    ADD CONSTRAINT custom_presentation_response_submission_queue_pkey PRIMARY KEY (id);


--
-- Name: database_job_queue database_job_queue_pkey; Type: CONSTRAINT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.database_job_queue
    ADD CONSTRAINT database_job_queue_pkey PRIMARY KEY (id);


--
-- Name: db_hosts db_hosts_org_id_tenant_id_agent_vm_ip_host_vm_ip_key; Type: CONSTRAINT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.db_hosts
    ADD CONSTRAINT db_hosts_org_id_tenant_id_agent_vm_ip_host_vm_ip_key UNIQUE (org_id, tenant_id, agent_vm_ip, host_vm_ip);


--
-- Name: db_hosts db_hosts_pkey; Type: CONSTRAINT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.db_hosts
    ADD CONSTRAINT db_hosts_pkey PRIMARY KEY (id);


--
-- Name: destination_endpoint_group destination_endpoint_group_pkey; Type: CONSTRAINT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.destination_endpoint_group
    ADD CONSTRAINT destination_endpoint_group_pkey PRIMARY KEY (id);


--
-- Name: destination_endpoint destination_endpoint_pkey; Type: CONSTRAINT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.destination_endpoint
    ADD CONSTRAINT destination_endpoint_pkey PRIMARY KEY (id);


--
-- Name: devices devices_pkey; Type: CONSTRAINT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.devices
    ADD CONSTRAINT devices_pkey PRIMARY KEY (device_id);


--
-- Name: domain domain_one_to_one_org_unit_id; Type: CONSTRAINT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.domain
    ADD CONSTRAINT domain_one_to_one_org_unit_id UNIQUE (org_unit_id);


--
-- Name: domain domain_pkey; Type: CONSTRAINT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.domain
    ADD CONSTRAINT domain_pkey PRIMARY KEY (domain_id);


--
-- Name: domain_tokens domain_tokens_pkey; Type: CONSTRAINT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.domain_tokens
    ADD CONSTRAINT domain_tokens_pkey PRIMARY KEY (domain_id);


--
-- Name: domains domains_pkey; Type: CONSTRAINT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.domains
    ADD CONSTRAINT domains_pkey PRIMARY KEY (id);


--
-- Name: endpoint_group_mapping endpoint_group_mapping_pkey; Type: CONSTRAINT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.endpoint_group_mapping
    ADD CONSTRAINT endpoint_group_mapping_pkey PRIMARY KEY (id);


--
-- Name: endpoint_groups endpoint_groups_pkey; Type: CONSTRAINT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.endpoint_groups
    ADD CONSTRAINT endpoint_groups_pkey PRIMARY KEY (id);


--
-- Name: endpoint_rules_conditions endpoint_rules_conditions_pkey; Type: CONSTRAINT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.endpoint_rules_conditions
    ADD CONSTRAINT endpoint_rules_conditions_pkey PRIMARY KEY (id);


--
-- Name: endpoint_rules_permission endpoint_rules_permission_pkey; Type: CONSTRAINT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.endpoint_rules_permission
    ADD CONSTRAINT endpoint_rules_permission_pkey PRIMARY KEY (id);


--
-- Name: endpoint_rules endpoint_rules_pkey; Type: CONSTRAINT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.endpoint_rules
    ADD CONSTRAINT endpoint_rules_pkey PRIMARY KEY (id);


--
-- Name: entra_config entra_configs_pkey; Type: CONSTRAINT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.entra_config
    ADD CONSTRAINT entra_configs_pkey PRIMARY KEY (id);


--
-- Name: epm_machines_activity epm_machines_activity_pkey; Type: CONSTRAINT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.epm_machines_activity
    ADD CONSTRAINT epm_machines_activity_pkey PRIMARY KEY (id);


--
-- Name: epm_machines epm_machines_pkey; Type: CONSTRAINT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.epm_machines
    ADD CONSTRAINT epm_machines_pkey PRIMARY KEY (machine_id);


--
-- Name: epm_server_group_mapping epm_server_group_mapping_pkey; Type: CONSTRAINT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.epm_server_group_mapping
    ADD CONSTRAINT epm_server_group_mapping_pkey PRIMARY KEY (id);


--
-- Name: epm_server_group epm_server_group_pkey; Type: CONSTRAINT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.epm_server_group
    ADD CONSTRAINT epm_server_group_pkey PRIMARY KEY (id);


--
-- Name: epm_users_buffer epm_users_buffer_pkey; Type: CONSTRAINT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.epm_users_buffer
    ADD CONSTRAINT epm_users_buffer_pkey PRIMARY KEY (id);


--
-- Name: epm_users_cred_management epm_users_cred_management_pkey; Type: CONSTRAINT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.epm_users_cred_management
    ADD CONSTRAINT epm_users_cred_management_pkey PRIMARY KEY (id);


--
-- Name: epm_users epm_users_pkey; Type: CONSTRAINT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.epm_users
    ADD CONSTRAINT epm_users_pkey PRIMARY KEY (id);


--
-- Name: escalate_privilege escalate_privilege_pkey; Type: CONSTRAINT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.escalate_privilege
    ADD CONSTRAINT escalate_privilege_pkey PRIMARY KEY (id);


--
-- Name: ethereum_address ethereum_address_pkey; Type: CONSTRAINT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.ethereum_address
    ADD CONSTRAINT ethereum_address_pkey PRIMARY KEY (id);


--
-- Name: field_mapping field_mapping_one_to_one; Type: CONSTRAINT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.field_mapping
    ADD CONSTRAINT field_mapping_one_to_one UNIQUE (app_id);


--
-- Name: field_mapping field_mapping_pkey; Type: CONSTRAINT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.field_mapping
    ADD CONSTRAINT field_mapping_pkey PRIMARY KEY (mapping_id);


--
-- Name: user_creds fk_one_to_one; Type: CONSTRAINT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.user_creds
    ADD CONSTRAINT fk_one_to_one UNIQUE (user_id);


--
-- Name: identity_group_relations identity_group_relations_pkey; Type: CONSTRAINT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.identity_group_relations
    ADD CONSTRAINT identity_group_relations_pkey PRIMARY KEY (id);


--
-- Name: identity_group_relations identity_group_relations_workload_identity_id_key; Type: CONSTRAINT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.identity_group_relations
    ADD CONSTRAINT identity_group_relations_workload_identity_id_key UNIQUE (workload_identity_id);


--
-- Name: import_jobs import_jobs_pkey; Type: CONSTRAINT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.import_jobs
    ADD CONSTRAINT import_jobs_pkey PRIMARY KEY (job_id);


--
-- Name: issuer_credential_schema issuer_credential_schema_pkey; Type: CONSTRAINT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.issuer_credential_schema
    ADD CONSTRAINT issuer_credential_schema_pkey PRIMARY KEY (id);


--
-- Name: issuer_credentials issuer_credentials_pkey; Type: CONSTRAINT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.issuer_credentials
    ADD CONSTRAINT issuer_credentials_pkey PRIMARY KEY (id);


--
-- Name: issuer_dids issuer_dids_pkey; Type: CONSTRAINT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.issuer_dids
    ADD CONSTRAINT issuer_dids_pkey PRIMARY KEY (id);


--
-- Name: jobs jobs_pkey; Type: CONSTRAINT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.jobs
    ADD CONSTRAINT jobs_pkey PRIMARY KEY (id);


--
-- Name: jump_server_endpoint_jobs jump_server_endpoint_jobs_pkey; Type: CONSTRAINT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.jump_server_endpoint_jobs
    ADD CONSTRAINT jump_server_endpoint_jobs_pkey PRIMARY KEY (id);


--
-- Name: jump_servers_connections jump_servers_connections_pkey; Type: CONSTRAINT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.jump_servers_connections
    ADD CONSTRAINT jump_servers_connections_pkey PRIMARY KEY (id);


--
-- Name: jump_server_recordings jump_servers_connections_recordings_pkey; Type: CONSTRAINT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.jump_server_recordings
    ADD CONSTRAINT jump_servers_connections_recordings_pkey PRIMARY KEY (id);


--
-- Name: jump_server jump_servers_pkey; Type: CONSTRAINT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.jump_server
    ADD CONSTRAINT jump_servers_pkey PRIMARY KEY (id);


--
-- Name: linux_commands linux_commands_pkey; Type: CONSTRAINT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.linux_commands
    ADD CONSTRAINT linux_commands_pkey PRIMARY KEY (id);


--
-- Name: log_entries log_entries_pkey; Type: CONSTRAINT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.log_entries
    ADD CONSTRAINT log_entries_pkey PRIMARY KEY (id);


--
-- Name: log_output_elasticsearch log_output_elasticsearch_pkey; Type: CONSTRAINT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.log_output_elasticsearch
    ADD CONSTRAINT log_output_elasticsearch_pkey PRIMARY KEY (id);


--
-- Name: log_output_http log_output_http_pkey; Type: CONSTRAINT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.log_output_http
    ADD CONSTRAINT log_output_http_pkey PRIMARY KEY (id);


--
-- Name: log_output_splunk log_output_setup_pkey; Type: CONSTRAINT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.log_output_splunk
    ADD CONSTRAINT log_output_setup_pkey PRIMARY KEY (id);


--
-- Name: log_output_syslog log_output_syslog_pkey; Type: CONSTRAINT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.log_output_syslog
    ADD CONSTRAINT log_output_syslog_pkey PRIMARY KEY (id);


--
-- Name: master_attribute_list master_attribute_list_pkey; Type: CONSTRAINT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.master_attribute_list
    ADD CONSTRAINT master_attribute_list_pkey PRIMARY KEY (id);


--
-- Name: merkle_hash merkle_hash_pkey; Type: CONSTRAINT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.merkle_hash
    ADD CONSTRAINT merkle_hash_pkey PRIMARY KEY (id);


--
-- Name: mfa_config mfa_config_pkey; Type: CONSTRAINT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.mfa_config
    ADD CONSTRAINT mfa_config_pkey PRIMARY KEY (id);


--
-- Name: mfa_methods mfa_methods_pkey; Type: CONSTRAINT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.mfa_methods
    ADD CONSTRAINT mfa_methods_pkey PRIMARY KEY (id);


--
-- Name: network_devices network_devices_pkey; Type: CONSTRAINT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.network_devices
    ADD CONSTRAINT network_devices_pkey PRIMARY KEY (id);


--
-- Name: object_classes object_classes_pkey; Type: CONSTRAINT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.object_classes
    ADD CONSTRAINT object_classes_pkey PRIMARY KEY (id);


--
-- Name: okta_configuration okta_configuration_pkey; Type: CONSTRAINT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.okta_configuration
    ADD CONSTRAINT okta_configuration_pkey PRIMARY KEY (id);


--
-- Name: oktalog_entries oktalog_entries_pkey; Type: CONSTRAINT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.oktalog_entries
    ADD CONSTRAINT oktalog_entries_pkey PRIMARY KEY (id);


--
-- Name: org_unit org_unit_pkey; Type: CONSTRAINT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.org_unit
    ADD CONSTRAINT org_unit_pkey PRIMARY KEY (org_unit_id);


--
-- Name: organizations organizations_pkey; Type: CONSTRAINT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.organizations
    ADD CONSTRAINT organizations_pkey PRIMARY KEY (id);


--
-- Name: os_info os_info_pkey; Type: CONSTRAINT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.os_info
    ADD CONSTRAINT os_info_pkey PRIMARY KEY (os_id);


--
-- Name: password_policy password_policy_pkey; Type: CONSTRAINT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.password_policy
    ADD CONSTRAINT password_policy_pkey PRIMARY KEY (policy_id);


--
-- Name: permissions permissions_pkey; Type: CONSTRAINT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.permissions
    ADD CONSTRAINT permissions_pkey PRIMARY KEY (id);


--
-- Name: jump_server_connection_endpoints pk_jsce; Type: CONSTRAINT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.jump_server_connection_endpoints
    ADD CONSTRAINT pk_jsce PRIMARY KEY (jump_server_connection_id, instance_id);


--
-- Name: platform_ad_user_mapping platform_ad_user_mapping_pkey; Type: CONSTRAINT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.platform_ad_user_mapping
    ADD CONSTRAINT platform_ad_user_mapping_pkey PRIMARY KEY (user_id, wallet_id, ad_user_id, epm_user_id, service_account_id, credential_id, credential_schema_id, issuer_id, policy_id, tenant_id, ou_id, verifier_id, endpoint_id, user_type);


--
-- Name: policy_credential_mapping policy_credential_mapping_pkey; Type: CONSTRAINT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.policy_credential_mapping
    ADD CONSTRAINT policy_credential_mapping_pkey PRIMARY KEY (id);


--
-- Name: presentation_request_submission_queue presentation_request_submission_queue_pkey; Type: CONSTRAINT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.presentation_request_submission_queue
    ADD CONSTRAINT presentation_request_submission_queue_pkey PRIMARY KEY (id);


--
-- Name: presentation_response_submission_queue presentation_response_submission_queue_pkey; Type: CONSTRAINT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.presentation_response_submission_queue
    ADD CONSTRAINT presentation_response_submission_queue_pkey PRIMARY KEY (id);


--
-- Name: rules_condition rules_condition_pkey; Type: CONSTRAINT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.rules_condition
    ADD CONSTRAINT rules_condition_pkey PRIMARY KEY (id);


--
-- Name: rules rules_pkey; Type: CONSTRAINT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.rules
    ADD CONSTRAINT rules_pkey PRIMARY KEY (id);


--
-- Name: segment_attribute_values segment_attribute_values_pkey; Type: CONSTRAINT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.segment_attribute_values
    ADD CONSTRAINT segment_attribute_values_pkey PRIMARY KEY (id);


--
-- Name: segment_attributes segment_attributes_pkey; Type: CONSTRAINT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.segment_attributes
    ADD CONSTRAINT segment_attributes_pkey PRIMARY KEY (id);


--
-- Name: segments segments_pkey; Type: CONSTRAINT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.segments
    ADD CONSTRAINT segments_pkey PRIMARY KEY (id);


--
-- Name: service_account_credential_mapping service_account_credential_mapping_pkey; Type: CONSTRAINT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.service_account_credential_mapping
    ADD CONSTRAINT service_account_credential_mapping_pkey PRIMARY KEY (id);


--
-- Name: service_account_delegations service_account_delegations_pkey; Type: CONSTRAINT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.service_account_delegations
    ADD CONSTRAINT service_account_delegations_pkey PRIMARY KEY (id);


--
-- Name: service_accounts_endpoints service_accounts_endpoints_pkey; Type: CONSTRAINT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.service_accounts_endpoints
    ADD CONSTRAINT service_accounts_endpoints_pkey PRIMARY KEY (id);


--
-- Name: service_accounts service_accounts_pkey; Type: CONSTRAINT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.service_accounts
    ADD CONSTRAINT service_accounts_pkey PRIMARY KEY (id);


--
-- Name: sid_histories sid_histories_pkey; Type: CONSTRAINT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.sid_histories
    ADD CONSTRAINT sid_histories_pkey PRIMARY KEY (sid);


--
-- Name: source_endpoint_group source_endpoint_group_pkey; Type: CONSTRAINT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.source_endpoint_group
    ADD CONSTRAINT source_endpoint_group_pkey PRIMARY KEY (id);


--
-- Name: source_endpoint source_endpoint_pkey; Type: CONSTRAINT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.source_endpoint
    ADD CONSTRAINT source_endpoint_pkey PRIMARY KEY (id);


--
-- Name: sudoers_permission sudoers_permission_pkey; Type: CONSTRAINT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.sudoers_permission
    ADD CONSTRAINT sudoers_permission_pkey PRIMARY KEY (id);


--
-- Name: system_log_entries system_log_entries_pkey; Type: CONSTRAINT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.system_log_entries
    ADD CONSTRAINT system_log_entries_pkey PRIMARY KEY (id);


--
-- Name: tenant_setup tenant_setup_pkey; Type: CONSTRAINT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.tenant_setup
    ADD CONSTRAINT tenant_setup_pkey PRIMARY KEY (id);


--
-- Name: tenant_vault_config tenant_vault_config_pkey; Type: CONSTRAINT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.tenant_vault_config
    ADD CONSTRAINT tenant_vault_config_pkey PRIMARY KEY (id);


--
-- Name: tenants tenants_pkey; Type: CONSTRAINT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.tenants
    ADD CONSTRAINT tenants_pkey PRIMARY KEY (id);


--
-- Name: transactions transaction_pkey; Type: CONSTRAINT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.transactions
    ADD CONSTRAINT transaction_pkey PRIMARY KEY (id);


--
-- Name: trusted_attributes trusted_attributes_pkey; Type: CONSTRAINT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.trusted_attributes
    ADD CONSTRAINT trusted_attributes_pkey PRIMARY KEY (id);


--
-- Name: user_app user_app_pkey; Type: CONSTRAINT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.user_app
    ADD CONSTRAINT user_app_pkey PRIMARY KEY (user_app_id);


--
-- Name: user_auth_stats_count user_auth_stats_count_pkey; Type: CONSTRAINT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.user_auth_stats_count
    ADD CONSTRAINT user_auth_stats_count_pkey PRIMARY KEY (id);


--
-- Name: user_credential_mapping user_credential_mapping_pkey; Type: CONSTRAINT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.user_credential_mapping
    ADD CONSTRAINT user_credential_mapping_pkey PRIMARY KEY (id);


--
-- Name: user_creds user_creds_pkey; Type: CONSTRAINT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.user_creds
    ADD CONSTRAINT user_creds_pkey PRIMARY KEY (id);


--
-- Name: user_group_mapping user_group_mapping_pkey; Type: CONSTRAINT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.user_group_mapping
    ADD CONSTRAINT user_group_mapping_pkey PRIMARY KEY (id);


--
-- Name: user_group user_group_pkey; Type: CONSTRAINT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.user_group
    ADD CONSTRAINT user_group_pkey PRIMARY KEY (group_id);


--
-- Name: user_privileges user_privileges_pkey; Type: CONSTRAINT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.user_privileges
    ADD CONSTRAINT user_privileges_pkey PRIMARY KEY (id);


--
-- Name: user_roles_permission user_roles_permission_pkey; Type: CONSTRAINT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.user_roles_permission
    ADD CONSTRAINT user_roles_permission_pkey PRIMARY KEY (id);


--
-- Name: user_segment_permission user_segment_permission_pkey; Type: CONSTRAINT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.user_segment_permission
    ADD CONSTRAINT user_segment_permission_pkey PRIMARY KEY (id);


--
-- Name: user_verifiable_credentials user_verifiable_credentials_pkey; Type: CONSTRAINT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.user_verifiable_credentials
    ADD CONSTRAINT user_verifiable_credentials_pkey PRIMARY KEY (id);


--
-- Name: user_wallet_credentials user_wallet_credentials_pkey; Type: CONSTRAINT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.user_wallet_credentials
    ADD CONSTRAINT user_wallet_credentials_pkey PRIMARY KEY (id);


--
-- Name: user_wallets user_wallets_pkey; Type: CONSTRAINT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.user_wallets
    ADD CONSTRAINT user_wallets_pkey PRIMARY KEY (id);


--
-- Name: users_dids users_dids_pkey; Type: CONSTRAINT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.users_dids
    ADD CONSTRAINT users_dids_pkey PRIMARY KEY (id);


--
-- Name: users users_pkey; Type: CONSTRAINT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.users
    ADD CONSTRAINT users_pkey PRIMARY KEY (user_id);


--
-- Name: verifiable_credentials verifiable_credentials_pkey; Type: CONSTRAINT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.verifiable_credentials
    ADD CONSTRAINT verifiable_credentials_pkey PRIMARY KEY (id);


--
-- Name: verifier_dids verifier_dids_pkey; Type: CONSTRAINT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.verifier_dids
    ADD CONSTRAINT verifier_dids_pkey PRIMARY KEY (id);


--
-- Name: wallet_user_ad_mapping wallet_user_ad_mapping_pkey; Type: CONSTRAINT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.wallet_user_ad_mapping
    ADD CONSTRAINT wallet_user_ad_mapping_pkey PRIMARY KEY (ad_id);


--
-- Name: workload_identities workload_identities_pkey; Type: CONSTRAINT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.workload_identities
    ADD CONSTRAINT workload_identities_pkey PRIMARY KEY (id);


--
-- Name: workload_identity_groups workload_identity_groups_pkey; Type: CONSTRAINT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.workload_identity_groups
    ADD CONSTRAINT workload_identity_groups_pkey PRIMARY KEY (id);


--
-- Name: epm_user_id; Type: INDEX; Schema: did; Owner: -
--

CREATE INDEX epm_user_id ON did.epm_users_cred_management USING btree (epm_user_id);


--
-- Name: fk1_esgm_machine_id_epmm_machine_id; Type: INDEX; Schema: did; Owner: -
--

CREATE INDEX fk1_esgm_machine_id_epmm_machine_id ON did.epm_server_group_mapping USING btree (machine_id);


--
-- Name: fk1_jobs_domain_id_domains_domain_id; Type: INDEX; Schema: did; Owner: -
--

CREATE INDEX fk1_jobs_domain_id_domains_domain_id ON did.jobs USING btree (domain_id);


--
-- Name: fk1_sh_user_id_users_user_id; Type: INDEX; Schema: did; Owner: -
--

CREATE INDEX fk1_sh_user_id_users_user_id ON did.sid_histories USING btree (user_id);


--
-- Name: fk1_user_group_group_id; Type: INDEX; Schema: did; Owner: -
--

CREATE INDEX fk1_user_group_group_id ON did.epm_users_group_mapping USING btree (group_id);


--
-- Name: fk2_esg_id_epsgm_epm_server_group_id; Type: INDEX; Schema: did; Owner: -
--

CREATE INDEX fk2_esg_id_epsgm_epm_server_group_id ON did.epm_server_group_mapping USING btree (epm_server_group_id);


--
-- Name: fk2_linux_machines_linux_user_id; Type: INDEX; Schema: did; Owner: -
--

CREATE INDEX fk2_linux_machines_linux_user_id ON did.epm_users_group_mapping USING btree (epm_user_id);


--
-- Name: fk2_linuxmachinesmachine_id; Type: INDEX; Schema: did; Owner: -
--

CREATE INDEX fk2_linuxmachinesmachine_id ON did.epm_group_machine_mapping USING btree (machine_id);


--
-- Name: idx_db_hosts_agent_vm; Type: INDEX; Schema: did; Owner: -
--

CREATE INDEX idx_db_hosts_agent_vm ON did.db_hosts USING btree (agent_vm_ip);


--
-- Name: idx_db_hosts_org_tenant; Type: INDEX; Schema: did; Owner: -
--

CREATE INDEX idx_db_hosts_org_tenant ON did.db_hosts USING btree (org_id, tenant_id);


--
-- Name: idx_mfa_methods_client_enabled; Type: INDEX; Schema: did; Owner: -
--

CREATE INDEX idx_mfa_methods_client_enabled ON did.mfa_methods USING btree (client_id, enabled);


--
-- Name: idx_mfa_methods_expires; Type: INDEX; Schema: did; Owner: -
--

CREATE INDEX idx_mfa_methods_expires ON did.mfa_methods USING btree (expires_at);


--
-- Name: idx_mfa_methods_type; Type: INDEX; Schema: did; Owner: -
--

CREATE INDEX idx_mfa_methods_type ON did.mfa_methods USING btree (method_type);


--
-- Name: idx_mfa_methods_user_id; Type: INDEX; Schema: did; Owner: -
--

CREATE INDEX idx_mfa_methods_user_id ON did.mfa_methods USING btree (user_id);


--
-- Name: idx_user_method_unique; Type: INDEX; Schema: did; Owner: -
--

CREATE UNIQUE INDEX idx_user_method_unique ON did.mfa_methods USING btree (user_id, method_type);


--
-- Name: unique_client_method; Type: INDEX; Schema: did; Owner: -
--

CREATE UNIQUE INDEX unique_client_method ON did.mfa_methods USING btree (client_id, method_type);


--
-- Name: account_group_rels account_group_rels_endpoint_group_id_fkey; Type: FK CONSTRAINT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.account_group_rels
    ADD CONSTRAINT account_group_rels_endpoint_group_id_fkey FOREIGN KEY (endpoint_group_id) REFERENCES did.endpoint_groups(id) ON DELETE CASCADE;


--
-- Name: account_group_rels account_group_rels_service_account_id_fkey; Type: FK CONSTRAINT; Schema: did; Owner: -
--

ALTER TABLE ONLY did.account_group_rels
    ADD CONSTRAINT account_group_rels_service_account_id_fkey FOREIGN KEY (service_account_id) REFERENCES did.service_accounts(id) ON DELETE CASCADE;


--
-- PostgreSQL database dump complete
--

-- ===== MIGRATIONS (appended from db-init/migrations) =====
--
-- Every file under db-init/migrations, in order, so a fresh database gets the full schema
-- from this one file. The migrations folder is still the source of truth and is still
-- replayed by did-schema-init on every `up` -- that is how EXISTING databases get new
-- changes, since postgres only runs this file on a first-boot empty volume. Each file is
-- idempotent (IF NOT EXISTS / ON CONFLICT), so the replay after this is a no-op.
--
-- Regenerate this section when a migration is added (scripts/regen-schema.sh); do not edit it by hand.
--

-- The dump above empties search_path; migrations are written for the default one.
RESET search_path;

-- ----------------------------------------------------------------------------
-- 001_mfa_credentials.sql
-- ----------------------------------------------------------------------------

-- did.credentials: WebAuthn/passkey credential records for the self-service console.
--
-- Written by ClientRepository.SaveCredential and read by GetCredentialsByClientID /
-- UpdateCredentialSignCount (internal/mfa/repo/repository.go). Mirrors the GORM model
-- internal/mfa/model/credential.go.
--
-- This table was missing entirely: it is absent from db-init/01_schema.sql and the repo has
-- no AutoMigrate, so passkey registration failed on insert.
--
-- NOTE ON EXTRA COLUMNS: the five columns marked "Credential Record flags" below are NOT in
-- the GORM model. They are required regardless -- see the block comment above them. Do not
-- "tidy" the table to match the model.
--
-- client_id holds strconv.Itoa(did.users.user_id) (see webauthn_handler.go), NOT a
-- did.clients.client_id -- did.clients deliberately does not exist. There is intentionally no
-- tenant_id/org_id column: isolation comes from the per-org database, within which
-- did.users.user_id is unique (tenants are distinguished by users.domain_id).

CREATE TABLE IF NOT EXISTS did.credentials (
    id                 uuid         DEFAULT gen_random_uuid() NOT NULL,
    client_id          text         NOT NULL,
    credential_id      bytea        NOT NULL,
    public_key         bytea        NOT NULL,
    attestation_type   text         NOT NULL DEFAULT '',

    -- Credential Record flags (webauthn.CredentialFlags) + attestation format.
    --
    -- backup_eligible is load-bearing, not metadata. The library compares the STORED value
    -- against the flag the authenticator presents on every assertion and rejects the login
    -- outright when they disagree ("Backup Eligible flag inconsistency detected during login
    -- validation" -- webauthn/login.go). Every synced passkey (iCloud Keychain, Google
    -- Password Manager, Windows Hello with sync) sets BE=1 at registration and at assertion,
    -- so without these columns registration succeeds and login fails 100% of the time with a
    -- misleading error. backup_state may legitimately change between logins; backup_eligible
    -- may not.
    attestation_format text         NOT NULL DEFAULT '',
    user_present       boolean      NOT NULL DEFAULT false,
    user_verified      boolean      NOT NULL DEFAULT false,
    backup_eligible    boolean      NOT NULL DEFAULT false,
    backup_state       boolean      NOT NULL DEFAULT false,

    aaguid             uuid,
    sign_count         bigint       NOT NULL DEFAULT 0,
    transports         text[],
    created_at         timestamptz  NOT NULL DEFAULT now(),
    updated_at         timestamptz  NOT NULL DEFAULT now(),
    CONSTRAINT credentials_pkey PRIMARY KEY (id)
);

-- Enforces the model's `unique` tag on CredentialID. Required for correctness, not hygiene:
-- UpdateCredentialSignCount updates WHERE credential_id = ? and would otherwise silently
-- touch several rows. Credential IDs are <= 1023 bytes, well inside the btree limit.
CREATE UNIQUE INDEX IF NOT EXISTS credentials_credential_id_key
    ON did.credentials USING btree (credential_id);

-- Every read filters on client_id.
CREATE INDEX IF NOT EXISTS credentials_client_id_idx
    ON did.credentials USING btree (client_id);

-- Align the seeded passkey factor name with what the code and the console both expect.
--
-- provisioning.go seeded this row as name='webauthn', but FinishRegistration looks it up by
-- name='Passkey', the console dispatches on `selectedMFA === "Passkey"`, and DeletePasskey
-- filters mfa_detail='Passkey' (which is populated from this description). Newly provisioned
-- orgs get the corrected values from the seed; this statement fixes any org database created
-- before that change. No-op where the row is already correct or absent -- note the master's
-- did.mfa_config is empty, since 01_schema.sql contains no INSERTs and these rows are seeded
-- per-org at provisioning time.
-- Guarded on the table existing: this file is replayed against every database, and a bare
-- UPDATE against a missing did.mfa_config aborts the whole run under ON_ERROR_STOP=1.
DO $$
BEGIN
    IF to_regclass('did.mfa_config') IS NOT NULL THEN
        UPDATE did.mfa_config
           SET name = 'Passkey',
               description = 'Passkey'
         WHERE name = 'webauthn';
    END IF;
END $$;

-- ----------------------------------------------------------------------------
-- 002_mfa_devices.sql
-- ----------------------------------------------------------------------------

-- Unified push-MFA device registry.
--
-- WHY: push MFA is needed for AD/domain login AND for platform (console/SSC)
-- login, but each flow had its own device store, its own enrollment token store
-- and its own invite email:
--
--   AD        did.ad_mfa_enrollments  -> did.ad_user_devices.expo_push_token
--   platform  did.mfa_methods.method_data.enrollment_token
--                                     -> did.mfa_methods.method_data.expo_push_token
--
-- One phone therefore had to enrol twice, and when Expo reported the token dead
-- only whichever flow noticed deactivated its own copy -- the other kept pushing
-- into the void indefinitely.
--
-- WHY THESE TABLES ARE KEYED ON THE DEVICE, NOT THE USER: the two sides do not
-- share a user identity. did.ad_users (email_id / mail / user_principal_name,
-- often a non-routable UPN like user@corp.local) and did.users (email_address,
-- the console signup address) are separate tables in the same id space, and the
-- same human can legitimately have different addresses in each. Keying a shared
-- registry on user_id would be wrong and keying it on email would silently
-- create two rows again.
--
-- The physical device is the join key: the Expo push token is issued by the app
-- on the phone and is identical no matter which flow enrolled it. So
-- mfa_devices holds one row per (org, push token), and mfa_device_identities
-- links any number of identities to it. When the same phone enrols from the
-- second flow the device row already exists and only a link is added -- one
-- device, one push, and one deactivation that covers every identity.
--
-- Deep links are deliberately NOT unified here: installed apps still open
-- authnull://ad-enroll and authnull://mfa-push-enroll. Both now resolve to the
-- same token store, so the app can move to a single scheme whenever it ships
-- without a server change.
--
-- Idempotent: this file is replayed against the master and every org database on
-- every boot (see docker-compose.yml). Every statement is CREATE IF NOT EXISTS
-- or an ON CONFLICT DO NOTHING backfill.

-- ── device registry ─────────────────────────────────────────────────────────

CREATE TABLE IF NOT EXISTS did.mfa_devices (
    id             bigserial   PRIMARY KEY,
    org_id         integer     NOT NULL,
    -- push_transport is NOT cosmetic: the legacy React Native app registers Expo
    -- tokens and the Flutter app registers FCM tokens, and both are live during
    -- the transition. The sender is chosen from this column per device.
    push_transport text        NOT NULL DEFAULT 'expo',   -- 'expo' | 'fcm'
    push_token     text        NOT NULL,
    platform       text        NOT NULL DEFAULT '',
    device_name    text        NOT NULL DEFAULT '',
    -- Public half of the keypair the app generates in the Secure Enclave /
    -- Android Keystore at enrollment, base64 DER SubjectPublicKeyInfo. Used to
    -- verify approve/deny responses -- see internal/mfapush/signing.go. NULL for
    -- devices enrolled before response signing existed.
    public_key     text,
    public_key_alg text,
    is_active      boolean     NOT NULL DEFAULT true,
    created_at     timestamptz NOT NULL DEFAULT now(),
    last_used_at   timestamptz
);

-- A token identifies a device only within its transport, so the triple is the
-- key. This is the constraint CompleteEnrollment upserts against to collapse a
-- second enrolment of the same phone onto the existing row.
--
-- Partial: a phone may enroll before it has a push token (push_token = ''), and two
-- such phones are different devices, not one. This replaced the full index
-- mfa_devices_org_transport_token_uq, which 046 drops. It is created HERE, not in 046,
-- because the backfills below rely on it to skip duplicates, and because this file is
-- replayed on every boot: re-creating the old full index here would fail the replay as
-- soon as two tokenless phones exist.
--
-- The backfills use ON CONFLICT DO NOTHING without a target, so they skip a row that
-- clashes with ANY unique index. On the first boot after an upgrade the old and new
-- indexes both exist until 046 runs, and a target naming only one of them would fail on
-- the other.
CREATE UNIQUE INDEX IF NOT EXISTS mfa_devices_org_transport_live_token_uq
    ON did.mfa_devices (org_id, push_transport, push_token) WHERE push_token <> '';

-- ── identity links ─────────────────────────────────────────────────────────

CREATE TABLE IF NOT EXISTS did.mfa_device_identities (
    id            bigserial   PRIMARY KEY,
    device_id     bigint      NOT NULL REFERENCES did.mfa_devices(id) ON DELETE CASCADE,
    org_id        integer     NOT NULL,
    tenant_id     integer     NOT NULL DEFAULT 0,
    -- 'ad_user'       -> identity_id is did.ad_users.id
    -- 'platform_user' -> identity_id is did.users.user_id
    identity_kind text        NOT NULL,
    identity_id   integer     NOT NULL,
    -- Address the invite was sent to. Kept for display and for the AD challenge
    -- path, which only knows the email. NOT a join key across identity kinds.
    email         text        NOT NULL DEFAULT '',
    created_at    timestamptz NOT NULL DEFAULT now()
);

-- One link per (identity, device): an identity may have several phones. This replaced
-- mfa_device_identities_uq on (org_id, identity_kind, identity_id), under which a new phone
-- re-pointed the identity and signed the old one out; 046 drops it. Created here rather than
-- in 046 for the same replay reason as the token index above.
CREATE UNIQUE INDEX IF NOT EXISTS mfa_device_identities_device_uq
    ON did.mfa_device_identities (org_id, identity_kind, identity_id, device_id);

CREATE INDEX IF NOT EXISTS mfa_device_identities_email_idx
    ON did.mfa_device_identities (org_id, lower(email));

CREATE INDEX IF NOT EXISTS mfa_device_identities_device_idx
    ON did.mfa_device_identities (device_id);

-- ── enrollment tokens ──────────────────────────────────────────────────────

CREATE TABLE IF NOT EXISTS did.mfa_device_enrollments (
    id            bigserial   PRIMARY KEY,
    org_id        integer     NOT NULL,
    tenant_id     integer     NOT NULL DEFAULT 0,
    identity_kind text        NOT NULL,
    identity_id   integer     NOT NULL,
    email         text        NOT NULL,
    token         text        NOT NULL,
    used          boolean     NOT NULL DEFAULT false,
    expires_at    timestamptz NOT NULL,
    created_at    timestamptz NOT NULL DEFAULT now()
);

CREATE UNIQUE INDEX IF NOT EXISTS mfa_device_enrollments_token_uq
    ON did.mfa_device_enrollments (token);

CREATE INDEX IF NOT EXISTS mfa_device_enrollments_pending_idx
    ON did.mfa_device_enrollments (org_id, lower(email))
    WHERE used = false;

-- ── backfill: AD devices ───────────────────────────────────────────────────
-- Existing on-prem installs have live rows in both old stores. Both backfills
-- are ON CONFLICT DO NOTHING so replaying this file is harmless.

DO $$
BEGIN
    IF to_regclass('did.ad_user_devices') IS NULL THEN
        RAISE NOTICE '002_mfa_devices: did.ad_user_devices absent, skipping AD backfill';
        RETURN;
    END IF;

    INSERT INTO did.mfa_devices (org_id, push_transport, push_token, platform, device_name, is_active, created_at, last_used_at)
    SELECT d.org_id,
           'expo',
           d.expo_push_token,
           COALESCE(d.platform, ''),
           COALESCE(d.device_name, ''),
           d.is_active,
           COALESCE(d.created_at, now()),
           d.last_used_at
    FROM did.ad_user_devices d
    WHERE d.expo_push_token IS NOT NULL AND d.expo_push_token <> ''
    ON CONFLICT DO NOTHING;

    INSERT INTO did.mfa_device_identities (device_id, org_id, tenant_id, identity_kind, identity_id, email, created_at)
    SELECT nd.id,
           d.org_id,
           COALESCE(d.tenant_id, 0),
           'ad_user',
           d.user_id,
           COALESCE(d.email, ''),
           COALESCE(d.created_at, now())
    FROM did.ad_user_devices d
    JOIN did.mfa_devices nd
      ON nd.org_id = d.org_id AND nd.push_transport = 'expo' AND nd.push_token = d.expo_push_token
    WHERE d.expo_push_token IS NOT NULL AND d.expo_push_token <> ''
    ON CONFLICT DO NOTHING;
END $$;

-- ── backfill: platform devices ─────────────────────────────────────────────
-- The token lives in did.mfa_methods.method_data JSON. org_id is not on that
-- table, so it comes from did.users. Rows whose user has no org_id are skipped
-- rather than defaulted, since a wrong org would leak a push across tenants.

DO $$
BEGIN
    IF to_regclass('did.mfa_methods') IS NULL OR to_regclass('did.users') IS NULL THEN
        RAISE NOTICE '002_mfa_devices: did.mfa_methods or did.users absent, skipping platform backfill';
        RETURN;
    END IF;

    INSERT INTO did.mfa_devices (org_id, push_transport, push_token, platform, device_name, is_active, created_at, last_used_at)
    SELECT u.org_id,
           'expo',
           m.method_data->>'expo_push_token',
           COALESCE(m.method_data->>'platform', ''),
           COALESCE(m.method_data->>'device_name', ''),
           m.enabled,
           COALESCE(m.created_at, now()),
           m.last_used_at
    FROM did.mfa_methods m
    JOIN did.users u ON u.user_id = m.user_id
    WHERE m.method_type = 'push'
      AND u.org_id IS NOT NULL
      AND COALESCE(m.method_data->>'expo_push_token', '') <> ''
    ON CONFLICT DO NOTHING;

    INSERT INTO did.mfa_device_identities (device_id, org_id, tenant_id, identity_kind, identity_id, email, created_at)
    SELECT nd.id,
           u.org_id,
           0,
           'platform_user',
           m.user_id,
           COALESCE(u.email_address, ''),
           COALESCE(m.created_at, now())
    FROM did.mfa_methods m
    JOIN did.users u ON u.user_id = m.user_id
    JOIN did.mfa_devices nd
      ON nd.org_id = u.org_id AND nd.push_transport = 'expo' AND nd.push_token = m.method_data->>'expo_push_token'
    WHERE m.method_type = 'push'
      AND u.org_id IS NOT NULL
      AND COALESCE(m.method_data->>'expo_push_token', '') <> ''
    ON CONFLICT DO NOTHING;
END $$;

-- NOTE: the old columns are intentionally left in place. did.ad_user_devices and
-- did.mfa_methods.method_data.expo_push_token are no longer read -- the Go code
-- reads did.mfa_devices only -- but dropping them here would make this migration
-- irreversible against a running install. Retire them in a later migration once
-- the unified registry has been verified in the field.

-- ----------------------------------------------------------------------------
-- 003_ad_gateways.sql
-- ----------------------------------------------------------------------------

-- Bring did.ad_gateways up to the shape the AD gateway / DC sensor code expects, and
-- create the gateway↔domain junction table.
--
-- WHY THIS IS NEEDED: /ad/registerGateway inserts (org_id, tenant_id, gateway_id,
-- last_seen, created_at) with ON CONFLICT ON CONSTRAINT ad_gateways_unique, but the table
-- created by db-init/01_schema.sql has none of gateway_id, last_seen or that constraint.
-- So gateway registration -- the first step of the whole AD MFA flow -- fails outright.
--
-- The intended DDL already existed in internal/ad/db/migrations/{002,003,006}, but that
-- directory is applied by NOTHING (see db/README.md). Worse, 002 is written as
-- CREATE TABLE IF NOT EXISTS, so even if it were applied it would be a silent no-op
-- against the table 01_schema.sql already created. Hence ALTERs here, in
-- db-init/migrations/, which the did-schema-init pass actually replays.
--
-- Safe to run repeatedly: every statement is IF NOT EXISTS or guarded.

-- ---------------------------------------------------------------------------
-- ad_gateways: columns the code writes
-- ---------------------------------------------------------------------------
ALTER TABLE did.ad_gateways
    ADD COLUMN IF NOT EXISTS gateway_id  text,
    ADD COLUMN IF NOT EXISTS last_seen   timestamptz NOT NULL DEFAULT now(),
    ADD COLUMN IF NOT EXISTS dc_hostname text,
    -- mode: 'monitor' logs without blocking, 'enforce' applies the verdict. The
    -- monitor-first rollout depends on this.
    ADD COLUMN IF NOT EXISTS mode        text NOT NULL DEFAULT 'monitor',
    -- fallback: what the sensor does when the backend is unreachable. 'allow' fails open
    -- (logins keep working, MFA is skipped), 'deny' fails closed. Defaulting to 'allow'
    -- so an outage cannot lock an entire domain out of Active Directory.
    ADD COLUMN IF NOT EXISTS fallback    text NOT NULL DEFAULT 'allow';

-- gateway_id must be NOT NULL for the unique constraint below to be meaningful. Applied
-- as a separate guarded step because ALTER ... SET NOT NULL is not idempotent and fails
-- if any row still holds a NULL.
DO $$
BEGIN
    IF EXISTS (
        SELECT 1 FROM information_schema.columns
         WHERE table_schema = 'did' AND table_name = 'ad_gateways'
           AND column_name = 'gateway_id' AND is_nullable = 'YES'
    ) AND NOT EXISTS (
        SELECT 1 FROM did.ad_gateways WHERE gateway_id IS NULL
    ) THEN
        ALTER TABLE did.ad_gateways ALTER COLUMN gateway_id SET NOT NULL;
    END IF;
END $$;

-- The constraint named by registerGateway's ON CONFLICT clause. Without it that upsert
-- errors rather than updating last_seen on re-registration.
DO $$
BEGIN
    IF NOT EXISTS (SELECT 1 FROM pg_constraint WHERE conname = 'ad_gateways_unique') THEN
        ALTER TABLE did.ad_gateways
            ADD CONSTRAINT ad_gateways_unique UNIQUE (org_id, gateway_id);
    END IF;
END $$;

CREATE INDEX IF NOT EXISTS ad_gateways_org_idx ON did.ad_gateways (org_id);

-- ---------------------------------------------------------------------------
-- gateway_domain_mappings: which domains a gateway serves
-- ---------------------------------------------------------------------------
-- One gateway can front several AD domains, which a single ad_gateways.domain_id cannot
-- express. domain_id is deliberately LEFT IN PLACE rather than dropped as
-- internal/ad/db/migrations/006 does: dropping a column is irreversible and the code may
-- still read it. Retire it separately once nothing does.
CREATE TABLE IF NOT EXISTS did.gateway_domain_mappings (
    id         bigserial   PRIMARY KEY,
    org_id     integer     NOT NULL,
    gateway_id text        NOT NULL,
    domain_id  integer     NOT NULL,
    created_at timestamptz NOT NULL DEFAULT now(),
    CONSTRAINT gateway_domain_mappings_unique UNIQUE (org_id, gateway_id, domain_id)
);

CREATE INDEX IF NOT EXISTS gateway_domain_mappings_gateway_idx
    ON did.gateway_domain_mappings (org_id, gateway_id);

-- Backfill from any pre-existing single-domain assignment.
INSERT INTO did.gateway_domain_mappings (org_id, gateway_id, domain_id)
SELECT org_id, gateway_id, domain_id
  FROM did.ad_gateways
 WHERE gateway_id IS NOT NULL AND domain_id IS NOT NULL
ON CONFLICT ON CONSTRAINT gateway_domain_mappings_unique DO NOTHING;

-- ----------------------------------------------------------------------------
-- 004_ad_enforcement_mode.sql
-- ----------------------------------------------------------------------------

-- Per-domain enforcement settings for the AD Shield DC sensor.
--
-- WHY THESE LIVE ON active_directories AND NOT ad_gateways:
-- The DC sensor never identifies itself by gateway. sensor.yml carries tenant_id, org_id and
-- ad_sync_domain_id (= active_directories.id) and nothing else; SensorConfig.cs has no
-- GatewayId property at all, so the gateway_id key present in the sensor.yml template is
-- silently dropped by its YAML deserialiser (IgnoreUnmatchedProperties). ad_gateways and
-- gateway_domain_mappings belong to the RADIUS bridge / proxy deployment, which is a
-- different install path with a different config file (buildGatewayConfigs).
--
-- Enforcement mode is therefore a property of the AD domain being protected, exactly as the
-- sync scope is -- see the comment on ActiveDirectory.SyncFilterGroups in
-- internal/ad/models/models.go: "stored here because the scope is a property of the
-- directory, not the gateway". Same reasoning, same table.
--
-- Before this, buildSensorConfig hardcoded mode and fallback_action, so an admin could only
-- move a domain from monitor to enforce by hand-editing sensor.yml on every DC.
--
-- Safe to run repeatedly: every statement is IF NOT EXISTS.

ALTER TABLE did.active_directories
    -- 'monitor' logs auth events and never blocks; 'enforce' applies the MFA verdict.
    -- Defaults to monitor so a newly registered domain cannot block logins before the admin
    -- has explicitly opted in. This is the monitor-first rollout Silverfort also uses.
    ADD COLUMN IF NOT EXISTS enforcement_mode text NOT NULL DEFAULT 'monitor',

    -- What the sensor does when it cannot reach this backend: 'allow' fails open (logins
    -- continue, MFA is skipped), 'deny' fails closed (authentication is refused).
    --
    -- Defaults to 'allow'. The sensor's own default is also allow, and SensorConfig.cs
    -- documents it as "availability-first, recommended for DCs" -- a fail-closed default
    -- means one backend outage refuses authentication for an entire Active Directory
    -- domain. Note this changes the effective default: the old hardcoded generator emitted
    -- fallback_action: "deny".
    ADD COLUMN IF NOT EXISTS fallback_action  text NOT NULL DEFAULT 'allow';

-- Reject anything the sensor cannot parse. SensorConfig.cs compares these as plain strings
-- with no validation, so a typo ("Monitor", "block") silently reads as not-monitor /
-- not-allow and flips the domain to enforcing and failing closed -- the exact opposite of
-- what was intended, with no error anywhere.
DO $$
BEGIN
    IF NOT EXISTS (SELECT 1 FROM pg_constraint WHERE conname = 'active_directories_enforcement_mode_check') THEN
        ALTER TABLE did.active_directories
            ADD CONSTRAINT active_directories_enforcement_mode_check
            CHECK (enforcement_mode IN ('monitor', 'enforce'));
    END IF;

    IF NOT EXISTS (SELECT 1 FROM pg_constraint WHERE conname = 'active_directories_fallback_action_check') THEN
        ALTER TABLE did.active_directories
            ADD CONSTRAINT active_directories_fallback_action_check
            CHECK (fallback_action IN ('allow', 'deny'));
    END IF;
END $$;

-- ----------------------------------------------------------------------------
-- 005_mfa_device_selfservice.sql
-- ----------------------------------------------------------------------------

-- Device self-service for the AuthNull Authenticator: the columns the app's Home,
-- Account Details and Settings screens read and write, plus the stable key identity
-- its signed API calls authenticate with.
--
-- Extends did.mfa_devices / did.mfa_device_identities from 002_mfa_devices.sql.
--
-- Numbered 005 because 003 and 004 are taken (003_ad_gateways, 004_ad_enforcement_mode).
-- The loop in docker-compose.yml replays every file in this directory against the master
-- AND every org database on each boot, so a duplicate number would either lose a file in
-- a merge or apply two different things under one name.
--
-- Safe to run repeatedly: every statement is IF NOT EXISTS or guarded.

-- ---------------------------------------------------------------------------
-- did.mfa_devices
-- ---------------------------------------------------------------------------
ALTER TABLE did.mfa_devices
    -- key_id: lowercase hex sha256 over the raw DER SPKI of public_key. This is what
    -- the device presents to authenticate a self-service call.
    --
    -- Keyed on the KEY, not the push token or the device id, deliberately:
    --   * push tokens rotate, so authenticating pushToken/refresh with the push token
    --     would need the old token to authorise replacing that same token -- which
    --     fails exactly when it is needed, after the OS has already rotated it;
    --   * device ids are sequential per org, so they are enumerable and leak fleet size.
    -- A key id is stable across app reinstall, 256-bit, and derivable in SQL below.
    ADD COLUMN IF NOT EXISTS key_id text NOT NULL DEFAULT '',

    -- A SECOND keypair whose keystore ACL demands user verification
    -- (kSecAccessControlBiometryCurrentSet / setUserAuthenticationRequired(true)).
    -- The device physically cannot sign with it unless Face ID / fingerprint succeeded,
    -- which is what makes "require biometric" an assurance rather than a client-side
    -- preference. A self-reported uv=1 flag proves nothing: a repackaged APK sets it
    -- without ever prompting.
    ADD COLUMN IF NOT EXISTS biometric_public_key text,
    ADD COLUMN IF NOT EXISTS biometric_key_id text NOT NULL DEFAULT '',

    -- Device-wide push kill switch, distinct from the per-account toggle below.
    ADD COLUMN IF NOT EXISTS push_enabled boolean NOT NULL DEFAULT true,

    -- Reported at enrollment and on refresh; the only way to tell a stale app build
    -- from a server-side problem when a device stops responding.
    ADD COLUMN IF NOT EXISTS app_version text NOT NULL DEFAULT '',
    ADD COLUMN IF NOT EXISTS os_version text NOT NULL DEFAULT '',

    -- Separate from last_used_at: distinguishes "the OS rotated the token" from "this
    -- device answered a challenge", which are different diagnoses when push stops.
    ADD COLUMN IF NOT EXISTS token_updated_at timestamptz,
    ADD COLUMN IF NOT EXISTS updated_at timestamptz NOT NULL DEFAULT now();

-- Backfill key_id from any key already on record.
--
-- Wrapped and guarded because decode() raises on malformed base64: without this a single
-- bad row would abort the whole file, and since the loop applies it to every org database
-- one broken tenant would block the migration for all of them. Devices that fail to
-- decode keep key_id = '' and simply cannot use the self-service API until re-enrolled.
DO $$
BEGIN
    UPDATE did.mfa_devices
       SET key_id = encode(sha256(decode(public_key, 'base64')), 'hex')
     WHERE key_id = ''
       AND public_key IS NOT NULL
       AND public_key <> '';
EXCEPTION WHEN others THEN
    RAISE NOTICE 'mfa_devices.key_id backfill skipped: %', SQLERRM;
END $$;

-- Partial index: legacy rows and any row whose key failed to decode all hold '', and
-- must not collide with each other on it. A plain unique index would reject the second
-- keyless device in an org.
CREATE UNIQUE INDEX IF NOT EXISTS mfa_devices_org_keyid_uq
    ON did.mfa_devices (org_id, key_id) WHERE key_id <> '';

-- ---------------------------------------------------------------------------
-- did.mfa_device_identities
-- ---------------------------------------------------------------------------
-- One phone can answer for several identities (an AD account and a console account,
-- or several orgs). These preferences are per identity, not per device, because the
-- app's Account Details screen is per account.
ALTER TABLE did.mfa_device_identities
    -- Per-account push toggle. NOTE: with the Codes tab client-side only there is no
    -- fallback factor, so turning this off genuinely disables MFA for that account on
    -- this device. The challenge path reports push_disabled rather than
    -- no_device_registered so the login surface can say something true.
    ADD COLUMN IF NOT EXISTS push_enabled boolean NOT NULL DEFAULT true,

    -- Enforced server-side against biometric_public_key above. A client-side-only
    -- version of this flag would have no security value whatsoever.
    ADD COLUMN IF NOT EXISTS require_biometric boolean NOT NULL DEFAULT false,

    -- User-chosen label for this account in the app.
    ADD COLUMN IF NOT EXISTS display_name text NOT NULL DEFAULT '',
    ADD COLUMN IF NOT EXISTS updated_at timestamptz NOT NULL DEFAULT now();

-- Deliberately NO sort_order column. Home-screen ordering spans organisations and each
-- org lives in its own database, so a per-org integer cannot express a global order.
-- Ordering stays client-side.

-- Serves the app's account list, which is always scoped to one device.
CREATE INDEX IF NOT EXISTS mfa_device_identities_device_push_idx
    ON did.mfa_device_identities (device_id, push_enabled);

-- ----------------------------------------------------------------------------
-- 006_mfa_push_activity.sql
-- ----------------------------------------------------------------------------

-- Unified push-MFA activity: one row per challenge across both flows, for the app's
-- Activity tab, the admin audit trail, and the risk-scoring lookback.
--
-- This is a MIRROR, not authoritative state. AD challenge status stays in
-- did.ad_mfa_challenges and platform status stays in Redis; neither moves. Anything that
-- must be correct reads the authoritative store — this table is for history, which those
-- two cannot provide: Redis challenges evaporate after 90 seconds, and the AD table has no
-- source IP, resource or geo.
--
-- Numbered 006: 001-005 are taken.
-- Safe to run repeatedly.

CREATE TABLE IF NOT EXISTS did.mfa_push_activity (
    id         bigserial   PRIMARY KEY,
    org_id     integer     NOT NULL,
    tenant_id  integer     NOT NULL DEFAULT 0,

    -- 'ad' | 'platform'. The two flows key their challenges differently (a sequential
    -- integer vs a UUID), so challenge_ref is text and the pair is what identifies a row.
    flow          text NOT NULL,
    challenge_ref text NOT NULL,

    -- Who was challenged. email is the account the push went to; ad_user is the AD
    -- principal the gateway named, which can differ from it.
    email         text    NOT NULL DEFAULT '',
    identity_kind text    NOT NULL DEFAULT '',
    identity_id   integer NOT NULL DEFAULT 0,
    device_id     bigint,
    ad_user       text    NOT NULL DEFAULT '',

    -- What was being accessed, derived from the SPN / destination the gateway sent.
    resource_name text NOT NULL DEFAULT '',
    resource_type text NOT NULL DEFAULT '',
    resource_id   text NOT NULL DEFAULT '',
    protocol      text NOT NULL DEFAULT '',

    binding_message text NOT NULL DEFAULT '',
    gateway_id      text NOT NULL DEFAULT '',
    session_id      text NOT NULL DEFAULT '',

    -- text, not inet: every access is an equality comparison, and '' is not a valid inet
    -- so an unknown IP would need a NULL and a three-way condition everywhere.
    client_ip text NOT NULL DEFAULT '',

    geo_city         text NOT NULL DEFAULT '',
    geo_region       text NOT NULL DEFAULT '',
    geo_country      text NOT NULL DEFAULT '',
    geo_country_code text NOT NULL DEFAULT '',
    geo_lat          double precision,
    geo_lon          double precision,
    -- 'private' | 'cache' | 'mmdb' | 'api' | '' — so a missing location can be told apart
    -- from a location that resolved to nothing.
    geo_source text NOT NULL DEFAULT '',

    risk_level text NOT NULL DEFAULT '',
    -- jsonb so tuning the rule set never needs a schema change.
    risk_reasons jsonb,

    provider       text NOT NULL DEFAULT '',
    push_transport text NOT NULL DEFAULT '',
    push_error     text NOT NULL DEFAULT '',

    -- pending | approved | denied | expired, matching the existing vocabulary.
    status text NOT NULL DEFAULT 'pending',
    -- 'device' | 'provider_poll' | 'ttl' — how the verdict was reached, which is the
    -- difference between "the user denied it" and "nobody answered".
    resolution_source text NOT NULL DEFAULT '',

    -- sha256 of the token the pushed device must present to read this challenge's full
    -- context. Only the hash is stored: a leaked table must not grant read access.
    fetch_token_sha256 text NOT NULL DEFAULT '',

    -- Set when a fraud alert has been sent, which is also the cooldown claim.
    alerted_at timestamptz,

    created_at   timestamptz NOT NULL DEFAULT now(),
    expires_at   timestamptz,
    responded_at timestamptz
);

-- Idempotent writes: the AD gateway polls every ~5s and both flows can retry, so Create
-- uses ON CONFLICT DO NOTHING against this.
CREATE UNIQUE INDEX IF NOT EXISTS mfa_push_activity_challenge_uq
    ON did.mfa_push_activity (org_id, flow, challenge_ref);

-- Activity tab, and the risk lookback.
CREATE INDEX IF NOT EXISTS mfa_push_activity_email_idx
    ON did.mfa_push_activity (org_id, lower(email), created_at DESC);

-- The app's own history, scoped to one device.
CREATE INDEX IF NOT EXISTS mfa_push_activity_device_idx
    ON did.mfa_push_activity (device_id, created_at DESC) WHERE device_id IS NOT NULL;

-- Serves the "have we seen this IP / country approved before" risk rules without scanning
-- a user's whole history.
CREATE INDEX IF NOT EXISTS mfa_push_activity_approved_origin_idx
    ON did.mfa_push_activity (org_id, lower(email), client_ip, geo_country_code)
    WHERE status = 'approved';

-- The sweeper's reap query. Both flows only expire a challenge when someone polls, so a
-- crashed gateway otherwise leaves rows pending forever and the Activity tab lies.
CREATE INDEX IF NOT EXISTS mfa_push_activity_pending_idx
    ON did.mfa_push_activity (expires_at) WHERE status = 'pending';

-- Retention purge.
CREATE INDEX IF NOT EXISTS mfa_push_activity_created_idx
    ON did.mfa_push_activity (created_at);

-- ----------------------------------------------------------------------------
-- 007_schema_reconciliation.sql
-- ----------------------------------------------------------------------------

-- Reconcile the live schema with what the code expects.
--
-- WHY THIS FILE EXISTS
--
-- Four directories under internal/*/db/migrations hold 21 SQL files that nothing has ever
-- replayed -- there is no migration runner that reads them. Only this directory executes, via
-- the loop at docker-compose.yml:144-165, which applies every file here to the master database
-- and to every org database on each boot.
--
-- Some of those 21 were applied by hand to individual org databases and never transcribed.
-- The result is schema drift in both directions: the alpha org database has objects the master
-- does not, the master has objects alpha does not, and several objects exist in neither while
-- the code that needs them is deployed and mounted. A newly created organisation gets whatever
-- 01_schema.sql plus this directory produces -- so anything only ever hand-applied is simply
-- absent for every future tenant.
--
-- WHY THE FILES WERE NOT JUST MOVED HERE
--
-- Tried, and it fails. Relocating them was verified against both live databases inside a
-- transaction and aborted twice:
--
--   * did.gateway_domain_mappings' migration INSERTs from did.ad_gateways.gateway_id and then
--     DROPs did.ad_gateways.domain_id. Master has no gateway_id, so the INSERT fails there; and
--     on a second pass the DROP has already removed the column the INSERT selects, so it is not
--     re-runnable at all -- which this directory requires, since every file is replayed on
--     every boot.
--   * did.db_hosts' migration is CREATE TABLE IF NOT EXISTS followed by an INSERT naming
--     hostgroup_id. db_hosts already exists on alpha WITHOUT that column, so the CREATE
--     no-oped and the INSERT failed.
--
-- That is the general trap: CREATE TABLE IF NOT EXISTS is idempotent but NOT convergent. When
-- the table already exists in a different shape -- because 01_schema.sql created its own
-- version independently -- the migration silently does nothing and every later statement that
-- depends on its columns fails.
--
-- So this file carries only ADD COLUMN / CREATE TABLE for objects PROVEN missing by querying
-- information_schema on both live databases. No data backfills, no DROP COLUMN, nothing whose
-- correctness depends on the order it ran in relative to 01_schema.sql. Shapes for tables that
-- already exist on alpha are taken from alpha's live definition, because what is running today
-- is a better source of truth than a file written against a different starting schema.
--
-- Every statement is IF NOT EXISTS. Re-running this file must always be a no-op.

-- ---------------------------------------------------------------------------
-- 1. did.auth_logs -- the decision log that has never recorded a row
-- ---------------------------------------------------------------------------
-- THIS IS THE IMPORTANT ONE. policy/repo/auth_decision_repository.go LogAuthDecision writes
-- decision, policy_id, policy_name, match_reason, session_id and mfa_outcome. None of those
-- columns exist, so every insert fails and did.auth_logs holds 0 rows in every database while
-- did.auth_log (singular, a different table) holds the sensor's own events. That is why the
-- policy decision log has always looked empty.
--
-- challenge_id is uuid to match the original migration, but note that ad_mfa_challenges.id is
-- a bigserial -- ad_challenge_id below is the column that actually links a decision to its
-- challenge. challenge_id is kept only because ListAuthDecisions selects it.
ALTER TABLE did.auth_logs
    ADD COLUMN IF NOT EXISTS policy_id        uuid,
    ADD COLUMN IF NOT EXISTS policy_name      text,
    ADD COLUMN IF NOT EXISTS match_reason     text,
    ADD COLUMN IF NOT EXISTS decision         text,
    ADD COLUMN IF NOT EXISTS mfa_outcome      text,
    ADD COLUMN IF NOT EXISTS challenge_id     uuid,
    ADD COLUMN IF NOT EXISTS session_id       text,
    -- Present on alpha, absent on master: monitor-mode context.
    ADD COLUMN IF NOT EXISTS applied_decision text,
    ADD COLUMN IF NOT EXISTS enforcement_mode text,
    ADD COLUMN IF NOT EXISTS ad_challenge_id  bigint;

-- Serves the correlation lookup in ad/src/repository/challenge_context.go, which finds the
-- decision row that caused a challenge, and the decision list in the console.
CREATE INDEX IF NOT EXISTS auth_logs_org_ts_idx
    ON did.auth_logs (org_id, timestamp DESC);
CREATE INDEX IF NOT EXISTS auth_logs_challenge_idx
    ON did.auth_logs (org_id, ad_challenge_id) WHERE ad_challenge_id IS NOT NULL;

-- ---------------------------------------------------------------------------
-- 2. did.blocked_principals -- table missing, endpoints mounted
-- ---------------------------------------------------------------------------
-- /ad/BlockPrincipal, /ad/UnblockPrincipal and /ad/GetBlockedPrincipals are all registered in
-- internal/ad/routes.go and this table exists in no database, so all three fail.
CREATE TABLE IF NOT EXISTS did.blocked_principals (
    id          bigserial    PRIMARY KEY,
    tenant_id   int          NOT NULL,
    org_id      int          NOT NULL,
    principal   text         NOT NULL,   -- always stored lowercase (sAMAccountName)
    domain      text         NOT NULL,   -- always stored lowercase FQDN, e.g. "test.lab"
    reason      text         NOT NULL DEFAULT '',
    blocked_by  text         NOT NULL DEFAULT '',
    blocked_at  timestamptz  NOT NULL DEFAULT now(),
    UNIQUE (tenant_id, principal, domain)
);

CREATE INDEX IF NOT EXISTS blocked_principals_lookup_idx
    ON did.blocked_principals (org_id, domain, principal);

-- ---------------------------------------------------------------------------
-- 3. did.gateway_auth_events -- absent everywhere
-- ---------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS did.gateway_auth_events (
    id                  bigserial   PRIMARY KEY,
    org_id              integer     NOT NULL,
    tenant_id           integer     NOT NULL,
    gateway_id          text        NOT NULL,
    correlation_id      text        NOT NULL,
    protocol            text        NOT NULL,
    principal           text        NOT NULL,
    realm               text        NOT NULL,
    service_spn         text        NOT NULL DEFAULT '',
    client_ip           text        NOT NULL,
    decision            text        NOT NULL,
    reason              text        NOT NULL DEFAULT '',
    upstream_error_code integer     NOT NULL DEFAULT 0,
    challenge_id        text        NOT NULL DEFAULT '',
    ts_unix_ms          bigint      NOT NULL,
    created_at          timestamptz NOT NULL DEFAULT now()
);

CREATE INDEX IF NOT EXISTS gae_org_ts_idx      ON did.gateway_auth_events (org_id, ts_unix_ms DESC);
CREATE INDEX IF NOT EXISTS gae_correlation_idx ON did.gateway_auth_events (org_id, correlation_id);

-- ---------------------------------------------------------------------------
-- 4. Tables alpha has and master does not
-- ---------------------------------------------------------------------------
-- Shapes copied from alpha's live definition. Without these, a NEW organisation's database is
-- created without them and AD policy matching fails for that tenant while working on alpha --
-- the failure mode that is hardest to diagnose, because the feature demonstrably works.

-- Nested group membership, for AD group policy matching.
CREATE TABLE IF NOT EXISTS did.ad_group_nesting (
    child_group_id  integer     NOT NULL,
    parent_group_id integer     NOT NULL,
    ad_id           bigint,
    created_at      timestamptz NOT NULL DEFAULT now(),
    PRIMARY KEY (child_group_id, parent_group_id)
);

CREATE INDEX IF NOT EXISTS ad_group_nesting_parent_idx ON did.ad_group_nesting (parent_group_id);

-- Audit of who was added to or removed from an enrolled set.
CREATE TABLE IF NOT EXISTS did.enrolled_set_changes (
    id         bigserial   PRIMARY KEY,
    org_id     integer     NOT NULL,
    tenant_id  integer     NOT NULL,
    action     text        NOT NULL,
    logoname   text        NOT NULL,
    created_at timestamptz NOT NULL DEFAULT now()
);

CREATE INDEX IF NOT EXISTS enrolled_set_changes_org_idx
    ON did.enrolled_set_changes (org_id, tenant_id, created_at DESC);

-- Gateway-to-domain junction. Deliberately WITHOUT the original migration's INSERT backfill
-- and its DROP of ad_gateways.domain_id: that pair is what made the file non-re-runnable, and
-- alpha still carries domain_id today, so dropping it now would break whatever still reads it.
CREATE TABLE IF NOT EXISTS did.gateway_domain_mappings (
    id         bigserial   PRIMARY KEY,
    org_id     integer     NOT NULL,
    gateway_id text        NOT NULL,
    domain_id  integer     NOT NULL,
    created_at timestamptz NOT NULL DEFAULT now(),
    UNIQUE (gateway_id, domain_id)
);

CREATE INDEX IF NOT EXISTS gdm_gateway_idx ON did.gateway_domain_mappings (gateway_id);
CREATE INDEX IF NOT EXISTS gdm_domain_idx  ON did.gateway_domain_mappings (domain_id);

-- ---------------------------------------------------------------------------
-- 5. did.ad_gateways -- columns alpha has and master does not
-- ---------------------------------------------------------------------------
-- gateway_id and last_seen carry DEFAULTs even though alpha declares them NOT NULL without
-- one: adding a NOT NULL column to a table that already has rows requires a default, and
-- master's ad_gateways may not be empty.
ALTER TABLE did.ad_gateways
    ADD COLUMN IF NOT EXISTS gateway_id  text        NOT NULL DEFAULT '',
    ADD COLUMN IF NOT EXISTS last_seen   timestamptz NOT NULL DEFAULT now(),
    ADD COLUMN IF NOT EXISTS dc_hostname text,
    ADD COLUMN IF NOT EXISTS mode        text        NOT NULL DEFAULT 'monitor',
    ADD COLUMN IF NOT EXISTS fallback    text        NOT NULL DEFAULT 'allow';

-- ---------------------------------------------------------------------------
-- 6. did.ad_groups -- group discovery hints, absent everywhere
-- ---------------------------------------------------------------------------
ALTER TABLE did.ad_groups
    ADD COLUMN IF NOT EXISTS is_privileged_hint bool NOT NULL DEFAULT false,
    ADD COLUMN IF NOT EXISTS member_count       int  NOT NULL DEFAULT 0;

-- ---------------------------------------------------------------------------
-- 7. Multi-host database support -- columns absent everywhere
-- ---------------------------------------------------------------------------
-- The tables exist; these columns do not. As with everything above, the backfill that the
-- original migration paired with them is omitted: it INSERTed into did.db_hosts naming
-- hostgroup_id, which is precisely the column that was missing, so it could never have run.
-- Populating these is an application concern, not a boot-loop one.
ALTER TABLE did.db_hosts
    ADD COLUMN IF NOT EXISTS hostgroup_id INT;

ALTER TABLE did.db_synchronization
    ADD COLUMN IF NOT EXISTS host_id      INT,
    ADD COLUMN IF NOT EXISTS hostgroup_id INT,
    ADD COLUMN IF NOT EXISTS agent_vm_ip  VARCHAR(255);

ALTER TABLE did.db_user
    ADD COLUMN IF NOT EXISTS host_id           INT,
    ADD COLUMN IF NOT EXISTS default_hostgroup INT,
    ADD COLUMN IF NOT EXISTS default_schema    VARCHAR(255);

ALTER TABLE did.database_job_queue
    ADD COLUMN IF NOT EXISTS agent_vm_ip    VARCHAR(255),
    ADD COLUMN IF NOT EXISTS host_vm_ip     VARCHAR(255),
    ADD COLUMN IF NOT EXISTS hostgroup_id   INT,
    ADD COLUMN IF NOT EXISTS default_schema VARCHAR(255);

-- ---------------------------------------------------------------------------
-- 8. Policy JSON defaults -- data, and naturally idempotent
-- ---------------------------------------------------------------------------
-- Both are plain UPDATEs whose WHERE clause stops matching once applied, so replaying them on
-- every boot is free.

-- Give every existing policy the authTypes / policyMode keys the evaluator now reads.
UPDATE did.auth_policy_json
   SET policy_json = policy_json || jsonb_build_object(
           'authTypes',  COALESCE(policy_json->'authTypes',  '["ad"]'::jsonb),
           'policyMode', COALESCE(policy_json->>'policyMode', 'online'))
 WHERE policy_json IS NOT NULL
   AND (policy_json->'authTypes' IS NULL OR policy_json->'policyMode' IS NULL);

-- Retire the "notify" action. Nothing behind it ever sent a notification -- no mail, no alert,
-- no webhook -- so a policy set to notify silently allowed. Rewriting it to allow makes the
-- stored intent match the behaviour that was already happening.
UPDATE did.auth_policy_json
   SET policy_json = jsonb_set(policy_json, '{policyFlow}', '"allow"'::jsonb),
       updated_at  = now()
 WHERE lower(policy_json->>'policyFlow') = 'notify';

-- ----------------------------------------------------------------------------
-- 008_mfa_devices_signing_keys.sql
-- ----------------------------------------------------------------------------

-- Add did.mfa_devices.public_key and .public_key_alg.
--
-- WHY THIS IS A SEPARATE FILE
--
-- 002_mfa_devices.sql already DECLARES both columns. It has declared them for a while. They do not
-- exist on the alpha org database, and they never will, because that file is
--
--     CREATE TABLE IF NOT EXISTS did.mfa_devices (...)
--
-- and the table already existed when the columns were added to the file. IF NOT EXISTS made the
-- whole statement a no-op, so the edit has been inert on every database that had already run it.
-- Nothing errored. Nothing warned. The file and the schema simply disagree, and reading the file
-- tells you the wrong thing.
--
-- That is the same trap 007 documents: CREATE TABLE IF NOT EXISTS is idempotent but NOT convergent.
-- ALTER TABLE ... ADD COLUMN IF NOT EXISTS is both, which is why the fix lives here instead of as
-- another edit to 002.
--
-- WHAT WAS BROKEN
--
-- These two columns hold the device's ECDSA public key. Without them:
--
--   * CompleteEnrollment writes public_key, so enrollment fails outright -- no device can register;
--   * VerifyRequest and VerifyResponse read device.PublicKey, so every signed call under
--     /api/v1/device/* and every challenge response fails.
--
-- In other words the entire Authenticator flow, on a database where every other table looked
-- correct. It surfaced only as a NOTICE from 005's guarded key_id backfill --
-- "column public_key does not exist" -- which is the one place anything in the system mentioned it.
--
-- Safe to run repeatedly.

ALTER TABLE did.mfa_devices
    -- base64 DER SPKI of the device's signing key, and the algorithm label ("ecdsa-p256").
    -- Nullable with no default: a legacy row genuinely has no key, and '' would be
    -- indistinguishable from one that does, which the signature paths check for explicitly.
    ADD COLUMN IF NOT EXISTS public_key     text,
    ADD COLUMN IF NOT EXISTS public_key_alg text;

-- Backfill key_id for any device that already carries a key.
--
-- 005 tried this and skipped, because public_key did not exist yet -- its EXCEPTION handler caught
-- the failure and logged a NOTICE, which is exactly why the whole file did not abort for every
-- other tenant. Now that the column exists, the backfill can actually run.
--
-- Same guard for the same reason: decode() raises on malformed base64, and this directory is
-- replayed against every org database, so one bad row must not block the file for all of them.
DO $$
BEGIN
    UPDATE did.mfa_devices
       SET key_id = encode(sha256(decode(public_key, 'base64')), 'hex')
     WHERE key_id = ''
       AND public_key IS NOT NULL
       AND public_key <> '';
EXCEPTION WHEN others THEN
    RAISE NOTICE 'mfa_devices.key_id backfill skipped: %', SQLERRM;
END $$;

-- ----------------------------------------------------------------------------
-- 009_enrollment_provenance.sql
-- ----------------------------------------------------------------------------

-- Who minted each enrollment invite, and how.
--
-- WHY
--
-- Admin-assisted enrollment lets an org admin generate another user's QR code and hand it over --
-- the only workable path for AD users whose `mail` attribute is empty or routes nowhere, which is
-- common enough to block a rollout on its own.
--
-- But the admin necessarily SEES the token, and an enrollment token is the credential that lets a
-- device register as that user. So the admin could enroll their own phone as someone else and
-- thereafter approve that person's MFA. That is a smaller escalation than it sounds -- an org admin
-- can already trigger an invite to that user's mailbox, and can already change policy -- but it is
-- the kind of thing that must leave a record rather than being merely unlikely.
--
-- The record lives on the enrollment row itself rather than in a separate audit table, because
-- that is where the artifact is: BeginEnrollment supersedes prior invites by setting used = true
-- and never deletes them, so every invite ever minted persists with its provenance attached. A
-- separate table would need its own retention, its own join, and could drift from the thing it
-- describes.
--
-- Numbered 009: 001-008 are taken. Safe to run repeatedly.

ALTER TABLE did.mfa_device_enrollments
    -- did.users.user_id of the person who caused this invite to exist. 0 for invites minted before
    -- this column existed, and for any path with no session behind it.
    ADD COLUMN IF NOT EXISTS invited_by_user_id integer NOT NULL DEFAULT 0,

    -- How it was minted:
    --   'self'      the user generated their own QR while signed in     (no escalation possible)
    --   'admin_qr'  an admin generated it for someone else              (the case worth auditing)
    --   'email'     mailed to the user's own address                    (the token never leaves the mailbox)
    --   ''          minted before this column existed
    --
    -- Text rather than an enum: a new delivery channel should not need a type migration, and the
    -- set is validated in Go where the vocabulary already lives.
    ADD COLUMN IF NOT EXISTS invite_method text NOT NULL DEFAULT '';

-- "Show me every invite an admin generated on someone else's behalf" -- the query an auditor
-- actually runs. Partial, because admin_qr is the rare case and indexing the whole table to find
-- it would be mostly dead weight.
CREATE INDEX IF NOT EXISTS mfa_device_enrollments_admin_minted_idx
    ON did.mfa_device_enrollments (org_id, invited_by_user_id, created_at DESC)
    WHERE invite_method = 'admin_qr';

-- ----------------------------------------------------------------------------
-- 010_provider_config_column.sql
-- ----------------------------------------------------------------------------

-- Make did.ad_mfa_provider_config.config storable, and make one row per org enforceable.
--
-- WHY: SAVING A PROVIDER HAS NEVER WORKED
--
-- The column is jsonb. ProviderConfigStore.Save marshals the config to JSON and then ENCRYPTS it,
-- so the value written is AES-GCM base64(nonce||ciphertext) -- not JSON. Postgres rejects it:
--
--   INSERT INTO did.ad_mfa_provider_config (provider, config, ...)
--        VALUES ('authnull', 'eZ8/Pu7/kncyuTGI3TtzpjdJQ7xdhj8NG3+UpMiD', ...)
--   ERROR: invalid input syntax for type json (SQLSTATE 22P02)
--
-- Every attempt to select an MFA provider in the console has failed with a 500 for as long as the
-- encryption has been there, and both databases hold zero rows to prove it. The consequence is not
-- an error anybody chased: GetProviderForOrg falls back to MFA_PROVIDER when no row exists, so the
-- product kept working on the deployment default and nothing said the choice had not been saved.
--
-- That fallback is what made this invisible, and it is also why it matters. On the env default a
-- vendor provider inherits the DEPLOYMENT's credentials too (okta.go falls back to OKTA_DOMAIN /
-- OKTA_API_TOKEN), so a second tenant onboarded onto the same box has its users looked up in the
-- first tenant's Okta org.
--
-- The value is ciphertext, so the column is text. Nothing reads it with jsonb operators -- the only
-- reference anywhere is the CREATE TABLE in 01_schema.sql -- so nothing is lost by the change.
--
-- Numbered 010: 001-009 are taken. Safe to run repeatedly.

-- 1. jsonb -> text.
--
-- Guarded rather than a bare ALTER: this directory is replayed on every boot, and an unconditional
-- ALTER COLUMN TYPE rewrites the whole table each time even when the type already matches. jsonb to
-- text needs no USING clause -- Postgres renders the existing value as its text form -- and both
-- databases are empty here anyway.
DO $$
BEGIN
    IF EXISTS (
        SELECT 1 FROM information_schema.columns
         WHERE table_schema = 'did' AND table_name = 'ad_mfa_provider_config'
           AND column_name = 'config' AND data_type <> 'text'
    ) THEN
        ALTER TABLE did.ad_mfa_provider_config ALTER COLUMN config TYPE text;
        RAISE NOTICE 'ad_mfa_provider_config.config converted to text';
    END IF;
END $$;

-- 2. One row per org.
--
-- The table's PRIMARY KEY is `id`, a bare sequence, and there is no constraint on org_id at all --
-- but every read is First() by org_id and Save is a FirstOrCreate on org_id. So two concurrent
-- saves could leave two rows for one organisation and reads would pick whichever the planner
-- returned, meaning an admin could set a provider, see it saved, and have the old one still served.
--
-- Safe to add now precisely because saving has never worked: there are no rows, so there are no
-- duplicates to reconcile first.
CREATE UNIQUE INDEX IF NOT EXISTS ad_mfa_provider_config_org_uq
    ON did.ad_mfa_provider_config (org_id);

-- ----------------------------------------------------------------------------
-- 011_user_mfa_config_unique.sql
-- ----------------------------------------------------------------------------

-- One row per (user, tenant, factor) in did.user_mfa_config.
--
-- WHY: THE LOGIN SCREEN LISTS THE SAME FACTOR TWICE AND "ADD ANOTHER METHOD" NEVER WORKS
--
-- did.user_mfa_config is the enrolment record the login screen reads (VerifyUser, and now
-- GetMFAStatus). The table was created with no primary key and no unique index, and
-- MFARepository.AddUserMFAConfig did a blind INSERT -- its duplicate check was commented
-- out. So every re-registration of a factor appended another row:
--
--   user_id | tenant_id | mfa_type | mfa_detail | status
--   ------- + --------- + -------- + ---------- + --------
--        42 |         1 |        9 | Passkey    | Active
--        42 |         1 |        9 | Passkey    | Active   <- second registration
--
-- which is why a user with one passkey sees "Passkey" and then, under "use another method",
-- Passkey again -- and why removing a factor and re-adding it left an Inactive row shadowed
-- by an Active one.
--
-- With this index the enrol path can UPSERT instead, which is also what makes Settings ->
-- MFA -> Update work: re-running setup for a factor the user already has refreshes the row
-- in place rather than adding a second one.
--
-- Numbered 011: 001-010 are taken. Safe to run repeatedly -- this directory is replayed
-- against the master and every org database on every boot.

-- 1. Collapse existing duplicates, keeping one row per (user_id, tenant_id, mfa_type).
--
-- Matched on ctid because the table has no key of its own -- that is the whole problem.
-- Preference order picks the row a login would have honoured anyway: Active first (status
-- casing is inconsistent across writers, hence lower()), then most recently touched.
DELETE FROM did.user_mfa_config d
 WHERE d.ctid <> (
       SELECT k.ctid
         FROM did.user_mfa_config k
        WHERE k.user_id   = d.user_id
          AND k.tenant_id = d.tenant_id
          AND k.mfa_type  = d.mfa_type
        ORDER BY (lower(k.status) = 'active') DESC,
                 k.updated_at DESC NULLS LAST,
                 k.created_at DESC NULLS LAST,
                 k.ctid DESC
        LIMIT 1);

-- 2. Keep it that way. AddUserMFAConfig's ON CONFLICT clause targets exactly these columns,
-- so this index is a hard dependency of the enrol path, not just hygiene.
CREATE UNIQUE INDEX IF NOT EXISTS user_mfa_config_user_tenant_factor_key
    ON did.user_mfa_config (user_id, tenant_id, mfa_type);

-- ----------------------------------------------------------------------------
-- 013_license_state.sql
-- ----------------------------------------------------------------------------

-- Trial state for the on-premise licence.
--
-- WHY
--
-- The on-premise package is downloaded from a public repository and installed with no involvement
-- from Authnull, so there is nothing to activate: the trial has to start itself. First boot records a
-- timestamp here, and thirty days later the console goes read-only. Enforcement -- EvaluateAuth, the
-- challenge lifecycle, the sensor -- is never affected, so a lapse costs the customer administration
-- rather than authentication. See pkg/license.
--
-- ONE ROW, ENFORCED
--
-- A licence covers the deployment, not an organisation, so the CHECK constraint pins the primary key
-- to 1. Without it, two containers booting simultaneously could each insert a row and later reads
-- would take whichever the planner returned -- meaning the trial length would depend on which row
-- won. That is the same class of bug that migration 010 fixed for ad_mfa_provider_config, and it is
-- cheaper to prevent here than to reconcile later.
--
-- MASTER DATABASE ONLY, IN INTENT
--
-- This directory is replayed against the master database AND every organisation database on each
-- boot, so the table will exist in all of them. Only the master copy is read. Harmless, and better
-- than a migration that has to know which database it is running against.
--
-- WHAT THE SIGNATURE IS FOR, AND WHAT IT IS NOT FOR
--
-- signature is an HMAC-SHA256 over the timestamp, keyed on the deployment's own ENCRYPTION_KEY. It
-- makes a casual UPDATE visible to anyone looking -- a support engineer can distinguish "somebody
-- edited this" from "this install really is 12 days old".
--
-- It is NOT an anti-tamper control and must not be treated as one. The customer owns this database.
-- They can drop the volume and reinstall, or move the clock. That is not preventable, and the usual
-- mitigations (hardware fingerprints, hidden markers, refusing to start when time goes backwards)
-- are all defeatable while breaking legitimate restores, migrations and snapshots for honest users.
-- A mismatched signature is therefore LOGGED and the stored value is honoured, because a restored
-- backup is far more likely than fraud.
--
-- Numbered 013, not 011. PR #14 landed its own 011_user_mfa_config_unique.sql concurrently, so two
-- different migrations briefly shared the number 011. The runner globs and sorts the directory with
-- no ledger, so a duplicate number is harmless at runtime -- but it makes the sequence ambiguous to
-- read and invites the next two people to collide on the same number again. Renumbered rather than
-- left to rot. Safe to run repeatedly.

CREATE TABLE IF NOT EXISTS did.license_state (
    id               smallint PRIMARY KEY DEFAULT 1,
    trial_started_at timestamptz NOT NULL,
    signature        text NOT NULL DEFAULT '',
    created_at       timestamptz NOT NULL DEFAULT now(),
    updated_at       timestamptz NOT NULL DEFAULT now(),
    CONSTRAINT license_state_single_row CHECK (id = 1)
);

-- The constraint is added separately for tables created before this migration existed, so a replay
-- against an older database converges rather than silently skipping it. Guarded because ADD
-- CONSTRAINT is not idempotent.
DO $$
BEGIN
    IF NOT EXISTS (
        SELECT 1 FROM pg_constraint
         WHERE conname = 'license_state_single_row'
           AND conrelid = 'did.license_state'::regclass
    ) THEN
        ALTER TABLE did.license_state
            ADD CONSTRAINT license_state_single_row CHECK (id = 1);
        RAISE NOTICE 'license_state_single_row constraint added';
    END IF;
END $$;

-- ----------------------------------------------------------------------------
-- 014_license_documents.sql
-- ----------------------------------------------------------------------------

-- Uploaded licence files, in the master database.
--
-- WHY THE DATABASE AND NOT A FILE
--
-- The console lets an administrator upload their licence, and that upload has to survive:
--
--   * a container restart or image upgrade -- a container filesystem is recreated, so a licence
--     written to a path inside it disappears and the deployment looks unlicensed again;
--   * a read-only mount -- the packaged compose mounts the licence path read-only, which is correct
--     for a file an operator drops in, and unwritable by an upload handler;
--   * more than one replica -- an upload only ever reaches the container that served the request, so
--     the other replicas would still believe the licence was missing.
--
-- The database has none of those problems and is already the thing customers back up.
--
-- The file at LICENSE_FILE stays supported as the BOOTSTRAP path: an air-gapped operator can drop a
-- licence beside the compose file before first boot without touching the console. The loader prefers
-- this table and falls back to that file.
--
-- HISTORY RATHER THAN ONE ROW
--
-- Every upload inserts. The newest row wins, decided by uploaded_at, and nothing is deleted.
--
-- Deliberately not an `active` boolean: two rows both marked active is a state somebody eventually
-- reaches, and then which licence applies depends on query order. "Most recent" cannot be ambiguous.
--
-- Keeping history also makes the obvious mistake recoverable. An administrator renewing a licence can
-- upload the wrong file -- last year's, or another deployment's -- and without history that would
-- overwrite a perfectly good licence with no way back except asking Authnull to reissue.
--
-- customer, license_id and expires_at are DENORMALISED COPIES, extracted after the signature verified
-- and stored only so the console and support can read them without re-verifying. They are display
-- data. Every authorisation decision re-verifies the document itself -- see pkg/license.Verify.
--
-- Numbered 014, following 013_license_state.sql. See the note there about the 011 collision with
-- PR #14. Safe to run repeatedly.

CREATE TABLE IF NOT EXISTS did.license_documents (
    id          bigserial PRIMARY KEY,
    -- The signed licence exactly as uploaded. Verified before it was written, and re-verified on
    -- every read, so this column is never trusted on its own.
    document    text NOT NULL,
    license_id  text NOT NULL DEFAULT '',
    customer    text NOT NULL DEFAULT '',
    expires_at  timestamptz,
    -- did.users.user_id of the administrator who uploaded it. 0 when it arrived by any path without a
    -- session behind it.
    uploaded_by_user_id integer NOT NULL DEFAULT 0,
    uploaded_at timestamptz NOT NULL DEFAULT now()
);

-- The only read this table serves on the hot path: "give me the newest licence". Indexed so it stays
-- a single index lookup however many renewals accumulate.
CREATE INDEX IF NOT EXISTS license_documents_newest_idx
    ON did.license_documents (uploaded_at DESC);

-- ----------------------------------------------------------------------------
-- 015_user_ssh_keys.sql
-- ----------------------------------------------------------------------------

-- SSH public keys registered against a user, in each ORGANISATION database.
--
-- This table is the SSH proxy's entire notion of identity, so most of what follows is about
-- why it has to be, rather than about the columns.
--
-- WHY A KEY AND NOT THE USERNAME
--
-- The SSH protocol gives a proxy no identity channel. The username field carries the TARGET
-- (`account@host`, the CyberArk PSM convention), and everything a client asserts about itself
-- there is attacker-chosen. The only thing a client proves before a session exists is
-- possession of a private key, so possession of a private key whose public half is in this
-- table is the anchor -- the SSH counterpart to resolving an AD principal through did.ad_users.
--
-- The consequence that matters: the principal is resolved HERE and nowhere else. In particular
-- it is never taken from did.jump_servers_connections.user_id, because on a shared account like
-- `oracle` that column holds whoever last checked the account out. Pushing to that person's
-- phone for a session somebody else opened is the precise failure this design exists to
-- prevent.
--
-- A key alone still cannot authenticate. It is the first factor; the proxy chains it to a push
-- approval and refuses the session if either half is missing.
--
-- FINGERPRINT IS THE LOOKUP KEY
--
-- SHA256 in OpenSSH's own presentation -- `SHA256:` followed by unpadded standard base64,
-- exactly what ssh.FingerprintSHA256 and `ssh-keygen -lf` produce. Stored rather than derived
-- at query time so the lookup is an index hit on a connection that has not authenticated yet.
--
-- MD5 fingerprints are not accepted anywhere. They collide, and a collision here is an
-- impersonation.
--
-- WHY THE UNIQUE INDEX IS PARTIAL
--
-- Two live keys with the same fingerprint in one org would make resolution ambiguous, and the
-- only safe answer to an ambiguous identity is to refuse the connection -- so this makes the
-- state unreachable instead. It is scoped `WHERE revoked_at IS NULL` so that revoking a key and
-- registering it again later works, which is ordinary laptop-replacement housekeeping and would
-- otherwise fail against a total unique constraint with no way for an administrator to see why.
--
-- The resolver still refuses duplicates on its own rather than trusting this index, because the
-- index does not cover revoked rows and because a resolver that assumes at most one row is one
-- schema change away from silently picking an arbitrary user.
--
-- REVOCATION IS A TIMESTAMP, NOT A DELETE
--
-- last_used_at on a deleted row is gone, and after an incident the question is always "what did
-- that key reach, and when did it stop". Revoked rows are also what make re-registration of a
-- previously withdrawn key visible instead of looking like a first registration.
--
-- WHO WRITES last_used_at
--
-- The proxy, once per successful authentication, from verifiedPublicKeyCallback -- the callback
-- that runs on the key the client actually signed with. NOT from the offer callback, which fires
-- speculatively as the client's agent asks "would you take this one?" about every key it holds,
-- several times per connection, only one of which is real.
--
-- Nullable on purpose: NULL means "registered and never used", which is a different fact from
-- "used at the epoch" and is the one stale-key review actually asks about.
--
-- Numbered 015, following 014_license_documents.sql. Safe to run repeatedly.

CREATE TABLE IF NOT EXISTS did.user_ssh_keys (
    id           bigserial PRIMARY KEY,

    -- Denormalised copy of the owning organisation. Every org already has its own database, so
    -- this is redundant for isolation -- it is here because did.users carries org_id too, and
    -- because it lets the unique index below say what it means without a join.
    org_id       integer NOT NULL,

    -- did.users.user_id. No foreign key: did.users has no unique constraint this could
    -- reference, and the rest of the PAM schema does not use them either (see
    -- did.jump_server_recordings). The resolver joins and refuses a key whose user has gone.
    user_id      integer NOT NULL,

    -- `SHA256:<unpadded base64>`, as ssh.FingerprintSHA256 renders it. 128 is generous: a
    -- SHA-256 fingerprint is 50 characters including the prefix.
    fingerprint  varchar(128) NOT NULL,

    -- The key in authorized_keys form, kept so an administrator can see what was registered and
    -- so the fingerprint can be recomputed if the format ever changes. Not used for matching.
    public_key   text NOT NULL,

    -- ssh-ed25519, ecdsa-sha2-nistp256, ssh-rsa, ... Display and policy only.
    key_type     varchar(64) NOT NULL DEFAULT '',

    -- Operator-supplied, e.g. "work laptop". Free text, never interpreted.
    label        varchar(255) NOT NULL DEFAULT '',

    created_at   timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,

    -- NULL until the key authenticates a session. Written only by the proxy.
    last_used_at timestamp without time zone,

    -- NULL while the key is live. Set on revocation; the row is never deleted.
    revoked_at   timestamp without time zone
);

-- The proxy's hot path: one index hit, on an unauthenticated connection, before anything else
-- happens. Partial so that revoking and re-registering the same key is possible -- see above.
CREATE UNIQUE INDEX IF NOT EXISTS user_ssh_keys_active_fingerprint_idx
    ON did.user_ssh_keys (org_id, fingerprint)
    WHERE revoked_at IS NULL;

-- Listing a user's keys in the console, and finding every key to revoke when a person leaves.
CREATE INDEX IF NOT EXISTS user_ssh_keys_user_idx
    ON did.user_ssh_keys (org_id, user_id);

-- ----------------------------------------------------------------------------
-- 016_jump_server_liveness.sql
-- ----------------------------------------------------------------------------

-- Liveness for a jump server, so the console can say whether its proxy is running.
--
-- WHY
--
-- did.jump_server describes a jump box an administrator registered: its name, its
-- addresses, which domain it serves. Nothing in it says whether the SSH proxy on that
-- box is actually up. The proxy never announced itself, so "is my proxy running?" could
-- only be answered by logging into the machine -- which is the one question a customer
-- asks about a component they deployed and cannot see.
--
-- The proxy now announces at startup and heartbeats while it runs, and these columns are
-- where that lands.
--
-- WHY last_seen_at RATHER THAN A STATUS COLUMN
--
-- status already exists on this table and means something else: it is the administrative
-- state of the jump server record, set by a person through the console. Liveness is
-- observed, not declared, and overloading one column with both would make "disabled" and
-- "not running" indistinguishable -- two conditions with completely different remedies.
--
-- A timestamp rather than a boolean for the same reason a heartbeat is not a flag:
-- whoever is looking needs to know HOW STALE the answer is. "Last seen 4 seconds ago"
-- and "last seen on Tuesday" are both "not right now", and only one of them is an
-- incident. The staleness threshold is a display decision and deliberately not encoded
-- here.
--
-- WHY THE VERSION IS RECORDED
--
-- A proxy that is running an old binary is the failure that looks like a configuration
-- problem: it connects, it authenticates, and a capability added since its build simply
-- does nothing. The RADIUS bridge has exactly this failure mode documented in its own
-- build script, where an older build sends none of the five context fields and policies
-- scoped by them silently stop applying. Recording the version makes that a question
-- somebody can answer from the console rather than by SSH-ing to the jump box.
--
-- Every column is NULLABLE, and that is deliberate: a jump server registered before this
-- migration, or one whose proxy has never started, has no honest value to put here, and
-- a default would assert something untrue. NULL last_seen_at means "never seen", which
-- is exactly right for a jump box nobody has installed the proxy on yet.

ALTER TABLE did.jump_server
    ADD COLUMN IF NOT EXISTS last_seen_at    timestamptz  NULL,
    ADD COLUMN IF NOT EXISTS proxy_version   varchar(64)  NULL,
    ADD COLUMN IF NOT EXISTS proxy_listen    varchar(128) NULL,
    ADD COLUMN IF NOT EXISTS last_seen_ip    varchar(64)  NULL;

-- Serves the console's "which proxies are live" listing, which orders by staleness.
CREATE INDEX IF NOT EXISTS jump_server_last_seen_idx
    ON did.jump_server (last_seen_at DESC NULLS LAST);

-- ----------------------------------------------------------------------------
-- 017_ssh_recordings.sql
-- ----------------------------------------------------------------------------

-- Session recordings for the SSH proxy: where a recording came from, what it is of,
-- where its bytes live, and how long it is kept.
--
-- WHY
--
-- did.jump_server_recordings was built for the Guacamole web-terminal flow, where a
-- recording belongs to a row in did.jump_servers_connections -- a provisioned credential
-- carrying an epm_user_id, a hashed_password, a protocol and a port. An SSH proxy session
-- has none of those. It has no provisioned credential at all, which is the point of the
-- design: authority is a certificate minted per session and gone in five minutes.
--
-- So an SSH recording arrives with nothing to put in jump_server_connection_id, it takes
-- the column default of 0, and the only route from a recording back to the proxy that
-- made it does not exist. "Show me what happened on this jump server" is unanswerable.
-- These columns make the recording describe itself instead of borrowing a description
-- from a connection record that no longer models anything.
--
-- WHY target_account AND target_host RATHER THAN endpoint
--
-- endpoint is a free-text string and has been used for whatever the caller had. The two
-- questions an audit actually asks are "what did this person do" and "who touched this
-- host", and the second needs the host as a column you can filter and index, not a
-- substring. They are separate columns because they are separate facts: on a shared
-- account, ten people are 'oracle' and the host is what distinguishes what they reached.
--
-- WHY storage_backend AND storage_key RATHER THAN A URL
--
-- recording_url holds a PRESIGNED S3 URL today. That is a credential with an expiry
-- stored as data: anyone who can read the API response can forward it, it goes stale, and
-- the refresh path that exists to renew it parses X-Amz-Date out of the stored string and
-- fails the whole listing when a row is not an S3 URL. It also cannot express an on-prem
-- deployment with no object store at all.
--
-- A backend plus a key says where the bytes are without granting anyone access to them.
-- Access is then authorised per request, against the caller's session, by whatever serves
-- the content -- so revoking somebody's access actually revokes it.
--
-- recording_url stays, and Guacamole rows keep using it. New SSH rows leave it empty.
--
-- WHY hmac AND size_bytes
--
-- The proxy writes an HMAC sidecar next to every recording, and sshproxy.VerifyRecording
-- already checks a file against it. Carrying the digest here is what lets the console say
-- verified / altered / no sidecar rather than asking people to trust the database.
-- size_bytes is for capacity: recordings are unbounded today and the fail-closed default
-- means a full disk on a jump box stops SSH for everyone.
--
-- WHY expires_at
--
-- There is no retention anywhere in the product. A retention control in the console with
-- nothing enforcing it would be a promise the software does not keep, so the column comes
-- before the control does.
--
-- WHY identity_method AND presence_method
--
-- The recorder currently stamps the literal string "publickey+mfa-push" into every
-- recording header. That is true today and will not always be: identity may come from a
-- verifiable credential rather than a registered key, and presence may come from a signed
-- presentation rather than an Okta push. Two small columns now mean that is a new VALUE
-- later rather than a migration against live evidence. They are also what a decision log
-- will join on when it arrives.
--
-- Everything is NULLABLE. A Guacamole row has no honest value for any of it, and a
-- default would assert something untrue about a recording that is evidence.

ALTER TABLE did.jump_server_recordings
    ADD COLUMN IF NOT EXISTS jump_server_id   integer      NULL,
    ADD COLUMN IF NOT EXISTS target_account   varchar(64)  NULL,
    ADD COLUMN IF NOT EXISTS target_host      varchar(255) NULL,
    ADD COLUMN IF NOT EXISTS storage_backend  varchar(16)  NULL,
    ADD COLUMN IF NOT EXISTS storage_key      varchar(512) NULL,
    ADD COLUMN IF NOT EXISTS hmac             varchar(64)  NULL,
    ADD COLUMN IF NOT EXISTS size_bytes       bigint       NULL,
    ADD COLUMN IF NOT EXISTS expires_at       timestamptz  NULL,
    ADD COLUMN IF NOT EXISTS identity_method  varchar(32)  NULL,
    ADD COLUMN IF NOT EXISTS presence_method  varchar(32)  NULL;

-- Backfill the Guacamole rows through the connection they were created against, so one
-- query answers "recordings for this jump server" for both flows. Rows whose connection
-- has gone, or which never had one, keep NULL -- there is no jump server to name.
UPDATE did.jump_server_recordings r
   SET jump_server_id = c.jump_server_id
  FROM did.jump_servers_connections c
 WHERE r.jump_server_connection_id = c.id
   AND r.jump_server_id IS NULL
   AND c.jump_server_id <> 0;

-- The per-proxy recordings list, newest first. session_recording_time is a varchar on
-- this table and sorts lexically; it is included so the index still serves the ORDER BY
-- the existing listing does, rather than leaving it to a sort of the whole partition.
CREATE INDEX IF NOT EXISTS jump_server_recordings_jump_server_idx
    ON did.jump_server_recordings (jump_server_id, session_recording_time DESC);

-- Filtering a proxy's recordings by which machine was reached.
CREATE INDEX IF NOT EXISTS jump_server_recordings_target_host_idx
    ON did.jump_server_recordings (jump_server_id, target_host);

-- The retention sweeper's only query: rows whose bytes are due for deletion.
CREATE INDEX IF NOT EXISTS jump_server_recordings_expires_at_idx
    ON did.jump_server_recordings (expires_at)
    WHERE expires_at IS NOT NULL;


-- ---------------------------------------------------------------------------
-- did.user_ssh_keys: two columns that are cheap now and expensive later.
-- ---------------------------------------------------------------------------
--
-- subject_did binds a registered key to a decentralised identifier, so a key can be
-- something a credential asserts rather than something an administrator typed. Nothing
-- reads it yet. It is here because adding an identity column to a key registry that is
-- already the sole source of truth for production SSH access, with rows that predate it,
-- is materially worse than adding it while the table is young.
--
-- status is the same argument for self-service enrolment. Today an administrator
-- registers every key by hand, which does not survive two hundred operators. The flow
-- that fixes it needs a key to exist in a state that grants nothing yet, and retrofitting
-- that onto live rows means every existing row needs a defensible default and every read
-- needs a filter that did not exist when it was written.
--
-- DEFAULT 'active' is correct for every row that exists: they were all registered by an
-- administrator, which is precisely what approval will mean.

ALTER TABLE did.user_ssh_keys
    ADD COLUMN IF NOT EXISTS subject_did varchar(255) NULL,
    ADD COLUMN IF NOT EXISTS status      varchar(16)  NOT NULL DEFAULT 'active';

-- Resolution must never return a key that is pending approval. The partial index matches
-- the shape the resolver filters on, so the guard stays cheap once the flow exists.
CREATE INDEX IF NOT EXISTS user_ssh_keys_pending_idx
    ON did.user_ssh_keys (org_id, status)
    WHERE status <> 'active';

-- ----------------------------------------------------------------------------
-- 018_ssh_recording_ingest.sql
-- ----------------------------------------------------------------------------

-- Makes a recording ingestible: identified by the session that produced it, deduplicated
-- on replay, and checkable against the bytes we actually received.
--
-- 017 gave a recording somewhere to put its facts -- target host, target account, storage
-- backend and key, hmac, size. What it did not give it was a NAME. Everything there
-- describes the recording; nothing identifies the session, and so nothing joins a
-- recording to the rest of the evidence.
--
-- WHY session_id
--
-- The session id is already the join key everywhere else, and it was not invented for this
-- table. The proxy stamps it into the asciicast header, sends it as requestId on the
-- decision so authn-service's audit row carries it, and puts it in the certificate's
-- KeyId -- where the TARGET's own sshd writes it to auth.log as
--
--     Accepted publickey for ubuntu ... ID authnull-sshproxy:d7bbae886dcfe00d:ubuntu
--
-- That last one is the reason this is a column and not a substring of storage_key. A
-- customer asking "your console says this happened; prove it from MY logs" is answered by
-- grepping their auth.log for the id, and an id you cannot query is an id you cannot
-- answer with. Correlating on a timestamp instead is not evidence, it is a coincidence.
--
-- Nullable, because every Guacamole row predates the concept.
--
-- WHY content_sha256 WHEN THERE IS ALREADY AN hmac
--
-- They answer different questions and neither substitutes for the other.
--
-- The hmac is the PROXY's claim, computed with SSHPROXY_HMAC_KEY, which lives on the jump
-- box and deliberately never reaches this service. It is what proves a recording was
-- produced by that proxy and not altered afterwards -- and only someone holding the key
-- can check it. That is the property worth having, and it is why the key stays there.
--
-- But it leaves this service unable to say anything at all about its own copy. A recording
-- truncated in transit, or altered in the database later, is invisible here: we would hand
-- back bytes and repeat a digest we cannot evaluate.
--
-- content_sha256 is this service's own record of what it received. It proves nothing about
-- the proxy and is not meant to -- it catches corruption between ingest and playback, which
-- is the failure this side can actually detect. Console shows both: "matches what was
-- received" from this column, "verifiable with the proxy key" from the hmac.
--
-- WHY THE UNIQUE INDEX
--
-- Ingest retries. The proxy reports after a session closes, the report is fire-and-forget
-- so that a console outage cannot fail a session, and anything fire-and-forget that is
-- worth doing at all is retried -- which means the same recording arrives twice whenever a
-- response is lost after the write. Without a constraint that is two rows for one session
-- and an audit trail that double-counts.
--
-- On (jump_server_id, storage_key) rather than session_id alone, deliberately: one SSH
-- connection can carry several channels and each is its own recording, so session ids are
-- NOT unique here. storage_key already ends in the channel number.

ALTER TABLE did.jump_server_recordings
    ADD COLUMN IF NOT EXISTS session_id     varchar(64) NULL,
    ADD COLUMN IF NOT EXISTS content_sha256 varchar(64) NULL;

-- "Show me that session", from an id someone read out of their own auth.log.
CREATE INDEX IF NOT EXISTS jump_server_recordings_session_idx
    ON did.jump_server_recordings (session_id)
    WHERE session_id IS NOT NULL;

-- Partial, so the Guacamole rows -- which have no storage_key -- are not forced into it.
CREATE UNIQUE INDEX IF NOT EXISTS jump_server_recordings_storage_idx
    ON did.jump_server_recordings (jump_server_id, storage_key)
    WHERE storage_key IS NOT NULL AND jump_server_id IS NOT NULL;

-- ----------------------------------------------------------------------------
-- 019_jump_server_keys.sql
-- ----------------------------------------------------------------------------

-- The public halves of the three keys a proxy holds, so the console can show them.
--
-- WHY THE CONSOLE NEEDS THEM
--
-- Onboarding a jump server means putting three values somewhere else: the host key
-- fingerprint that operators are asked to trust, the backend public key that goes into a
-- target's authorized_keys, and the CA public key that goes into a target's
-- TrustedUserCAKeys. Today all three are printed by install-sshproxy.sh, once, on the jump
-- box -- so the onboarding wizard cannot show them, and an administrator who closed that
-- terminal has to SSH back in and cat a file.
--
-- A hand-retyped public key is a support ticket. The wizard needs a copy button, and a
-- copy button needs the value.
--
-- WHY THE PROXY REPORTS THEM RATHER THAN THE CONSOLE ASKING
--
-- Same reason as everything else on this channel: a jump box accepts no inbound connection
-- but SSH. The proxy already heartbeats outward every minute; these ride along on a
-- request that was being made anyway.
--
-- PUBLIC HALVES ONLY
--
-- Never the private key, and this is worth stating in the schema because the column names
-- are one careless change away from being wrong. The host key and the CA key are the two
-- most dangerous files on a jump box: the CA can mint a certificate for any account on any
-- host that trusts it, and the host key IS the proxy's identity. Their public halves are
-- safe to publish -- that is what public means, and both are pasted into world-readable
-- files on target machines as part of normal setup.
--
-- Nullable, all three. A proxy that has not reported yet, one built before this existed,
-- and one with no CA configured are all ordinary states; the wizard shows "waiting for the
-- proxy to report" rather than an empty code block that looks copyable.
--
-- WIDTHS
--
-- An ed25519 public key in authorized_keys form is ~80 characters and an RSA-4096 one is
-- ~740, plus a comment. 1024 holds either with room to spare, and is not a limit anybody
-- will discover in production. A SHA-256 fingerprint is 50 characters including the
-- `SHA256:` prefix; 128 leaves room for a format that is not this one.

ALTER TABLE did.jump_server
    ADD COLUMN IF NOT EXISTS host_key_fingerprint varchar(128)  NULL,
    ADD COLUMN IF NOT EXISTS backend_public_key   varchar(1024) NULL,
    ADD COLUMN IF NOT EXISTS ca_public_key        varchar(1024) NULL;

-- ----------------------------------------------------------------------------
-- 020_ssh_user_certificates.sql
-- ----------------------------------------------------------------------------

-- Operator SSH certificates, in each ORGANISATION database.
--
-- WHAT THIS REPLACES
--
-- The SSH proxy used to learn who was connecting from a registered public key
-- (015_user_ssh_keys.sql): every operator's key had to be uploaded and kept in
-- step with their laptops. Instead, an operator who has signed in to the console
-- -- with the console's own SSO and MFA -- asks it to sign whatever key they
-- already have, and gets back a certificate that names them and expires on its
-- own. The proxy forwards the certificate; authn-service verifies it against the
-- CA below and reads the person from it.
--
-- TWO DIFFERENT CAs, ON PURPOSE
--
-- This is the USER CA: it vouches for PEOPLE, to the proxy. It is not the
-- gateway CA in /etc/authnull/sshproxy/ca_key, which vouches for the PROXY, to
-- targets. Targets trust only the gateway CA, so a certificate issued here opens
-- nothing if presented to a target directly.
--
-- ONE ACTIVE CA PER ORGANISATION
--
-- Created on first use by the console, never by hand. The partial unique index
-- makes a second active row unrepresentable, which is what lets two first-ever
-- requests race: both generate a key, one insert wins, both then read the winner.
-- retired_at exists so the CA can be rotated later without deleting the row that
-- signed every certificate in the ledger.
--
-- The private key is stored encrypted with the deployment's ENCRYPTION_KEY
-- (AES-256-GCM, see internal/pam/sshcerts). A database dump alone does not yield
-- a key that can mint an identity.
--
-- THE LEDGER
--
-- Every certificate issued, keyed by its serial. It is what makes revocation
-- possible -- authn-service refuses a certificate whose serial has revoked_at set
-- -- and it is the audit trail: who asked, for which key, from where, valid when.
-- Revocation is a timestamp, not a delete, for the same reason as in 015.
--
-- Numbered 020, following 019_jump_server_keys.sql. Safe to run repeatedly.

CREATE TABLE IF NOT EXISTS did.ssh_user_ca (
    id              serial PRIMARY KEY,
    org_id          integer     NOT NULL,
    public_key      text        NOT NULL,
    private_key_enc text        NOT NULL,
    created_at      timestamptz NOT NULL DEFAULT now(),
    retired_at      timestamptz
);

CREATE UNIQUE INDEX IF NOT EXISTS ssh_user_ca_one_active
    ON did.ssh_user_ca (org_id) WHERE retired_at IS NULL;

CREATE TABLE IF NOT EXISTS did.ssh_user_certs (
    serial          bigint      PRIMARY KEY,
    org_id          integer     NOT NULL,
    ca_id           integer     NOT NULL REFERENCES did.ssh_user_ca (id),
    user_id         integer     NOT NULL,
    principal       text        NOT NULL,
    key_fingerprint text        NOT NULL,
    valid_after     timestamptz NOT NULL,
    valid_before    timestamptz NOT NULL,
    issued_at       timestamptz NOT NULL DEFAULT now(),
    source_ip       text,
    revoked_at      timestamptz
);

CREATE INDEX IF NOT EXISTS ssh_user_certs_by_user
    ON did.ssh_user_certs (org_id, user_id, issued_at DESC);

-- ----------------------------------------------------------------------------
-- 021_gateway_credentials.sql
-- ----------------------------------------------------------------------------

-- Per-gateway client credentials, in each ORGANISATION database.
--
-- WHAT THIS REPLACES
--
-- Every gateway authenticated to the control plane with the same value: the
-- stack's INTERNAL_API_KEY, written into every console.env. One key for every
-- gateway, shared with authn-service, cannot be revoked for one gateway, and a
-- request carrying it can claim to be any gateway -- the heartbeat and the
-- recording upload took the jump server id from the request body.
--
-- Each gateway now gets its own client id and secret when an administrator
-- downloads its config. It exchanges them for a short-lived access token
-- (gateway_tokens) and presents that; the control plane derives the org and
-- the gateway from the token and refuses a body that names another. This is
-- also the precondition for releasing anything sensitive to a gateway -- the
-- vault will hand a reconcile key only to the gateway a job was given to.
--
-- SECRETS ARE STORED AS HASHES
--
-- secret_hash and token_hash are SHA-256 of 256-bit random values. A slow
-- password hash buys nothing for values that cannot be guessed, and costs a
-- hash per heartbeat. A database dump yields neither a usable secret nor a
-- usable token.
--
-- ONE ACTIVE CREDENTIAL PER GATEWAY
--
-- Downloading the config again issues a new credential and revokes the old one,
-- so a leaked console.env is fixed by downloading a fresh one. The partial unique
-- index makes two live credentials for one gateway unrepresentable. Revocation
-- is a timestamp, for the audit trail.
--
-- Numbered 021, following 020_ssh_user_certificates.sql. Safe to run repeatedly.

CREATE TABLE IF NOT EXISTS did.gateway_credentials (
    id             serial      PRIMARY KEY,
    org_id         integer     NOT NULL,
    jump_server_id integer     NOT NULL,
    client_id      text        NOT NULL UNIQUE,
    secret_hash    text        NOT NULL,
    created_at     timestamptz NOT NULL DEFAULT now(),
    created_by     integer,
    last_used_at   timestamptz,
    revoked_at     timestamptz
);

-- 100_gateway_credential_component.sql replaces this index with one per component (a gateway's
-- sshproxy and rdpgw each hold a live credential). This file is replayed on every boot, so once
-- 100 has run, re-creating the old index here fails on any gateway with both: only create it
-- while the newer one doesn't exist yet.
DO $$
BEGIN
  IF to_regclass('did.gateway_credentials_one_active_per_component') IS NULL THEN
    CREATE UNIQUE INDEX IF NOT EXISTS gateway_credentials_one_active
        ON did.gateway_credentials (org_id, jump_server_id) WHERE revoked_at IS NULL;
  END IF;
END $$;

CREATE TABLE IF NOT EXISTS did.gateway_tokens (
    token_hash     text        PRIMARY KEY,
    credential_id  integer     NOT NULL REFERENCES did.gateway_credentials (id),
    org_id         integer     NOT NULL,
    jump_server_id integer     NOT NULL,
    issued_at      timestamptz NOT NULL DEFAULT now(),
    expires_at     timestamptz NOT NULL
);

CREATE INDEX IF NOT EXISTS gateway_tokens_expiry ON did.gateway_tokens (expires_at);

-- ----------------------------------------------------------------------------
-- 022_vault.sql
-- ----------------------------------------------------------------------------

-- The vault, in each ORGANISATION database: secrets the control plane holds for
-- SSH gateways, and a log of every time one was touched.
--
-- WHAT GOES IN IT
--
--   reconcile_key   the private key of an endpoint's authnull-svc account, which
--                   a gateway uses to scan accounts and rotate credentials there.
--                   One per endpoint, released to a gateway only for a job.
--   grant_password  a target account's rotated password, for one grant.
--   grant_key       a target account's rotated SSH private key, for one grant.
--
-- HOW IT IS ENCRYPTED (internal/pam/vault)
--
-- Envelope encryption. Every secret has its own random AES-256-GCM data key; the
-- data key is stored wrapped by a master key derived from the deployment's
-- ENCRYPTION_KEY. The org id, secret id, kind and version are authenticated data
-- on both layers, so a ciphertext copied to another row, another org, or an older
-- version does not decrypt. A database dump yields ciphertext only.
--
-- master_key_version records which master key wrapped the data key, so the master
-- can be rotated later by re-wrapping data keys without touching ciphertext.
--
-- ONE LIVE SECRET PER SLOT
--
-- (org, endpoint, kind, account) has at most one row that is not retired: the
-- partial unique index makes two live reconcile keys for one endpoint, or two
-- live passwords for one account, unrepresentable. Rotation updates the row in
-- place and increments version; retiring keeps the row for the audit trail.
--
-- THE ACCESS LOG
--
-- Every put, rotate, release, refused release and retire, with who asked (a
-- console user or a gateway), for which job, and why. The question after an
-- incident is always "who got this secret, and when" -- the log answers it
-- without the secret ever being in it.
--
-- These are SSH-gateway tables. The did.gateway_auth_events and
-- did.gateway_domain_mappings tables (007) belong to the AD gateway, unrelated.
--
-- Numbered 022, following 021_gateway_credentials.sql. Safe to run repeatedly.

CREATE TABLE IF NOT EXISTS did.vault_secrets (
    id                 uuid        PRIMARY KEY,
    org_id             integer     NOT NULL,
    kind               text        NOT NULL
                       CHECK (kind IN ('reconcile_key', 'grant_password', 'grant_key')),
    endpoint_id        bigint      NOT NULL,
    account            text        NOT NULL,
    version            integer     NOT NULL DEFAULT 1,
    ciphertext         text        NOT NULL,
    wrapped_key        text        NOT NULL,
    master_key_version integer     NOT NULL DEFAULT 1,
    created_at         timestamptz NOT NULL DEFAULT now(),
    rotated_at         timestamptz,
    retired_at         timestamptz
);

CREATE UNIQUE INDEX IF NOT EXISTS vault_secrets_one_live
    ON did.vault_secrets (org_id, endpoint_id, kind, account) WHERE retired_at IS NULL;

CREATE TABLE IF NOT EXISTS did.vault_access_log (
    id             bigserial   PRIMARY KEY,
    org_id         integer     NOT NULL,
    secret_id      uuid        NOT NULL,
    secret_version integer,
    action         text        NOT NULL
                   CHECK (action IN ('put', 'rotate', 'release', 'refuse', 'retire')),
    user_id        integer,
    jump_server_id integer,
    job_id         text,
    purpose        text,
    detail         text,
    at             timestamptz NOT NULL DEFAULT now()
);

CREATE INDEX IF NOT EXISTS vault_access_log_by_secret
    ON did.vault_access_log (org_id, secret_id, at DESC);

-- ----------------------------------------------------------------------------
-- 023_gateway_jobs.sql
-- ----------------------------------------------------------------------------

-- Work the control plane hands to SSH gateways, in each ORGANISATION database.
--
-- WHY A NEW TABLE
--
-- Gateways sit behind NAT and the control plane cannot call them, so work is
-- queued here and a gateway collects it: its heartbeat answer says how many jobs
-- wait, and it claims them over its own authenticated channel. The older
-- did.jump_server_endpoint_jobs table is a Guacamole-era leftover nothing reads;
-- it is left alone rather than repurposed.
--
-- A JOB'S LIFE
--
--   queued   -> claimed  a gateway took it; lease_expires_at bounds how long it
--                        may hold it. A gateway that goes quiet loses the claim
--                        when the lease runs out and the job can be claimed again.
--   claimed  -> done     reported finished, with a result.
--   claimed  -> queued   reported failed with attempts left.
--   claimed  -> failed   reported failed on its last attempt.
--   any open -> expired  not finished by not_after.
--
-- The vault releases a job's secret only while the job is claimed, by the
-- gateway that holds the claim, inside its lease -- which is what "a reconcile
-- key is only ever in a gateway's hands for one job" rests on. A finished job's
-- secret can never be released again.
--
-- ONE OPEN JOB PER ENDPOINT AND KIND
--
-- Pressing Rescan twice queues one scan, not two: the partial unique index makes
-- a second open job for the same endpoint and kind unrepresentable.
--
-- Numbered 023, following 022_vault.sql. Safe to run repeatedly.

CREATE TABLE IF NOT EXISTS did.gateway_jobs (
    id               uuid        PRIMARY KEY,
    org_id           integer     NOT NULL,
    jump_server_id   integer     NOT NULL,
    endpoint_id      bigint      NOT NULL,
    kind             text        NOT NULL
                     CHECK (kind IN ('scan_accounts', 'rotate_credential')),
    payload          jsonb       NOT NULL DEFAULT '{}'::jsonb,
    status           text        NOT NULL DEFAULT 'queued'
                     CHECK (status IN ('queued', 'claimed', 'done', 'failed', 'expired')),
    attempts         integer     NOT NULL DEFAULT 0,
    max_attempts     integer     NOT NULL DEFAULT 3,
    lease_expires_at timestamptz,
    claimed_at       timestamptz,
    completed_at     timestamptz,
    not_after        timestamptz NOT NULL DEFAULT (now() + interval '1 day'),
    result           jsonb,
    error            text,
    created_by       integer,
    created_at       timestamptz NOT NULL DEFAULT now()
);

-- 024_ssh_grants.sql replaces this index with one per account. This file is replayed on every
-- boot, so once 024 has run, re-creating the old index here fails whenever two accounts on one
-- endpoint have open jobs: only create it while the newer one doesn't exist yet.
DO $$
BEGIN
  IF to_regclass('did.gateway_jobs_one_open_per_account') IS NULL THEN
    CREATE UNIQUE INDEX IF NOT EXISTS gateway_jobs_one_open
        ON did.gateway_jobs (org_id, endpoint_id, kind) WHERE status IN ('queued', 'claimed');
  END IF;
END $$;

CREATE INDEX IF NOT EXISTS gateway_jobs_for_gateway
    ON did.gateway_jobs (org_id, jump_server_id, status, created_at);

-- ----------------------------------------------------------------------------
-- 024_ssh_grants.sql
-- ----------------------------------------------------------------------------

-- SSH grants, in each ORGANISATION database: one policy's hold on one account
-- on one endpoint, and the credential issued for it.
--
-- A GRANT'S LIFE
--
--   pending  -> active    the gateway installed a fresh key for the account and
--                         the control plane stored it (vault + sealed grant key).
--   pending  -> failed    the install job ran out of attempts.
--   any      -> disabled  replaced by a newer grant for the same account, or its
--                         policy was edited or deleted. A disabled grant that was
--                         active gets a revoke job, which removes its key.
--
-- ONE ACTIVE GRANT PER ACCOUNT PER ENDPOINT
--
-- The partial unique index makes two live grants for one account on one machine
-- unrepresentable. A new grant for the same account replaces the old one -- the
-- previous holder loses it, and the new install overwrites the key.
--
-- THE GRANT KEY
--
-- The account's private key is stored in the vault (kind grant_key) already
-- encrypted under a per-grant key K. K itself is kept here, sealed under a key
-- derived from ENCRYPTION_KEY with a label distinct from the vault's. A stolen
-- vault table alone yields nothing; step 7 releases K for one session only after
-- MFA approval.
--
-- ALSO IN THIS MIGRATION
--
--   * revoke_credential joins the job kinds, so removing a key never collides
--     with the install job of the grant it removes.
--   * "one open job per endpoint and kind" becomes per endpoint, kind and
--     ACCOUNT (from the job payload), so granting two accounts on one machine
--     queues two jobs. Scan jobs carry no account and keep their old behaviour.
--
-- Numbered 024, following 023_gateway_jobs.sql. Safe to run repeatedly.

CREATE TABLE IF NOT EXISTS did.ssh_grants (
    id               uuid        PRIMARY KEY,
    org_id           integer     NOT NULL,
    policy_id        uuid,
    endpoint_id      bigint      NOT NULL,
    account          text        NOT NULL,
    jump_server_id   integer     NOT NULL,
    status           text        NOT NULL DEFAULT 'pending'
                     CHECK (status IN ('pending', 'active', 'disabled', 'failed')),
    key_fingerprint  text,
    grant_key_sealed text,
    vault_secret_id  uuid,
    disabled_reason  text,
    created_by       integer,
    created_at       timestamptz NOT NULL DEFAULT now(),
    activated_at     timestamptz,
    disabled_at      timestamptz
);

CREATE UNIQUE INDEX IF NOT EXISTS ssh_grants_one_live
    ON did.ssh_grants (org_id, endpoint_id, account) WHERE status IN ('pending', 'active');

CREATE INDEX IF NOT EXISTS ssh_grants_by_policy ON did.ssh_grants (org_id, policy_id);

-- gateway_jobs_kind_check is owned by 042_admin_account.sql; see the note there.

DROP INDEX IF EXISTS did.gateway_jobs_one_open;
CREATE UNIQUE INDEX IF NOT EXISTS gateway_jobs_one_open_per_account
    ON did.gateway_jobs (org_id, endpoint_id, kind, (coalesce(payload->>'account', '')))
    WHERE status IN ('queued', 'claimed');

-- ----------------------------------------------------------------------------
-- 025_ssh_decisions.sql
-- ----------------------------------------------------------------------------

-- SSH decisions, in each ORGANISATION database: one row per decision authn-service
-- makes for an SSH session, and what it released.
--
-- WHY
--
-- A grant's key is in the vault (024). Step 7 opens a session with it, released
-- only after the session was allowed -- and the control plane has to see that
-- for itself rather than take a gateway's word for it. authn-service writes this
-- row when it decides; the gateway then asks for the session's key by the row's
-- id, and the control plane releases it only if:
--
--   * the decision allowed the session,
--   * it was made for the gateway asking (jump_server_id, from the gateway's
--     verified token -- never from the request body),
--   * it names the session the gateway says it is opening,
--   * it is under two minutes old, and
--   * nothing has been released for it before (credential_released_at).
--
-- One decision, one release, one session.
--
-- WRITERS
--
--   authn-service   inserts, once per decision.
--   authnull-service sets credential_released_at and released_grant_id.
--
-- Numbered 025, following 024_ssh_grants.sql. Safe to run repeatedly.

CREATE TABLE IF NOT EXISTS did.ssh_decisions (
    id                     uuid        PRIMARY KEY,
    org_id                 integer     NOT NULL,
    jump_server_id         integer,
    session_id             text        NOT NULL,
    user_id                integer,
    email                  text,
    target_host            text        NOT NULL,
    target_account         text        NOT NULL,
    outcome                text        NOT NULL CHECK (outcome IN ('allow', 'deny')),
    reason                 text,
    mfa_challenge_ref      text,
    decided_at             timestamptz NOT NULL DEFAULT now(),
    credential_released_at timestamptz,
    released_grant_id      uuid
);

CREATE INDEX IF NOT EXISTS ssh_decisions_by_time ON did.ssh_decisions (org_id, decided_at DESC);
CREATE INDEX IF NOT EXISTS ssh_decisions_by_session ON did.ssh_decisions (org_id, session_id);

-- ----------------------------------------------------------------------------
-- 026_gateway_job_backoff.sql
-- ----------------------------------------------------------------------------

-- Gateway jobs wait between attempts, in each ORGANISATION database.
--
-- A failed job went straight back to the queue, so its three attempts were spent
-- within seconds -- before an administrator had finished running an endpoint's
-- setup script, say. not_before holds a failed job back (30s, 1m, 2m, 4m, then
-- every 5m) and lets a job be queued to start a little later.
--
-- Additive: code that does not know the column ignores it, and the default
-- makes every existing and newly inserted row claimable at once.
--
-- Numbered 026, following 025_ssh_decisions.sql. Safe to run repeatedly.

ALTER TABLE did.gateway_jobs ADD COLUMN IF NOT EXISTS not_before timestamptz NOT NULL DEFAULT now();

-- ----------------------------------------------------------------------------
-- 027_endpoint_enrolment.sql
-- ----------------------------------------------------------------------------

-- Endpoint self-enrolment, in each ORGANISATION database.
--
-- An administrator creates an enrolment token for one gateway. A machine that
-- can reach that gateway runs one command, the same on every machine; the
-- gateway passes the token, the machine's hostname and the address it OBSERVED
-- to the control plane, which creates the endpoint (or finds it, for a re-run),
-- issues its own reconcile key and returns the setup script. The first account
-- scan is queued with it. Hundreds of machines then enrol through whatever
-- already runs commands on them -- Ansible, cloud-init, SSM -- with nobody in
-- the console per machine.
--
-- Only the token's SHA-256 is stored. A token is bound to its gateway, expires,
-- has a use limit and can be revoked. Every use is recorded below.
--
-- The gateway's host PUBLIC key is kept on did.jump_server so the console can
-- print the command with the key pinned: the script arrives over SSH, and a
-- pinned host key is what stops anyone between the machine and the gateway
-- from substituting their own.
--
-- Numbered 027, following 026_gateway_job_backoff.sql. Safe to run repeatedly.

CREATE TABLE IF NOT EXISTS did.endpoint_enrol_tokens (
    id             uuid        PRIMARY KEY,
    org_id         integer     NOT NULL,
    jump_server_id integer     NOT NULL,
    name           text,
    token_hash     text        NOT NULL UNIQUE,
    expires_at     timestamptz NOT NULL,
    max_uses       integer     NOT NULL CHECK (max_uses > 0),
    uses           integer     NOT NULL DEFAULT 0,
    created_by     integer,
    created_at     timestamptz NOT NULL DEFAULT now(),
    revoked_at     timestamptz
);

CREATE INDEX IF NOT EXISTS endpoint_enrol_tokens_by_gateway ON did.endpoint_enrol_tokens (org_id, jump_server_id);

CREATE TABLE IF NOT EXISTS did.endpoint_enrolments (
    id             bigserial   PRIMARY KEY,
    org_id         integer     NOT NULL,
    token_id       uuid        NOT NULL,
    jump_server_id integer     NOT NULL,
    machine_id     bigint      NOT NULL,
    hostname       text,
    address        text        NOT NULL,
    created        boolean     NOT NULL,
    at             timestamptz NOT NULL DEFAULT now()
);

CREATE INDEX IF NOT EXISTS endpoint_enrolments_by_token ON did.endpoint_enrolments (org_id, token_id, at DESC);

ALTER TABLE did.jump_server ADD COLUMN IF NOT EXISTS host_public_key text;

-- ----------------------------------------------------------------------------
-- 028_endpoint_decommission.sql
-- ----------------------------------------------------------------------------

-- Decommissioning an endpoint, in each ORGANISATION database.
--
-- A new gateway job kind, "decommission": the gateway logs in as authnull-svc
-- one last time and has the helper remove everything the setup script installed
-- (grant keys, sshd drop-ins, sudoers line, the helper, then the account). The
-- control plane has already ended the endpoint's grants and retired their keys;
-- when the job reports back it retires the reconcile key and marks the endpoint
-- Decommissioned (did.epm_machines.status), which every path that issues keys,
-- scans or lists a gateway's endpoints then skips.
--
-- Numbered 028, following 027_endpoint_enrolment.sql. Safe to run repeatedly.

-- gateway_jobs_kind_check is owned by 042_admin_account.sql; see the note there.

-- ----------------------------------------------------------------------------
-- 029_recording_storage.sql
-- ----------------------------------------------------------------------------

-- Recording storage, in each ORGANISATION database: where an organisation's SSH
-- session recordings are kept, and how each recording got there.
--
-- WHY
--
-- Ingest (018) writes every recording to the control plane's own volume. That
-- is one disk, sized by whoever installed the service, holding evidence that
-- grows without bound. Customers keep evidence in their own object store --
-- S3 (or anything that speaks its API: MinIO, Wasabi, Ceph) or Google Cloud
-- Storage -- under their own retention, locks and encryption.
--
-- HOW A RECORDING MOVES
--
--   1. Ingest writes it to the local volume, as before, and marks it
--      offload_state = 'pending' when the organisation stores elsewhere.
--   2. The offloader uploads it, checks the stored size, and points the row at
--      the object (storage_backend, storage_bucket, storage_object). Only then
--      is the local copy deleted; local_delete_pending covers a crash between
--      the two, so a copy is never orphaned on the volume.
--   3. A failed upload is retried, 30s doubling to 5 minutes, without limit: a
--      bucket that is down for a day loses nothing, it only delays.
--   4. A local copy that no longer matches its ingest digest is never uploaded
--      ('held'): copying altered evidence into the archive would launder it.
--
-- storage_key keeps its meaning -- <org>/<jump server>/<recording>.cast, the
-- recording's identity and the key ingest's upsert matches on -- whichever
-- backend holds the bytes.
--
-- CREDENTIALS
--
-- Never in this table. Either the service's own cloud identity is used
-- ('ambient': an instance role, workload identity, environment), or the
-- credential is sealed in the vault (022) as kind 'storage_credential', at
-- endpoint 0 -- it belongs to the organisation, not to an endpoint.
--
-- Numbered 029, following 028_endpoint_decommission.sql. Safe to run repeatedly.

CREATE TABLE IF NOT EXISTS did.recording_storage (
    org_id               integer     PRIMARY KEY,
    provider             text        NOT NULL DEFAULT 'local'
                         CHECK (provider IN ('local', 's3', 'gcs')),
    bucket               text,
    region               text,
    endpoint             text,
    prefix               text        NOT NULL DEFAULT '',
    path_style           boolean     NOT NULL DEFAULT false,
    sse                  text        NOT NULL DEFAULT ''
                         CHECK (sse IN ('', 'AES256', 'aws:kms')),
    kms_key_id           text,
    credential_mode      text        NOT NULL DEFAULT 'ambient'
                         CHECK (credential_mode IN ('ambient', 'static')),
    credential_secret_id uuid,
    revision             integer     NOT NULL DEFAULT 1,
    updated_by           integer,
    updated_at           timestamptz NOT NULL DEFAULT now(),
    last_test_at         timestamptz,
    last_test_ok         boolean,
    last_test_error      text
);

ALTER TABLE did.jump_server_recordings
    ADD COLUMN IF NOT EXISTS storage_bucket       text,
    ADD COLUMN IF NOT EXISTS storage_object       text,
    ADD COLUMN IF NOT EXISTS offload_state        text
                             CHECK (offload_state IN ('pending', 'done', 'held')),
    ADD COLUMN IF NOT EXISTS offload_attempts     integer NOT NULL DEFAULT 0,
    ADD COLUMN IF NOT EXISTS offload_next_at      timestamptz,
    ADD COLUMN IF NOT EXISTS offload_error        text,
    ADD COLUMN IF NOT EXISTS offloaded_at         timestamptz,
    ADD COLUMN IF NOT EXISTS local_delete_pending boolean NOT NULL DEFAULT false;

CREATE INDEX IF NOT EXISTS jump_server_recordings_offload_due
    ON did.jump_server_recordings (offload_next_at)
    WHERE offload_state = 'pending';

CREATE INDEX IF NOT EXISTS jump_server_recordings_local_delete
    ON did.jump_server_recordings (id)
    WHERE local_delete_pending;

-- The vault holds the organisation's storage credential. vault_secrets_kind_check is owned by
-- 042_admin_account.sql; see the note there.

-- ----------------------------------------------------------------------------
-- 030_siem_outbox.sql
-- ----------------------------------------------------------------------------

-- SIEM outbox, in each ORGANISATION database: security events on their way to
-- the organisation's SIEM.
--
-- WHY
--
-- SSH gateway and control-plane events (sessions, refusals, key releases,
-- endpoint lifecycle) go to the SIEM each tenant configures in Logs Config,
-- through the on-prem Fluent Bit. Fluent Bit buffers once it has an event; this
-- table covers the step before: an event is written here in the same breath as
-- the thing it reports, and the forwarder moves it to Fluent Bit, retrying
-- while Fluent Bit restarts or is unreachable.
--
-- event_id is unique: a gateway that re-sends a batch it is unsure was received
-- adds nothing twice, and the SIEM can deduplicate on the same id.
--
-- Rows are deleted a day after they are sent; one never sent goes after seven
-- days, so an organisation with no SIEM -- or one down for a week -- does not
-- grow this table without bound.
--
-- Numbered 030, following 029_recording_storage.sql. Safe to run repeatedly.

CREATE TABLE IF NOT EXISTS did.siem_outbox (
    id         bigserial   PRIMARY KEY,
    event_id   uuid        NOT NULL UNIQUE,
    log_type   text        NOT NULL DEFAULT 'ssh',
    body       jsonb       NOT NULL,
    created_at timestamptz NOT NULL DEFAULT now(),
    sent_at    timestamptz
);

CREATE INDEX IF NOT EXISTS siem_outbox_unsent
    ON did.siem_outbox (id)
    WHERE sent_at IS NULL;

-- ----------------------------------------------------------------------------
-- 031_siem_output_secrets.sql
-- ----------------------------------------------------------------------------

-- SIEM output secrets, in each ORGANISATION database: the vault holds the
-- secrets of each tenant's Logs Config output.
--
-- WHY
--
-- Logs Config stored a Splunk HEC token, Splunk and Elasticsearch passwords and
-- HTTP custom headers (usually an API key) in plain columns of
-- did.log_output_*; the get API returned them to the browser and the service
-- logged them. From here on they live in the vault (022) as kind
-- 'siem_credential', one secret per tenant at endpoint 0, account
-- 'siem-tenant-<tenant id>'. The columns are left blank; rows saved before this
-- are moved into the vault and blanked by authnull-service on start.
--
-- Numbered 031, following 030_siem_outbox.sql. Safe to run repeatedly.

-- vault_secrets_kind_check is owned by 042_admin_account.sql; see the note there.

-- ----------------------------------------------------------------------------
-- 032_ssh_access_events.sql
-- ----------------------------------------------------------------------------

-- SSH access events, in each ORGANISATION database: what each gateway reported
-- about each connection -- decisions, refusals, session start and end, stored
-- recordings -- kept for the console's SSH access log.
--
-- WHY
--
-- The access log shows one row per SSH access attempt, assembled from the
-- decision (did.ssh_decisions, written by authn-service), the recording
-- (did.jump_server_recordings) and these events. A connection refused at the
-- gateway -- no certificate, a target that is not one of its endpoints --
-- never reaches the decision service, so these events are its only record.
-- The SIEM outbox (030) holds the same events only until they are delivered;
-- this table is the console's own copy, kept whether or not a SIEM is
-- configured.
--
-- event_id is the gateway's: a batch sent twice is stored once.
-- Rows older than SSH_ACCESS_LOG_DAYS (default 180) are deleted hourly.
--
-- Numbered 032, following 031_siem_output_secrets.sql. Safe to run repeatedly.

CREATE TABLE IF NOT EXISTS did.ssh_access_events (
    event_id        uuid        PRIMARY KEY,
    org_id          integer     NOT NULL,
    jump_server_id  integer     NOT NULL,
    event_type      text        NOT NULL,
    outcome         text        NOT NULL,
    reason          text,
    session_id      text,
    decision_id     text,
    principal       text,
    key_fingerprint text,
    src_ip          text,
    target_host     text,
    target_account  text,
    details         jsonb,
    occurred_at     timestamptz NOT NULL,
    received_at     timestamptz NOT NULL DEFAULT now()
);

CREATE INDEX IF NOT EXISTS ssh_access_events_by_time
    ON did.ssh_access_events (org_id, occurred_at DESC);
CREATE INDEX IF NOT EXISTS ssh_access_events_by_session
    ON did.ssh_access_events (session_id)
    WHERE session_id IS NOT NULL;

-- ----------------------------------------------------------------------------
-- 033_splunk_tls_skip_verify.sql
-- ----------------------------------------------------------------------------

-- Splunk outputs, in each ORGANISATION database: an explicit opt-out of TLS
-- certificate verification for a Splunk HEC.
--
-- WHY
--
-- The SIEM renderer (internal/pam/siem) always verified a Splunk HEC's
-- certificate, and an on-prem Splunk usually presents a self-signed one: every
-- event was refused at the TLS handshake. tls_skip_verify lets an
-- administrator say so for one output, deliberately. False -- verify -- unless
-- set, so no existing or future output loses verification by accident.
--
-- Numbered 033, following 032_ssh_access_events.sql. Safe to run repeatedly.

ALTER TABLE did.log_output_splunk
    ADD COLUMN IF NOT EXISTS tls_skip_verify boolean NOT NULL DEFAULT false;

-- ----------------------------------------------------------------------------
-- 034_sudo_elevation.sql
-- ----------------------------------------------------------------------------

-- Sudo elevation, in each ORGANISATION database.
--
-- WHAT
--
-- An administrator grants one operator sudo on one account of one endpoint:
-- "aditya@ may elevate to sshtest on web-vm-01, for these commands (or full
-- sudo), until Friday". That is a did.sudo_grants row. Nothing is installed on
-- the endpoint when it is created.
--
-- When that operator opens an SSH session to that account through the gateway
-- and approves its push, the control plane -- releasing the session's key --
-- records a did.sudo_elevations row and queues a grant_sudo job. The gateway
-- runs it at once: the endpoint helper writes /etc/sudoers.d/authnull-sudo-<account>
-- (checked with visudo) and schedules its own removal at the elevation's expiry.
-- When the session ends, or the elevation expires, or the grant is revoked, a
-- revoke_sudo job removes the file and ends any root process the account's
-- logins still run.
--
-- RULES
--
--   * Elevation needs a second factor: only a decision made with an MFA
--     challenge (did.ssh_decisions.mfa_challenge_ref) elevates.
--   * One live elevation per account per endpoint. While an account is
--     elevated, a second session to it is refused: sudo belongs to the Unix
--     account, so anyone else in it would hold the same rights.
--   * An elevation never outlives its grant, nor max_minutes.
--
-- Numbered 034, following 033_splunk_tls_skip_verify.sql. Safe to run repeatedly.

CREATE TABLE IF NOT EXISTS did.sudo_grants (
    id               uuid        PRIMARY KEY,
    org_id           integer     NOT NULL,
    endpoint_id      bigint      NOT NULL,
    account          text        NOT NULL,
    operator_user_id integer,
    operator_email   text        NOT NULL,
    full_sudo        boolean     NOT NULL DEFAULT false,
    commands         jsonb       NOT NULL DEFAULT '[]'::jsonb,
    max_minutes      integer     NOT NULL DEFAULT 60 CHECK (max_minutes BETWEEN 5 AND 720),
    valid_from       timestamptz NOT NULL DEFAULT now(),
    valid_until      timestamptz,
    reason           text,
    status           text        NOT NULL DEFAULT 'active' CHECK (status IN ('active', 'revoked')),
    created_by       integer,
    created_at       timestamptz NOT NULL DEFAULT now(),
    revoked_at       timestamptz,
    revoked_by       integer,
    revoked_reason   text,
    CHECK (full_sudo OR jsonb_array_length(commands) > 0)
);

CREATE INDEX IF NOT EXISTS sudo_grants_by_slot
    ON did.sudo_grants (org_id, endpoint_id, account) WHERE status = 'active';

CREATE TABLE IF NOT EXISTS did.sudo_elevations (
    id             uuid        PRIMARY KEY,
    org_id         integer     NOT NULL,
    grant_id       uuid        NOT NULL REFERENCES did.sudo_grants (id),
    endpoint_id    bigint      NOT NULL,
    jump_server_id integer     NOT NULL,
    account        text        NOT NULL,
    session_id     text        NOT NULL,
    decision_id    text        NOT NULL,
    operator_email text        NOT NULL,
    full_sudo      boolean     NOT NULL,
    commands       jsonb       NOT NULL,
    status         text        NOT NULL DEFAULT 'pending'
                               CHECK (status IN ('pending', 'active', 'ended', 'failed')),
    expires_at     timestamptz NOT NULL,
    created_at     timestamptz NOT NULL DEFAULT now(),
    installed_at   timestamptz,
    ended_at       timestamptz,
    end_reason     text,
    removed_at     timestamptz
);

-- One live elevation per account per endpoint.
CREATE UNIQUE INDEX IF NOT EXISTS sudo_elevations_one_live
    ON did.sudo_elevations (org_id, endpoint_id, account) WHERE status IN ('pending', 'active');
CREATE INDEX IF NOT EXISTS sudo_elevations_by_session
    ON did.sudo_elevations (org_id, session_id);
CREATE INDEX IF NOT EXISTS sudo_elevations_by_time
    ON did.sudo_elevations (org_id, created_at DESC);

-- gateway_jobs_kind_check is owned by 042_admin_account.sql; see the note there.

-- The endpoint helper's version, read by each account scan. Sudo elevation
-- needs version 2; an endpoint set up before it shows "re-run setup".
ALTER TABLE did.epm_machines ADD COLUMN IF NOT EXISTS helper_version integer;

-- ----------------------------------------------------------------------------
-- 035_password_rotation.sql
-- ----------------------------------------------------------------------------

-- Password rotation for local accounts, in each ORGANISATION database.
--
-- WHY
--
-- Logins through the gateway never use passwords, but a local password is a
-- door that does not go through it: password SSH straight to the machine, the
-- VM console, su. Rotation makes every such password random, known to nobody,
-- and held in the vault for break-glass.
--
-- WHAT
--
--   * did.password_policies: rotate these accounts (or every scanned one) on
--     these endpoints every N days, at this length and complexity; root only
--     when include_root is set. An account with no usable password (locked,
--     key-only) is left locked -- setting one would open a door -- except root
--     under include_root, which is the break-glass password.
--   * did.password_accounts: one row per (endpoint, account) a policy manages:
--     when it was last rotated, when it is due, and why it failed or was
--     skipped. Due rotations are queued from the gateway's heartbeat.
--   * A rotation is two-step so a password is never lost: the gateway stores
--     the new password as account_password_staged, sets it on the machine, and
--     only then is it promoted to account_password. A rotation that fails
--     before the machine changed leaves the current password as it was.
--   * did.password_reveals: an administrator's break-glass reveal, behind an
--     MFA push, shown once. The account is rotated again
--     rerotate_after_reveal_minutes later, so a revealed password does not
--     stay valid.
--
-- Numbered 035, following 034_sudo_elevation.sql. Safe to run repeatedly.

CREATE TABLE IF NOT EXISTS did.password_policies (
    id                            uuid        PRIMARY KEY,
    org_id                        integer     NOT NULL,
    name                          text        NOT NULL,
    status                        text        NOT NULL DEFAULT 'active' CHECK (status IN ('active', 'paused')),
    endpoint_ids                  jsonb       NOT NULL DEFAULT '[]'::jsonb,
    accounts                      jsonb       NOT NULL DEFAULT '[]'::jsonb,
    include_root                  boolean     NOT NULL DEFAULT false,
    interval_days                 integer     NOT NULL DEFAULT 30 CHECK (interval_days BETWEEN 1 AND 365),
    length                        integer     NOT NULL DEFAULT 24 CHECK (length BETWEEN 12 AND 128),
    upper                         boolean     NOT NULL DEFAULT true,
    lower                         boolean     NOT NULL DEFAULT true,
    digits                        boolean     NOT NULL DEFAULT true,
    special                       boolean     NOT NULL DEFAULT true,
    rerotate_after_reveal_minutes integer     NOT NULL DEFAULT 60 CHECK (rerotate_after_reveal_minutes BETWEEN 5 AND 1440),
    created_by                    integer,
    created_at                    timestamptz NOT NULL DEFAULT now(),
    updated_by                    integer,
    updated_at                    timestamptz NOT NULL DEFAULT now(),
    CHECK (upper OR lower OR digits OR special)
);

CREATE TABLE IF NOT EXISTS did.password_accounts (
    org_id      integer     NOT NULL,
    endpoint_id bigint      NOT NULL,
    account     text        NOT NULL,
    policy_id   uuid,
    status      text        NOT NULL DEFAULT 'pending'
                            CHECK (status IN ('pending', 'managed', 'no_password', 'failed')),
    detail      text,
    rotated_at  timestamptz,
    next_due_at timestamptz NOT NULL DEFAULT now(),
    rerotate_at timestamptz,
    revealed_at timestamptz,
    revealed_by integer,
    last_job_id text,
    failures    integer     NOT NULL DEFAULT 0,
    updated_at  timestamptz NOT NULL DEFAULT now(),
    PRIMARY KEY (org_id, endpoint_id, account)
);

CREATE TABLE IF NOT EXISTS did.password_reveals (
    id           uuid        PRIMARY KEY,
    org_id       integer     NOT NULL,
    endpoint_id  bigint      NOT NULL,
    account      text        NOT NULL,
    user_id      integer     NOT NULL,
    email        text        NOT NULL,
    challenge_id integer     NOT NULL,
    status       text        NOT NULL DEFAULT 'pending'
                             CHECK (status IN ('pending', 'approved', 'denied', 'expired', 'shown')),
    created_at   timestamptz NOT NULL DEFAULT now(),
    resolved_at  timestamptz
);
CREATE INDEX IF NOT EXISTS password_reveals_by_time ON did.password_reveals (org_id, created_at DESC);

-- vault_secrets_kind_check and gateway_jobs_kind_check are owned by 042_admin_account.sql; see
-- the note there.

-- ----------------------------------------------------------------------------
-- 036_password_login.sql
-- ----------------------------------------------------------------------------

-- Logging in with a rotated password through the gateway, in each
-- ORGANISATION database.
--
-- A password policy's login_method says what its passwords are for:
--
--   'password' -- the gateway opens sessions to these accounts with the vaulted
--                 password, released once per approved session exactly as a
--                 grant key is (sshgrants.ReleaseForDecision). The operator
--                 never sees it, and Endpoint Policies install no key for
--                 these accounts: one credential per account.
--   'none'     -- rotation and break-glass reveal only; sessions use keys.
--
-- Every managed endpoint also gets an sshd rule from its helper (version 4):
-- password SSH only from its gateway's address, root never by password. Its
-- state, as last applied by a scan, is epm_machines.password_ssh.
--
-- Numbered 036, following 035_password_rotation.sql. Safe to run repeatedly.

ALTER TABLE did.password_policies ADD COLUMN IF NOT EXISTS login_method text NOT NULL DEFAULT 'password';
ALTER TABLE did.password_policies DROP CONSTRAINT IF EXISTS password_policies_login_method_check;
ALTER TABLE did.password_policies ADD CONSTRAINT password_policies_login_method_check
    CHECK (login_method IN ('password', 'none'));

-- 'gateway-only' (applied), or the reason it could not be.
ALTER TABLE did.epm_machines ADD COLUMN IF NOT EXISTS password_ssh text;

ALTER TABLE did.ssh_decisions ADD COLUMN IF NOT EXISTS released_credential text;

-- ----------------------------------------------------------------------------
-- 037_account_credential.sql
-- ----------------------------------------------------------------------------

-- The Credential column: per account, per endpoint, which credential the
-- gateway opens sessions with, in each ORGANISATION database.
--
-- did.password_accounts.credential overrides the rotation profile's
-- login_method for one account on one endpoint:
--   'key'      -- a grant key, whatever the profile says;
--   'password' -- the rotated password (needs a current one);
--   NULL       -- the profile decides ('password' -> password, 'none' -> key).
--
-- Numbered 037, following 036_password_login.sql. Safe to run repeatedly.

ALTER TABLE did.password_accounts ADD COLUMN IF NOT EXISTS credential text;
ALTER TABLE did.password_accounts DROP CONSTRAINT IF EXISTS password_accounts_credential_check;
ALTER TABLE did.password_accounts ADD CONSTRAINT password_accounts_credential_check
    CHECK (credential IS NULL OR credential IN ('key', 'password'));

-- ----------------------------------------------------------------------------
-- 038_password_ssh_exceptions.sql
-- ----------------------------------------------------------------------------

-- Password SSH exceptions, in each ORGANISATION database.
--
-- Every managed endpoint accepts password SSH only from its gateway (036).
-- epm_machines.password_ssh_allow names accounts that may still use password
-- SSH directly -- a shared account people already log in to that way, say
-- -- on that one endpoint. Never root (no password SSH for root at all) and
-- never authnull-svc. The gateway passes the list to the helper on each scan.
--
-- Numbered 038, following 037_account_credential.sql. Safe to run repeatedly.

ALTER TABLE did.epm_machines ADD COLUMN IF NOT EXISTS password_ssh_allow jsonb NOT NULL DEFAULT '[]'::jsonb;

-- ----------------------------------------------------------------------------
-- 039_sso_providers.sql
-- ----------------------------------------------------------------------------

-- Single sign-on to the console with OpenID Connect or GitHub, in each
-- ORGANISATION database.
--
-- A provider belongs to one tenant: its sign-in button is shown on that
-- tenant's login page. Signing in maps the identity provider's VERIFIED email
-- to an existing, active user of that tenant -- never creates one -- and issues
-- the same session a password sign-in does.
--
--   kind 'oidc'   -- any OpenID Connect provider (Google, Okta, Entra ID,
--                    Keycloak, ...): issuer, client id and secret. The ID token
--                    is verified against the issuer's published keys.
--   kind 'github' -- GitHub OAuth: the account's primary, verified email;
--                    optionally membership of github_org.
--
-- The client secret is in the vault (kind sso_client_secret, organisation
-- level, account sso-<provider id>), never in this table.
--
-- Numbered 039, following 038_password_ssh_exceptions.sql. Safe to run repeatedly.

CREATE TABLE IF NOT EXISTS did.sso_providers (
    id                     uuid        PRIMARY KEY,
    org_id                 integer     NOT NULL,
    tenant_id              integer     NOT NULL,
    kind                   text        NOT NULL CHECK (kind IN ('oidc', 'github')),
    name                   text        NOT NULL,
    issuer                 text,
    client_id              text        NOT NULL,
    scopes                 text        NOT NULL DEFAULT '',
    email_claim            text        NOT NULL DEFAULT 'email',
    require_email_verified boolean     NOT NULL DEFAULT true,
    allowed_domains        jsonb       NOT NULL DEFAULT '[]'::jsonb,
    github_org             text,
    enabled                boolean     NOT NULL DEFAULT true,
    created_by             integer,
    created_at             timestamptz NOT NULL DEFAULT now(),
    updated_at             timestamptz NOT NULL DEFAULT now(),
    CHECK (kind <> 'oidc' OR coalesce(issuer, '') <> '')
);
CREATE INDEX IF NOT EXISTS sso_providers_by_tenant ON did.sso_providers (org_id, tenant_id) WHERE enabled;

-- vault_secrets_kind_check is owned by 042_admin_account.sql; see the note there.

-- ----------------------------------------------------------------------------
-- 040_temp_users.sql
-- ----------------------------------------------------------------------------

-- 040_temp_users.sql
--
-- Temporary users: a local account created on an endpoint for one approved SSH
-- session and deleted when it ends.
--
-- An Endpoint Policy that lists the reserved account "temp" lets its operators
-- connect as `temp@host@gateway`. When such a session is approved, the control
-- plane names the operator's account on that endpoint (an-<name>-<hash>), makes
-- a key for the session, records a did.temp_users row and queues a
-- temp_user_add job. The gateway runs it at once: the endpoint helper creates
-- the account (no password, locked), installs the session's public key, and
-- schedules the account's removal at the row's expiry, so it cannot outlive it
-- if the gateway goes away. The gateway then logs in as that account with that
-- key. When the session ends -- or expires -- a temp_user_del job removes the
-- session's key, and the account itself once no other session uses it.
--
-- Numbered 040, following 039_sso_providers.sql. Safe to run repeatedly.

CREATE TABLE IF NOT EXISTS did.temp_users (
    id              uuid        PRIMARY KEY,
    org_id          integer     NOT NULL,
    endpoint_id     bigint      NOT NULL,
    jump_server_id  integer     NOT NULL,
    account         text        NOT NULL,
    operator_email  text        NOT NULL,
    operator_id     integer,
    session_id      text        NOT NULL,
    decision_id     text,
    key_fingerprint text        NOT NULL,
    status          text        NOT NULL DEFAULT 'pending'
                    CHECK (status IN ('pending', 'active', 'ended', 'failed')),
    expires_at      timestamptz NOT NULL,
    created_at      timestamptz NOT NULL DEFAULT now(),
    active_at       timestamptz,
    ended_at        timestamptz,
    end_reason      text,
    removed_at      timestamptz
);
CREATE INDEX IF NOT EXISTS temp_users_by_endpoint ON did.temp_users (org_id, endpoint_id, created_at DESC);
CREATE INDEX IF NOT EXISTS temp_users_by_session ON did.temp_users (org_id, session_id);
CREATE INDEX IF NOT EXISTS temp_users_live ON did.temp_users (org_id, jump_server_id, expires_at)
    WHERE status IN ('pending', 'active');

-- gateway_jobs_kind_check is owned by 042_admin_account.sql; see the note there.

-- ----------------------------------------------------------------------------
-- 041_managed_accounts.sql
-- ----------------------------------------------------------------------------

-- 041_managed_accounts.sql
--
-- Managed temporary accounts: a named local account an administrator creates
-- on an endpoint for a fixed time -- a contractor's or a vendor's -- with a
-- vaulted, rotated password, deleted when the time is up.
--
-- Creating one records a did.managed_accounts row and queues a
-- managed_account_add job. The gateway has the endpoint helper create the
-- account (marked as Authnull's by its GECOS field, with a throwaway random
-- password nobody sees) and schedule its own removal at the expiry. When the
-- gateway reports it created, the account joins the rotation profile chosen
-- for it (did.password_accounts, credential 'password') and its first
-- rotation is queued at once: from then on the password is the vault's, the
-- gateway logs in with it, and a reveal works as for any rotated account.
--
-- At the expiry -- or when an administrator removes it -- a
-- managed_account_del job deletes the account from the endpoint; its vaulted
-- password is retired and it leaves its profile.
--
-- Numbered 041, following 040_temp_users.sql. Safe to run repeatedly.

CREATE TABLE IF NOT EXISTS did.managed_accounts (
    id                uuid        PRIMARY KEY,
    org_id            integer     NOT NULL,
    endpoint_id       bigint      NOT NULL,
    jump_server_id    integer     NOT NULL,
    account           text        NOT NULL,
    password_policy_id uuid       NOT NULL,
    note              text,
    status            text        NOT NULL DEFAULT 'pending'
                      CHECK (status IN ('pending', 'active', 'removing', 'removed', 'failed')),
    expires_at        timestamptz NOT NULL,
    created_by        integer,
    created_at        timestamptz NOT NULL DEFAULT now(),
    active_at         timestamptz,
    ended_at          timestamptz,
    end_reason        text,
    ended_by          integer,
    removed_at        timestamptz
);
CREATE INDEX IF NOT EXISTS managed_accounts_by_endpoint ON did.managed_accounts (org_id, endpoint_id, created_at DESC);
-- One live managed account of a name per endpoint.
CREATE UNIQUE INDEX IF NOT EXISTS managed_accounts_one_live
    ON did.managed_accounts (org_id, endpoint_id, account) WHERE status IN ('pending', 'active', 'removing');
CREATE INDEX IF NOT EXISTS managed_accounts_due ON did.managed_accounts (org_id, jump_server_id, expires_at)
    WHERE status IN ('pending', 'active');

-- gateway_jobs_kind_check is owned by 042_admin_account.sql; see the note there.

-- ----------------------------------------------------------------------------
-- 042_admin_account.sql
-- ----------------------------------------------------------------------------

-- 042_admin_account.sql
--
-- Endpoints onboarded with an existing admin account instead of the setup
-- script (CyberArk calls this a reconcile account).
--
-- An administrator gives an account that already exists on the machine and
-- can use sudo -- its username and password, or private key. The credential is
-- kept in the vault (kind admin_credential, never shown again) and the
-- endpoint's access_mode becomes 'admin'. A bootstrap job then has the gateway
-- log in with it and install the Authnull helper and the grant-key sshd
-- setting through sudo -- the setup script without its authnull-svc account.
-- From then on every job on that endpoint logs in as the admin account and
-- runs the helper through sudo; endpoints set up with the script keep
-- access_mode 'svc' and work as before.
--
-- Numbered 042, following 041_managed_accounts.sql. Safe to run repeatedly.

ALTER TABLE did.epm_machines ADD COLUMN IF NOT EXISTS access_mode text NOT NULL DEFAULT 'svc';
ALTER TABLE did.epm_machines DROP CONSTRAINT IF EXISTS epm_machines_access_mode_check;
ALTER TABLE did.epm_machines ADD CONSTRAINT epm_machines_access_mode_check CHECK (access_mode IN ('svc', 'admin'));
-- The admin account's username, for display; the credential is in the vault.
ALTER TABLE did.epm_machines ADD COLUMN IF NOT EXISTS admin_account text;

-- This file owns the full kind lists of vault_secrets and gateway_jobs. Every migration is
-- replayed in order on each boot, so an earlier file that re-added its own shorter list would
-- reject rows of a later kind and, under set -e, stop every migration after it (024 to 041 used
-- to do exactly that). To add a kind, extend the list here, or move these statements to the new
-- file and delete them here: never leave two files setting the same constraint.
ALTER TABLE did.vault_secrets DROP CONSTRAINT IF EXISTS vault_secrets_kind_check;
ALTER TABLE did.vault_secrets ADD CONSTRAINT vault_secrets_kind_check
    CHECK (kind IN ('reconcile_key', 'grant_password', 'grant_key', 'storage_credential', 'siem_credential',
                    'account_password', 'account_password_staged', 'sso_client_secret', 'admin_credential',
                    -- 053: the organisation's SSH user CA private key.
                    'ssh_user_ca',
                    -- 057: a tenant's ID token signing key (app identity provider).
                    'idp_signing_key',
                    -- 076: a database role's password, current and staged.
                    'db_password', 'db_password_staged',
                    -- 083: a network device's RADIUS secret and TACACS+ key (AuthNull AAA).
                    'radius_device_secret',
                    -- 097: an AuthNull user's device password, as its NT hash (AuthNull AAA MS-CHAPv2).
                    'network_device_password',
                    -- 128: an org's key signing database service-account access tokens.
                    'db_token_signing_key',
                    -- 136: a network device's admin login for SSH sessions through a gateway (PAM).
                    'network_device_login',
                    -- 137: an enrolled AD account's password, current and staged.
                    'ad_password', 'ad_password_staged',
                    -- 139: a service account's automatically rotated secret, until an administrator collects it.
                    'service_account_secret_pending',
                    -- 149: the admin credential a rotation of the endpoint's admin account is about to set.
                    'admin_credential_staged'));

ALTER TABLE did.gateway_jobs DROP CONSTRAINT IF EXISTS gateway_jobs_kind_check;
ALTER TABLE did.gateway_jobs ADD CONSTRAINT gateway_jobs_kind_check
    CHECK (kind IN ('scan_accounts', 'rotate_credential', 'revoke_credential', 'decommission',
                    'grant_sudo', 'revoke_sudo', 'rotate_password', 'temp_user_add', 'temp_user_del',
                    'managed_account_add', 'managed_account_del', 'bootstrap',
                    -- 145: a Windows endpoint's local Administrators and Remote Desktop Users members.
                    'read_local_groups',
                    -- 149: a new password for the Windows endpoint's admin account itself.
                    'rotate_admin_password'));

-- ----------------------------------------------------------------------------
-- 043_local_users.sql
-- ----------------------------------------------------------------------------

-- 043_local_users.sql
--
-- Local users: one place for an endpoint's accounts, without rotation
-- profiles.
--
-- * Per-account rotation. "Rotate this user's password every N days" is a
--   rotation profile of its own, kept out of the profile list: scope_endpoint_id
--   and scope_account name the one account it covers. Shared profiles leave
--   both NULL. An account's own profile takes precedence over any shared one
--   that names it.
--
-- * Add user. A managed account now logs in either with the key Authnull
--   already holds for it (credential 'key': no vaulted password, no rotation)
--   or with a vaulted, rotated password (credential 'password', in its own
--   per-account profile). And it may be permanent: expires_at NULL, removed
--   only when an administrator removes it (endpoint helper version 8).
--
-- * The endpoint's operating system and FQDN, read by each account scan
--   (os_name; fqdn already exists), and which local accounts have a password
--   set (password_state: {"alice": "P", "bob": "L", ...}, from passwd -S).
--
-- Numbered 043, following 042_admin_account.sql. Safe to run repeatedly.

ALTER TABLE did.password_policies ADD COLUMN IF NOT EXISTS scope_endpoint_id bigint;
ALTER TABLE did.password_policies ADD COLUMN IF NOT EXISTS scope_account text;
CREATE UNIQUE INDEX IF NOT EXISTS password_policies_one_per_account
    ON did.password_policies (org_id, scope_endpoint_id, scope_account) WHERE scope_endpoint_id IS NOT NULL;

ALTER TABLE did.managed_accounts ADD COLUMN IF NOT EXISTS credential text NOT NULL DEFAULT 'password';
ALTER TABLE did.managed_accounts DROP CONSTRAINT IF EXISTS managed_accounts_credential_check;
ALTER TABLE did.managed_accounts ADD CONSTRAINT managed_accounts_credential_check CHECK (credential IN ('key', 'password'));
ALTER TABLE did.managed_accounts ALTER COLUMN password_policy_id DROP NOT NULL;
ALTER TABLE did.managed_accounts ALTER COLUMN expires_at DROP NOT NULL;

ALTER TABLE did.epm_machines ADD COLUMN IF NOT EXISTS os_name text;
ALTER TABLE did.epm_machines ADD COLUMN IF NOT EXISTS password_state jsonb;
-- How often a password-credential managed account rotates once created; its
-- own profile is made when the endpoint reports the account exists.
ALTER TABLE did.managed_accounts ADD COLUMN IF NOT EXISTS rotation_interval_days integer;

-- ----------------------------------------------------------------------------
-- 044_policy_sudo.sql
-- ----------------------------------------------------------------------------

-- 044_policy_sudo.sql
--
-- Sudo from SSH policies. An SSH policy may carry ssh.sudo -- full sudo, or
-- named commands, for at most maxMinutes -- and every session it lets in,
-- approved with a second factor, is elevated with it, exactly as a sudo grant
-- elevates one (see 034_sudo_elevation.sql). The standalone grant stays for
-- what was set up with it.
--
-- An elevation now comes from a grant (grant_id) or a policy (policy_id, the
-- auth_policy_json row that allowed the session). Editing, suspending or
-- deleting the policy ends the elevations it gave.
--
-- Numbered 044, following 043_local_users.sql. Safe to run repeatedly.

ALTER TABLE did.sudo_elevations ALTER COLUMN grant_id DROP NOT NULL;
ALTER TABLE did.sudo_elevations ADD COLUMN IF NOT EXISTS policy_id uuid;
ALTER TABLE did.sudo_elevations DROP CONSTRAINT IF EXISTS sudo_elevations_source_check;
ALTER TABLE did.sudo_elevations ADD CONSTRAINT sudo_elevations_source_check
    CHECK (grant_id IS NOT NULL OR policy_id IS NOT NULL);
CREATE INDEX IF NOT EXISTS sudo_elevations_by_policy ON did.sudo_elevations (org_id, policy_id)
    WHERE status IN ('pending', 'active');

-- ----------------------------------------------------------------------------
-- 045_ssh_name_login.sql
-- ----------------------------------------------------------------------------

-- 045_ssh_name_login.sql
--
-- Name logins: `ssh -p 2222 PERSON@ACCOUNT@HOST@GATEWAY`, with no Authnull
-- certificate and no CLI. The typed person is a claim, so the push to their
-- phone is the only factor; authn-service always challenges a name login and
-- limits how many pushes one person can be sent (3 in 5 minutes, and none for
-- 15 minutes after 3 denied or unanswered in a row), counting from this table.
--
-- login is 'name' for those decisions, NULL for certificate logins, so only
-- name logins are counted.
--
-- Numbered 045, following 044_policy_sudo.sql. Safe to run repeatedly.

ALTER TABLE did.ssh_decisions ADD COLUMN IF NOT EXISTS login text;
CREATE INDEX IF NOT EXISTS ssh_decisions_name_pushes
    ON did.ssh_decisions (org_id, lower(email), decided_at DESC) WHERE login = 'name';

-- ----------------------------------------------------------------------------
-- 046_auto_rotate.sql
-- ----------------------------------------------------------------------------

-- 046_auto_rotate.sql
--
-- Take over discovered passwords. When an account scan finds an account with a
-- password set on an endpoint, its rotation is turned on (its own profile,
-- every 30 days, the first at once): the password nobody at Authnull knew is
-- replaced with one only the vault holds. Accounts with no password (key-only,
-- locked) are left alone; the gateway keeps opening them with session keys.
--
-- Never the endpoint's admin account (its vaulted credential would stop
-- working), root only with auto_rotate_root, never an Authnull-added account
-- (managed accounts choose for themselves), and never an account whose
-- rotation an administrator has set or turned off: an own profile in any state
-- means someone decided.
--
-- auto_rotate is on for every endpoint, existing ones included; per endpoint it
-- can be turned off. password_policies.auto marks a profile the scan created.
--
-- Numbered 046, following 045_ssh_name_login.sql. Safe to run repeatedly.

ALTER TABLE did.epm_machines ADD COLUMN IF NOT EXISTS auto_rotate boolean NOT NULL DEFAULT true;
ALTER TABLE did.epm_machines ADD COLUMN IF NOT EXISTS auto_rotate_root boolean NOT NULL DEFAULT false;
ALTER TABLE did.password_policies ADD COLUMN IF NOT EXISTS auto boolean NOT NULL DEFAULT false;

-- ----------------------------------------------------------------------------
-- 047_mfa_activation_code.sql
-- ----------------------------------------------------------------------------

-- 047: activation codes for Authenticator invites, and the per-org onboarding invite switch.
--
-- Per-org database. Replayed on every start (see docker-compose.yml): everything here is
-- IF NOT EXISTS.
--
-- Activation code: an 8-character code printed in the invite email, so a user without a working
-- camera can type it into the app instead of scanning the QR. It belongs to the invite row and
-- so lives and dies with it: it expires with the invite, and a re-sent invite (which marks the
-- old row used) kills the old code. Only a SHA-256 hash is stored. code_attempts counts wrong
-- codes entered against the invite; the invite stops accepting codes at 10.

ALTER TABLE did.mfa_device_enrollments
    ADD COLUMN IF NOT EXISTS activation_code_hash text,
    ADD COLUMN IF NOT EXISTS code_attempts integer NOT NULL DEFAULT 0;

CREATE UNIQUE INDEX IF NOT EXISTS mfa_device_enrollments_activation_code_uq
    ON did.mfa_device_enrollments (org_id, activation_code_hash)
    WHERE activation_code_hash IS NOT NULL AND used = false;

-- Whether creating a user also mails them an Authenticator invite. No row means on.
CREATE TABLE IF NOT EXISTS did.mfa_onboarding_settings (
    org_id      integer     PRIMARY KEY,
    send_invite boolean     NOT NULL DEFAULT true,
    updated_by  integer,
    updated_at  timestamptz NOT NULL DEFAULT now()
);

-- ----------------------------------------------------------------------------
-- 048_mfa_campaigns.sql
-- ----------------------------------------------------------------------------

-- 048: Authenticator enrollment campaigns.
--
-- Per-org database. Replayed on every start (see docker-compose.yml): everything here is
-- IF NOT EXISTS.
--
-- A campaign mails an Authenticator invite to a set of users who have no device yet -- every AD
-- or platform user, the members of some groups, or a list -- and, when it has a deadline, re-sends
-- the invite on the chosen days before it to whoever still has not enrolled.
--
-- mfa_campaign_recipients is both the record of what was sent and the guard against sending it
-- twice: a send happens only after its (campaign, user, stage) row was inserted, so two replicas
-- running the daily reminder job cannot both mail the same person.

CREATE TABLE IF NOT EXISTS did.mfa_enrollment_campaigns (
    id             serial      PRIMARY KEY,
    org_id         integer     NOT NULL,
    identity_kind  text        NOT NULL,             -- ad_user | platform_user
    scope          text        NOT NULL,             -- all | groups | users
    target_ids     jsonb       NOT NULL DEFAULT '[]', -- group ids or user ids, per scope
    tenant_id      integer     NOT NULL DEFAULT 0,    -- 0: every tenant
    deadline       timestamptz,
    reminder_days  jsonb       NOT NULL DEFAULT '[]', -- days before the deadline
    status         text        NOT NULL DEFAULT 'running', -- running | done
    targets        integer     NOT NULL DEFAULT 0,
    invited        integer     NOT NULL DEFAULT 0,
    skipped        integer     NOT NULL DEFAULT 0,
    failed         integer     NOT NULL DEFAULT 0,
    created_by     integer,
    created_at     timestamptz NOT NULL DEFAULT now(),
    finished_at    timestamptz
);

CREATE INDEX IF NOT EXISTS mfa_enrollment_campaigns_deadline
    ON did.mfa_enrollment_campaigns (deadline) WHERE deadline IS NOT NULL;

CREATE TABLE IF NOT EXISTS did.mfa_campaign_recipients (
    id           serial      PRIMARY KEY,
    campaign_id  integer     NOT NULL REFERENCES did.mfa_enrollment_campaigns (id),
    identity_id  integer     NOT NULL,
    tenant_id    integer     NOT NULL DEFAULT 0,
    email        text        NOT NULL,
    stage        text        NOT NULL, -- invite | reminder:<days before deadline>
    sent_at      timestamptz NOT NULL DEFAULT now(),
    error        text
);

CREATE UNIQUE INDEX IF NOT EXISTS mfa_campaign_recipients_once
    ON did.mfa_campaign_recipients (campaign_id, identity_id, stage);

-- ----------------------------------------------------------------------------
-- 049_ad_sensor_credentials.sql
-- ----------------------------------------------------------------------------

-- 049: per-domain credentials for the AD DC sensor.
--
-- Lives in each org's database, like 021_gateway_credentials, and follows the same scheme: a
-- client id and secret are issued when an admin downloads sensor.yml for a domain, the secret is
-- stored only as a SHA-256 hash, and the sensor trades the pair for a short-lived bearer token
-- at /ad/sensor/token.
--
-- A domain may hold several live credentials: it usually has several domain controllers, each
-- running its own sensor with the file downloaded for it. A credential stops working when its
-- domain is deleted or when revoked_at is set.
--
-- Separate from did.gateway_credentials on purpose: those are bound to a PAM jump server, and
-- the PAM gateway auth path stays untouched.
--
-- Replayed on every start (see docker-compose.yml): everything here is IF NOT EXISTS.

CREATE TABLE IF NOT EXISTS did.ad_sensor_credentials (
    id            serial PRIMARY KEY,
    org_id        integer     NOT NULL,
    ad_domain_id  integer     NOT NULL,
    client_id     text        NOT NULL UNIQUE,
    secret_hash   text        NOT NULL,
    created_at    timestamptz NOT NULL DEFAULT now(),
    created_by    integer,
    last_used_at  timestamptz,
    revoked_at    timestamptz
);

CREATE INDEX IF NOT EXISTS ad_sensor_credentials_domain
    ON did.ad_sensor_credentials (org_id, ad_domain_id) WHERE revoked_at IS NULL;

CREATE TABLE IF NOT EXISTS did.ad_sensor_tokens (
    token_hash     text        PRIMARY KEY,
    credential_id  integer     NOT NULL REFERENCES did.ad_sensor_credentials (id),
    org_id         integer     NOT NULL,
    ad_domain_id   integer     NOT NULL,
    issued_at      timestamptz NOT NULL DEFAULT now(),
    expires_at     timestamptz NOT NULL
);

CREATE INDEX IF NOT EXISTS ad_sensor_tokens_expiry ON did.ad_sensor_tokens (expires_at);

-- ----------------------------------------------------------------------------
-- 050_mfa_device_audit.sql
-- ----------------------------------------------------------------------------

-- 050: audit trail for Authenticator devices and AD sensor credentials.
--
-- Per-org database. Replayed on every start (see docker-compose.yml): everything here is
-- IF NOT EXISTS.
--
-- One row per event that changes who can approve sign-ins: a phone enrolled, a phone revoked (by
-- the user from another phone, or by an admin), an enrollment approved, a sensor credential
-- revoked. did.audit_log is a sign-in session log (browser, session length) and does not fit.

CREATE TABLE IF NOT EXISTS did.mfa_device_audit (
    id               bigserial   PRIMARY KEY,
    org_id           integer     NOT NULL,
    action           text        NOT NULL, -- enroll | revoke | approve | sensor_credential_revoke
    device_id        integer,              -- the phone acted on
    credential_id    integer,              -- the sensor credential acted on
    actor_kind       text        NOT NULL, -- admin | device | system
    actor_user_id    integer,              -- did.users.user_id, when an admin acted
    actor_device_id  integer,              -- the phone that acted, when a device acted
    ip               text,
    user_agent       text,
    reason           text,
    created_at       timestamptz NOT NULL DEFAULT now()
);

CREATE INDEX IF NOT EXISTS mfa_device_audit_org_time ON did.mfa_device_audit (org_id, created_at DESC);
CREATE INDEX IF NOT EXISTS mfa_device_audit_device ON did.mfa_device_audit (device_id) WHERE device_id IS NOT NULL;

-- ----------------------------------------------------------------------------
-- 051_mfa_multi_device.sql
-- ----------------------------------------------------------------------------

-- Authenticator: several phones per account, enrollment without a push token, device metadata.
--
-- Idempotent: replayed against the master and every org database on every boot
-- (see docker-compose.yml).

-- The full (org_id, push_transport, push_token) index is replaced by the partial
-- mfa_devices_org_transport_live_token_uq, created in 002 (see the note there for why
-- it lives in that file). Dropped here so a phone can enroll with push_token = ''.
DROP INDEX IF EXISTS did.mfa_devices_org_transport_token_uq;

-- (org_id, push_token) exists on some databases although no migration creates it (found on
-- alpha). It is stricter than the partial index, so while it exists the second tokenless phone
-- in an org fails with a unique violation.
DROP INDEX IF EXISTS did.mfa_devices_org_token_uq;

-- One identity, one phone, replaced by one link per (identity, device): the
-- mfa_device_identities_device_uq index created in 002.
DROP INDEX IF EXISTS did.mfa_device_identities_uq;

ALTER TABLE did.mfa_devices
    -- Reported by the app at enrollment; shown in the device list.
    ADD COLUMN IF NOT EXISTS device_model  text NOT NULL DEFAULT '',
    -- revoked_at set means signed out (by the phone, another phone, an admin or the new-device
    -- email). is_active only says whether a push can reach the phone: a dead token clears it.
    ADD COLUMN IF NOT EXISTS revoked_at    timestamptz,
    ADD COLUMN IF NOT EXISTS revoked_by    integer,
    ADD COLUMN IF NOT EXISTS revoke_reason text NOT NULL DEFAULT '';

-- Per-org Authenticator settings. An org without a row gets the defaults.
CREATE TABLE IF NOT EXISTS did.mfa_device_settings (
    org_id                   integer     PRIMARY KEY,
    max_devices_per_user     integer     NOT NULL DEFAULT 10
                             CHECK (max_devices_per_user BETWEEN 1 AND 10),
    -- Whether the app's own email + password sign-in may add a phone.
    allow_app_password_login boolean     NOT NULL DEFAULT true,
    -- The second check before a new phone is added.
    new_device_check         text        NOT NULL DEFAULT 'email_otp'
                             CHECK (new_device_check IN ('email_otp', 'sibling', 'admin')),
    updated_at               timestamptz NOT NULL DEFAULT now()
);

-- ----------------------------------------------------------------------------
-- 052_external_vault.sql
-- ----------------------------------------------------------------------------

-- External vault: a secret's value can live in the customer's HashiCorp Vault
-- (or OpenBao) instead of in this row.
--
-- The row stays either way. It is the secret's identity -- id, kind, endpoint,
-- account, version -- and what the access log refers to; only the value moves.
--
--   store = 'builtin'    ciphertext and wrapped_key hold the value, as before.
--   store = 'hashicorp'  external_version is the live KV version of
--                        <mount>/data/<prefix>/org-<org>/<id>; ciphertext and
--                        wrapped_key are NULL.
--
-- VAULT_BACKEND picks where new values go (internal/pam/vault/store.go). Rows
-- written before an install switched are moved on start, and logged as 'move'.
--
-- Idempotent: replayed against the master and every org database on every boot.

ALTER TABLE did.vault_secrets
    ADD COLUMN IF NOT EXISTS store            text NOT NULL DEFAULT 'builtin',
    ADD COLUMN IF NOT EXISTS external_version integer;

ALTER TABLE did.vault_secrets ALTER COLUMN ciphertext  DROP NOT NULL;
ALTER TABLE did.vault_secrets ALTER COLUMN wrapped_key DROP NOT NULL;

ALTER TABLE did.vault_secrets DROP CONSTRAINT IF EXISTS vault_secrets_store_check;
ALTER TABLE did.vault_secrets ADD CONSTRAINT vault_secrets_store_check CHECK (
    (store = 'builtin'   AND ciphertext IS NOT NULL AND wrapped_key IS NOT NULL) OR
    (store = 'hashicorp' AND external_version IS NOT NULL AND ciphertext IS NULL AND wrapped_key IS NULL)
);

-- 'move': a value moved from the built-in store to the external vault.
ALTER TABLE did.vault_access_log DROP CONSTRAINT IF EXISTS vault_access_log_action_check;
ALTER TABLE did.vault_access_log ADD CONSTRAINT vault_access_log_action_check
    CHECK (action IN ('put', 'rotate', 'release', 'refuse', 'retire', 'move'));

-- ----------------------------------------------------------------------------
-- 052_mfa_browser_signin.sql
-- ----------------------------------------------------------------------------

-- Authenticator: signing in to the organization from the app through the browser.
--
-- Idempotent: replayed against the master and every org database on every boot
-- (see docker-compose.yml).

-- Whether a phone added through the browser sign-in skips the second check (approval on
-- another phone or an email code). The user has just passed the org's own sign-in and MFA in
-- the browser. Off by default: the org's new_device_check applies as for any sign-in, and
-- new_device_check = 'admin' applies whatever this says.
ALTER TABLE did.mfa_device_settings
    ADD COLUMN IF NOT EXISTS browser_signin_skips_check boolean NOT NULL DEFAULT false;

-- ----------------------------------------------------------------------------
-- 053_mfa_number_matching.sql
-- ----------------------------------------------------------------------------

-- Authenticator: number matching on console sign-in pushes.
--
-- Idempotent: replayed against the master and every org database on every boot
-- (see docker-compose.yml).

-- When the sign-in screen shows a number the user must pick on the phone: 'off' (default),
-- 'high_risk' (only when the sign-in scores high risk) or 'always'. Only console sign-in
-- pushes carry one; AD, VPN and database prompts have no screen to show it on.
ALTER TABLE did.mfa_device_settings
    ADD COLUMN IF NOT EXISTS number_matching varchar(16) NOT NULL DEFAULT 'off';

-- ----------------------------------------------------------------------------
-- 053_ssh_user_ca_in_vault.sql
-- ----------------------------------------------------------------------------

-- The SSH user CA private key moves into the vault.
--
-- did.ssh_user_ca kept the CA's private key in private_key_enc, sealed under
-- ENCRYPTION_KEY: the one secret that signs every user and web-terminal
-- certificate, and the only one the vault did not hold. It is now a vault
-- secret of kind 'ssh_user_ca' (the kind is added to vault_secrets_kind_check
-- in 042, which owns that list), so it is kept wherever the install keeps its
-- secrets -- including the customer's HashiCorp Vault -- and every use of it is
-- in the vault access log.
--
-- The row keeps the CA's identity and public key; vault_secret_id names its
-- private key. A row still holding private_key_enc is moved by the service on
-- start and on first use (internal/pam/sshcerts), which then clears the column.
--
-- Idempotent: replayed against the master and every org database on every boot.

ALTER TABLE did.ssh_user_ca ADD COLUMN IF NOT EXISTS vault_secret_id uuid;
ALTER TABLE did.ssh_user_ca ALTER COLUMN private_key_enc DROP NOT NULL;

ALTER TABLE did.ssh_user_ca DROP CONSTRAINT IF EXISTS ssh_user_ca_key_check;
ALTER TABLE did.ssh_user_ca ADD CONSTRAINT ssh_user_ca_key_check
    CHECK (private_key_enc IS NOT NULL OR vault_secret_id IS NOT NULL);

-- ----------------------------------------------------------------------------
-- 054_mfa_push_factor.sql
-- ----------------------------------------------------------------------------

-- Authenticator: Push as a second factor a tenant can offer at console sign-in.
--
-- Idempotent: replayed against the master and every org database on every boot
-- (see docker-compose.yml).

-- The factor catalogue (did.mfa_config) had no Push row, so a tenant could not choose it under
-- Tenant Configuration > Authentication factors and /mfa/status never listed it. Added beside
-- each catalogue's TOTP row, under that row's tenant, like the rest of the catalogue. A database
-- whose catalogue is still empty is skipped: new-tenant set-up seeds Push itself, and the
-- catalogue's ids are positional there. Offered, not turned on: an administrator picks it.
--
-- Name and description are both 'Push', as TOTP's and Passkey's are: the console matches on
-- the name, and the label comes from GetMFAStatus ("AuthNull Authenticator").
INSERT INTO did.mfa_config (tenant_id, name, description, status, factor_type, is_default)
SELECT DISTINCT c.tenant_id, 'Push', 'Push', 'Active', 'SECONDARY', false
FROM did.mfa_config c
WHERE c.name = 'TOTP'
  AND NOT EXISTS (
      SELECT 1 FROM did.mfa_config p
      WHERE p.name = 'Push' AND p.tenant_id IS NOT DISTINCT FROM c.tenant_id
  );

-- ----------------------------------------------------------------------------
-- 055_mfa_user_default.sql
-- ----------------------------------------------------------------------------

-- The second factor a user chose as their default (POST /mfa/default). Without a row, the
-- default is the first enrolled factor in the tenant's order, as before.
--
-- Idempotent: replayed against the master and every org database on every boot
-- (see docker-compose.yml).
CREATE TABLE IF NOT EXISTS did.user_mfa_default (
    user_id    integer     NOT NULL,
    tenant_id  integer     NOT NULL,
    factor_id  integer     NOT NULL, -- did.mfa_config.id
    updated_at timestamptz NOT NULL DEFAULT now(),
    PRIMARY KEY (user_id, tenant_id)
);

-- ----------------------------------------------------------------------------
-- 056_ad_fallback_deny_default.sql
-- ----------------------------------------------------------------------------

-- 056_ad_fallback_deny_default.sql
--
-- New AD directories fail CLOSED by default: when the DC sensor cannot reach Authnull, sign-ins
-- are refused rather than let in without MFA. Fail-open stays available, but as an explicit
-- choice (fallback_action = 'allow'); SanitiseFallbackAction now also maps anything that is not
-- an explicit "allow" to "deny".
--
-- Existing rows are not changed: each keeps the fallback an admin chose (or was defaulted to).
--
-- Numbered 056, following 055_mfa_user_default.sql. Safe to run repeatedly.

DO $$
BEGIN
    IF EXISTS (SELECT 1 FROM information_schema.columns
                WHERE table_schema = 'did' AND table_name = 'active_directories'
                  AND column_name = 'fallback_action') THEN
        ALTER TABLE did.active_directories ALTER COLUMN fallback_action SET DEFAULT 'deny';
    END IF;
END
$$;

-- ----------------------------------------------------------------------------
-- 057_app_idp.sql
-- ----------------------------------------------------------------------------

-- AuthNull as an identity provider for applications (OpenID Connect now, SAML
-- later), in each ORGANISATION database. See docs/APP-IDP-PLAN.md.
--
-- An application is registered per tenant. Its users sign in on AuthNull's
-- hosted pages: first with their directory (Entra now, AD later -- the
-- password is never checked by AuthNull itself), then with an AuthNull push,
-- and the application receives a signed ID token. Nothing here creates users:
-- they are the directory users the existing syncs bring into did.ad_users.
--
--   idp_signing_keys     RS256 keys that sign ID tokens, per tenant. The
--                        private key is a vault secret (kind idp_signing_key,
--                        organisation level, account idp-key-<kid>); the row
--                        keeps the public half, published at the tenant's JWKS.
--                        At most one active key per tenant; a 'next' key is
--                        published before it is used, so relying parties have
--                        cached it by the time it signs.
--   idp_apps             one registered application.
--   idp_oidc_clients     its OpenID Connect client. The client secret is
--                        random (256 bits) and kept only as a SHA-256 hash:
--                        AuthNull verifies it and never sends it anywhere.
--                        A public client (token_endpoint_auth_method 'none')
--                        has no secret and must use PKCE.
--   idp_app_assignments  who may sign in to an application: a directory user
--                        (did.ad_users.id) or a directory group, by name.
--   idp_login_sources    the directories a tenant's users sign in from. An
--                        'entra' source signs users in with the tenant's Entra
--                        connection (did.entra_config, from Identity Sources);
--                        'ad' is reserved for AD sign-in.
--
-- vault_secrets_kind_check is owned by 042_admin_account.sql; the new kind is
-- added there.
--
-- Numbered 057, following 056_ad_fallback_deny_default.sql. Safe to run repeatedly.

CREATE TABLE IF NOT EXISTS did.idp_signing_keys (
    kid             text        PRIMARY KEY,
    org_id          integer     NOT NULL,
    tenant_id       integer     NOT NULL,
    alg             text        NOT NULL DEFAULT 'RS256' CHECK (alg IN ('RS256')),
    public_key_pem  text        NOT NULL,
    cert_pem        text        NOT NULL,
    status          text        NOT NULL CHECK (status IN ('next', 'active', 'retired')),
    vault_secret_id uuid        NOT NULL,
    created_at      timestamptz NOT NULL DEFAULT now(),
    activated_at    timestamptz,
    retired_at      timestamptz
);
CREATE UNIQUE INDEX IF NOT EXISTS idp_signing_keys_one_active
    ON did.idp_signing_keys (org_id, tenant_id) WHERE status = 'active';
CREATE INDEX IF NOT EXISTS idp_signing_keys_by_tenant ON did.idp_signing_keys (org_id, tenant_id);

CREATE TABLE IF NOT EXISTS did.idp_apps (
    id          uuid        PRIMARY KEY,
    org_id      integer     NOT NULL,
    tenant_id   integer     NOT NULL,
    name        text        NOT NULL,
    protocol    text        NOT NULL CHECK (protocol IN ('oidc', 'saml')),
    enabled     boolean     NOT NULL DEFAULT true,
    logo_url    text        NOT NULL DEFAULT '',
    mfa_mode    text        NOT NULL DEFAULT 'always' CHECK (mfa_mode IN ('always')),
    created_by  integer,
    created_at  timestamptz NOT NULL DEFAULT now(),
    updated_at  timestamptz NOT NULL DEFAULT now()
);
CREATE INDEX IF NOT EXISTS idp_apps_by_tenant ON did.idp_apps (org_id, tenant_id);

CREATE TABLE IF NOT EXISTS did.idp_oidc_clients (
    app_id                     uuid        PRIMARY KEY REFERENCES did.idp_apps (id) ON DELETE CASCADE,
    org_id                     integer     NOT NULL,
    tenant_id                  integer     NOT NULL,
    client_id                  text        NOT NULL UNIQUE,
    client_secret_hash         text,
    token_endpoint_auth_method text        NOT NULL
        CHECK (token_endpoint_auth_method IN ('client_secret_basic', 'client_secret_post', 'none')),
    redirect_uris              jsonb       NOT NULL DEFAULT '[]'::jsonb,
    post_logout_redirect_uris  jsonb       NOT NULL DEFAULT '[]'::jsonb,
    allowed_scopes             jsonb       NOT NULL DEFAULT '["openid", "profile", "email"]'::jsonb,
    require_pkce               boolean     NOT NULL DEFAULT true,
    secret_rotated_at          timestamptz,
    CHECK ((token_endpoint_auth_method = 'none') = (client_secret_hash IS NULL)),
    CHECK (token_endpoint_auth_method <> 'none' OR require_pkce)
);

CREATE TABLE IF NOT EXISTS did.idp_app_assignments (
    app_id         uuid        NOT NULL REFERENCES did.idp_apps (id) ON DELETE CASCADE,
    org_id         integer     NOT NULL,
    principal_type text        NOT NULL CHECK (principal_type IN ('user', 'group')),
    principal      text        NOT NULL,
    created_by     integer,
    created_at     timestamptz NOT NULL DEFAULT now()
);
CREATE UNIQUE INDEX IF NOT EXISTS idp_app_assignments_unique
    ON did.idp_app_assignments (app_id, principal_type, lower(principal));

CREATE TABLE IF NOT EXISTS did.idp_login_sources (
    id                 uuid        PRIMARY KEY,
    org_id             integer     NOT NULL,
    tenant_id          integer     NOT NULL,
    kind               text        NOT NULL CHECK (kind IN ('entra', 'ad')),
    identity_source_id integer     NOT NULL,
    priority           integer     NOT NULL DEFAULT 100,
    domain_suffixes    jsonb       NOT NULL DEFAULT '[]'::jsonb,
    enabled            boolean     NOT NULL DEFAULT true,
    ldap_urls          jsonb       NOT NULL DEFAULT '[]'::jsonb,
    ldap_ca_cert       text        NOT NULL DEFAULT '',
    bind_format        text        NOT NULL DEFAULT 'upn' CHECK (bind_format IN ('upn', 'down_level')),
    created_by         integer,
    created_at         timestamptz NOT NULL DEFAULT now(),
    updated_at         timestamptz NOT NULL DEFAULT now()
);
CREATE UNIQUE INDEX IF NOT EXISTS idp_login_sources_one_per_directory
    ON did.idp_login_sources (org_id, tenant_id, identity_source_id);

-- ----------------------------------------------------------------------------
-- 058_idp_login_source_no_sso_provider.sql
-- ----------------------------------------------------------------------------

-- An Entra login source signs users in with the tenant's Entra connection.
--
-- 057 had each 'entra' login source name a console SSO provider
-- (did.sso_providers) to perform the Entra sign-in, so an administrator typed
-- the same Entra app's client id and secret twice: once in Identity Sources
-- for the directory sync, once as a sign-in provider. The sign-in now uses the
-- sync's own connection (did.entra_config), and the console's SSO is no
-- longer involved. 057 no longer creates the column; this removes it, with
-- the CHECK that required it, where 057 already did.
--
-- Numbered 058, following 057_app_idp.sql. Safe to run repeatedly.

ALTER TABLE did.idp_login_sources DROP COLUMN IF EXISTS sso_provider_id;

-- ----------------------------------------------------------------------------
-- 059_idp_mfa_api.sql
-- ----------------------------------------------------------------------------

-- An application can be an MFA API client (protocol 'mfa_api').
--
-- Some applications keep their own login -- an in-house ERP checks its own
-- passwords -- and want only a second factor from AuthNull. Such an app is
-- registered like any other (did.idp_apps, with its client id and secret in
-- did.idp_oidc_clients), gets an access token with the client credentials
-- grant, and asks for a push for one of its users through
-- /api/v1/idp/mfa/challenges. It has no redirect URIs and never uses the
-- sign-in pages. See internal/idp/mfaapi.go.
--
-- Numbered 059, following 058_idp_login_source_no_sso_provider.sql. Safe to run repeatedly.

ALTER TABLE did.idp_apps DROP CONSTRAINT IF EXISTS idp_apps_protocol_check;
ALTER TABLE did.idp_apps ADD CONSTRAINT idp_apps_protocol_check CHECK (protocol IN ('oidc', 'saml', 'mfa_api'));

-- ----------------------------------------------------------------------------
-- 060_directory_totp.sql
-- ----------------------------------------------------------------------------

-- TOTP for directory users: the second factor for when the phone is offline.
--
-- A directory user (did.ad_users, from the AD or Entra sync) signing in to an
-- application through the identity provider, or named by an application on
-- the MFA API, can answer with a 6-digit code from an authenticator app
-- instead of a push. Console users keep their own TOTP (did.mfa_methods).
--
-- authnull-service (internal/idp) enrols: it generates the secret, keeps it in
-- pending_secret_encrypted until the user confirms a first code, then moves it
-- to secret_encrypted. authn-service (/v4/directory/totp/verify) verifies.
-- Both encrypt with TOTP_ENCRYPTION_KEY, in console TOTP's format.
--
--   last_step           the 30-second step of the last code accepted: a code
--                       from that step or an earlier one is refused (replay)
--   backup_code_hashes  SHA-256 of each unused backup code, upper-case, no dash
--
-- Numbered 060, following 059_idp_mfa_api.sql. Safe to run repeatedly.

CREATE TABLE IF NOT EXISTS did.directory_totp (
    id                       bigserial   PRIMARY KEY,
    org_id                   integer     NOT NULL,
    tenant_id                integer     NOT NULL,
    ad_user_id               integer     NOT NULL,
    secret_encrypted         text        NOT NULL DEFAULT '',
    pending_secret_encrypted text        NOT NULL DEFAULT '',
    backup_code_hashes       text[]      NOT NULL DEFAULT '{}',
    enabled                  boolean     NOT NULL DEFAULT true,
    verified_at              timestamptz,
    last_step                bigint,
    last_used_at             timestamptz,
    created_at               timestamptz NOT NULL DEFAULT now(),
    updated_at               timestamptz NOT NULL DEFAULT now()
);
CREATE UNIQUE INDEX IF NOT EXISTS directory_totp_one_per_user
    ON did.directory_totp (org_id, tenant_id, ad_user_id);

-- ----------------------------------------------------------------------------
-- 061_idp_saml.sql
-- ----------------------------------------------------------------------------

-- SAML 2.0 service providers for the app identity provider.
--
-- An application with protocol 'saml' (did.idp_apps) has one row here instead
-- of an OpenID Connect client: the service provider's entity id, the URLs it
-- receives assertions at (ACS, HTTP-POST binding), which NameID it gets, and
-- what the attributes it receives are called. AuthNull signs the response and
-- the assertion with the tenant's key (did.idp_signing_keys); its metadata is
-- at <issuer>/saml/metadata. See internal/idp/saml.go.
--
--   nameid_format  emailAddress | unspecified | persistent
--   nameid_source  email | upn | user_id (user_id is AuthNull's stable "ad:<id>")
--   attribute_map  {"email": "<name>", "name": "<name>", "username": "<name>", "groups": "<name>"}:
--                  which attributes are sent, under which names; an empty
--                  name leaves that attribute out
--
-- Numbered 061, following 060_directory_totp.sql. Safe to run repeatedly.

CREATE TABLE IF NOT EXISTS did.idp_saml_sps (
    app_id        uuid  PRIMARY KEY REFERENCES did.idp_apps (id) ON DELETE CASCADE,
    org_id        integer NOT NULL,
    tenant_id     integer NOT NULL,
    entity_id     text  NOT NULL,
    acs_urls      jsonb NOT NULL DEFAULT '[]'::jsonb,
    nameid_format text  NOT NULL DEFAULT 'emailAddress'
        CHECK (nameid_format IN ('emailAddress', 'unspecified', 'persistent')),
    nameid_source text  NOT NULL DEFAULT 'email' CHECK (nameid_source IN ('email', 'upn', 'user_id')),
    attribute_map jsonb NOT NULL DEFAULT '{}'::jsonb
);
CREATE UNIQUE INDEX IF NOT EXISTS idp_saml_sps_entity
    ON did.idp_saml_sps (org_id, tenant_id, entity_id);

-- ----------------------------------------------------------------------------
-- 061_radius_servers.sql
-- ----------------------------------------------------------------------------

-- RADIUS server registry (RADIUS MFA plan, WS1.1).
--
-- One row per server that sends logins to AuthNull: a FreeRADIUS VM running the AuthNull
-- bridge, or a customer's Microsoft NPS, Cisco ISE or Aruba ClearPass that forwards its
-- logins to that FreeRADIUS for the second factor. Until now the console had no idea a
-- RADIUS server existed, so a FreeRADIUS VM that went down told nobody.
--
-- The bridge's heartbeat (WS2) and every login (WS3) name the server by id, which reaches
-- the bridge as RADIUS_SERVER_ID in its app.env. A uuid rather than a counter: the
-- heartbeat and login calls are not authenticated yet (that is deferred to the central,
-- per-feature API auth), so the id must not be guessable from the next one along.
--
-- The liveness columns follow 016_jump_server_liveness.sql: every one is NULLABLE, because
-- a server registered but never started has no honest value for them. NULL last_seen_at
-- means "never connected". Status (Healthy / Degraded / Down) is derived from last_seen_at
-- and last_health when read (WS2.4), not stored.
--
-- Safe to replay: every statement is IF NOT EXISTS.

CREATE TABLE IF NOT EXISTS did.radius_servers (
    id             uuid         PRIMARY KEY DEFAULT gen_random_uuid(),
    org_id         integer      NOT NULL,
    tenant_id      integer      NOT NULL,
    name           varchar(128) NOT NULL,
    type           varchar(16)  NOT NULL
                   CHECK (type IN ('freeradius', 'nps', 'ise', 'clearpass')),
    -- The address logins and heartbeats arrive from. For NPS, ISE and ClearPass this is
    -- what tells a forwarded login apart from a device's own (WS5.3).
    source_ip      varchar(64)  NULL,
    last_seen_at   timestamptz  NULL,
    last_health    jsonb        NULL,
    bridge_version varchar(64)  NULL,
    created_at     timestamptz  NOT NULL DEFAULT now()
);

-- One name per tenant, case-insensitively: the name is how an admin tells servers apart.
CREATE UNIQUE INDEX IF NOT EXISTS radius_servers_tenant_name_uniq
    ON did.radius_servers (org_id, tenant_id, lower(name));

-- "Sends logins to" on a network device (WS4.2). Added here so the registry can refuse to
-- delete a server that devices still point at (WS1.2). NULL: not linked to a server.
ALTER TABLE did.network_devices
    ADD COLUMN IF NOT EXISTS radius_server_id uuid NULL;

-- The status an admin was last emailed about ('down' or 'up'), so a server that stays down
-- sends one email, not one per minute (WS2.5). NULL: never alerted.
ALTER TABLE did.radius_servers
    ADD COLUMN IF NOT EXISTS notified_status varchar(8) NULL;

-- Which RADIUS server handled a login, from the bridge's RADIUS_SERVER_ID (WS3.3), and the
-- address the RADIUS packet came from (WS5.4): for a login an NPS, ISE or ClearPass forwarded,
-- that is the forwarding server, which is how its row shows a last login and a count. Both
-- NULL on rows written before this, or by a bridge whose app.env has no server id.
ALTER TABLE did.auth_log
    ADD COLUMN IF NOT EXISTS radius_server_id  uuid        NULL,
    ADD COLUMN IF NOT EXISTS radius_packet_src varchar(64) NULL;

-- CONCURRENTLY: auth_log is the busiest table, and a plain CREATE INDEX blocks every login's log
-- row while it builds. The migration runner applies files with `psql -f` (one statement per
-- transaction), which CONCURRENTLY needs. If a build is interrupted it leaves an INVALID index that
-- IF NOT EXISTS would then skip, so such a leftover is dropped first (review of #132).
DO $$
DECLARE r record;
BEGIN
    FOR r IN SELECT c.relname FROM pg_index i JOIN pg_class c ON c.oid = i.indexrelid
             JOIN pg_namespace n ON n.oid = c.relnamespace
             WHERE n.nspname = 'did' AND NOT i.indisvalid
               AND c.relname IN ('auth_log_radius_server_idx', 'auth_log_radius_packet_src_idx',
                                 'auth_log_radius_gateway_idx', 'auth_log_radius_nas_id_idx')
    LOOP
        EXECUTE format('DROP INDEX did.%I', r.relname);
    END LOOP;
END $$;
CREATE INDEX CONCURRENTLY IF NOT EXISTS auth_log_radius_server_idx
    ON did.auth_log (radius_server_id, ts_unix_ms DESC) WHERE radius_server_id IS NOT NULL;
CREATE INDEX CONCURRENTLY IF NOT EXISTS auth_log_radius_packet_src_idx
    ON did.auth_log (radius_packet_src, ts_unix_ms DESC) WHERE radius_packet_src IS NOT NULL;

-- A device's last login (WS4.3): RADIUS rows by device address and by NAS-Identifier.
CREATE INDEX CONCURRENTLY IF NOT EXISTS auth_log_radius_gateway_idx
    ON did.auth_log (gateway_id, ts_unix_ms DESC) WHERE protocol = 'radius';
CREATE INDEX CONCURRENTLY IF NOT EXISTS auth_log_radius_nas_id_idx
    ON did.auth_log (lower(service_spn), ts_unix_ms DESC) WHERE protocol = 'radius';

-- "Sends logins to" points at a real server, and a server devices still use cannot be deleted --
-- enforced by the database too, so a device linked while a delete runs cannot slip between the
-- registry's check and its DELETE (review of #132). NOT VALID: existing rows are all NULL, so there
-- is nothing to check, and it takes no long lock on network_devices.
DO $$
BEGIN
    IF NOT EXISTS (SELECT 1 FROM pg_constraint WHERE conname = 'network_devices_radius_server_fk') THEN
        ALTER TABLE did.network_devices
            ADD CONSTRAINT network_devices_radius_server_fk FOREIGN KEY (radius_server_id)
            REFERENCES did.radius_servers (id) ON DELETE RESTRICT NOT VALID;
    END IF;
END $$;

-- ----------------------------------------------------------------------------
-- 062_app_clients.sql
-- ----------------------------------------------------------------------------

-- Rename the app identity provider's client table to did.app_clients.
--
-- did.idp_oidc_clients (migration 057) holds every application's client id
-- and hashed secret: OpenID Connect sign-in apps and MFA API apps (059) alike,
-- so it is named for what it holds. Columns, indexes, constraints and the
-- foreign key to did.idp_apps are kept; only the table's name changes. See
-- internal/idp/apps.go.
--
-- Numbered 062, following 061_idp_saml.sql. Safe to run repeatedly: it renames
-- only while the old table exists and the new one does not.

DO $$
BEGIN
    IF to_regclass('did.idp_oidc_clients') IS NOT NULL AND to_regclass('did.app_clients') IS NULL THEN
        ALTER TABLE did.idp_oidc_clients RENAME TO app_clients;
    END IF;
END
$$;

-- ----------------------------------------------------------------------------
-- 063_app_client_secret_hint.sql
-- ----------------------------------------------------------------------------

-- A hint of each application's client secret, for the console.
--
-- The secret itself is never stored, only its SHA-256 (client_secret_hash), so
-- the console cannot show it again after it is issued. secret_hint keeps its
-- first characters -- the "ancs_" prefix and four more, 24 of its 256 random
-- bits -- so the console can show "ancs_Wad4••••" and the admin can tell which
-- secret an app has, as Azure does. Set when a secret is made or rotated; NULL
-- for public clients and for secrets made before this migration.
--
-- Numbered 063, following 062_app_clients.sql. Safe to run repeatedly.

ALTER TABLE did.app_clients ADD COLUMN IF NOT EXISTS secret_hint text;

-- ----------------------------------------------------------------------------
-- 064_app_tokens.sql
-- ----------------------------------------------------------------------------

-- Access tokens of MFA API applications, readable by authn-service.
--
-- An MFA API application (did.idp_apps, protocol 'mfa_api') exchanges its
-- client id and secret (did.app_clients) at <issuer>/oauth2/token -- the client
-- credentials grant -- for a short-lived token "apt.<org>.<random>". The app
-- presents it as "Authorization: Bearer" to authn-service's
-- do-authenticationV4 (credentialType APP), and to AuthNull's own MFA API.
--
-- Only the token's SHA-256 is stored, as for gateway (gwt.) and AD sensor
-- (snt.) tokens: the org in the token says which database to look in, and
-- authn-service, which already reads the org databases, checks it there. A
-- token stops working when it expires, when the app is disabled or deleted,
-- or when its secret is rotated (the rows are deleted).
--
-- Numbered 064, following 063_app_client_secret_hint.sql. Safe to run repeatedly.

CREATE TABLE IF NOT EXISTS did.app_tokens (
    token_hash text        PRIMARY KEY,
    app_id     uuid        NOT NULL REFERENCES did.idp_apps (id) ON DELETE CASCADE,
    org_id     integer     NOT NULL,
    tenant_id  integer     NOT NULL,
    client_id  text        NOT NULL,
    issued_at  timestamptz NOT NULL DEFAULT now(),
    expires_at timestamptz NOT NULL
);

CREATE INDEX IF NOT EXISTS app_tokens_app ON did.app_tokens (app_id);
CREATE INDEX IF NOT EXISTS app_tokens_expiry ON did.app_tokens (expires_at);

-- ----------------------------------------------------------------------------
-- 065_app_mfa_settings.sql
-- ----------------------------------------------------------------------------

-- Per-application settings of an MFA API application's hosted second factor
-- (the redirect flow: /oauth2/par -> /oauth2/authorize -> AuthNull's approve
-- page -> code -> /oauth2/token).
--
--   session_ttl_seconds  how long the ID token the application gets lasts: the
--                        application's session after a second factor (8 hours)
--   mfa_methods          which second factors the application allows: "push",
--                        "totp" (both). authn-service enforces it in
--                        do-authenticationV4, for the redirect flow and for an
--                        application calling it with its own token.
--
-- Numbered 065, following 064_app_tokens.sql. Safe to run repeatedly.

ALTER TABLE did.idp_apps ADD COLUMN IF NOT EXISTS session_ttl_seconds integer NOT NULL DEFAULT 28800;
ALTER TABLE did.idp_apps ADD COLUMN IF NOT EXISTS mfa_methods jsonb NOT NULL DEFAULT '["push","totp"]'::jsonb;

-- ----------------------------------------------------------------------------
-- 066_policy_fallback.sql
-- ----------------------------------------------------------------------------

-- Mark the "deny anything not covered" policies as fallbacks.
--
-- The policy engine now applies one rule on every channel: a MATCHING BLOCK GOVERNS,
-- whatever else matches (internal/policy/engine, docs/POLICY-ENGINE.md). Before it, AD and
-- RADIUS let the first match in order govern, and "deny anything my policies do not cover"
-- was written as a block policy that sorted LAST -- a matchAll block (scripts/
-- ad-whitelist-restore.sql, shape A) or a block sibling behind each policy (shape B).
--
-- Under the new rule those blocks would govern every login they match, which is every login.
-- So a policy is now marked "fallback": true to mean "consider me only when no other policy
-- governs", and this migration marks the ones the restore script created, which are named
-- "Deny uncovered contexts -- <domain>" and "Deny uncovered -- <policy>". Their behaviour is
-- unchanged by the upgrade.
--
-- Hand-written matchAll blocks are NOT touched: nothing distinguishes one meant as a fallback
-- from one meant as a freeze, and guessing either way changes who can sign in. Review them
-- with the query in docs/POLICY-ENGINE.md ("Upgrading") before or after upgrading.
--
-- Numbered 066, following 065_app_mfa_settings.sql. Safe to run repeatedly, and a no-op on a
-- database without the table.

DO $$
BEGIN
  IF to_regclass('did.auth_policy_json') IS NOT NULL THEN
    UPDATE did.auth_policy_json
       SET policy_json = policy_json || '{"fallback": true}'::jsonb
     WHERE (policy_name LIKE 'Deny uncovered contexts -- %' OR policy_name LIKE 'Deny uncovered -- %')
       AND lower(trim(coalesce(policy_json->>'policyFlow', ''))) IN ('block', 'deny')
       AND coalesce(policy_json->>'fallback', 'false') <> 'true';
  END IF;
END $$;

-- ----------------------------------------------------------------------------
-- 067_aaa_server.sql
-- ----------------------------------------------------------------------------

-- AuthNull AAA server (authnull-aaa): a new RADIUS registry type and the accounting table.
--
-- The registry type `authnull` is treated like `freeradius` everywhere (heartbeat, health,
-- Down/recovered alerts, per-server login counts). 061 created the CHECK inline, so Postgres
-- named it radius_servers_type_check.
--
-- did.aaa_accounting holds TACACS+ and RADIUS accounting records sent by the AAA server.
-- Rows go with their server (ON DELETE CASCADE).
--
-- Safe to replay: constraint is dropped IF EXISTS and re-added; table and indexes are IF NOT EXISTS.

ALTER TABLE did.radius_servers DROP CONSTRAINT IF EXISTS radius_servers_type_check;
ALTER TABLE did.radius_servers ADD CONSTRAINT radius_servers_type_check
    CHECK (type IN ('freeradius', 'nps', 'ise', 'clearpass', 'authnull'));

CREATE TABLE IF NOT EXISTS did.aaa_accounting (
    id               bigserial    PRIMARY KEY,
    org_id           integer      NOT NULL,
    tenant_id        integer      NOT NULL,
    radius_server_id uuid         NOT NULL REFERENCES did.radius_servers(id) ON DELETE CASCADE,
    protocol         varchar(8)   NOT NULL CHECK (protocol IN ('radius', 'tacacs')),
    record_type      varchar(16)  NOT NULL,
    username         varchar(255),
    nas_ip           varchar(64),
    port             varchar(64),
    rem_addr         varchar(255),
    task_id          varchar(64),
    service          varchar(64),
    cmd              text,
    elapsed_sec      bigint,
    av_pairs         jsonb,
    device_time      timestamptz,  -- the device's own clock (Event-Timestamp, start/stop_time); NULL if none or implausible
    received_at      timestamptz  NOT NULL DEFAULT now()  -- when authnull-aaa received the record (its timeMs), not
                                                          -- when it was delivered; now() if missing or implausible
);

CREATE INDEX IF NOT EXISTS aaa_accounting_server_received_idx
    ON did.aaa_accounting (radius_server_id, received_at DESC);
-- lower(username): ListAccounting's user filter is case-insensitive.
CREATE INDEX IF NOT EXISTS aaa_accounting_user_received_idx
    ON did.aaa_accounting (org_id, tenant_id, lower(username), received_at DESC);
CREATE INDEX IF NOT EXISTS aaa_accounting_received_idx
    ON did.aaa_accounting (received_at);

-- Server-computed sha256 of a record's identifying fields: a batch re-sent after a lost reply inserts nothing new.
-- Added after CREATE TABLE so a replay on an already-created table still gets it. Old rows keep NULL (never conflict).
ALTER TABLE did.aaa_accounting ADD COLUMN IF NOT EXISTS dedupe_key varchar(64);
CREATE UNIQUE INDEX IF NOT EXISTS aaa_accounting_dedupe
    ON did.aaa_accounting (radius_server_id, dedupe_key);

-- ListAccounting always filters by org + tenant and sorts by time; the nasIp filter needs its own index.
CREATE INDEX IF NOT EXISTS aaa_accounting_tenant_time_idx
    ON did.aaa_accounting (org_id, tenant_id, received_at DESC);
CREATE INDEX IF NOT EXISTS aaa_accounting_tenant_nas_idx
    ON did.aaa_accounting (org_id, tenant_id, nas_ip, received_at DESC);

-- A device's last login now counts TACACS+ too (deviceActivity: protocol IN ('radius','tacacs')), which
-- 061's `WHERE protocol = 'radius'` partial indexes cannot serve: without these the Network Devices
-- page scans the tenant's whole auth_log once per device. CONCURRENTLY and the leftover cleanup as in 061.
DO $$
DECLARE r record;
BEGIN
    FOR r IN SELECT c.relname FROM pg_index i JOIN pg_class c ON c.oid = i.indexrelid
             JOIN pg_namespace n ON n.oid = c.relnamespace
             WHERE n.nspname = 'did' AND NOT i.indisvalid
               AND c.relname IN ('auth_log_aaa_gateway_idx', 'auth_log_aaa_nas_id_idx')
    LOOP
        EXECUTE format('DROP INDEX did.%I', r.relname);
    END LOOP;
END $$;
CREATE INDEX CONCURRENTLY IF NOT EXISTS auth_log_aaa_gateway_idx
    ON did.auth_log (gateway_id, ts_unix_ms DESC) WHERE protocol IN ('radius', 'tacacs');
CREATE INDEX CONCURRENTLY IF NOT EXISTS auth_log_aaa_nas_id_idx
    ON did.auth_log (lower(service_spn), ts_unix_ms DESC) WHERE protocol IN ('radius', 'tacacs');

-- ----------------------------------------------------------------------------
-- 068_db_proxy_credentials.sql
-- ----------------------------------------------------------------------------

-- 068: client credentials for database proxies (ProxySQL), DB-MFA-HARDENING S3.
--
-- Lives in each org's database and follows 049_ad_sensor_credentials: a client id and secret are
-- issued when an admin downloads db.env for a proxy install, the secret is stored only as a
-- SHA-256 hash, and the proxy trades the pair for a short-lived bearer token at
-- /api/v1/database/proxy/token. authn-service checks that token on every do-authenticationV4 call
-- the proxy makes (AUTH-212 caller "db-proxy"), so only a proxy of this org and tenant can ask for
-- database login decisions.
--
-- An org may hold several live credentials, one per proxy install. A credential stops working
-- when revoked_at is set.
--
-- Replayed on every start: everything here is IF NOT EXISTS.

CREATE TABLE IF NOT EXISTS did.db_proxy_credentials (
    id            serial PRIMARY KEY,
    org_id        integer     NOT NULL,
    tenant_id     integer     NOT NULL,
    label         text        NOT NULL DEFAULT '',
    client_id     text        NOT NULL UNIQUE,
    secret_hash   text        NOT NULL,
    created_at    timestamptz NOT NULL DEFAULT now(),
    created_by    integer,
    last_used_at  timestamptz,
    revoked_at    timestamptz
);

CREATE INDEX IF NOT EXISTS db_proxy_credentials_org
    ON did.db_proxy_credentials (org_id) WHERE revoked_at IS NULL;

CREATE TABLE IF NOT EXISTS did.db_proxy_tokens (
    token_hash     text        PRIMARY KEY,
    credential_id  integer     NOT NULL REFERENCES did.db_proxy_credentials (id),
    org_id         integer     NOT NULL,
    tenant_id      integer     NOT NULL,
    issued_at      timestamptz NOT NULL DEFAULT now(),
    expires_at     timestamptz NOT NULL
);

CREATE INDEX IF NOT EXISTS db_proxy_tokens_expiry ON did.db_proxy_tokens (expires_at);

-- ----------------------------------------------------------------------------
-- 069_direct_access.sql
-- ----------------------------------------------------------------------------

-- 069: the database agent's verdict on direct access to the database server (DB-MFA-HARDENING S1).
--
-- MFA happens at ProxySQL; a client that can reach Postgres directly as a managed role skips it.
-- Every sync the agent reads the server's pg_hba rules and reports whether anything but the proxy
-- can log in as a managed role ("protected", "exposed" or "unknown", with the rules that say so
-- and the lines to add). It arrives with the agent's last-active report and is stored on its
-- did.epm_machines row, for the console's database-agent page.
--
-- Replayed on every start: idempotent, and a database without epm_machines is left alone.

DO $$
BEGIN
    IF to_regclass('did.epm_machines') IS NOT NULL THEN
        ALTER TABLE did.epm_machines ADD COLUMN IF NOT EXISTS direct_access_status     text;
        ALTER TABLE did.epm_machines ADD COLUMN IF NOT EXISTS direct_access_detail     text;
        ALTER TABLE did.epm_machines ADD COLUMN IF NOT EXISTS direct_access_checked_at timestamptz;
    END IF;
END
$$;

-- ----------------------------------------------------------------------------
-- 070_database_access_settings.sql
-- ----------------------------------------------------------------------------

-- 070: what a database login no policy covers gets, per tenant (DB-MFA-HARDENING S9).
--
-- It was always allowed: AuthNull acted only where a policy said to, so installing it protected
-- nothing until every role had a policy, and deleting a policy silently opened the door it had
-- guarded. Each tenant now chooses -- allow (the default, as before), mfa (challenge the person,
-- then allow) or deny -- from the console (internal/database/nopolicy). authn-service reads it
-- when no policy covers a database login.
--
-- No row means allow. Lives in each org's database. Replayed on every start: IF NOT EXISTS.

CREATE TABLE IF NOT EXISTS did.database_access_settings (
    org_id            integer     NOT NULL,
    tenant_id         integer     NOT NULL,
    no_policy_action  text        NOT NULL DEFAULT 'allow'
                      CHECK (no_policy_action IN ('allow', 'mfa', 'deny')),
    updated_at        timestamptz NOT NULL DEFAULT now(),
    updated_by        integer,
    PRIMARY KEY (org_id, tenant_id)
);

-- ----------------------------------------------------------------------------
-- 071_policy_status_case.sql
-- ----------------------------------------------------------------------------

-- 071: policy statuses in the spelling every reader filters on.
--
-- PolicyAction stored the status as the caller sent it, so a policy approved with "approved"
-- (which docs/POLICY-API.md documented) was saved lowercase. Everything that reads policies
-- filters on "Approved", so such a policy matched nothing -- no connection strings, no policy
-- search -- while the console listed it as approved. PolicyAction now stores the canonical
-- spelling; this fixes rows written before.
--
-- Replayed on every start: idempotent, and a no-op on a database without the table.

DO $$
BEGIN
  IF to_regclass('did.auth_policy_json') IS NOT NULL THEN
    UPDATE did.auth_policy_json SET status = 'Approved'  WHERE lower(trim(status)) = 'approved'  AND status <> 'Approved';
    UPDATE did.auth_policy_json SET status = 'Suspended' WHERE lower(trim(status)) = 'suspended' AND status <> 'Suspended';
    UPDATE did.auth_policy_json SET status = 'Deleted'   WHERE lower(trim(status)) = 'deleted'   AND status <> 'Deleted';
  END IF;
END $$;

-- ----------------------------------------------------------------------------
-- 072_db_user_privilege_level.sql
-- ----------------------------------------------------------------------------

-- 072: how much each synced database role can do, for policies' privilege condition
-- ("MFA for superuser roles only").
--
-- The database agent reports it with every role it syncs (privilegeLevel): admin (superuser, or
-- able to run programs or read and write files on the server), elevated (create roles or
-- databases, replication, bypass RLS, read or write all data) or standard. The policy engine's
-- database channel reads it for the role a login asks for. NULL until an agent that reports it
-- has synced: the privilege is then unknown, so Block and Require MFA policies with a privilege
-- condition still apply and Allow policies with one do not.
--
-- Replayed on every start: idempotent, and a no-op on a database without the table.

DO $$
BEGIN
  IF to_regclass('did.db_user') IS NOT NULL THEN
    ALTER TABLE did.db_user ADD COLUMN IF NOT EXISTS privilege_level text;
  END IF;
END $$;

-- ----------------------------------------------------------------------------
-- 073_password_rotation_setting.sql
-- ----------------------------------------------------------------------------

-- 073: how often the database agent rotates managed role passwords, per tenant (AUTH-233).
--
-- The agent rotates the passwords of the roles ProxySQL logs in as (database-agent S4). The
-- interval was PASSWORD_ROTATION_HOURS in each agent's db.env: set by whoever installed it,
-- invisible in the console, and different on every agent. It is now the tenant's choice in the
-- console (internal/database/rotation), sent to each agent in the response to its last-active
-- report.
--
-- A column on 070's table: both are a tenant's database access settings. Rows that exist
-- already (a tenant that chose a no-policy action) get the default, 24 hours -- the agent's own
-- default, so nothing changes until someone chooses. At most a year.
--
-- Lives in each org's database. Replayed on every start: IF NOT EXISTS.

ALTER TABLE did.database_access_settings
    ADD COLUMN IF NOT EXISTS password_rotation_hours integer NOT NULL DEFAULT 24
        CONSTRAINT database_access_settings_rotation_hours CHECK (password_rotation_hours BETWEEN 1 AND 8760);

-- ----------------------------------------------------------------------------
-- 074_db_access_log.sql
-- ----------------------------------------------------------------------------

-- 074: the database access audit log (AUTH-229).
--
-- Every database login decision: who (the person the connection token names), as which
-- database role, into which database on which host, from where, what was decided and why --
-- the policy, and the MFA challenge when there was one.
--
-- It was not recorded at all. authn-service's DoAuthenticationDatabase answered ProxySQL and
-- logged nothing an auditor could read; did.mfa_push_activity held the push challenges, and
-- every login that was allowed, blocked, refused for a bad token or decided by the no-policy
-- setting left no trace.
--
-- authn-service writes a row here at each answer, in the same transaction as the event it puts
-- in did.siem_outbox (log_type 'database'), so the console and the SIEM see the same events.
-- event_id is shared by both and makes a retried write a no-op. The console reads it through
-- internal/database/accesslog. Rows are kept: this is an audit trail.
--
-- reason_code is one of a fixed set authn-service uses (docs/DB-ACCESS-AUDIT.md); reason is the
-- human sentence beside it.
--
-- Lives in each org's database. Replayed on every start: IF NOT EXISTS.

CREATE TABLE IF NOT EXISTS did.db_access_log (
    id            bigserial   PRIMARY KEY,
    event_id      uuid        NOT NULL UNIQUE,
    org_id        integer     NOT NULL,
    tenant_id     integer     NOT NULL,
    at            timestamptz NOT NULL DEFAULT now(),
    request_id    text,
    user_id       integer,
    email         text,
    db_user       text,
    database_name text,
    db_type       text,
    db_host       text,
    client_ip     text,
    decision      text        NOT NULL CONSTRAINT db_access_log_decision CHECK (decision IN ('allowed', 'denied')),
    reason_code   text        NOT NULL,
    reason        text,
    policy_id     text,
    policy_name   text,
    policy_action text,
    mfa_method    text,
    mfa_status    text,
    challenge_id  bigint
);

CREATE INDEX IF NOT EXISTS db_access_log_tenant_at ON did.db_access_log (org_id, tenant_id, at DESC);
CREATE INDEX IF NOT EXISTS db_access_log_denied ON did.db_access_log (org_id, tenant_id, at DESC) WHERE decision = 'denied';

-- ----------------------------------------------------------------------------
-- 075_admin_audit_log.sql
-- ----------------------------------------------------------------------------

-- 075: the console's audit trail (AUTH-229): who changed what, when, from where, and whether it
-- worked.
--
-- Nothing recorded console changes. Who switched a database policy from Block to Allow, who set
-- the no-policy action to allow, who issued a proxy credential: none of it could be answered.
-- did.audit_log is a sign-in session log (browser, session length), and did.mfa_device_audit
-- covers Authenticator devices only.
--
-- One row per change request made with a console session (internal/adminaudit): the person,
-- their address and browser, the route, the status, and for chosen objects -- database policies,
-- database settings -- the object before and after. Request bodies are never stored: they carry
-- secrets, and a note says what matters. Refused attempts (401/403) are rows too.
--
-- APPEND-ONLY
--
-- A trigger refuses UPDATE and DELETE, so a row cannot be edited away by the application or by
-- anyone with its database credentials short of dropping the trigger -- which is itself a DDL
-- change a database audit would show. A retention job, when there is one, disables it for its
-- own statement.
--
-- The same event goes to each tenant's SIEM as "Platform Audit Logs" (did.siem_outbox,
-- log_type 'platform').
--
-- Lives in each org's database. Replayed on every start: IF NOT EXISTS / OR REPLACE.

CREATE TABLE IF NOT EXISTS did.admin_audit_log (
    id            bigserial   PRIMARY KEY,
    event_id      uuid        NOT NULL UNIQUE,
    org_id        integer     NOT NULL,
    tenant_id     integer     NOT NULL,
    at            timestamptz NOT NULL DEFAULT now(),
    actor_user_id integer     NOT NULL,
    actor_email   text,
    client_ip     text,
    user_agent    text,
    method        text        NOT NULL,
    route         text        NOT NULL,
    status        integer     NOT NULL,
    outcome       text        NOT NULL CONSTRAINT admin_audit_log_outcome CHECK (outcome IN ('success', 'failure', 'denied')),
    action        text        NOT NULL,
    target_type   text,
    target_id     text,
    changes       jsonb
);

CREATE INDEX IF NOT EXISTS admin_audit_log_tenant_at ON did.admin_audit_log (org_id, tenant_id, at DESC);
CREATE INDEX IF NOT EXISTS admin_audit_log_target ON did.admin_audit_log (org_id, target_type, target_id);

CREATE OR REPLACE FUNCTION did.admin_audit_log_refuse_change() RETURNS trigger
    LANGUAGE plpgsql AS $$
BEGIN
    RAISE EXCEPTION 'did.admin_audit_log is append-only';
END $$;

DROP TRIGGER IF EXISTS admin_audit_log_append_only ON did.admin_audit_log;
CREATE TRIGGER admin_audit_log_append_only BEFORE UPDATE OR DELETE ON did.admin_audit_log
    FOR EACH ROW EXECUTE FUNCTION did.admin_audit_log_refuse_change();

-- ----------------------------------------------------------------------------
-- 076_db_password_vault.sql
-- ----------------------------------------------------------------------------

-- 076: database role passwords managed in the vault (AUTH-232, AUTH-233; docs/DB-PASSWORD-VAULT.md).
--
-- The backend becomes the source of a managed role's password: it generates it, keeps it in the
-- vault (did.vault_secrets, kinds db_password and db_password_staged -- the kind list is owned
-- by 042), and the database agent applies it to the database and to ProxySQL. Staged first,
-- promoted once the agent reports both changed, so a failure halfway leaves the current password
-- current.
--
-- A role belongs to the database server, not to one database: an account is (org, host, role),
-- the host being did.db_hosts.id, which did.db_user.host_id points at.
--
-- Lives in each org's database. Replayed on every start: IF NOT EXISTS.

CREATE TABLE IF NOT EXISTS did.db_managed_accounts (
    org_id       integer     NOT NULL,
    tenant_id    integer     NOT NULL,
    db_host_id   integer     NOT NULL,
    role         text        NOT NULL,
    enabled      boolean     NOT NULL DEFAULT true,
    status       text        NOT NULL DEFAULT 'pending'
                 CONSTRAINT db_managed_accounts_status CHECK (status IN ('pending', 'active', 'rotating', 'failed')),
    rotated_at   timestamptz,
    next_due_at  timestamptz NOT NULL DEFAULT now(),
    rerotate_at  timestamptz,
    last_job_id  uuid,
    failures     integer     NOT NULL DEFAULT 0,
    detail       text,
    created_by   integer,
    created_at   timestamptz NOT NULL DEFAULT now(),
    updated_by   integer,
    updated_at   timestamptz NOT NULL DEFAULT now(),
    PRIMARY KEY (org_id, db_host_id, role)
);

CREATE INDEX IF NOT EXISTS db_managed_accounts_due
    ON did.db_managed_accounts (org_id, tenant_id, next_due_at) WHERE enabled;

-- The agent's queue, modelled on did.gateway_jobs (023). claimed_by is the install credential
-- (did.db_proxy_credentials.id) holding the claim; the staged password is released only to it,
-- while lease_until is in the future.
CREATE TABLE IF NOT EXISTS did.db_agent_jobs (
    id               uuid        PRIMARY KEY,
    org_id           integer     NOT NULL,
    tenant_id        integer     NOT NULL,
    db_host_id       integer     NOT NULL,
    role             text        NOT NULL,
    kind             text        NOT NULL CONSTRAINT db_agent_jobs_kind CHECK (kind IN ('rotate_password')),
    status           text        NOT NULL DEFAULT 'queued'
                     CONSTRAINT db_agent_jobs_status CHECK (status IN ('queued', 'claimed', 'done', 'failed', 'cancelled')),
    claimed_by       integer,
    lease_until      timestamptz,
    staged_secret_id uuid,
    attempts         integer     NOT NULL DEFAULT 0,
    error            text,
    created_by       integer,
    created_at       timestamptz NOT NULL DEFAULT now(),
    finished_at      timestamptz
);

-- At most one open job per account: a second "rotate now" joins the first.
CREATE UNIQUE INDEX IF NOT EXISTS db_agent_jobs_one_open
    ON did.db_agent_jobs (org_id, db_host_id, role) WHERE status IN ('queued', 'claimed');
CREATE INDEX IF NOT EXISTS db_agent_jobs_queue
    ON did.db_agent_jobs (org_id, tenant_id, db_host_id, created_at) WHERE status = 'queued';

-- ----------------------------------------------------------------------------
-- 077_db_password_reveals.sql
-- ----------------------------------------------------------------------------

-- 077: revealing a database role's password (AUTH-232; docs/DB-PASSWORD-VAULT.md).
--
-- Break-glass, as for PAM's local accounts (035, did.password_reveals): an administrator asks, a
-- push goes to their own phone naming the role and the server, and once it is approved the
-- password is shown ONCE. The role is then rotated again soon after (db_managed_accounts.rerotate_at),
-- so a revealed password does not stay valid. Every step is in the audit trail, and the vault logs
-- the release.
--
-- A table of its own rather than did.password_reveals: that one's endpoint_id is an epm_machines
-- id, and a database host id would collide with it.
--
-- Lives in each org's database. Replayed on every start: IF NOT EXISTS.

CREATE TABLE IF NOT EXISTS did.db_password_reveals (
    id           uuid        PRIMARY KEY,
    org_id       integer     NOT NULL,
    tenant_id    integer     NOT NULL,
    db_host_id   integer     NOT NULL,
    role         text        NOT NULL,
    user_id      integer     NOT NULL,
    email        text        NOT NULL,
    challenge_id integer     NOT NULL,
    status       text        NOT NULL DEFAULT 'pending'
                 CONSTRAINT db_password_reveals_status CHECK (status IN ('pending', 'denied', 'expired', 'shown')),
    client_ip    text,
    created_at   timestamptz NOT NULL DEFAULT now(),
    resolved_at  timestamptz
);

CREATE INDEX IF NOT EXISTS db_password_reveals_account ON did.db_password_reveals (org_id, db_host_id, role, created_at DESC);

-- ----------------------------------------------------------------------------
-- 077_mfa_device_key_storage.sql
-- ----------------------------------------------------------------------------

-- 077: where a device keeps its signing key, as the app reports it at enrollment.
--
-- 'hardware' (Secure Enclave, Android Keystore, TPM / Windows Hello) or 'software' (a key in a
-- file, which is what the Linux desktop app will have). Shown in the admin device list so an
-- admin can tell the two apart. Empty for a device enrolled before the app sent it: every phone
-- so far, all of them hardware-backed.
--
-- Lives in each org's database. Replayed on every start: IF NOT EXISTS.

ALTER TABLE did.mfa_devices
    ADD COLUMN IF NOT EXISTS key_storage text NOT NULL DEFAULT '';

-- ----------------------------------------------------------------------------
-- 078_db_roles.sql
-- ----------------------------------------------------------------------------

-- 078: database roles created from the console, with their grants (AUTH-227; docs/DB-ROLES.md).
--
-- A console-created role is desired state: the grants the console last set (version), and the
-- version the database agent last applied (applied_version). The agent's job queue (076) carries
-- the work: apply_role creates the role if it is missing -- its password staged in the vault, as a
-- rotation's is -- and makes its grants exactly these; drop_role removes it. valid_until, when set,
-- drops the role once it passes (temporary users).
--
-- The role is a managed account (076) from the start, so rotation and reveal work on it as on any
-- other.
--
-- Lives in each org's database. Replayed on every start: idempotent.

CREATE TABLE IF NOT EXISTS did.db_roles (
    org_id          integer     NOT NULL,
    tenant_id       integer     NOT NULL,
    db_host_id      integer     NOT NULL,
    role            text        NOT NULL,
    grants          jsonb       NOT NULL,
    valid_until     timestamptz,
    version         integer     NOT NULL DEFAULT 1,
    applied_version integer     NOT NULL DEFAULT 0,
    state           text        NOT NULL DEFAULT 'creating'
                    CONSTRAINT db_roles_state CHECK (state IN ('creating', 'active', 'failed', 'dropping', 'dropped')),
    failures        integer     NOT NULL DEFAULT 0,
    next_attempt_at timestamptz NOT NULL DEFAULT now(),
    detail          text,
    created_by      integer,
    created_at      timestamptz NOT NULL DEFAULT now(),
    updated_by      integer,
    updated_at      timestamptz NOT NULL DEFAULT now(),
    dropped_at      timestamptz,
    PRIMARY KEY (org_id, db_host_id, role)
);

-- What the agent last applied: the databases a role must be revoked from when its grants move, and
-- dropped from in the end.
ALTER TABLE did.db_roles ADD COLUMN IF NOT EXISTS applied_grants jsonb;

CREATE INDEX IF NOT EXISTS db_roles_tenant ON did.db_roles (org_id, tenant_id, db_host_id);

-- The jobs that carry them: what to apply travels with the job, so a later change does not alter
-- a job already claimed.
ALTER TABLE did.db_agent_jobs ADD COLUMN IF NOT EXISTS payload jsonb;
ALTER TABLE did.db_agent_jobs DROP CONSTRAINT IF EXISTS db_agent_jobs_kind;
ALTER TABLE did.db_agent_jobs ADD CONSTRAINT db_agent_jobs_kind
    CHECK (kind IN ('rotate_password', 'apply_role', 'drop_role', 'apply_policy_role', 'drop_policy_role',
                    'elevate', 'unelevate', 'check_permissions'));
-- (All kinds, also those added later: migrations replay on every start, and a narrower list here
-- would fail against rows of a later kind.)

-- ----------------------------------------------------------------------------
-- 079_db_policy_roles.sql
-- ----------------------------------------------------------------------------

-- 079: restricted roles follow the approved database policies (docs/DB-POLICY-ROLES.md).
--
-- A database policy's restricted role (an_..., include/authnull_backend_role.h in ProxySQL) holds
-- exactly the policy's privileges; ProxySQL connects to Postgres as it after MFA. These were made
-- by did.database_job_queue jobs written when a policy was approved -- one per IAM user, all
-- carrying one user name, never revoked or dropped. Now the backend works out which restricted
-- roles the approved policies need on each server (did.db_policy_roles), and Claim queues the
-- difference on the agent's queue (076): apply_policy_role, drop_policy_role. The policy's own
-- role becomes a managed account (076), so its password is the vault's.
--
-- A row's role name is its shape (database, policy role, privileges, tables): a policy that
-- changes shape needs a different role, applied while the old one is dropped once nothing needs it.
--
-- Lives in each org's database. Replayed on every start: idempotent.

CREATE TABLE IF NOT EXISTS did.db_policy_roles (
    org_id          integer     NOT NULL,
    tenant_id       integer     NOT NULL,
    db_host_id      integer     NOT NULL,
    role            text        NOT NULL,
    database        text        NOT NULL,
    source_role     text        NOT NULL,
    privileges      jsonb       NOT NULL,
    tables          jsonb       NOT NULL,
    state           text        NOT NULL DEFAULT 'pending'
                    CONSTRAINT db_policy_roles_state CHECK (state IN ('pending', 'active', 'dropping', 'dropped')),
    failures        integer     NOT NULL DEFAULT 0,
    next_attempt_at timestamptz NOT NULL DEFAULT now(),
    detail          text,
    applied_at      timestamptz,
    dropped_at      timestamptz,
    created_at      timestamptz NOT NULL DEFAULT now(),
    updated_at      timestamptz NOT NULL DEFAULT now(),
    PRIMARY KEY (org_id, db_host_id, role)
);

CREATE INDEX IF NOT EXISTS db_policy_roles_tenant ON did.db_policy_roles (org_id, tenant_id, db_host_id);

ALTER TABLE did.db_agent_jobs DROP CONSTRAINT IF EXISTS db_agent_jobs_kind;
ALTER TABLE did.db_agent_jobs ADD CONSTRAINT db_agent_jobs_kind
    CHECK (kind IN ('rotate_password', 'apply_role', 'drop_role', 'apply_policy_role', 'drop_policy_role',
                    'elevate', 'unelevate', 'check_permissions'));
-- Every kind, those added later (092) included: migrations replay on every start, and a database
-- that has run an elevation has 'elevate'/'unelevate' rows a narrower list would reject.

-- The old queue is done: what it was waiting to do follows from the policies now.
DO $$
BEGIN
    IF to_regclass('did.database_job_queue') IS NOT NULL THEN
        UPDATE did.database_job_queue SET status = 'SUPERSEDED', updated_at = now() WHERE status = 'QUEUED';
    END IF;
END $$;

-- ----------------------------------------------------------------------------
-- 080_db_access_requests.sql
-- ----------------------------------------------------------------------------

-- 080: just-in-time database access: requests, approvals, grants (AUTH-235; docs/DB-ACCESS-REQUESTS.md).
--
-- A database policy can require approval (actions.approval). authn-service has asked the
-- approvers during the login itself (repository/db_approval.go): a push each, the first answer
-- deciding, all within the push's 60 seconds. This is the other way in: a person asks ahead --
-- for how long, why, under which ticket -- the approvers are pushed and can decide in the console
-- at any time, and an approval is a grant: logins under the policy until ends_at (or, for a
-- policy whose validMinutes is 0, one login). The policy engine's answer to authn-service carries
-- the person's active grant, and ProxySQL ends the session at ends_at.
--
-- Lives in each org's database. Replayed on every start: idempotent.

CREATE TABLE IF NOT EXISTS did.db_access_requests (
    id              uuid        PRIMARY KEY,
    org_id          integer     NOT NULL,
    tenant_id       integer     NOT NULL,
    policy_id       uuid        NOT NULL,
    requester_id    integer     NOT NULL,
    requester_email text        NOT NULL,
    database        text        NOT NULL,
    role            text        NOT NULL,
    minutes         integer     NOT NULL DEFAULT 0,  -- 0: one sign-in (validMinutes 0)
    justification   text,
    ticket          text,
    approvers       jsonb       NOT NULL,            -- the emails pushed, as resolved at the request
    challenges      jsonb       NOT NULL DEFAULT '[]', -- [{email, challengeId}]
    status          text        NOT NULL DEFAULT 'pending'
                    CONSTRAINT db_access_requests_status
                    CHECK (status IN ('pending', 'approved', 'denied', 'expired', 'cancelled', 'revoked', 'used')),
    decided_by      text,
    decided_at      timestamptz,
    decision_note   text,
    ends_at         timestamptz,
    used_at         timestamptz,
    client_ip       text,
    created_at      timestamptz NOT NULL DEFAULT now(),
    updated_at      timestamptz NOT NULL DEFAULT now()
);

CREATE INDEX IF NOT EXISTS db_access_requests_requester ON did.db_access_requests (org_id, lower(requester_email), policy_id, status);
CREATE INDEX IF NOT EXISTS db_access_requests_pending ON did.db_access_requests (org_id, status) WHERE status = 'pending';

-- ----------------------------------------------------------------------------
-- 081_db_live_sessions.sql
-- ----------------------------------------------------------------------------

-- 081: live database sessions and killing them (AUTH-230; docs/DB-LIVE-SESSIONS.md).
--
-- The database agent reports, every few seconds, the client sessions open on its ProxySQL
-- (stats_pgsql_processlist: id, user, database, client, how long -- never the query text). The
-- backend keeps them here, labelled with the person, policy and access grant from the login's
-- access-log row -- which ProxySQL's session id now joins -- and ends a row when a report no longer
-- has it. An administrator can kill a session; revoking an access grant kills its sessions. A kill
-- is handed to the agent in the answer to its next report, which runs ProxySQL's
-- PGSQL KILL CONNECTION and says how it went in the report after.
--
-- Lives in each org's database. Replayed on every start: idempotent.

ALTER TABLE did.db_access_log ADD COLUMN IF NOT EXISTS proxy_session_id bigint;
ALTER TABLE did.db_access_log ADD COLUMN IF NOT EXISTS grant_request_id text;
CREATE INDEX IF NOT EXISTS db_access_log_proxy_session ON did.db_access_log (org_id, proxy_session_id, at DESC)
    WHERE proxy_session_id IS NOT NULL;

CREATE TABLE IF NOT EXISTS did.db_live_sessions (
    id               bigserial   PRIMARY KEY,
    org_id           integer     NOT NULL,
    tenant_id        integer     NOT NULL,
    db_host_id       integer     NOT NULL,
    session_id       bigint      NOT NULL,  -- ProxySQL's
    db_user          text        NOT NULL,  -- as ProxySQL connects: the policy's role or its restricted role
    database         text,
    client           text,
    command          text,
    started_at       timestamptz NOT NULL,
    last_seen        timestamptz NOT NULL DEFAULT now(),
    ended_at         timestamptz,
    person_email     text,
    policy_id        text,
    grant_request_id text,
    access_log_id    bigint     -- the login's did.db_access_log row; one row labels one session
);
CREATE UNIQUE INDEX IF NOT EXISTS db_live_sessions_open ON did.db_live_sessions (org_id, db_host_id, session_id) WHERE ended_at IS NULL;
CREATE INDEX IF NOT EXISTS db_live_sessions_tenant ON did.db_live_sessions (org_id, tenant_id, ended_at);

CREATE TABLE IF NOT EXISTS did.db_session_kills (
    id           uuid        PRIMARY KEY,
    org_id       integer     NOT NULL,
    tenant_id    integer     NOT NULL,
    db_host_id   integer     NOT NULL,
    session_id   bigint      NOT NULL,
    requested_by text        NOT NULL,  -- an administrator's email, or "grant revoked"
    reason       text,
    status       text        NOT NULL DEFAULT 'queued'
                 CONSTRAINT db_session_kills_status CHECK (status IN ('queued', 'sent', 'done', 'failed')),
    error        text,
    created_at   timestamptz NOT NULL DEFAULT now(),
    sent_at      timestamptz,
    done_at      timestamptz
);
CREATE INDEX IF NOT EXISTS db_session_kills_open ON did.db_session_kills (org_id, db_host_id, status) WHERE status IN ('queued', 'sent');

ALTER TABLE did.db_live_sessions ADD COLUMN IF NOT EXISTS access_log_id bigint;

-- ----------------------------------------------------------------------------
-- 082_db_session_recordings.sql
-- ----------------------------------------------------------------------------

-- 082: database session recording (AUTH-221; docs/DB-SESSION-RECORDING.md).
--
-- A policy with actions.session.record has ProxySQL write each statement of the session to a
-- local spool: its text with secrets masked, whether ProxySQL let it through, rows, duration and
-- error -- never result data. The database agent ships each closed spool file (a 5-second bucket)
-- here and deletes it; a file sent twice adds nothing (bucket + line are unique).
--
-- A recording is one session: ProxySQL's session id on one server, labelled from the login's
-- access-log row (the person, the policy, the access grant) -- the newest allowed login with that
-- session id before the statement. Statements older than the retention are pruned.
--
-- Lives in each org's database. Replayed on every start: idempotent.

CREATE TABLE IF NOT EXISTS did.db_session_recordings (
    id               bigserial   PRIMARY KEY,
    org_id           integer     NOT NULL,
    tenant_id        integer     NOT NULL,
    db_host_id       integer     NOT NULL,
    session_id       bigint      NOT NULL,  -- ProxySQL's
    access_log_id    bigint,                -- the login's did.db_access_log row; NULL when none was found
    person_email     text,
    policy_id        text,
    grant_request_id text,
    db_user          text,
    database         text,
    client           text,
    started_at       timestamptz NOT NULL,  -- its first recorded statement
    last_at          timestamptz NOT NULL,
    statements       integer     NOT NULL DEFAULT 0,
    refused          integer     NOT NULL DEFAULT 0,
    errors           integer     NOT NULL DEFAULT 0
);
CREATE UNIQUE INDEX IF NOT EXISTS db_session_recordings_key
    ON did.db_session_recordings (org_id, db_host_id, session_id, coalesce(access_log_id, 0));
CREATE INDEX IF NOT EXISTS db_session_recordings_tenant ON did.db_session_recordings (org_id, tenant_id, last_at DESC);

CREATE TABLE IF NOT EXISTS did.db_session_statements (
    id           bigserial   PRIMARY KEY,
    org_id       integer     NOT NULL,
    recording_id bigint      NOT NULL REFERENCES did.db_session_recordings (id) ON DELETE CASCADE,
    db_host_id   integer     NOT NULL,
    bucket       bigint      NOT NULL,  -- the spool file it came in (Unix seconds)
    line         integer     NOT NULL,  -- its line in that file
    at           timestamptz NOT NULL,
    duration_ms  bigint      NOT NULL DEFAULT 0,
    statement    text        NOT NULL,  -- masked by ProxySQL
    allowed      boolean     NOT NULL,
    rows_sent    bigint      NOT NULL DEFAULT 0,
    affected     bigint      NOT NULL DEFAULT 0,
    error        text
);
CREATE UNIQUE INDEX IF NOT EXISTS db_session_statements_line ON did.db_session_statements (org_id, db_host_id, bucket, line);
CREATE INDEX IF NOT EXISTS db_session_statements_recording ON did.db_session_statements (recording_id, at, id);
CREATE INDEX IF NOT EXISTS db_session_statements_at ON did.db_session_statements (org_id, at);

-- ----------------------------------------------------------------------------
-- 083_aaa_console_devices.sql
-- ----------------------------------------------------------------------------

-- AuthNull AAA: devices from the console (phase 1).
--
-- An admin adds a network device in the console and the AuthNull AAA server (authnull-aaa) it
-- sends logins to pulls it (POST /api/v1/aaa/config), with no edit of aaa.yml.
--
--   radius_servers.token_hash  hex SHA-256 of the server token, which goes into the AAA server's
--                              app.env as SERVER_TOKEN and is shown only once. Only the config pull
--                              needs it. NULL: the server gets no devices from the console (servers
--                              registered before this).
--   aaa_device_settings        what the AAA server needs for one device: which protocols it uses
--                              and the vault secret that holds its RADIUS secret and TACACS+ key.
--                              Goes with its device (ON DELETE CASCADE).
--
-- The secret is a vault secret (kind radius_device_secret, organisation level, account
-- radius-device:<device id>), plaintext JSON {"radiusSecret": "...", "tacacsKey": "..."}.
-- vault_secrets_kind_check is owned by 042_admin_account.sql; the new kind is added there.
--
-- Numbered 083, following 082_db_session_recordings.sql. Safe to replay: IF NOT EXISTS.

ALTER TABLE did.radius_servers ADD COLUMN IF NOT EXISTS token_hash text NULL;

CREATE TABLE IF NOT EXISTS did.aaa_device_settings (
    device_id                      uuid        PRIMARY KEY REFERENCES did.network_devices(id) ON DELETE CASCADE,
    org_id                         integer     NOT NULL,
    tenant_id                      integer     NOT NULL,
    radius                         boolean     NOT NULL,
    tacacs                         boolean     NOT NULL,
    allow_no_message_authenticator boolean     NOT NULL DEFAULT true,
    vault_secret_id                uuid        NOT NULL,
    updated_at                     timestamptz NOT NULL DEFAULT now()
);

-- ----------------------------------------------------------------------------
-- 083_db_user_last_seen.sql
-- ----------------------------------------------------------------------------

-- 083: retire database users discovery no longer finds.
--
-- The agent reports every user of every database it syncs, once a minute, one at a time; it never
-- says which users are gone. So each report now stamps last_seen, and a user nobody has reported
-- for a while is marked DELETED -- but only on a database whose sync is evidently running (another
-- user of it was seen recently), so an agent that is down retires nothing. A user that comes back
-- is discovered again as a new row. (internal/database/repo/user_seen.go)
--
-- Lives in each org's database. Replayed on every start: idempotent.

ALTER TABLE did.db_user ADD COLUMN IF NOT EXISTS last_seen timestamptz;
CREATE INDEX IF NOT EXISTS db_user_db_seen ON did.db_user (db_id, last_seen) WHERE status IS DISTINCT FROM 'DELETED';
-- Users from before 083 start the clock now: one discovery no longer finds is retired 15 minutes
-- after this first runs. Only fills the gaps, so a replay changes nothing.
UPDATE did.db_user SET last_seen = now() WHERE last_seen IS NULL AND status IS DISTINCT FROM 'DELETED';

-- ----------------------------------------------------------------------------
-- 084_db_hosts_port_identity.sql
-- ----------------------------------------------------------------------------

-- 084: a database server is identified by its port too (MySQL support).
--
-- db_hosts was unique on (org, tenant, agent VM, host VM), and every new host was stored with
-- port 5432. So a MySQL server and a PostgreSQL server on the same VM behind the same agent shared
-- one row, and a MySQL host was stored with the wrong port -- which the agent's "ip:port" lookups
-- (dbvault hostIDs) then never matched. Hosts are now (org, tenant, agent VM, host VM, port); a
-- MySQL row still holding the 5432 default gets MySQL's 3306.
--
-- Lives in each org's database. Replayed on every start: idempotent.

UPDATE did.db_hosts SET port = 3306
 WHERE lower(coalesce(db_type, '')) IN ('mysql', 'mariadb') AND port = 5432;

ALTER TABLE did.db_hosts DROP CONSTRAINT IF EXISTS db_hosts_org_id_tenant_id_agent_vm_ip_host_vm_ip_key;
CREATE UNIQUE INDEX IF NOT EXISTS db_hosts_identity
    ON did.db_hosts (org_id, tenant_id, agent_vm_ip, host_vm_ip, port) WHERE status IS DISTINCT FROM 'DELETED';

-- ----------------------------------------------------------------------------
-- 085_db_user_table_privileges.sql
-- ----------------------------------------------------------------------------

-- 085: what a database user can do on each table (the console's User Privileges page).
--
-- Discovery reported only database-level privileges, and for PostgreSQL only one of them, so every
-- user read "CONNECT". The agent now sends each user's table privileges as well:
-- [{"table": "public.orders", "privileges": ["INSERT", "SELECT"]}], kept here per user and database
-- (a db_user row is one user on one database). repo/user_privileges.go.
--
-- Lives in each org's database. Replayed on every start: idempotent.

ALTER TABLE did.db_user ADD COLUMN IF NOT EXISTS table_privileges jsonb;

-- ----------------------------------------------------------------------------
-- 086_policy_root_id.sql
-- ----------------------------------------------------------------------------

-- 086: a policy keeps one identity across its versions.
--
-- Saving a policy inserts a new row with a new id (parent_id: the version it replaces) and marks the
-- old row history. Everything that kept a policy id -- access requests and grants, the connection
-- page's access state, session and recording filters -- stopped matching the policy after an edit:
-- a JIT grant on v1 did not let a login through under v2, an approver could not decide a request made
-- before the edit, and a second request was allowed while one was pending.
--
-- root_id is the policy's first version, the same on every version. A trigger fills it on every
-- insert, whatever saves the policy: the root of the row it replaces, or its own id.
--
-- Lives in each org's database. Replayed on every start: idempotent.

ALTER TABLE did.auth_policy_json ADD COLUMN IF NOT EXISTS root_id uuid;

-- Existing rows: follow parent_id back to the version that is its own parent (or has none).
WITH RECURSIVE chain (id, root) AS (
    SELECT id, id FROM did.auth_policy_json WHERE parent_id IS NULL OR parent_id = id
    UNION ALL
    SELECT p.id, chain.root FROM did.auth_policy_json p JOIN chain ON p.parent_id = chain.id AND p.id <> chain.id
)
UPDATE did.auth_policy_json a SET root_id = chain.root FROM chain WHERE a.id = chain.id AND a.root_id IS NULL;
UPDATE did.auth_policy_json SET root_id = id WHERE root_id IS NULL; -- a parent that no longer exists

CREATE OR REPLACE FUNCTION did.auth_policy_json_root() RETURNS trigger LANGUAGE plpgsql AS $$
BEGIN
    IF NEW.root_id IS NULL THEN
        IF NEW.parent_id IS NOT NULL AND NEW.parent_id <> NEW.id THEN
            SELECT coalesce(root_id, id) INTO NEW.root_id FROM did.auth_policy_json WHERE id = NEW.parent_id;
        END IF;
        NEW.root_id := coalesce(NEW.root_id, NEW.id);
    END IF;
    RETURN NEW;
END $$;

DROP TRIGGER IF EXISTS auth_policy_json_root ON did.auth_policy_json;
CREATE TRIGGER auth_policy_json_root BEFORE INSERT ON did.auth_policy_json
    FOR EACH ROW EXECUTE FUNCTION did.auth_policy_json_root();

CREATE INDEX IF NOT EXISTS auth_policy_json_root_idx ON did.auth_policy_json (root_id);

-- ----------------------------------------------------------------------------
-- 087_db_sync_last_seen.sql
-- ----------------------------------------------------------------------------

-- 087: retire databases discovery no longer finds.
--
-- As with users (083): each sync of a database stamps last_seen, and a database nobody has reported is
-- marked DELETED -- which takes it, and its users, off the console (every list joins on a database
-- that is not DELETED):
--   - after 15 minutes, when its host's other databases are still being reported (dropped, or no
--     longer synced -- the agent's integration-test databases on the lab);
--   - after 30 days in any case (a server no agent serves any more), so a host that is down for a few
--     days keeps its data. repo/db_seen.go.
--
-- Lives in each org's database. Replayed on every start: idempotent.

ALTER TABLE did.db_synchronization ADD COLUMN IF NOT EXISTS last_seen timestamptz;
-- Set when retirement (not an administrator) marked it DELETED: a retired database reported again
-- comes back; one an administrator deleted stays deleted.
ALTER TABLE did.db_synchronization ADD COLUMN IF NOT EXISTS retired_at timestamptz;
-- Databases from before 087 start the clock now.
UPDATE did.db_synchronization SET last_seen = now() WHERE last_seen IS NULL AND status IS DISTINCT FROM 'DELETED';
CREATE INDEX IF NOT EXISTS db_sync_host_seen ON did.db_synchronization (host_id, last_seen) WHERE status IS DISTINCT FROM 'DELETED';

-- ----------------------------------------------------------------------------
-- 088_db_jit_accounts.sql
-- ----------------------------------------------------------------------------

-- 088: just-in-time database accounts (docs/DB-JIT-ACCOUNTS.md).
--
-- An approved access request (080) gets its own database account on every server of its tenant
-- that has the policy's database: jit_<who>_<request>, holding exactly the policy's privileges,
-- its password in the vault and in ProxySQL, used through the proxy only. It is a console role
-- (078) the backend creates itself: the agent's apply_role / drop_role jobs create and drop it
-- unchanged. jit_request_id ties it to the request; owner_email is the only person who may log in
-- as it; policy_id is the policy version it was approved under.
--
-- policy_fingerprint pins a request to the policy as it was approved: a later edit of the policy's
-- database block (database, role, privileges, tables, engine) stops the grant counting.
--
-- Lives in each org's database. Replayed on every start: idempotent.

ALTER TABLE did.db_roles ADD COLUMN IF NOT EXISTS jit_request_id uuid;
ALTER TABLE did.db_roles ADD COLUMN IF NOT EXISTS owner_email    text;
ALTER TABLE did.db_roles ADD COLUMN IF NOT EXISTS policy_id      uuid;

-- One account per request per server, whatever its name.
CREATE UNIQUE INDEX IF NOT EXISTS db_roles_jit_request
    ON did.db_roles (org_id, db_host_id, jit_request_id) WHERE jit_request_id IS NOT NULL;
CREATE INDEX IF NOT EXISTS db_roles_jit_role
    ON did.db_roles (org_id, role) WHERE jit_request_id IS NOT NULL;

ALTER TABLE did.db_access_requests ADD COLUMN IF NOT EXISTS policy_fingerprint text;

-- ----------------------------------------------------------------------------
-- 089_db_no_policy_default_deny.sql
-- ----------------------------------------------------------------------------

-- 089: a database login no policy covers is refused unless the tenant chose otherwise (DBPAM-05).
--
-- no_policy_action (070) defaulted to 'allow', and the rotation setting (073) shares the row: a
-- tenant that only set the rotation interval got a row reading 'allow' without ever choosing it.
-- no_policy_action_set records a choice made in the console (nopolicy.Set). A row without one
-- reads as the default, which is now deny.
--
-- Rows written before this migration: 'mfa' and 'deny' were surely chosen and count as set;
-- 'allow' cannot be told from the old default and does not (an administrator who wants it chooses
-- it again). That runs once, when the column is added; replays leave later choices alone.
--
-- Lives in each org's database. Replayed on every start: idempotent.

DO $$
BEGIN
    IF to_regclass('did.database_access_settings') IS NULL THEN
        RETURN;
    END IF;
    IF NOT EXISTS (SELECT 1 FROM information_schema.columns WHERE table_schema = 'did'
                   AND table_name = 'database_access_settings' AND column_name = 'no_policy_action_set') THEN
        ALTER TABLE did.database_access_settings ADD COLUMN no_policy_action_set boolean NOT NULL DEFAULT false;
        UPDATE did.database_access_settings SET no_policy_action_set = true WHERE no_policy_action IN ('mfa', 'deny');
    END IF;
    ALTER TABLE did.database_access_settings ALTER COLUMN no_policy_action SET DEFAULT 'deny';
END $$;

-- ----------------------------------------------------------------------------
-- 090_db_access_extensions.sql
-- ----------------------------------------------------------------------------

-- 090: extending a grant in force (docs/DB-ACCESS-REQUESTS.md, "Extending a grant").
--
-- An extension is an access request (080) that names the grant it extends (extends_request_id):
-- the same policy, approvers and checks; approving it moves that grant's end -- its just-in-time
-- account's expiry (088) and the end of its open sessions with it. An approved extension keeps no
-- end of its own (ends_at NULL), so it is never a grant itself.
--
-- db_session_ends carries a new end to the agent for an open ProxySQL session, as
-- db_session_kills (081) carries a kill: queued, handed out with the agent's next session report,
-- done or failed with the report after.
--
-- Lives in each org's database. Replayed on every start: idempotent.

ALTER TABLE did.db_access_requests ADD COLUMN IF NOT EXISTS extends_request_id uuid;
CREATE INDEX IF NOT EXISTS db_access_requests_extends
    ON did.db_access_requests (org_id, extends_request_id) WHERE extends_request_id IS NOT NULL;

CREATE TABLE IF NOT EXISTS did.db_session_ends (
    id          uuid        PRIMARY KEY,
    org_id      integer     NOT NULL,
    tenant_id   integer     NOT NULL,
    db_host_id  integer     NOT NULL,
    session_id  bigint      NOT NULL,  -- ProxySQL's
    ends_at     timestamptz NOT NULL,
    request_id  uuid        NOT NULL,  -- the grant it extends
    status      text        NOT NULL DEFAULT 'queued'
                CONSTRAINT db_session_ends_status CHECK (status IN ('queued', 'sent', 'done', 'failed')),
    error       text,
    created_at  timestamptz NOT NULL DEFAULT now(),
    sent_at     timestamptz,
    done_at     timestamptz
);
CREATE INDEX IF NOT EXISTS db_session_ends_open ON did.db_session_ends (org_id, db_host_id, status);

-- ----------------------------------------------------------------------------
-- 090_mfa_responder_ip.sql
-- ----------------------------------------------------------------------------

-- 090: where the phone was when it answered a push.
--
-- The respond endpoints now record the answering phone's address (X-Real-IP from the bundled
-- nginx). authn-service reads it with the verdict, looks up its country, and uses it for the
-- "approver must be in" policy action and as the person's last known location for logins that
-- arrive from an internal address. Requester columns (client_ip, geo_*) are unchanged.
--
-- Lives in each org's database. Replayed on every start: idempotent.

ALTER TABLE did.mfa_push_activity ADD COLUMN IF NOT EXISTS responder_ip text;
ALTER TABLE did.ad_mfa_challenges ADD COLUMN IF NOT EXISTS responder_ip text;

-- ----------------------------------------------------------------------------
-- 091_ca_decision_log.sql
-- ----------------------------------------------------------------------------

-- 091: the conditional access decision log -- every policy decision the engine makes, on every
-- product, with each policy's own result (Entra's sign-in log, Conditional Access tab).
--
-- Written by authnull-service at decision time (internal/policy/decisionlog), one row per
-- question: before the push, and again after it when there was one (phase). evaluations is the
-- list of policies that name the person, enforced and report-only, with what each did
-- (dto.PolicyEvaluation). Append-only; read by administrators (/policyService/decisionLog/list).
--
-- Lives in each org's database. Replayed on every start: idempotent.

CREATE TABLE IF NOT EXISTS did.ca_decision_log (
    id               uuid PRIMARY KEY,
    org_id           integer NOT NULL,
    tenant_id        integer NOT NULL DEFAULT 0,
    channel          text NOT NULL,             -- DATABASE, SSH, AD, RADIUS, APP
    phase            text NOT NULL,             -- before_push, after_push
    subject          text NOT NULL DEFAULT '',  -- email or account
    resource         text NOT NULL DEFAULT '',  -- what was reached, per channel
    source_ip        text NOT NULL DEFAULT '',
    country          text NOT NULL DEFAULT '',
    risk_level       text NOT NULL DEFAULT '',
    decision         text NOT NULL,             -- allow, mfa_required, block, none (no policy)
    condition_denied boolean NOT NULL DEFAULT false,
    policy_id        text NOT NULL DEFAULT '',
    policy_name      text NOT NULL DEFAULT '',
    reason           text NOT NULL DEFAULT '',
    evaluations      jsonb NOT NULL DEFAULT '[]',
    created_at       timestamptz NOT NULL DEFAULT now()
);
CREATE INDEX IF NOT EXISTS ca_decision_log_org_time ON did.ca_decision_log (org_id, created_at DESC);
CREATE INDEX IF NOT EXISTS ca_decision_log_subject ON did.ca_decision_log (org_id, lower(subject), created_at DESC);

-- ----------------------------------------------------------------------------
-- 091_db_privilege_drift.sql
-- ----------------------------------------------------------------------------

-- 091: privilege drift on AuthNull-managed roles (DBPAM-44; docs/DB-PRIVILEGE-DRIFT.md).
--
-- AuthNull knows what it granted its own roles -- console-created and just-in-time accounts
-- (db_roles.applied_grants, 078/088) and policies' restricted roles (db_policy_roles, 079) -- and
-- discovery reports what each login holds (db_user.privilege_level, table_privileges; 072/085).
-- A difference made outside AuthNull is drift: privileges added by hand (extra), table privileges
-- taken away (missing), or the role made an administrator (escalated). Each is a finding, open
-- while discovery still sees it, resolved when it no longer does.
--
-- privilege_drift_fix (per tenant, off by default) re-applies a console or just-in-time role's
-- grants when it drifts, which revokes what was added by hand.
--
-- Lives in each org's database. Replayed on every start: idempotent.

CREATE TABLE IF NOT EXISTS did.db_privilege_drift (
    id          bigserial   PRIMARY KEY,
    org_id      integer     NOT NULL,
    tenant_id   integer     NOT NULL,
    db_host_id  integer     NOT NULL,
    role        text        NOT NULL,
    database    text        NOT NULL,
    managed_by  text        NOT NULL CONSTRAINT db_privilege_drift_managed_by CHECK (managed_by IN ('console', 'jit', 'policy')),
    findings    jsonb       NOT NULL,
    status      text        NOT NULL DEFAULT 'open' CONSTRAINT db_privilege_drift_status CHECK (status IN ('open', 'resolved')),
    first_seen  timestamptz NOT NULL DEFAULT now(),
    last_seen   timestamptz NOT NULL DEFAULT now(),
    resolved_at timestamptz,
    fixed_at    timestamptz
);
CREATE UNIQUE INDEX IF NOT EXISTS db_privilege_drift_open
    ON did.db_privilege_drift (org_id, db_host_id, role, database) WHERE status = 'open';
CREATE INDEX IF NOT EXISTS db_privilege_drift_tenant ON did.db_privilege_drift (org_id, tenant_id, status);

DO $$
BEGIN
    IF to_regclass('did.database_access_settings') IS NOT NULL THEN
        ALTER TABLE did.database_access_settings ADD COLUMN IF NOT EXISTS privilege_drift_fix boolean NOT NULL DEFAULT false;
    END IF;
END $$;

-- ----------------------------------------------------------------------------
-- 092_ca_named_locations.sql
-- ----------------------------------------------------------------------------

-- 092: named locations for conditional access (Entra's): a name, IP ranges and/or countries, and
-- whether the location is trusted. Policies reference them by id in conditions.location
-- (internal/policy/conditions/location.go); managed at /policyService/namedLocations/*.
--
-- Lives in each org's database. Replayed on every start: idempotent.

CREATE TABLE IF NOT EXISTS did.ca_named_locations (
    id         uuid PRIMARY KEY,
    org_id     integer NOT NULL,
    tenant_id  integer NOT NULL DEFAULT 0,
    name       text NOT NULL,
    ip_ranges  jsonb NOT NULL DEFAULT '[]',
    countries  jsonb NOT NULL DEFAULT '[]',
    trusted    boolean NOT NULL DEFAULT false,
    created_at timestamptz NOT NULL DEFAULT now(),
    updated_at timestamptz NOT NULL DEFAULT now(),
    updated_by integer
);
CREATE UNIQUE INDEX IF NOT EXISTS ca_named_locations_name ON did.ca_named_locations (org_id, tenant_id, lower(name));

-- ----------------------------------------------------------------------------
-- 092_db_elevation.sql
-- ----------------------------------------------------------------------------

-- 092: privilege elevation on a person's own database account (docs/DB-ELEVATION.md).
--
-- db_account_owners: an administrator says whose an account is. AuthNull takes the account's
-- password over (076) and only its owner may log in as it, through the proxy.
--
-- db_elevations: an approved request (080) under an elevation policy (database.access_mode =
-- 'elevate') gives each account its requester owns, on every server of the tenant with the
-- policy's database, more for the access window: the policy's role granted to it, or a bundle of
-- the policy's privileges. payload is what the agent's elevate / unelevate jobs carry.
--
--   granting -> active -> revoking -> revoked; granting -> failed (never granted) -> revoked
--
-- Lives in each org's database. Replayed on every start: idempotent.

CREATE TABLE IF NOT EXISTS did.db_account_owners (
    org_id      integer     NOT NULL,
    tenant_id   integer     NOT NULL,
    db_host_id  integer     NOT NULL,
    role        text        NOT NULL,
    owner_email text        NOT NULL,
    set_by      integer,
    set_at      timestamptz NOT NULL DEFAULT now(),
    PRIMARY KEY (org_id, db_host_id, role)
);

CREATE INDEX IF NOT EXISTS db_account_owners_owner ON did.db_account_owners (org_id, owner_email);
CREATE INDEX IF NOT EXISTS db_account_owners_role ON did.db_account_owners (org_id, role);

CREATE TABLE IF NOT EXISTS did.db_elevations (
    id              uuid        PRIMARY KEY,
    org_id          integer     NOT NULL,
    tenant_id       integer     NOT NULL,
    db_host_id      integer     NOT NULL,
    account         text        NOT NULL,
    owner_email     text        NOT NULL,
    request_id      uuid        NOT NULL,
    policy_id       uuid,
    payload         jsonb       NOT NULL,
    state           text        NOT NULL DEFAULT 'granting'
                    CONSTRAINT db_elevations_state CHECK (state IN ('granting', 'active', 'revoking', 'revoked', 'failed')),
    failures        integer     NOT NULL DEFAULT 0,
    next_attempt_at timestamptz NOT NULL DEFAULT now(),
    detail          text,
    created_at      timestamptz NOT NULL DEFAULT now(),
    updated_at      timestamptz NOT NULL DEFAULT now(),
    granted_at      timestamptz,
    revoked_at      timestamptz,
    UNIQUE (org_id, db_host_id, account, request_id)
);

CREATE INDEX IF NOT EXISTS db_elevations_open ON did.db_elevations (org_id, state)
    WHERE state IN ('granting', 'active', 'revoking');
CREATE INDEX IF NOT EXISTS db_elevations_request ON did.db_elevations (org_id, request_id);

ALTER TABLE did.db_agent_jobs DROP CONSTRAINT IF EXISTS db_agent_jobs_kind;
ALTER TABLE did.db_agent_jobs ADD CONSTRAINT db_agent_jobs_kind
    CHECK (kind IN ('rotate_password', 'apply_role', 'drop_role', 'apply_policy_role', 'drop_policy_role',
                    'elevate', 'unelevate',
                    -- 140: "Check database permissions".
                    'check_permissions'));

-- ----------------------------------------------------------------------------
-- 093_decision_id_links.sql
-- ----------------------------------------------------------------------------

-- 093: link each product's log row to its conditional access decision.
--
-- authn-service stores the engine's decisionId (did.ca_decision_log.id, the answer before any
-- push) on the rows it writes: did.db_access_log (database logins) and did.auth_log (SSH, RADIUS,
-- app and the database summary rows). The answer after the push points back to it in
-- related_decision_id, so a sign-in's two steps are found together
-- (/policyService/decisionLog/list {"decisionId"}).
--
-- Lives in each org's database. Replayed on every start: idempotent.

ALTER TABLE did.db_access_log   ADD COLUMN IF NOT EXISTS decision_id text;
ALTER TABLE did.auth_log        ADD COLUMN IF NOT EXISTS decision_id text;
ALTER TABLE did.ca_decision_log ADD COLUMN IF NOT EXISTS related_decision_id text;
CREATE INDEX IF NOT EXISTS ca_decision_log_related ON did.ca_decision_log (related_decision_id) WHERE related_decision_id IS NOT NULL;

-- ----------------------------------------------------------------------------
-- 094_users_unique_email_per_tenant.sql
-- ----------------------------------------------------------------------------

-- One AuthNull user per email address in a tenant: a unique index on
-- did.users (domain_id, lower(email_address)).
--
-- Sign-in looks a user up by email. Two rows with one address in a tenant
-- make that lookup ambiguous, so the index keeps new duplicates out.
--
-- Existing duplicates are not resolved here: deciding which row to keep is a
-- person's job. When there are any, each is logged (tenant, address, user ids)
-- and the index is skipped, so a deploy never fails on old data. Once they are
-- cleaned up, the next start creates the index.
--
-- Rows with no address (NULL or '') are left out of the check and the index.
--
-- Migrations replay on every start: everything below is idempotent.

DO $$
DECLARE
    r record;
    found boolean := false;
BEGIN
    IF to_regclass('did.users') IS NULL THEN
        RETURN;
    END IF;
    IF to_regclass('did.users_tenant_email_uniq') IS NOT NULL THEN
        RETURN;
    END IF;

    FOR r IN
        SELECT domain_id,
               lower(email_address) AS email,
               count(*) AS n,
               string_agg(user_id::text, ', ' ORDER BY user_id) AS ids
          FROM did.users
         WHERE coalesce(email_address, '') <> ''
         GROUP BY domain_id, lower(email_address)
        HAVING count(*) > 1
    LOOP
        found := true;
        RAISE WARNING 'did.users: % rows share the address % in tenant %: user ids %',
            r.n, r.email, r.domain_id, r.ids;
    END LOOP;

    IF found THEN
        RAISE WARNING 'did.users_tenant_email_uniq not created: remove the duplicate addresses listed above, then restart';
        RETURN;
    END IF;

    CREATE UNIQUE INDEX users_tenant_email_uniq
        ON did.users (domain_id, lower(email_address))
     WHERE coalesce(email_address, '') <> '';
EXCEPTION WHEN others THEN
    RAISE WARNING 'did.users_tenant_email_uniq skipped: %', SQLERRM;
END $$;

-- ----------------------------------------------------------------------------
-- 095_idp_authnull_users.sql
-- ----------------------------------------------------------------------------

-- App sign-in for AuthNull users (did.users), beside Entra users (did.ad_users).
--
--   idp_login_sources.kind         gains 'authnull': the tenant's AuthNull users, on AuthNull's own
--                                  password page. identity_source_id is 0 (no directory row), and
--                                  a tenant has at most one.
--   idp_app_assignments            gains principal type 'authnull_user': principal is a
--                                  did.users.user_id, never an address.
--   mfa_methods.last_step          the last TOTP time step accepted, so a console code works once
--                                  (authn-service claims it after a code matches).
--
-- Lives in each org's database. Replayed on every start: idempotent. A check is replaced only when
-- it does not already allow the new value, since re-adding one locks and re-reads the table. New
-- checks are NOT VALID: they hold for every row written from now on, and a row an older build
-- left behind never fails the deploy.

-- Login sources. 057 declared the check inline, so it carries PostgreSQL's default name.
DO $$
BEGIN
    IF to_regclass('did.idp_login_sources') IS NOT NULL AND NOT EXISTS (
        SELECT 1 FROM pg_constraint WHERE conname = 'idp_login_sources_kind_check'
           AND conrelid = 'did.idp_login_sources'::regclass
           AND pg_get_constraintdef(oid) LIKE '%authnull%') THEN
        ALTER TABLE did.idp_login_sources DROP CONSTRAINT IF EXISTS idp_login_sources_kind_check;
        ALTER TABLE did.idp_login_sources
            ADD CONSTRAINT idp_login_sources_kind_check CHECK (kind IN ('entra', 'ad', 'authnull')) NOT VALID;
    END IF;
END $$;
CREATE UNIQUE INDEX IF NOT EXISTS idp_login_sources_one_authnull
    ON did.idp_login_sources (org_id, tenant_id) WHERE kind = 'authnull';

-- Assignments.
DO $$
BEGIN
    IF to_regclass('did.idp_app_assignments') IS NOT NULL AND NOT EXISTS (
        SELECT 1 FROM pg_constraint WHERE conname = 'idp_app_assignments_principal_type_check'
           AND conrelid = 'did.idp_app_assignments'::regclass
           AND pg_get_constraintdef(oid) LIKE '%authnull_user%') THEN
        ALTER TABLE did.idp_app_assignments DROP CONSTRAINT IF EXISTS idp_app_assignments_principal_type_check;
        ALTER TABLE did.idp_app_assignments
            ADD CONSTRAINT idp_app_assignments_principal_type_check
            CHECK (principal_type IN ('user', 'group', 'authnull_user')) NOT VALID;
    END IF;
END $$;

-- Console TOTP replay protection.
ALTER TABLE did.mfa_methods ADD COLUMN IF NOT EXISTS last_step bigint;

-- ----------------------------------------------------------------------------
-- 096_ssh_decisions_ca_decision_id.sql
-- ----------------------------------------------------------------------------

-- 096: link each SSH decision to its conditional access decision.
--
-- authn-service stores the engine's decisionId (did.ca_decision_log.id, the answer before any
-- push) on the did.ssh_decisions row it writes, as 093 does for the database and auth logs. The
-- SSH access log (/pam/ssh/accessLog) returns it as caDecisionId and filters by policy through
-- it (policyId); decisionLog/list {"decisionId"} gives that sign-in's decisions.
--
-- Lives in each org's database. Replayed on every start: idempotent.

ALTER TABLE did.ssh_decisions ADD COLUMN IF NOT EXISTS ca_decision_id text;
CREATE INDEX IF NOT EXISTS ssh_decisions_ca_decision ON did.ssh_decisions (org_id, ca_decision_id);

-- ----------------------------------------------------------------------------
-- 097_radius_authnull_passwords.sql
-- ----------------------------------------------------------------------------

-- AuthNull AAA: RADIUS without AD, AuthNull checks the password.
--
-- The AuthNull AAA server (authnull-aaa) asks authnull-service to check a login's password
-- (POST /api/v1/aaa/password, the user's console password) or MS-CHAPv2 response
-- (POST /api/v1/aaa/mschapv2, the user's device password), or whether a push-only device's login
-- names an active user (POST /api/v1/aaa/user).
--
--   aaa_device_settings.push_only  the device's PAP / TACACS+ logins skip the password: the person
--                                  must be an active AuthNull user and approve the push.
--   aaa_password_failures          failed checks per user, for the lockout both routes share: 10
--                                  failures within 15 minutes of the first answer "wrong" until the
--                                  window ends. A right password deletes the row.
--   aaa_device_password_meta       who set each live device password ('admin' in the console, 'user' in
--                                  the self-service console) and when; deleted with it.
--   aaa_tenant_settings            users_set_device_password: users may set their own device password in
--                                  the self-service console. No row: on.
--
-- A device password is a vault secret (kind network_device_password, organisation level, account
-- network-device-password:<tenant id>:<lower-case email>) whose plaintext is the NT hash (16 bytes), never the
-- password. vault_secrets_kind_check is owned by 042_admin_account.sql; the new kind is added there.
--
-- Numbered 097, following 096_ssh_decisions_ca_decision_id.sql. Safe to replay: IF NOT EXISTS.

ALTER TABLE did.aaa_device_settings ADD COLUMN IF NOT EXISTS push_only boolean NOT NULL DEFAULT false;

CREATE TABLE IF NOT EXISTS did.aaa_password_failures (
    org_id       integer     NOT NULL,
    tenant_id    integer     NOT NULL,
    email        text        NOT NULL, -- lower-case
    failures     integer     NOT NULL,
    window_start timestamptz NOT NULL,
    PRIMARY KEY (org_id, tenant_id, email)
);

CREATE TABLE IF NOT EXISTS did.aaa_device_password_meta (
    org_id    integer     NOT NULL,
    tenant_id integer     NOT NULL,
    email     text        NOT NULL, -- lower-case
    set_by    text        NOT NULL CHECK (set_by IN ('admin', 'user')),
    set_at    timestamptz NOT NULL DEFAULT now(),
    PRIMARY KEY (org_id, tenant_id, email)
);

CREATE TABLE IF NOT EXISTS did.aaa_tenant_settings (
    org_id                    integer NOT NULL,
    tenant_id                 integer NOT NULL,
    users_set_device_password boolean NOT NULL DEFAULT true,
    PRIMARY KEY (org_id, tenant_id)
);

-- ----------------------------------------------------------------------------
-- 098_server_group_kind.sql
-- ----------------------------------------------------------------------------

-- Server groups as a policy target: a KIND on each group, so one table carries
-- groups, sites and tags.
--
-- WHY
--
-- An SSH policy scoped people (users, directory groups) but named its servers
-- one host at a time. Estates are permissioned by where a server is (a site)
-- and what it is (a tag -- "firewalls", "prod-db") as much as by a hand-made
-- list, and all three are the same thing to the policy engine: a named set of
-- endpoints. did.epm_server_group already is that set (members in
-- did.epm_server_group_mapping), so a policy's ssh.serverGroups names rows here
-- and the kind is only how the console groups and labels them.
--
-- kind is 'group', 'site' or 'tag'; existing rows are plain groups.
-- A member appears once per group: the unique index below is what lets the
-- membership API replace a group's members without counting duplicates.
--
-- Numbered 098, following 097_radius_authnull_passwords.sql. Safe to run repeatedly, and
-- a no-op on a database without the tables.

DO $$
BEGIN
  IF to_regclass('did.epm_server_group') IS NOT NULL THEN
    ALTER TABLE did.epm_server_group
      ADD COLUMN IF NOT EXISTS kind character varying(16) NOT NULL DEFAULT 'group';
    IF NOT EXISTS (SELECT 1 FROM pg_constraint WHERE conname = 'epm_server_group_kind_check') THEN
      ALTER TABLE did.epm_server_group
        ADD CONSTRAINT epm_server_group_kind_check CHECK (kind IN ('group', 'site', 'tag'));
    END IF;
  END IF;

  IF to_regclass('did.epm_server_group_mapping') IS NOT NULL THEN
    -- Duplicates from the old endpoint-group pages would block the index.
    DELETE FROM did.epm_server_group_mapping a
     USING did.epm_server_group_mapping b
     WHERE a.epm_server_group_id = b.epm_server_group_id
       AND a.machine_id = b.machine_id
       AND a.id > b.id;
    CREATE UNIQUE INDEX IF NOT EXISTS epm_server_group_mapping_member_uniq
      ON did.epm_server_group_mapping (epm_server_group_id, machine_id);
  END IF;
END $$;

-- ----------------------------------------------------------------------------
-- 099_rdp_sessions.sql
-- ----------------------------------------------------------------------------

-- Shared RDP sessions (design doc "PAM Permissions & Shared RDP", B1 design),
-- in each ORGANISATION database.
--
-- WHY
--
-- A shared RDP session is one Windows logon, opened by the gateway (rdpgw +
-- guacd) with a vaulted local-account password, watched by up to five people
-- and typed into by one. The broker (internal/pam/rdpsessions) keeps who is in
-- it and who controls it; rdpgw enforces that.
--
--   rdp_sessions        one row per session; state pending -> waiting_for_watcher
--                       -> active -> ended (final); controller = one participant
--   rdp_participants    the people; a joiner holds a seat from the invite on and
--                       is attached once their decision allowed them (MFA)
--   rdp_tickets         one-time admission to rdpgw, 60 s, hash only
--   rdp_invites         one-time join links, 15 min, hash only
--   rdp_session_events  the timeline: start, allow, invite, join, attach, control,
--                       leave, end -- who and when (B9)
--   rdp_decisions       written by authn-service per RDP decision (start / join);
--                       the credential is released once per allowed start
--
-- Numbered 099, following 098_server_group_kind.sql. Safe to run repeatedly.

CREATE TABLE IF NOT EXISTS did.rdp_sessions (
    id                       uuid        PRIMARY KEY DEFAULT gen_random_uuid(),
    org_id                   integer     NOT NULL,
    endpoint_id              bigint      NOT NULL,
    account                  text        NOT NULL,
    jump_server_id           integer     NOT NULL,
    owner_email              text        NOT NULL,
    state                    text        NOT NULL DEFAULT 'pending'
        CHECK (state IN ('pending', 'waiting_for_watcher', 'active', 'ended')),
    controller_participant_id uuid,
    max_participants         integer     NOT NULL DEFAULT 5 CHECK (max_participants BETWEEN 1 AND 5),
    require_watcher          boolean     NOT NULL DEFAULT false,
    created_at               timestamptz NOT NULL DEFAULT now(),
    started_at               timestamptz,
    ended_at                 timestamptz,
    end_reason               text
);
CREATE INDEX IF NOT EXISTS rdp_sessions_live ON did.rdp_sessions (org_id, jump_server_id) WHERE state <> 'ended';

CREATE TABLE IF NOT EXISTS did.rdp_participants (
    id          uuid        PRIMARY KEY DEFAULT gen_random_uuid(),
    org_id      integer     NOT NULL,
    session_id  uuid        NOT NULL REFERENCES did.rdp_sessions (id),
    email       text        NOT NULL,
    role        text        NOT NULL CHECK (role IN ('owner', 'viewer')),
    joined_at   timestamptz NOT NULL DEFAULT now(),
    attached_at timestamptz,
    left_at     timestamptz
);
-- One seat per person per session while they are in it.
CREATE UNIQUE INDEX IF NOT EXISTS rdp_participants_one_seat
    ON did.rdp_participants (session_id, lower(email)) WHERE left_at IS NULL;

CREATE TABLE IF NOT EXISTS did.rdp_tickets (
    token_hash     text        PRIMARY KEY,
    org_id         integer     NOT NULL,
    session_id     uuid        NOT NULL REFERENCES did.rdp_sessions (id),
    participant_id uuid        NOT NULL REFERENCES did.rdp_participants (id),
    expires_at     timestamptz NOT NULL,
    used_at        timestamptz
);

CREATE TABLE IF NOT EXISTS did.rdp_invites (
    token_hash text        PRIMARY KEY,
    org_id     integer     NOT NULL,
    session_id uuid        NOT NULL REFERENCES did.rdp_sessions (id),
    created_by text        NOT NULL,
    created_at timestamptz NOT NULL DEFAULT now(),
    expires_at timestamptz NOT NULL,
    used_at    timestamptz,
    used_by    text
);

CREATE TABLE IF NOT EXISTS did.rdp_session_events (
    id         bigserial   PRIMARY KEY,
    org_id     integer     NOT NULL,
    session_id uuid        NOT NULL REFERENCES did.rdp_sessions (id),
    at         timestamptz NOT NULL DEFAULT clock_timestamp(),
    kind       text        NOT NULL,
    actor      text,
    detail     text
);
CREATE INDEX IF NOT EXISTS rdp_session_events_session ON did.rdp_session_events (session_id, id);

CREATE TABLE IF NOT EXISTS did.rdp_decisions (
    id                     uuid        PRIMARY KEY DEFAULT gen_random_uuid(),
    org_id                 integer     NOT NULL,
    session_id             uuid        NOT NULL REFERENCES did.rdp_sessions (id),
    participant_id         uuid        NOT NULL REFERENCES did.rdp_participants (id),
    action                 text        NOT NULL CHECK (action IN ('start', 'join')),
    email                  text        NOT NULL,
    outcome                text        NOT NULL CHECK (outcome IN ('allow', 'deny')),
    reason                 text,
    policy_id              uuid,
    mfa_challenge_ref      text,
    decided_at             timestamptz NOT NULL DEFAULT now(),
    credential_released_at timestamptz
);
CREATE INDEX IF NOT EXISTS rdp_decisions_session ON did.rdp_decisions (session_id);

-- ----------------------------------------------------------------------------
-- 100_gateway_credential_component.sql
-- ----------------------------------------------------------------------------

-- A component on gateway credentials: sshproxy and rdpgw on one gateway each
-- hold their own credential (design doc, B1, decision D1).
--
-- WHY
--
-- A credential is bound to one did.jump_server row. Two processes sharing one
-- would overwrite each other's heartbeat, claim each other's jobs, and both
-- break when either is rotated. So the gateway row stays one (the console
-- shows one gateway per VM) and each process on it gets a credential of its
-- own component; routes accept only their component's tokens
-- (gatewayauth.RequireComponent).
--
-- Existing credentials are sshproxy's: component 'ssh'.
--
-- Numbered 100, following 099_rdp_sessions.sql. Safe to run repeatedly.

DO $$
BEGIN
  IF to_regclass('did.gateway_credentials') IS NOT NULL THEN
    ALTER TABLE did.gateway_credentials ADD COLUMN IF NOT EXISTS component text NOT NULL DEFAULT 'ssh';
    IF NOT EXISTS (SELECT 1 FROM pg_constraint WHERE conname = 'gateway_credentials_component_check') THEN
      ALTER TABLE did.gateway_credentials
        ADD CONSTRAINT gateway_credentials_component_check CHECK (component IN ('ssh', 'rdp'));
    END IF;
    DROP INDEX IF EXISTS did.gateway_credentials_one_active;
    CREATE UNIQUE INDEX IF NOT EXISTS gateway_credentials_one_active_per_component
      ON did.gateway_credentials (org_id, jump_server_id, component) WHERE revoked_at IS NULL;
  END IF;
END $$;

-- ----------------------------------------------------------------------------
-- 101_db_session_tool_statements.sql
-- ----------------------------------------------------------------------------

-- 101: a recording's tool statements (B5; internal/database/dbvault/statement_kind.go).
--
-- pgAdmin, DBeaver and the like run their own statements on every connection -- session settings,
-- version checks, catalog reads. Each recorded statement is classified "tool" or "user" when it is
-- shown; a recording counts its tool statements as they are stored, so the session lists can say
-- how many of its statements were the person's. NULL: a recording stored before this migration,
-- counted the first time the console lists it.
--
-- Lives in each org's database. Replayed on every start: idempotent.

ALTER TABLE did.db_session_recordings ADD COLUMN IF NOT EXISTS tool_statements integer;
ALTER TABLE did.db_session_recordings ALTER COLUMN tool_statements SET DEFAULT 0;
CREATE INDEX IF NOT EXISTS db_session_recordings_uncounted ON did.db_session_recordings (org_id, tenant_id)
    WHERE tool_statements IS NULL;

-- ----------------------------------------------------------------------------
-- 101_idp_app_login_url.sql
-- ----------------------------------------------------------------------------

-- App sign-in: where a user's tile opens the application, and whether the tile is shown.
--
--   idp_apps.login_url        the page that starts the application's sign-in (OpenID Connect's
--                             initiate_login_uri, Okta's "Initiate login URI"): a My apps tile
--                             opens it, the application sends the user to AuthNull, and the
--                             AuthNull session signs them in. Empty: the tile has nowhere to go.
--   idp_apps.show_on_my_apps  false hides the application from users' My apps; it still signs in.
--
-- Lives in each org's database. Replayed on every start: idempotent.

ALTER TABLE did.idp_apps ADD COLUMN IF NOT EXISTS login_url text NOT NULL DEFAULT '';
ALTER TABLE did.idp_apps ADD COLUMN IF NOT EXISTS show_on_my_apps boolean NOT NULL DEFAULT true;

-- ----------------------------------------------------------------------------
-- 105_db_service_accounts.sql
-- ----------------------------------------------------------------------------

-- 105: database service accounts -- non-human database logins (cron jobs, backups, PgBouncer,
-- in-house apps) that cannot fetch a short-lived connection string or answer a push.
--
-- An administrator creates one in the console (internal/database/dbsecurity) and gets its secret
-- once. The job logs in through ProxySQL as "<db_role>,svc:<name>" with the secret as the password;
-- authn-service checks the secret against secret_hash and asks the policy engine, which lets the
-- login in only through a policy listed in policy_ids whose action is allow and whose conditions
-- hold (internal/policy/dbpolicy). No push is ever sent.
--
-- secret_hash is the SHA-256 (hex) of a 256-bit random secret, as for proxy and gateway
-- credentials (migration 021): a slow hash buys nothing for a value that cannot be guessed.
-- Rotating replaces it, so the old secret stops at once.
--
-- Lives in each org's database. Numbered 105. Safe to run repeatedly.

CREATE TABLE IF NOT EXISTS did.db_service_accounts (
    id            serial      PRIMARY KEY,
    org_id        integer     NOT NULL,
    tenant_id     integer     NOT NULL,
    name          text        NOT NULL CONSTRAINT db_service_accounts_name CHECK (name ~ '^[a-z0-9][a-z0-9_.-]{0,62}$'),
    description   text        NOT NULL DEFAULT '',
    policy_ids    uuid[]      NOT NULL DEFAULT '{}',
    enabled       boolean     NOT NULL DEFAULT true,
    secret_hash   text        NOT NULL,
    created_at    timestamptz NOT NULL DEFAULT now(),
    created_by    integer,
    updated_at    timestamptz NOT NULL DEFAULT now(),
    rotated_at    timestamptz NOT NULL DEFAULT now(),
    last_used_at  timestamptz,
    UNIQUE (org_id, tenant_id, name)
);

-- ----------------------------------------------------------------------------
-- 106_db_security_alerts.sql
-- ----------------------------------------------------------------------------

-- 106: database security alerts, and the failed-login lockout settings.
--
-- did.db_security_alerts holds what an administrator should look at:
--   login_lockout        a person, service account or client address failed too many database
--                        logins in a short window and is locked out for a while (authn-service)
--   refused_statements   many statements refused in one session                 (dbsecurity)
--   unusual_hour         a login at an hour the person has never logged in at    (dbsecurity)
--   statement_spike      a session ran far more statements a minute than usual  (dbsecurity)
-- The console lists them and acknowledges them (POST /api/v1/database/security/alerts/*).
--
-- The lockout thresholds are per tenant in did.database_access_settings; NULL is the default
-- (5 failures in 5 minutes lock for 15 minutes), lockout_failures 0 turns lockout off.
--
-- Lives in each org's database. Numbered 106. Safe to run repeatedly.

CREATE TABLE IF NOT EXISTS did.db_security_alerts (
    id                bigserial   PRIMARY KEY,
    org_id            integer     NOT NULL,
    tenant_id         integer     NOT NULL,
    at                timestamptz NOT NULL DEFAULT now(),
    kind              text        NOT NULL,
    severity          text        NOT NULL DEFAULT 'warning'
                      CONSTRAINT db_security_alerts_severity CHECK (severity IN ('info', 'warning', 'critical')),
    subject_type      text        NOT NULL,   -- user | service_account | ip
    subject           text        NOT NULL,   -- email, account name or address
    client_ip         text,
    database_name     text,
    db_user           text,
    proxy_session_id  bigint,
    message           text        NOT NULL,
    details           jsonb       NOT NULL DEFAULT '{}',
    -- One alert per thing: a rule that fires again for the same session or hour adds nothing.
    dedup_key         text        UNIQUE,
    acknowledged_at   timestamptz,
    acknowledged_by   integer
);

CREATE INDEX IF NOT EXISTS db_security_alerts_recent ON did.db_security_alerts (org_id, tenant_id, at DESC);

DO $$
BEGIN
    IF to_regclass('did.database_access_settings') IS NULL THEN
        RETURN;
    END IF;
    ALTER TABLE did.database_access_settings
        ADD COLUMN IF NOT EXISTS lockout_failures       integer CHECK (lockout_failures BETWEEN 0 AND 100),
        ADD COLUMN IF NOT EXISTS lockout_window_minutes integer CHECK (lockout_window_minutes BETWEEN 1 AND 1440),
        ADD COLUMN IF NOT EXISTS lockout_minutes        integer CHECK (lockout_minutes BETWEEN 1 AND 1440);
END $$;

-- ----------------------------------------------------------------------------
-- 107_db_public_connect.sql
-- ----------------------------------------------------------------------------

-- 107: whether every role may connect to a synced database -- CONNECT granted to PUBLIC, as
-- PostgreSQL grants it on a new database by default. The database agent reports it with each
-- database (dbSync publicConnect); the risk warnings (dbvault/risks.go) flag it. NULL until an agent
-- that reports it has synced, and for MySQL, which has no PUBLIC.
--
-- Replayed on every start: idempotent, and a no-op on a database without the table.

DO $$
BEGIN
  IF to_regclass('did.db_synchronization') IS NOT NULL THEN
    ALTER TABLE did.db_synchronization ADD COLUMN IF NOT EXISTS public_connect boolean;
  END IF;
END $$;

-- ----------------------------------------------------------------------------
-- 109_db_account_loans.sql
-- ----------------------------------------------------------------------------

-- 109: lending an owned database account (dbvault/loans.go).
--
-- The owner of an account (092, db_account_owners) lends it to a teammate for a while: from now
-- until ends_at. One holder at a time: an account has at most one loan in force (ended_at IS
-- NULL), which the partial unique index guarantees under concurrent lends. While lent, only the
-- holder may log in as the account -- not the owner. A loan ends at ends_at (the sweep marks it
-- 'expired'), when the owner, an administrator or the server's database admin takes it back
-- ('taken_back'), or when the account changes or loses its owner ('owner_changed'). Rows are
-- never deleted: they are the loan history.
--
-- database_access_settings.loan_end_kills_sessions: whether the holder's open sessions on the
-- account are ended with the loan (default on).
--
-- Lives in each org's database. Replayed on every start: idempotent.

CREATE TABLE IF NOT EXISTS did.db_account_loans (
    id           uuid        PRIMARY KEY,
    org_id       integer     NOT NULL,
    tenant_id    integer     NOT NULL,
    db_host_id   integer     NOT NULL,
    role         text        NOT NULL,
    owner_email  text        NOT NULL,
    holder_email text        NOT NULL,
    note         text,
    starts_at    timestamptz NOT NULL DEFAULT now(),
    ends_at      timestamptz NOT NULL,
    ended_at     timestamptz,
    ended_how    text
                 CONSTRAINT db_account_loans_ended_how CHECK (ended_how IN ('expired', 'taken_back', 'owner_changed')),
    ended_by     text,
    CONSTRAINT db_account_loans_window CHECK (ends_at > starts_at),
    CONSTRAINT db_account_loans_ended CHECK ((ended_at IS NULL) = (ended_how IS NULL))
);

CREATE UNIQUE INDEX IF NOT EXISTS db_account_loans_one_holder ON did.db_account_loans (org_id, db_host_id, role)
    WHERE ended_at IS NULL;
CREATE INDEX IF NOT EXISTS db_account_loans_role ON did.db_account_loans (org_id, role) WHERE ended_at IS NULL;
CREATE INDEX IF NOT EXISTS db_account_loans_history ON did.db_account_loans (org_id, tenant_id, starts_at DESC);

ALTER TABLE did.database_access_settings ADD COLUMN IF NOT EXISTS loan_end_kills_sessions boolean NOT NULL DEFAULT true;

-- ----------------------------------------------------------------------------
-- 110_db_host_admins.sql
-- ----------------------------------------------------------------------------

-- 110: database admins per database server (dbvault/admins.go).
--
-- An administrator names, per server (db_hosts), one primary admin and any number of alternates:
-- AuthNull users, by email. The primary admin is an approver of every access request for a
-- database on the server, may revoke its grants, may set and remove its account owners and may
-- take back its loans. Alternates have no rights but one: taking the primary role over when the
-- primary is away (db_admin_takeovers) -- at once, with a reason, the primary told by email. The
-- previous primary becomes an alternate; an administrator can revert the takeover.
--
-- Lives in each org's database. Replayed on every start: idempotent.

CREATE TABLE IF NOT EXISTS did.db_host_admins (
    org_id      integer     NOT NULL,
    tenant_id   integer     NOT NULL,
    db_host_id  integer     NOT NULL,
    admin_email text        NOT NULL,
    role        text        NOT NULL
                CONSTRAINT db_host_admins_role CHECK (role IN ('primary', 'alternate')),
    set_by      text,
    set_at      timestamptz NOT NULL DEFAULT now(),
    PRIMARY KEY (org_id, db_host_id, admin_email)
);

CREATE UNIQUE INDEX IF NOT EXISTS db_host_admins_one_primary ON did.db_host_admins (org_id, db_host_id) WHERE role = 'primary';
CREATE INDEX IF NOT EXISTS db_host_admins_email ON did.db_host_admins (org_id, admin_email);

CREATE TABLE IF NOT EXISTS did.db_admin_takeovers (
    id               uuid        PRIMARY KEY,
    org_id           integer     NOT NULL,
    tenant_id        integer     NOT NULL,
    db_host_id       integer     NOT NULL,
    taken_by         text        NOT NULL,
    previous_primary text,
    reason           text        NOT NULL,
    taken_at         timestamptz NOT NULL DEFAULT now(),
    reverted_at      timestamptz,
    reverted_by      text
);

CREATE INDEX IF NOT EXISTS db_admin_takeovers_host ON did.db_admin_takeovers (org_id, db_host_id, taken_at DESC);

-- ----------------------------------------------------------------------------
-- 111_idp_backchannel_logout.sql
-- ----------------------------------------------------------------------------

-- OpenID Connect Back-Channel Logout: where an application is told that a user signed out of
-- AuthNull, so it can end its own session. Empty: the application is not told.
ALTER TABLE did.app_clients ADD COLUMN IF NOT EXISTS backchannel_logout_uri text NOT NULL DEFAULT '';

-- ----------------------------------------------------------------------------
-- 112_db_service_account_oauth.sql
-- ----------------------------------------------------------------------------

-- OAuth client credentials for database service accounts (docs: "Passwordless application access
-- to databases (OAuth)" design spec; internal/database/dbsecurity/oauth.go).
--
-- An application proves itself to AuthNull with an OAuth client of its service account and gets a
-- short-lived access token, which it uses as the database password through the proxy
-- ("<role>,svc:<account>" / "dat.<org>.<random>"). authn-service checks the token at login by its
-- SHA-256 hash: found, not expired, not revoked, its client not revoked, belonging to the account
-- the username names, the account enabled.
--
--   client id      dsc-<org>-<16 random bytes hex>
--   client secret  dcs_<32 random bytes, base64url>     stored as SHA-256 hex
--   access token   dat.<org>.<32 random bytes, base64url> stored as SHA-256 hex

-- How long an account's access tokens live, and whether its static secret (the account's own,
-- from serviceAccounts/create or rotate) still logs in. An account moved to OAuth turns it off.
ALTER TABLE did.db_service_accounts
    ADD COLUMN IF NOT EXISTS token_ttl_minutes   integer NOT NULL DEFAULT 15,
    ADD COLUMN IF NOT EXISTS allow_static_secret boolean NOT NULL DEFAULT true;

DO $$ BEGIN
    ALTER TABLE did.db_service_accounts ADD CONSTRAINT db_service_accounts_token_ttl
        CHECK (token_ttl_minutes BETWEEN 5 AND 60);
EXCEPTION WHEN duplicate_object THEN NULL;
END $$;

CREATE TABLE IF NOT EXISTS did.db_service_account_clients (
    id            serial      PRIMARY KEY,
    org_id        integer     NOT NULL,
    tenant_id     integer     NOT NULL,
    account_id    integer     NOT NULL REFERENCES did.db_service_accounts (id) ON DELETE CASCADE,
    client_id     text        NOT NULL UNIQUE,
    kind          text        NOT NULL DEFAULT 'secret' CHECK (kind IN ('secret', 'key')),
    secret_hash   text,                      -- kind 'secret'
    public_key    text,                      -- kind 'key' (PEM), a later change
    label         text        NOT NULL DEFAULT '',
    created_at    timestamptz NOT NULL DEFAULT now(),
    created_by    integer,
    last_used_at  timestamptz,
    revoked_at    timestamptz
);

CREATE INDEX IF NOT EXISTS db_service_account_clients_account
    ON did.db_service_account_clients (account_id) WHERE revoked_at IS NULL;

CREATE TABLE IF NOT EXISTS did.db_service_account_tokens (
    token_hash   text        PRIMARY KEY,
    client_id    integer     NOT NULL REFERENCES did.db_service_account_clients (id) ON DELETE CASCADE,
    account_id   integer     NOT NULL REFERENCES did.db_service_accounts (id) ON DELETE CASCADE,
    org_id       integer     NOT NULL,
    tenant_id    integer     NOT NULL,
    issued_at    timestamptz NOT NULL DEFAULT now(),
    expires_at   timestamptz NOT NULL,
    revoked_at   timestamptz
);

CREATE INDEX IF NOT EXISTS db_service_account_tokens_expiry ON did.db_service_account_tokens (expires_at);
CREATE INDEX IF NOT EXISTS db_service_account_tokens_account ON did.db_service_account_tokens (account_id);

-- ----------------------------------------------------------------------------
-- 113_db_service_account_assertions.sql
-- ----------------------------------------------------------------------------

-- The private-key method for service-account OAuth clients (internal/database/dbsecurity/oauth_key.go):
-- an application proves itself with a JWT signed by its private key (OAuth private_key_jwt, RFC 7523),
-- verified against the client's public key (db_service_account_clients.public_key, kind 'key').
--
-- Each assertion's jti is accepted once: it is kept here until the assertion expires (at most five
-- minutes), so a captured assertion cannot be replayed. Expired rows are pruned when one is added.

CREATE TABLE IF NOT EXISTS did.db_service_account_assertions (
    client_id   integer     NOT NULL REFERENCES did.db_service_account_clients (id) ON DELETE CASCADE,
    jti         text        NOT NULL,
    expires_at  timestamptz NOT NULL,
    PRIMARY KEY (client_id, jti)
);

CREATE INDEX IF NOT EXISTS db_service_account_assertions_expiry ON did.db_service_account_assertions (expires_at);

-- ----------------------------------------------------------------------------
-- 114_db_direct_access_per_server.sql
-- ----------------------------------------------------------------------------

-- Direct access, per database server (internal/database/repo/direct_access.go).
--
-- An agent can serve several database servers (data-source.yaml: PostgreSQL and MySQL, or several
-- of either). Its direct-access report -- can anything but ProxySQL log in as a managed account? --
-- is per server, but was stored on the agent's did.epm_machines row (migration 069), so each
-- server's report overwrote the last. It is kept here per agent and server; the epm_machines
-- columns now hold the worst status across the agent's servers, for consoles that read only them.
-- server is "host:port" ("" for an agent that predates it).

CREATE TABLE IF NOT EXISTS did.db_direct_access (
    machine_id  integer     NOT NULL,
    tenant_id   integer     NOT NULL,
    server      text        NOT NULL DEFAULT '',
    engine      text        NOT NULL DEFAULT '',
    status      text        NOT NULL CONSTRAINT db_direct_access_status CHECK (status IN ('protected', 'exposed', 'unknown')),
    detail      text        NOT NULL DEFAULT '',
    checked_at  timestamptz NOT NULL,
    PRIMARY KEY (machine_id, server)
);

-- ----------------------------------------------------------------------------
-- 115_app_access_requests.sql
-- ----------------------------------------------------------------------------

-- 115: just-in-time application access: requests, approvals, grants (internal/appaccess).
--
-- An app policy can require approval (actions.approval). Approval of each sign-in is asked during
-- the sign-in itself (authn-service app_approval.go). This is the other way in, as for databases
-- (migration 080): a person asks ahead -- for how long, why, under which ticket -- the approvers
-- are pushed and can decide in the console at any time, and an approval is a grant: sign-ins to
-- the application under the policy until ends_at (or, for a policy whose validMinutes is 0, one
-- sign-in). The policy engine's answer to authn-service carries the person's active grant, and the
-- application's session ends no later than ends_at.
--
-- The requester is an AuthNull user (did.users.user_id), as the console knows them and as an app
-- sign-in names them.
--
-- Lives in each org's database. Replayed on every start: idempotent.

CREATE TABLE IF NOT EXISTS did.app_access_requests (
    id              uuid        PRIMARY KEY,
    org_id          integer     NOT NULL,
    tenant_id       integer     NOT NULL,
    policy_id       uuid        NOT NULL,
    app_id          uuid        NOT NULL,
    app_name        text        NOT NULL DEFAULT '',
    requester_id    integer     NOT NULL,
    requester_email text        NOT NULL,
    minutes         integer     NOT NULL DEFAULT 0,  -- 0: one sign-in (validMinutes 0)
    justification   text,
    ticket          text,
    approvers       jsonb       NOT NULL,            -- the emails pushed, as resolved at the request
    challenges      jsonb       NOT NULL DEFAULT '[]', -- [{email, challengeId}]
    status          text        NOT NULL DEFAULT 'pending'
                    CONSTRAINT app_access_requests_status
                    CHECK (status IN ('pending', 'approved', 'denied', 'expired', 'cancelled', 'revoked', 'used')),
    decided_by      text,
    decided_at      timestamptz,
    decision_note   text,
    ends_at         timestamptz,
    used_at         timestamptz,
    client_ip       text,
    created_at      timestamptz NOT NULL DEFAULT now(),
    updated_at      timestamptz NOT NULL DEFAULT now()
);

CREATE INDEX IF NOT EXISTS app_access_requests_requester ON did.app_access_requests (org_id, requester_id, app_id, status);
CREATE INDEX IF NOT EXISTS app_access_requests_pending ON did.app_access_requests (org_id, status) WHERE status = 'pending';

-- ----------------------------------------------------------------------------
-- 116_idp_app_assignment_required.sql
-- ----------------------------------------------------------------------------

-- App sign-in: whether an application needs an assignment, for SAML and OpenID Connect alike.
--
--   idp_apps.assignment_required  true: only users assigned to the application (directly, or
--                                 through a directory group) may sign in to it, and its app
--                                 policies then decide how. false: the app policies alone decide.
--                                 Assignments are also what My apps shows for such an application.
--
-- SAML applications always needed an assignment and OpenID Connect ones never did, so existing
-- applications keep that. New ones are saved with an explicit value. MFA API applications keep
-- their own login and never use it.
--
-- Lives in each org's database. Replayed on every start: idempotent.

ALTER TABLE did.idp_apps ADD COLUMN IF NOT EXISTS assignment_required boolean;
UPDATE did.idp_apps SET assignment_required = (protocol = 'saml') WHERE assignment_required IS NULL;
ALTER TABLE did.idp_apps ALTER COLUMN assignment_required SET DEFAULT false;
ALTER TABLE did.idp_apps ALTER COLUMN assignment_required SET NOT NULL;

-- ----------------------------------------------------------------------------
-- 117_db_service_account_owner_expiry.sql
-- ----------------------------------------------------------------------------

-- Service accounts: an owner, and credentials that age (internal/database/dbsecurity).
--
--   owner, owner_email    who answers for the account: a person or team, and where to reach them.
--                         A note for audits and for a leaked secret; it grants nothing.
--   secret_max_age_days   rotate the account's static secret at least this often. Overdue raises
--                         a security alert (secret_rotation_due); nothing is cut off. NULL: no
--                         reminder.
--   clients.expires_at    an OAuth client gets no token after this (refused as "client expired",
--                         audited); a security alert (client_expiring) comes 14 days before.
--                         NULL: never expires.
--
-- Lives in each org's database. Numbered 117. Safe to run repeatedly.

ALTER TABLE did.db_service_accounts
    ADD COLUMN IF NOT EXISTS owner               text    NOT NULL DEFAULT '',
    ADD COLUMN IF NOT EXISTS owner_email         text    NOT NULL DEFAULT '',
    ADD COLUMN IF NOT EXISTS secret_max_age_days integer;

DO $$ BEGIN
    ALTER TABLE did.db_service_accounts ADD CONSTRAINT db_service_accounts_secret_max_age
        CHECK (secret_max_age_days BETWEEN 1 AND 730);
EXCEPTION WHEN duplicate_object THEN NULL;
END $$;

ALTER TABLE did.db_service_account_clients
    ADD COLUMN IF NOT EXISTS expires_at timestamptz;

-- ----------------------------------------------------------------------------
-- 118_idp_saml_single_logout.sql
-- ----------------------------------------------------------------------------

-- SAML Single Logout: where a SAML application receives logout messages, and by which binding.
-- When a user signs out of AuthNull, each SAML application the session signed in to that has
-- one is sent a signed LogoutRequest there, in turn, through the browser; an application that
-- starts the logout itself is answered there with a LogoutResponse. Empty: the application is
-- not told (its own session stays until it ends). See internal/idp/saml_slo.go.
--
--   slo_url      the service provider's SingleLogoutService location (https)
--   slo_binding  redirect (HTTP-Redirect) | post (HTTP-POST)
--
-- Numbered 118, following 117_db_service_account_owner_expiry.sql. Safe to run repeatedly.

ALTER TABLE did.idp_saml_sps ADD COLUMN IF NOT EXISTS slo_url text NOT NULL DEFAULT '';
ALTER TABLE did.idp_saml_sps ADD COLUMN IF NOT EXISTS slo_binding text NOT NULL DEFAULT ''
    CHECK (slo_binding IN ('', 'redirect', 'post'));

-- ----------------------------------------------------------------------------
-- 119_idp_app_sessions.sql
-- ----------------------------------------------------------------------------

-- Live app sessions (Web PAM gap 3): one row per application a browser's AuthNull session
-- signed in to (OpenID Connect or SAML), so an administrator can see who is signed in to which
-- application and end one (internal/idp/app_sessions.go). A later sign-in to the same
-- application in the same AuthNull session updates its row.
--
--   sid           the AuthNull session's public id (idpSession.SID, the ID token's sid): not a
--                 secret and finds nothing by itself
--   client_id     the OpenID Connect client ID, or the SAML service provider's entity ID
--   subject       the user's sub (user:<id> AuthNull user, ad:<id> directory user)
--   auth_time     when the user authenticated (unix seconds), for a sign-out everywhere
--   issued_at_ms  the latest sign-in to this application in the session (unix ms), for the
--                 application's own logout
--   ended_at      null while live; end_reason says why it ended: admin_ended, signed_out,
--                 signed_out_everywhere, app_logout, expired, idle
--
-- Numbered 119, following 118_idp_saml_single_logout.sql. Safe to run repeatedly.

CREATE TABLE IF NOT EXISTS did.idp_app_sessions (
    id            bigserial PRIMARY KEY,
    org_id        int         NOT NULL,
    tenant_id     int         NOT NULL,
    app_id        text        NOT NULL,
    app_name      text        NOT NULL DEFAULT '',
    protocol      text        NOT NULL CHECK (protocol IN ('oidc', 'saml')),
    client_id     text        NOT NULL,
    sid           text        NOT NULL,
    subject       text        NOT NULL,
    user_kind     text        NOT NULL CHECK (user_kind IN ('ad', 'authnull')),
    user_id       int         NOT NULL,
    user_label    text        NOT NULL DEFAULT '',
    user_email    text        NOT NULL DEFAULT '',
    auth_time     bigint      NOT NULL DEFAULT 0,
    issued_at_ms  bigint      NOT NULL DEFAULT 0,
    signed_in_at  timestamptz NOT NULL DEFAULT now(),
    last_seen_at  timestamptz NOT NULL DEFAULT now(),
    ip            text        NOT NULL DEFAULT '',
    user_agent    text        NOT NULL DEFAULT '',
    mfa_at        timestamptz,
    ended_at      timestamptz,
    end_reason    text        NOT NULL DEFAULT '',
    ended_by      text        NOT NULL DEFAULT '',
    end_note      text        NOT NULL DEFAULT ''
);

-- One live row per (session, application).
CREATE UNIQUE INDEX IF NOT EXISTS idp_app_sessions_live_uniq
    ON did.idp_app_sessions (org_id, sid, protocol, client_id) WHERE ended_at IS NULL;
CREATE INDEX IF NOT EXISTS idp_app_sessions_org_live
    ON did.idp_app_sessions (org_id, signed_in_at DESC) WHERE ended_at IS NULL;
CREATE INDEX IF NOT EXISTS idp_app_sessions_org_ended
    ON did.idp_app_sessions (org_id, ended_at DESC) WHERE ended_at IS NOT NULL;

-- ----------------------------------------------------------------------------
-- 120_idp_app_requestable.sql
-- ----------------------------------------------------------------------------

-- The app catalog: an application an administrator marks requestable can be asked for, from My
-- apps, by a person no app policy gives it to; any administrator approves it for up to a week
-- (internal/appaccess catalog.go). Off by default: an application is never offered to people
-- until an administrator says so.
--
-- A catalog request is a did.app_access_requests row whose policy_id is the nil UUID (no policy
-- stands behind it), so it needs no change there.
--
-- Numbered 120, following 119_idp_app_sessions.sql. Safe to run repeatedly.

ALTER TABLE did.idp_apps ADD COLUMN IF NOT EXISTS requestable boolean NOT NULL DEFAULT false;

-- ----------------------------------------------------------------------------
-- 121_app_catalog_review.sql
-- ----------------------------------------------------------------------------

-- The app catalog's review (internal/appaccess catalog.go): a catalog request is no longer pushed
-- to every administrator. It waits in the console's Approvals; an administrator reviews it, may
-- change when it starts and how long it lasts, and approves -- and the approval is confirmed with a
-- push to that administrator's own phone before it takes effect.
--
--   starts_at        when the requester asked the access to start; NULL: as soon as it is approved
--   grant_starts_at  when the approved access starts (the reviewer may move it); NULL on older
--                    grants, which start when they were decided (decided_at)
--   confirm          an approval waiting for its approver's push:
--                    {by, challengeId, minutes, startsAt, note, at}; NULL otherwise
--
-- Numbered 121, following 120_idp_app_requestable.sql. Safe to run repeatedly.

ALTER TABLE did.app_access_requests ADD COLUMN IF NOT EXISTS starts_at timestamptz;
ALTER TABLE did.app_access_requests ADD COLUMN IF NOT EXISTS grant_starts_at timestamptz;
ALTER TABLE did.app_access_requests ADD COLUMN IF NOT EXISTS confirm jsonb;

-- ----------------------------------------------------------------------------
-- 122_db_service_account_team_email.sql
-- ----------------------------------------------------------------------------

-- Service accounts: a team address for alerts, beside the owner (internal/database/dbsecurity).
--
--   team_email   a mailbox (e.g. the app team's) that also gets the account's alerts. A note: it
--                grants nothing and need not be an AuthNull user. The owner (owner_email) must be
--                an active AuthNull user of the tenant, picked in the console.
--
-- Lives in each org's database. Numbered 122. Safe to run repeatedly.

ALTER TABLE did.db_service_accounts
    ADD COLUMN IF NOT EXISTS team_email text NOT NULL DEFAULT '';

-- ----------------------------------------------------------------------------
-- 122_identity_account_links.sql
-- ----------------------------------------------------------------------------

-- Identity account links: which AuthNull identity a directory account belongs to.
--
-- A person's AuthNull identity is their platform user (did.users), anchored on the email
-- they were onboarded with -- the one their phone is enrolled under. Their directory
-- accounts (did.ad_users: AD and Entra) can carry other names and emails
-- ("AUTHNULL\satyam", satyam@authnull.lab for sathyam@authnull.com). Before this table the
-- only connection was an equal email, so such a person got no push for their AD logons
-- unless every policy named them as its IAM user.
--
-- One row per directory account. user_id NULL records an administrator's explicit unlink,
-- so automatic linking never re-links an account an administrator detached.
-- Idempotent: applied to every database with a did schema.

CREATE TABLE IF NOT EXISTS did.identity_account_links (
    ad_user_id integer     PRIMARY KEY REFERENCES did.ad_users (id) ON DELETE CASCADE,
    user_id    integer     REFERENCES did.users (user_id) ON DELETE CASCADE,
    source     text        NOT NULL CHECK (source IN ('auto_email', 'auto_upn', 'admin')),
    created_by integer,
    updated_at timestamptz NOT NULL DEFAULT now()
);

CREATE INDEX IF NOT EXISTS identity_account_links_user ON did.identity_account_links (user_id);

-- Existing accounts: link where the directory email, then the UPN, names exactly one
-- platform user of the same tenant. The same rules as identitylinks.AutoLinkDirectory.
INSERT INTO did.identity_account_links (ad_user_id, user_id, source)
SELECT a.id, min(u.user_id), 'auto_email'
  FROM did.ad_users a
  JOIN did.users u ON lower(btrim(u.email_address)) = lower(btrim(a.email_id))
                  AND u.domain_id = a.tenant_id::text
 WHERE btrim(coalesce(a.email_id, '')) <> ''
 GROUP BY a.id
HAVING count(*) = 1
ON CONFLICT (ad_user_id) DO NOTHING;

INSERT INTO did.identity_account_links (ad_user_id, user_id, source)
SELECT a.id, min(u.user_id), 'auto_upn'
  FROM did.ad_users a
  JOIN did.users u ON lower(btrim(u.email_address)) = lower(btrim(a.user_principal_name))
                  AND u.domain_id = a.tenant_id::text
 WHERE btrim(coalesce(a.user_principal_name, '')) <> ''
 GROUP BY a.id
HAVING count(*) = 1
ON CONFLICT (ad_user_id) DO NOTHING;

-- ----------------------------------------------------------------------------
-- 123_idp_saml_idp_initiated.sql
-- ----------------------------------------------------------------------------

-- IdP-initiated SAML sign-in (internal/idp saml_start.go): AuthNull can start a sign-in to a SAML
-- application itself -- from a My apps tile, or the application's start URL
-- (/api/v1/idp/saml/start?app=<id>) -- and POST an unsolicited, signed Response to the
-- application's registered ACS URL, as Okta's dashboard does. The application's own login page is
-- skipped. Same checks as any sign-in: the app policy, its second factor, the assignment.
--
--   idp_initiated  AuthNull may start the sign-in itself. On by default; turn it off for an
--                  application that refuses unsolicited responses (its tile then opens its login
--                  URL, as before).
--   relay_state    the RelayState sent with an IdP-initiated Response: where the application
--                  takes the user after signing in (Salesforce: a path such as /lightning/page/home).
--                  Empty: none, the application's default landing page.
--
-- Numbered 123, following 122_db_service_account_team_email.sql. Safe to run repeatedly.

ALTER TABLE did.idp_saml_sps ADD COLUMN IF NOT EXISTS idp_initiated boolean NOT NULL DEFAULT true;
ALTER TABLE did.idp_saml_sps ADD COLUMN IF NOT EXISTS relay_state text NOT NULL DEFAULT '';

-- ----------------------------------------------------------------------------
-- 125_policy_requests.sql
-- ----------------------------------------------------------------------------

-- Policy requests (internal/policyrequests): people ask for access by requesting a policy
-- themselves, from the end-user console -- "our workflow starts from policy". Administrators set
-- the defaults (policies by directory group); anything beyond them a person requests: which
-- resource, from when until when, and why. An administrator (never the requester) reviews it,
-- talks it over in its comments, may change it, and approves or rejects it. Approval turns it
-- into an ordinary policy (did.auth_policy_json) whose validity window (policy_json.validity) is
-- the request's: in force from its start, as if it did not exist after its end.
--
-- Kinds: 'app' first (an application, replacing the app catalog's access requests); database,
-- endpoint, Active Directory and RADIUS follow, each with its own spec.
--
--   policy_requests.status   pending -> approved | rejected | cancelled
--   policy_requests.spec     what was asked for, by kind ({"appId": …} for an application)
--   policy_requests.policy_id the policy an approval created
--
-- Numbered 125, following 124 (web gateway sessions, on its own branch) and
-- 123_idp_saml_idp_initiated.sql. Safe to run repeatedly.

CREATE TABLE IF NOT EXISTS did.policy_requests (
    id              uuid        PRIMARY KEY,
    org_id          integer     NOT NULL,
    tenant_id       integer     NOT NULL,
    kind            text        NOT NULL CHECK (kind IN ('app')),
    spec            jsonb       NOT NULL,
    title           text        NOT NULL,
    requester_id    integer     NOT NULL,
    requester_email text        NOT NULL,
    justification   text        NOT NULL,
    valid_from      timestamptz NOT NULL,
    valid_until     timestamptz NOT NULL,
    status          text        NOT NULL DEFAULT 'pending'
                    CHECK (status IN ('pending', 'approved', 'rejected', 'cancelled')),
    decided_by      text,
    decided_at      timestamptz,
    decision_note   text,
    require_mfa     boolean,
    policy_id       uuid,
    created_at      timestamptz NOT NULL DEFAULT now(),
    updated_at      timestamptz NOT NULL DEFAULT now(),
    CHECK (valid_until > valid_from)
);
CREATE INDEX IF NOT EXISTS policy_requests_requester ON did.policy_requests (org_id, requester_id, created_at DESC);
CREATE INDEX IF NOT EXISTS policy_requests_pending ON did.policy_requests (org_id, created_at) WHERE status = 'pending';

CREATE TABLE IF NOT EXISTS did.policy_request_comments (
    id          bigserial   PRIMARY KEY,
    org_id      integer     NOT NULL,
    request_id  uuid        NOT NULL REFERENCES did.policy_requests (id) ON DELETE CASCADE,
    author_id   integer     NOT NULL,
    author_email text       NOT NULL,
    -- requester or approver (an administrator), as they were when they wrote it
    author_role text        NOT NULL CHECK (author_role IN ('requester', 'approver')),
    body        text        NOT NULL,
    -- what the comment records besides its text: 'updated' (the requester changed the request),
    -- 'approved', 'rejected', 'cancelled'; NULL for a plain comment
    event       text,
    created_at  timestamptz NOT NULL DEFAULT now()
);
CREATE INDEX IF NOT EXISTS policy_request_comments_request ON did.policy_request_comments (request_id, id);

-- ----------------------------------------------------------------------------
-- 126_ad_users_object_guid.sql
-- ----------------------------------------------------------------------------

-- AD accounts keyed by their objectGUID.
--
-- A directory account used to be found again by its email alone, so an account without a
-- mail attribute -- most admin and service accounts, the ones "MFA for Domain Admins" is
-- for -- could not be synced at all, and a renamed account or a changed email became a new
-- account (its links and memberships left behind on the old row). The DC sensor now sends
-- each account's objectGUID, which survives both; AD sync matches on it first, then email,
-- then logon name, always within the directory.
--
-- Not unique: rows synced before this column existed have none, and a unique index over
-- data nobody has checked could fail the migration. Idempotent: applied to every database
-- with a did schema.

ALTER TABLE did.ad_users ADD COLUMN IF NOT EXISTS object_guid text;

CREATE INDEX IF NOT EXISTS ad_users_domain_object_guid
    ON did.ad_users (domain_id, lower(object_guid))
    WHERE object_guid IS NOT NULL AND object_guid <> '';

-- ----------------------------------------------------------------------------
-- 127_db_service_account_applications.sql
-- ----------------------------------------------------------------------------

-- Applications: a service account's OAuth clients, as the programs that use it (internal/database/
-- dbsecurity/applications.go). Each says what it is and where it may run from:
--
--   description    what the application is, e.g. "Nightly backup on server 1"
--   allowed_hosts  the addresses or CIDR ranges it may ask for a token from, in one spelling
--                  ("10.0.0.5", "10.0.1.0/24", "2001:db8::/32"); empty: any host, as every client
--                  before this. A token asked for from anywhere else is refused and audited.
--   last_used_ip   where it last got a token from
--
-- Numbered 127, following 126_ad_users_object_guid.sql (124 is on another branch). Safe to run
-- repeatedly.

ALTER TABLE did.db_service_account_clients
    ADD COLUMN IF NOT EXISTS description   text   NOT NULL DEFAULT '',
    ADD COLUMN IF NOT EXISTS allowed_hosts text[] NOT NULL DEFAULT '{}',
    ADD COLUMN IF NOT EXISTS last_used_ip  text;

-- ----------------------------------------------------------------------------
-- 128_db_token_signing_keys.sql
-- ----------------------------------------------------------------------------

-- Signed access tokens for database service accounts (internal/database/dbsecurity/tokenjwt.go):
-- the token endpoint can issue an ES256 JWT carrying the account, the application (client id) and
-- the address it was issued to, which authn-service verifies at the database login.
--
--   db_token_signing_keys  one active key per org; the private key is a vault secret
--                          (kind db_token_signing_key, 042), the public key is here with its kid --
--                          what authn-service reads to verify. A rotated key stays, retired, and is
--                          still used to verify until the tokens it signed have expired.
--
-- vault_secrets_kind_check is owned by 042_admin_account.sql; the new kind is added there.
--
-- Numbered 128, following 127_db_service_account_applications.sql. Safe to run repeatedly.

CREATE TABLE IF NOT EXISTS did.db_token_signing_keys (
    kid             text        PRIMARY KEY,   -- RFC 7638 thumbprint of the public key
    org_id          integer     NOT NULL,
    public_key_pem  text        NOT NULL,
    status          text        NOT NULL CHECK (status IN ('active', 'retired')),
    vault_secret_id uuid        NOT NULL,
    created_at      timestamptz NOT NULL DEFAULT now(),
    retired_at      timestamptz
);
CREATE UNIQUE INDEX IF NOT EXISTS db_token_signing_keys_one_active
    ON did.db_token_signing_keys (org_id) WHERE status = 'active';

-- ----------------------------------------------------------------------------
-- 129_db_access_log_application.sql
-- ----------------------------------------------------------------------------

-- The database access log (074) gets two columns for service-account logins:
--
--   application  the application (OAuth client id) the login or token request came from
--   detail       why, for administrators only: a service-account login refused for any reason is
--                answered "invalid service account credentials" -- telling a guesser which check
--                failed helps them -- so the reason the console shows was the same; the detail
--                is the real one ("signed token issued to 10.0.0.5 used from 10.0.0.9").
--
-- Written by authn-service (database logins) and authnull-service's token endpoint
-- (internal/database/dbsecurity/oauth_audit.go); read by internal/database/accesslog.
--
-- Numbered 129, following 128_db_token_signing_keys.sql. Safe to run repeatedly.

ALTER TABLE did.db_access_log
    ADD COLUMN IF NOT EXISTS application text,
    ADD COLUMN IF NOT EXISTS detail      text;
CREATE INDEX IF NOT EXISTS db_access_log_application
    ON did.db_access_log (org_id, application, at DESC) WHERE application IS NOT NULL;

-- ----------------------------------------------------------------------------
-- 130_policy_requests_database.sql
-- ----------------------------------------------------------------------------

-- Policy requests for databases (internal/policyrequests, following 125_policy_requests.sql).
--
-- A person asks for a database policy of their own: which database (host, engine, name), how they
-- get in (their own temporary account, a shared role, or more on their own linked account), what
-- they may do (privileges, tables) and from when until when. An administrator reviews it in the
-- full database policy form and approves it into an ordinary, time-boxed database policy.
--
-- Only databases an administrator marked requestable can be asked for, and only by the directory
-- groups and people the setting names (did.policy_requestable_databases).
--
--   policy_requests.kind          'app' | 'database'
--   policy_requests.changes       what the administrator changed against what was asked, on approval:
--                                 [{"field": "privileges", "from": "SELECT,UPDATE", "to": "SELECT"}, ...]
--   policy_requests.valid_until   NULL: approved "until revoked" (the administrator said so explicitly)
--   policy_requests.grant_id      the approved access grant (did.db_access_requests) the approval wrote,
--                                 so the requester's own account / elevation needs no second approval
--
-- Numbered 130, following 129_db_access_log_application.sql. Safe to run repeatedly.

ALTER TABLE did.policy_requests DROP CONSTRAINT IF EXISTS policy_requests_kind_check;
ALTER TABLE did.policy_requests ADD CONSTRAINT policy_requests_kind_check CHECK (kind IN ('app', 'database'));

ALTER TABLE did.policy_requests ADD COLUMN IF NOT EXISTS changes jsonb;
ALTER TABLE did.policy_requests ADD COLUMN IF NOT EXISTS grant_id uuid;
-- The CHECK (valid_until > valid_from) holds for NULL.
ALTER TABLE did.policy_requests ALTER COLUMN valid_until DROP NOT NULL;

-- One pending database request per person per database (Create checks it; this is the index it reads).
CREATE INDEX IF NOT EXISTS policy_requests_pending_database
    ON did.policy_requests (org_id, requester_id, lower(spec->>'host'), lower(spec->>'engine'), lower(spec->>'database'))
    WHERE status = 'pending' AND kind = 'database';

CREATE TABLE IF NOT EXISTS did.policy_requestable_databases (
    id            uuid        PRIMARY KEY,
    org_id        integer     NOT NULL,
    tenant_id     integer     NOT NULL,
    host          text        NOT NULL,
    engine        text        NOT NULL CHECK (engine IN ('postgres', 'mysql')),
    database      text        NOT NULL,
    enabled       boolean     NOT NULL DEFAULT true,
    -- who may ask: directory group names (nested membership, as database policies' iam_groups)
    -- and people by email; neither names nobody
    groups        jsonb       NOT NULL DEFAULT '[]',
    people        jsonb       NOT NULL DEFAULT '[]',
    max_days      integer     NOT NULL DEFAULT 7 CHECK (max_days BETWEEN 1 AND 90),
    -- what a person may ask for themselves; an administrator may approve more
    privileges    jsonb       NOT NULL DEFAULT '["SELECT"]',
    allow_shared  boolean     NOT NULL DEFAULT false,
    roles         jsonb       NOT NULL DEFAULT '[]',
    allow_elevate boolean     NOT NULL DEFAULT false,
    updated_by    text,
    created_at    timestamptz NOT NULL DEFAULT now(),
    updated_at    timestamptz NOT NULL DEFAULT now()
);
CREATE UNIQUE INDEX IF NOT EXISTS policy_requestable_databases_target
    ON did.policy_requestable_databases (org_id, lower(host), engine, lower(database));

-- An approved policy request's grant (dbvault.RecordRequestGrant) starts at the request's window,
-- which may be later than the approval: nothing is provisioned for it, and it lets nobody in, before
-- starts_at. NULL (every other grant): from its approval.
ALTER TABLE did.db_access_requests ADD COLUMN IF NOT EXISTS starts_at timestamptz;

-- ----------------------------------------------------------------------------
-- 131_db_recordings_archive.sql
-- ----------------------------------------------------------------------------

-- 131: database session recordings move to the organisation's bucket (docs/DB-SESSION-RECORDING.md,
-- "Archive to a bucket").
--
-- A recorded session's statements live in did.db_session_statements while it is recent. Once it
-- has closed and is older than the organisation's hot window, the archiver (dbvault
-- recording_archive.go) writes them to the bucket the organisation set up for SSH recordings
-- (did.recording_storage, 029) as one gzipped JSON-lines file, checks it landed, records where it
-- is on the recording -- then, and only then, deletes the statements. The recording row stays: the
-- console lists and opens it as before, reading the file from the bucket.
--
--   storage_backend / storage_bucket / storage_object   where the file is (s3 or gcs)
--   storage_sha256 / storage_bytes                      checked on every read: a changed file is refused
--   archived_at                                          when it moved
--   archive_attempts / archive_error / archive_next_at  a bucket that is down delays, never loses
--
-- did.recording_storage.db_recording_hot_days: how long statements stay in AuthNull first (default
-- 7; 0 = as soon as the session has closed).
--
-- Lives in each org's database. Numbered 131. Safe to run repeatedly.

DO $$
BEGIN
    IF to_regclass('did.db_session_recordings') IS NOT NULL THEN
        ALTER TABLE did.db_session_recordings
            ADD COLUMN IF NOT EXISTS storage_backend  text,
            ADD COLUMN IF NOT EXISTS storage_bucket   text,
            ADD COLUMN IF NOT EXISTS storage_object   text,
            ADD COLUMN IF NOT EXISTS storage_sha256   text,
            ADD COLUMN IF NOT EXISTS storage_bytes    bigint,
            ADD COLUMN IF NOT EXISTS archived_at      timestamptz,
            ADD COLUMN IF NOT EXISTS archive_attempts integer NOT NULL DEFAULT 0,
            ADD COLUMN IF NOT EXISTS archive_error    text,
            ADD COLUMN IF NOT EXISTS archive_next_at  timestamptz;
        CREATE INDEX IF NOT EXISTS db_session_recordings_to_archive
            ON did.db_session_recordings (org_id, last_at) WHERE storage_backend IS NULL;
    END IF;
    IF to_regclass('did.recording_storage') IS NOT NULL THEN
        ALTER TABLE did.recording_storage
            ADD COLUMN IF NOT EXISTS db_recording_hot_days integer NOT NULL DEFAULT 7;
        IF NOT EXISTS (SELECT 1 FROM pg_constraint WHERE conname = 'recording_storage_db_hot_days') THEN
            ALTER TABLE did.recording_storage ADD CONSTRAINT recording_storage_db_hot_days
                CHECK (db_recording_hot_days BETWEEN 0 AND 365);
        END IF;
    END IF;
END $$;

-- ----------------------------------------------------------------------------
-- 132_ad_computers.sql
-- ----------------------------------------------------------------------------

-- AD computers, synced by the DC sensor (objectCategory=computer): the machines of a directory,
-- for policies, the resource registry and posture. One row per computer object, keyed by its
-- objectGUID within the directory, which survives a rename. A computer that disappears from AD is
-- marked Removed, never deleted. Idempotent: applied to every database with a did schema.

CREATE TABLE IF NOT EXISTS did.ad_computers (
    id            serial      PRIMARY KEY,
    domain_id     integer     NOT NULL,           -- did.active_directories.id
    tenant_id     integer,
    org_id        integer,
    object_guid   text        NOT NULL,
    name          text        NOT NULL DEFAULT '', -- sAMAccountName without the trailing $
    dns_host_name text        NOT NULL DEFAULT '',
    os            text        NOT NULL DEFAULT '',
    os_version    text        NOT NULL DEFAULT '',
    dn            text        NOT NULL DEFAULT '',
    ou            text        NOT NULL DEFAULT '',
    enabled       boolean     NOT NULL DEFAULT true,
    last_logon    timestamptz,
    status        text        NOT NULL DEFAULT 'Active' CHECK (status IN ('Active', 'Removed')),
    created_at    timestamptz NOT NULL DEFAULT now(),
    updated_at    timestamptz NOT NULL DEFAULT now()
);

CREATE UNIQUE INDEX IF NOT EXISTS ad_computers_domain_guid ON did.ad_computers (domain_id, lower(object_guid));
CREATE INDEX IF NOT EXISTS ad_computers_tenant ON did.ad_computers (tenant_id, status);

-- ----------------------------------------------------------------------------
-- 133_resource_group_members.sql
-- ----------------------------------------------------------------------------

-- Groups across every kind of resource. A site, group or tag (did.epm_server_group, migration 098)
-- held only servers (did.epm_server_group_mapping, which the SSH policy engine and its grant sync
-- read). This holds the other kinds -- databases, network devices, applications, AD computers --
-- in the same groups, so "the Dubai site" or "tag: pci" can name a database or a firewall too.
-- Servers stay in epm_server_group_mapping. resource_id is the id in the resource's own table, as
-- text (internal/resources). Idempotent: applied to every database with a did schema.

CREATE TABLE IF NOT EXISTS did.resource_group_members (
    group_id      integer     NOT NULL REFERENCES did.epm_server_group (id) ON DELETE CASCADE,
    resource_type text        NOT NULL CHECK (resource_type IN ('database', 'network_device', 'app', 'computer')),
    resource_id   text        NOT NULL,
    created_by    integer,
    created_at    timestamptz NOT NULL DEFAULT now(),
    PRIMARY KEY (group_id, resource_type, resource_id)
);

CREATE INDEX IF NOT EXISTS resource_group_members_resource ON did.resource_group_members (resource_type, resource_id);

-- ----------------------------------------------------------------------------
-- 134_people_lifecycle.sql
-- ----------------------------------------------------------------------------

-- Lifecycle state for every person (did.users), whatever their source: the Okta model agreed on
-- 2026-12-18 (docs: "User lifecycle and groups -- design").
--
--   staged       known (a directory brought them in), no invite sent
--   pending      invited, not yet accepted
--   active       can sign in; access decided by policy
--   suspended    an admin's block: refused on every channel before any policy; reversible
--   deactivated  offboarded (a directory leaver, or an admin): refused, access taken away
--   deleted      gone from the console; the row stays for audit
--
-- did.users.status (free text) is still read and written by older code: sign-in accepts only
-- active/approved (pkg/userstatus), directory sync writes Active/Inactive, org approval writes
-- approved, the platform-users filter counts pending. A trigger keeps the two in step, so that code
-- needs no change:
--   - writing lifecycle_state sets status only when it disagrees (a value's casing is kept):
--     staged/pending -> pending (cannot sign in), active -> Active (active/approved kept),
--     suspended/deactivated/deleted -> Inactive;
--   - writing status active/approved activates a staged, pending or deactivated person, never a
--     suspended one (a directory re-enabling an account must not undo an AuthNull admin's block);
--   - writing status inactive deactivates, unless the person is suspended or deleted;
--   - a new row without a state takes it from its status (inactive -> deactivated, pending ->
--     pending, anything else -> active).
--
-- Idempotent: applied to every database with a did schema.

ALTER TABLE did.users ADD COLUMN IF NOT EXISTS lifecycle_state  text;
ALTER TABLE did.users ADD COLUMN IF NOT EXISTS suspended_at     timestamptz;
ALTER TABLE did.users ADD COLUMN IF NOT EXISTS suspended_by     integer;
ALTER TABLE did.users ADD COLUMN IF NOT EXISTS suspended_reason text;
ALTER TABLE did.users ADD COLUMN IF NOT EXISTS deactivated_at   timestamptz;
ALTER TABLE did.users ADD COLUMN IF NOT EXISTS deleted_at       timestamptz;

UPDATE did.users
   SET lifecycle_state = CASE lower(trim(coalesce(status, ''))) WHEN 'inactive' THEN 'deactivated' WHEN 'pending' THEN 'pending' ELSE 'active' END
 WHERE lifecycle_state IS NULL;

DO $$
BEGIN
    IF NOT EXISTS (SELECT 1 FROM pg_constraint WHERE conname = 'users_lifecycle_state_check') THEN
        ALTER TABLE did.users ADD CONSTRAINT users_lifecycle_state_check
            CHECK (lifecycle_state IN ('staged', 'pending', 'active', 'suspended', 'deactivated', 'deleted'));
    END IF;
END $$;

CREATE OR REPLACE FUNCTION did.users_lifecycle_sync() RETURNS trigger AS $$
DECLARE
    st text := lower(trim(coalesce(NEW.status, '')));
BEGIN
    IF TG_OP = 'INSERT' THEN
        IF NEW.lifecycle_state IS NULL THEN
            NEW.lifecycle_state := CASE st WHEN 'inactive' THEN 'deactivated' WHEN 'pending' THEN 'pending' ELSE 'active' END;
        END IF;
    ELSIF NEW.lifecycle_state IS DISTINCT FROM OLD.lifecycle_state THEN
        NULL; -- the state was written: status follows below
    ELSIF st IS DISTINCT FROM lower(trim(coalesce(OLD.status, ''))) THEN
        IF st = 'inactive' THEN
            IF OLD.lifecycle_state NOT IN ('suspended', 'deleted') THEN
                NEW.lifecycle_state := 'deactivated';
            END IF;
        ELSIF st IN ('active', 'approved') AND OLD.lifecycle_state IN ('staged', 'pending', 'deactivated') THEN
            NEW.lifecycle_state := 'active';
        END IF;
    END IF;
    -- status is only rewritten when it disagrees, so a value's casing (Active / active) is kept.
    st := lower(trim(coalesce(NEW.status, '')));
    IF NEW.lifecycle_state IN ('staged', 'pending') THEN
        IF st <> 'pending' THEN NEW.status := 'pending'; END IF;
    ELSIF NEW.lifecycle_state = 'active' THEN
        IF st NOT IN ('active', 'approved') THEN NEW.status := 'Active'; END IF;
    ELSIF st <> 'inactive' THEN
        NEW.status := 'Inactive';
    END IF;
    IF NEW.lifecycle_state = 'deactivated' AND NEW.deactivated_at IS NULL THEN
        NEW.deactivated_at := now();
    ELSIF NEW.lifecycle_state IN ('staged', 'pending', 'active') THEN
        NEW.deactivated_at := NULL;
    END IF;
    IF NEW.lifecycle_state <> 'suspended' THEN
        NEW.suspended_at := NULL; NEW.suspended_by := NULL; NEW.suspended_reason := NULL;
    END IF;
    RETURN NEW;
END $$ LANGUAGE plpgsql;

DROP TRIGGER IF EXISTS users_lifecycle_sync ON did.users;
CREATE TRIGGER users_lifecycle_sync BEFORE INSERT OR UPDATE ON did.users
    FOR EACH ROW EXECUTE FUNCTION did.users_lifecycle_sync();

CREATE INDEX IF NOT EXISTS users_lifecycle_state ON did.users (lifecycle_state);

-- ----------------------------------------------------------------------------
-- 135_authnull_groups.sql
-- ----------------------------------------------------------------------------

-- AuthNull groups: groups of people from any source, managed in AuthNull (design: "User lifecycle
-- and groups"). A customer with no directory has no other groups; one with AD uses them beside
-- the directory's (what AD does not model: "PAM approvers", "NOC on-call", contractors).
--
-- Policies name an AuthNull group by id (policy_json <channel>.authnullGroups), never by name, so
-- an AuthNull group and a directory group with the same name never match each other. Only an
-- active person gets access through a group (did.users.lifecycle_state, migration 134).
--
-- Idempotent: applied to every database with a did schema.

CREATE TABLE IF NOT EXISTS did.authnull_groups (
    id          serial      PRIMARY KEY,
    tenant_id   integer     NOT NULL,
    name        text        NOT NULL CHECK (btrim(name) <> ''),
    description text        NOT NULL DEFAULT '',
    created_by  integer,
    created_at  timestamptz NOT NULL DEFAULT now(),
    updated_at  timestamptz NOT NULL DEFAULT now()
);

CREATE UNIQUE INDEX IF NOT EXISTS authnull_groups_tenant_name ON did.authnull_groups (tenant_id, lower(btrim(name)));

CREATE TABLE IF NOT EXISTS did.authnull_group_members (
    group_id integer     NOT NULL REFERENCES did.authnull_groups (id) ON DELETE CASCADE,
    user_id  integer     NOT NULL REFERENCES did.users (user_id) ON DELETE CASCADE,
    added_by integer,
    added_at timestamptz NOT NULL DEFAULT now(),
    PRIMARY KEY (group_id, user_id)
);

CREATE INDEX IF NOT EXISTS authnull_group_members_user ON did.authnull_group_members (user_id);

-- ----------------------------------------------------------------------------
-- 136_network_device_ssh.sql
-- ----------------------------------------------------------------------------

-- SSH to network devices through the PAM gateway (sshproxy). A switch or router cannot be enrolled
-- like an endpoint (no setup script, no sudo), so it gets no did.epm_machines row: the console's
-- network device names the gateway that reaches it, the address users type, and the admin account the
-- gateway logs in as. That account's password is a vault secret (kind network_device_login, added to
-- vault_secrets_kind_check in 042_admin_account.sql), released to that gateway once per approved
-- session. Users still type  account@host@gateway  and an SSH policy naming the host decides.
--
-- Idempotent: applied to every database with a did schema.

CREATE TABLE IF NOT EXISTS did.network_device_ssh (
    device_id       uuid PRIMARY KEY REFERENCES did.network_devices(id) ON DELETE CASCADE,
    org_id          integer NOT NULL,
    tenant_id       integer NOT NULL,
    jump_server_id  integer NOT NULL,
    host            text    NOT NULL,  -- management address users connect to (IP or DNS name)
    account         text    NOT NULL,  -- the admin login the gateway uses on the device
    vault_secret_id uuid,
    updated_by      integer,
    updated_at      timestamptz NOT NULL DEFAULT now()
);

CREATE INDEX IF NOT EXISTS network_device_ssh_gateway ON did.network_device_ssh (jump_server_id);

-- ----------------------------------------------------------------------------
-- 137_ad_managed_accounts.sql
-- ----------------------------------------------------------------------------

-- 137: AD privileged-account passwords managed in the vault (design: "AD privileged-account vaulting
-- and rotation", 15 Dec 2026).
--
-- An administrator enrols an AD account (Administrator, break-glass, shared admin accounts). AuthNull
-- then owns its password: it generates one, keeps it in the vault (did.vault_secrets, kinds
-- ad_password and ad_password_staged -- the kind list is owned by 042), and the DC sensor of the
-- account's domain resets it in AD. Staged first, promoted once the sensor reports the reset, so AD
-- never holds a password the vault does not.
--
-- An account is (org, directory, objectGUID): ad_domain_id is did.active_directories.id, the
-- directory the sensor credential names (did.ad_sensor_credentials.ad_domain_id). The objectGUID
-- survives a rename; sam_account_name is what the sensor resets, refreshed from did.ad_users.
--
-- Lives in each org's database. Replayed on every start: IF NOT EXISTS.

CREATE TABLE IF NOT EXISTS did.ad_managed_accounts (
    org_id                  integer     NOT NULL,
    tenant_id               integer     NOT NULL,
    ad_domain_id            integer     NOT NULL,
    object_guid             text        NOT NULL,
    sam_account_name        text        NOT NULL,
    enabled                 boolean     NOT NULL DEFAULT true,
    status                  text        NOT NULL DEFAULT 'pending'
                            CONSTRAINT ad_managed_accounts_status CHECK (status IN ('pending', 'active', 'rotating', 'failed')),
    interval_days           integer     NOT NULL DEFAULT 30 CONSTRAINT ad_managed_accounts_interval CHECK (interval_days BETWEEN 1 AND 365),
    rerotate_after_minutes  integer     NOT NULL DEFAULT 60 CONSTRAINT ad_managed_accounts_rerotate CHECK (rerotate_after_minutes BETWEEN 5 AND 1440),
    rotated_at              timestamptz,
    next_due_at             timestamptz NOT NULL DEFAULT now(),
    rerotate_at             timestamptz,
    last_job_id             uuid,
    failures                integer     NOT NULL DEFAULT 0,
    detail                  text,
    created_by              integer,
    created_at              timestamptz NOT NULL DEFAULT now(),
    updated_by              integer,
    updated_at              timestamptz NOT NULL DEFAULT now(),
    PRIMARY KEY (org_id, ad_domain_id, object_guid)
);

CREATE INDEX IF NOT EXISTS ad_managed_accounts_due
    ON did.ad_managed_accounts (org_id, ad_domain_id, next_due_at) WHERE enabled;

-- The DC sensor's queue, modelled on did.db_agent_jobs (076). claimed_by is the sensor credential
-- (did.ad_sensor_credentials.id) holding the claim; the staged password is released only to it,
-- while lease_until is in the future.
CREATE TABLE IF NOT EXISTS did.ad_sensor_jobs (
    id               uuid        PRIMARY KEY,
    org_id           integer     NOT NULL,
    tenant_id        integer     NOT NULL,
    ad_domain_id     integer     NOT NULL,
    object_guid      text        NOT NULL,
    kind             text        NOT NULL CONSTRAINT ad_sensor_jobs_kind CHECK (kind IN ('rotate_password')),
    status           text        NOT NULL DEFAULT 'queued'
                     CONSTRAINT ad_sensor_jobs_status CHECK (status IN ('queued', 'claimed', 'done', 'failed', 'cancelled')),
    claimed_by       integer,
    lease_until      timestamptz,
    staged_secret_id uuid,
    attempts         integer     NOT NULL DEFAULT 0,
    error            text,
    created_by       integer,
    created_at       timestamptz NOT NULL DEFAULT now(),
    finished_at      timestamptz
);

-- At most one open job per account: the index is owned by 150_dsrm_sync.sql (one per account, kind
-- and DC), which drops the one this file used to create. Every migration is replayed on each boot,
-- so this file must not create it again.
CREATE INDEX IF NOT EXISTS ad_sensor_jobs_queue
    ON did.ad_sensor_jobs (org_id, ad_domain_id, created_at) WHERE status = 'queued';

-- Checkouts: an administrator asks, approves a push on their own phone, is shown the password once,
-- and the account is rotated again rerotate_after_minutes later -- or at once on check-in.
CREATE TABLE IF NOT EXISTS did.ad_password_checkouts (
    id            uuid        PRIMARY KEY,
    org_id        integer     NOT NULL,
    tenant_id     integer     NOT NULL,
    ad_domain_id  integer     NOT NULL,
    object_guid   text        NOT NULL,
    user_id       integer     NOT NULL,
    email         text        NOT NULL,
    challenge_id  integer     NOT NULL,
    client_ip     text,
    status        text        NOT NULL DEFAULT 'pending'
                  CONSTRAINT ad_password_checkouts_status CHECK (status IN ('pending', 'approved', 'denied', 'expired', 'shown', 'checked_in')),
    created_at    timestamptz NOT NULL DEFAULT now(),
    resolved_at   timestamptz,
    checked_in_at timestamptz
);

CREATE INDEX IF NOT EXISTS ad_password_checkouts_account
    ON did.ad_password_checkouts (org_id, ad_domain_id, object_guid, created_at DESC);

-- ----------------------------------------------------------------------------
-- 138_desktop_session_lifetime.sql
-- ----------------------------------------------------------------------------

-- How long a person's desktop-tool session lasts (pgAdmin, DBeaver, psql: internal/database/dbdesktop),
-- set by an administrator in the console (Database -> Settings). NULL: the install's default
-- (DB_DESKTOP_SESSION_MAX_HOURS, 8 h; DB_DESKTOP_SESSION_IDLE_MINUTES, 30 min).
--   desktop_session_max_hours     the session ends this long after it starts: 1 h to a year
--   desktop_session_idle_minutes  ... or after this long without a login; 0 = no idle limit
ALTER TABLE did.database_access_settings
    ADD COLUMN IF NOT EXISTS desktop_session_max_hours integer
        CONSTRAINT database_access_settings_desktop_max CHECK (desktop_session_max_hours BETWEEN 1 AND 8760),
    ADD COLUMN IF NOT EXISTS desktop_session_idle_minutes integer
        CONSTRAINT database_access_settings_desktop_idle CHECK (desktop_session_idle_minutes BETWEEN 0 AND 525600);

-- ----------------------------------------------------------------------------
-- 139_service_account_auto_rotation.sql
-- ----------------------------------------------------------------------------

-- A team login (a service account with a static secret, handed to a team lead) can change its secret
-- by itself on its schedule (secret_max_age_days), and tell its owner and team before (internal/
-- database/dbsecurity/autorotate.go).
--   auto_rotate          change the static secret when it is due, rather than only remind
--   notify_days_before   email the owner and team address this many days before it is due; 0 = no notice
--   notice_sent_for      the rotated_at the notice was sent for (so it is sent once per secret)
--   pending_secret_id    the vault secret holding an automatically rotated secret until an
--                        administrator collects it, once (kind service_account_secret_pending)
ALTER TABLE did.db_service_accounts
    ADD COLUMN IF NOT EXISTS auto_rotate boolean NOT NULL DEFAULT false,
    ADD COLUMN IF NOT EXISTS notify_days_before integer NOT NULL DEFAULT 5
        CONSTRAINT db_service_accounts_notify_days CHECK (notify_days_before BETWEEN 0 AND 90),
    ADD COLUMN IF NOT EXISTS notice_sent_for timestamptz,
    ADD COLUMN IF NOT EXISTS pending_secret_id uuid;

-- ----------------------------------------------------------------------------
-- 140_db_permission_check.sql
-- ----------------------------------------------------------------------------

-- "Check database permissions" (internal/database/dbvault/permcheck.go): an agent job of kind
-- check_permissions (added to the kinds in 092) whose answer is a report of what the agent's login
-- may and may not do on the database server, kept on the job.
ALTER TABLE did.db_agent_jobs ADD COLUMN IF NOT EXISTS report jsonb;
CREATE INDEX IF NOT EXISTS db_agent_jobs_checks ON did.db_agent_jobs (org_id, db_host_id, created_at DESC)
    WHERE kind = 'check_permissions';

-- ----------------------------------------------------------------------------
-- 141_rdp_ad_accounts.sql
-- ----------------------------------------------------------------------------

-- 141: RDP sessions as a vaulted AD account (design: "AD privileged accounts through the PAM gateway",
-- 22 Dec 2026, phase 1).
--
-- A session names either a local account vaulted for its server (account_password, as before) or an
-- AD account enrolled in Privileged accounts (ad_password, migration 137), by directory and objectGUID.
-- The gateway logs on with the AD password, which AuthNull releases only for a server in the
-- account's own directory, and rotates after the last session using it ends.
--
-- Idempotent: applied to every database with a did schema.

-- The AD directory a server belongs to (did.active_directories.id); null for a workgroup server.
ALTER TABLE did.epm_machines ADD COLUMN IF NOT EXISTS ad_domain_id integer;

ALTER TABLE did.rdp_sessions ADD COLUMN IF NOT EXISTS account_kind text NOT NULL DEFAULT 'local';
ALTER TABLE did.rdp_sessions DROP CONSTRAINT IF EXISTS rdp_sessions_account_kind;
ALTER TABLE did.rdp_sessions ADD CONSTRAINT rdp_sessions_account_kind CHECK (account_kind IN ('local', 'ad'));
ALTER TABLE did.rdp_sessions ADD COLUMN IF NOT EXISTS ad_domain_id integer;
ALTER TABLE did.rdp_sessions ADD COLUMN IF NOT EXISTS object_guid text;
-- What rdpgw reported after logging on: confirmed, or the reason it failed.
ALTER TABLE did.rdp_sessions ADD COLUMN IF NOT EXISTS logon_confirmed_at timestamptz;
ALTER TABLE did.rdp_sessions ADD COLUMN IF NOT EXISTS logon_error text;

CREATE INDEX IF NOT EXISTS rdp_sessions_ad_account
    ON did.rdp_sessions (org_id, ad_domain_id, object_guid) WHERE account_kind = 'ad';

-- AD rejected the vaulted password: the account was changed outside AuthNull. Sessions are refused
-- until an administrator rotates it (the DC sensor then sets a password the vault holds).
ALTER TABLE did.ad_managed_accounts DROP CONSTRAINT IF EXISTS ad_managed_accounts_status;
ALTER TABLE did.ad_managed_accounts ADD CONSTRAINT ad_managed_accounts_status
    CHECK (status IN ('pending', 'active', 'rotating', 'failed', 'out_of_sync'));

-- The directory's NetBIOS name (AUTHNULL), for showing AUTHNULL\Administrator.
ALTER TABLE did.active_directories ADD COLUMN IF NOT EXISTS netbios_name text;

-- ----------------------------------------------------------------------------
-- 142_app_approvals.sql
-- ----------------------------------------------------------------------------

-- 142: approvals another application asks for (internal/appapproval, docs/APPROVALS-API.md).
--
-- An application registered in AuthNull asks a named person a question of its own -- "Build Kimi K3
-- for about $42?" -- and the person answers in AuthNull Authenticator, any time until it expires.
-- idp_app_approvers is who an administrator lets each application ask; nobody until they say so.
-- app_approvals is every request and its answer, kept as the record of who approved what. The
-- question on each approver's phone is a did.ad_mfa_challenges row with gateway_id
-- 'approval:<app_approvals.id>', answered with the phone's signature like any other.
--
-- Lives in each org's database. Replayed on every start: idempotent.

CREATE TABLE IF NOT EXISTS did.idp_app_approvers (
    app_id     uuid        NOT NULL REFERENCES did.idp_apps(id) ON DELETE CASCADE,
    email      text        NOT NULL,             -- lower case
    created_by integer,
    created_at timestamptz NOT NULL DEFAULT now(),
    PRIMARY KEY (app_id, email)
);

-- No foreign key on app_id: the record outlives the application.
CREATE TABLE IF NOT EXISTS did.app_approvals (
    id          uuid        PRIMARY KEY,
    org_id      integer     NOT NULL,
    tenant_id   integer     NOT NULL,
    app_id      uuid        NOT NULL,
    app_name    text        NOT NULL,
    request_id  text        NOT NULL,            -- the application's own id for it
    approvers   jsonb       NOT NULL,            -- ["person@company.com"], as asked, sorted
    push_emails jsonb       NOT NULL,            -- {"address the phone is linked under": "approver as asked"}
    title       text        NOT NULL,
    message     text        NOT NULL,
    status      text        NOT NULL DEFAULT 'pending'
                CONSTRAINT app_approvals_status
                CHECK (status IN ('pending', 'approved', 'denied', 'expired', 'cancelled')),
    decided_by  text,
    decided_at  timestamptz,
    client_ip   text,
    created_at  timestamptz NOT NULL DEFAULT now(),
    sent_at     timestamptz,                     -- null until the phones have been asked
    expires_at  timestamptz NOT NULL,
    -- The same request id never makes a second approval.
    CONSTRAINT app_approvals_request UNIQUE (app_id, request_id)
);

CREATE INDEX IF NOT EXISTS app_approvals_recent ON did.app_approvals (org_id, created_at DESC);
CREATE INDEX IF NOT EXISTS app_approvals_by_app ON did.app_approvals (app_id, created_at DESC);

CREATE INDEX IF NOT EXISTS ad_mfa_challenges_approval ON did.ad_mfa_challenges (gateway_id)
    WHERE gateway_id LIKE 'approval:%';

-- ----------------------------------------------------------------------------
-- 143_ad_group_policy.sql
-- ----------------------------------------------------------------------------

-- 143: AD Group Policy read by the DC sensor (design "AD Group Policy in AuthNull", phase 1).
--
-- Each full read the sensor ships (POST /ad/sensor/gpo/snapshot) is kept as it came, one JSON
-- document (adgpo.Report): the GPOs with their settings, the links, the containers, sites, the
-- principals and their groups, the domain's password policy and the findings. The access map is
-- worked out from the latest read when the console asks; nothing derived is stored, so a fix to the
-- precedence rules needs no re-read. The last 10 reads per directory are kept.
--
-- A report never holds a password: the sensor strips cpassword before shipping and reports its
-- presence as a finding (G8), and the route refuses a report that still has one.
--
-- Lives in each org's database. Replayed on every start: IF NOT EXISTS.

CREATE TABLE IF NOT EXISTS did.ad_gpo_snapshots (
    id                  bigserial   PRIMARY KEY,
    org_id              integer     NOT NULL,
    ad_domain_id        integer     NOT NULL,     -- did.active_directories.id: the sensor token's
    credential_id       integer,                  -- did.ad_sensor_credentials.id that shipped it
    read_at             timestamptz NOT NULL,     -- when the sensor read it
    received_at         timestamptz NOT NULL DEFAULT now(),
    gpo_count           integer     NOT NULL,
    principal_count     integer     NOT NULL,
    findings            jsonb       NOT NULL DEFAULT '[]'::jsonb,
    report              jsonb       NOT NULL
);

CREATE INDEX IF NOT EXISTS ad_gpo_snapshots_latest ON did.ad_gpo_snapshots (org_id, ad_domain_id, received_at DESC);

-- ----------------------------------------------------------------------------
-- 144_target_ad_computer.sql
-- ----------------------------------------------------------------------------

-- 144: which synced AD computer (did.ad_computers.object_guid) an RDP target is. A target added by
-- hand under another name ("rdp-lab" for WIN-BE31O3LFJB4) cannot be matched by name; the Group
-- Policy access map (internal/ad/grouppolicy) needs to know which computer it is. Set by
-- /instances/fromADComputer and /instances/linkComputer. Lives in each org's database. Replayed on
-- every start: IF NOT EXISTS.

ALTER TABLE did.epm_machines ADD COLUMN IF NOT EXISTS ad_computer_guid text;

-- ----------------------------------------------------------------------------
-- 145_server_local_groups.sql
-- ----------------------------------------------------------------------------

-- 145: who is in a Windows endpoint's local Administrators and Remote Desktop Users groups, as the
-- gateway last read them over WinRM with the endpoint's admin account (gateway job
-- read_local_groups; its kind is listed in 042). The Group Policy access map
-- (internal/ad/grouppolicy) uses a recent read as the members set on the server itself, outside
-- Group Policy, which the DC cannot see.
--
-- One row per endpoint: the last good read (groups: group SID -> [{sid, name}]) and, when the
-- latest attempt failed, why. Lives in each org's database. Replayed on every start: IF NOT EXISTS.

CREATE TABLE IF NOT EXISTS did.server_local_groups (
    org_id       integer     NOT NULL,
    endpoint_id  bigint      NOT NULL,
    read_at      timestamptz,
    groups       jsonb,
    error        text,
    error_at     timestamptz,
    PRIMARY KEY (org_id, endpoint_id)
);

-- ----------------------------------------------------------------------------
-- 146_pam_account_access.sql
-- ----------------------------------------------------------------------------

-- 146: who may use a privileged account (design "Windows PAM -- System Design" P1, and its spec
-- "AD privileged accounts -- check-out permissions v2", 28 Dec 2026).
--
-- A vaulted account -- a server's local account (did.password_accounts / vault account_password)
-- or an enrolled AD account (did.ad_managed_accounts / vault ad_password) -- is named by its
-- account key: 'local:<endpoint id>:<account>' (the name as vaulted) or 'ad:<directory id>:<objectGUID>'
-- (the GUID in lower case).
-- AuthNull administrators may always use every account (W6); pam_account_members adds other
-- people, by user id or AuthNull group id. No row = the defaults: administrators only, no approval,
-- 60 minutes -- exactly v1, so nothing changes until an administrator sets an account's access.
--
-- Lives in each org's database. Replayed on every start: idempotent.

CREATE TABLE IF NOT EXISTS did.pam_account_access (
    org_id                integer     NOT NULL,
    tenant_id             integer     NOT NULL,
    account_key           text        NOT NULL,
    approval_required     boolean     NOT NULL DEFAULT false,
    require_justification boolean     NOT NULL DEFAULT false,
    require_ticket        boolean     NOT NULL DEFAULT false,
    max_minutes           integer     NOT NULL DEFAULT 60
                          CONSTRAINT pam_account_access_minutes CHECK (max_minutes BETWEEN 5 AND 1440),
    updated_by            integer,
    updated_at            timestamptz NOT NULL DEFAULT now(),
    PRIMARY KEY (org_id, account_key)
);

CREATE TABLE IF NOT EXISTS did.pam_account_members (
    org_id      integer     NOT NULL,
    account_key text        NOT NULL,
    role        text        NOT NULL CONSTRAINT pam_account_members_role CHECK (role IN ('user', 'approver')),
    subject     text        NOT NULL CONSTRAINT pam_account_members_subject CHECK (subject IN ('person', 'group')),
    subject_id  integer     NOT NULL,
    created_by  integer,
    created_at  timestamptz NOT NULL DEFAULT now(),
    PRIMARY KEY (org_id, account_key, role, subject, subject_id)
);

-- "Which accounts may this person (or their groups) use": the self-service list.
CREATE INDEX IF NOT EXISTS pam_account_members_subject
    ON did.pam_account_members (org_id, role, subject, subject_id);

-- A local check-out can now be checked back in (the AD one already could).
ALTER TABLE did.password_reveals ADD COLUMN IF NOT EXISTS checked_in_at timestamptz;
ALTER TABLE did.password_reveals DROP CONSTRAINT IF EXISTS password_reveals_status_check;
ALTER TABLE did.password_reveals DROP CONSTRAINT IF EXISTS password_reveals_status;
ALTER TABLE did.password_reveals ADD CONSTRAINT password_reveals_status
    CHECK (status IN ('pending', 'approved', 'denied', 'expired', 'shown', 'checked_in', 'ended'));
-- ('ended' is 147's: migrations replay on every start, and a narrower list here would fail against
-- rows that already have it.)

-- ----------------------------------------------------------------------------
-- 147_pam_access_requests.sql
-- ----------------------------------------------------------------------------

-- 147: asking to use a privileged account, and every use's end (design "Windows PAM -- System
-- Design" P1, PR B; spec "check-out permissions v2", rules C4-C11).
--
-- A person asks to use an account (local or AD, by account key as in 146) for some minutes, with a
-- reason and a ticket when the account wants them. An account that requires approval pushes its
-- approvers -- never the requester; the first approval approves, and the approved window runs from
-- then for the minutes asked. Pending requests expire after 60 minutes.
--
-- Every use now has an end: a check-out (password_reveals for local accounts, ad_password_checkouts
-- for AD accounts) gets ends_at when its password is shown -- its minutes, cut at its request's
-- window. The account is rotated when the last open use ends (C8): checked in, time up, revoked by
-- an administrator, or the person lost access. A gateway session gets the same (PR C).
--
-- Lives in each org's database. Replayed on every start: idempotent.

CREATE TABLE IF NOT EXISTS did.pam_access_requests (
    id              uuid        PRIMARY KEY,
    org_id          integer     NOT NULL,
    tenant_id       integer     NOT NULL,
    account_key     text        NOT NULL,
    requester_id    integer     NOT NULL,
    requester_email text        NOT NULL,
    minutes         integer     NOT NULL CONSTRAINT pam_access_requests_minutes CHECK (minutes BETWEEN 5 AND 1440),
    justification   text,
    ticket          text,
    approvers       jsonb       NOT NULL DEFAULT '[]', -- the approvers' emails, as resolved at the request
    challenges      jsonb       NOT NULL DEFAULT '[]', -- [{email, challengeId}]
    status          text        NOT NULL DEFAULT 'pending'
                    CONSTRAINT pam_access_requests_status CHECK (status IN ('pending', 'approved', 'denied', 'expired', 'cancelled')),
    decided_by      text,
    decided_at      timestamptz,
    decision_note   text,
    window_ends_at  timestamptz,
    client_ip       text,
    created_at      timestamptz NOT NULL DEFAULT now(),
    updated_at      timestamptz NOT NULL DEFAULT now()
);
CREATE INDEX IF NOT EXISTS pam_access_requests_pending ON did.pam_access_requests (org_id, status) WHERE status = 'pending';
CREATE INDEX IF NOT EXISTS pam_access_requests_requester ON did.pam_access_requests (org_id, requester_id, account_key, created_at DESC);

-- A check-out's request, length and end. status 'ended' is a use AuthNull ended (ended_how says why);
-- 'checked_in' is one its holder ended.
ALTER TABLE did.password_reveals ADD COLUMN IF NOT EXISTS request_id uuid;
ALTER TABLE did.password_reveals ADD COLUMN IF NOT EXISTS minutes integer;
ALTER TABLE did.password_reveals ADD COLUMN IF NOT EXISTS ends_at timestamptz;
ALTER TABLE did.password_reveals ADD COLUMN IF NOT EXISTS ended_how text;
ALTER TABLE did.password_reveals DROP CONSTRAINT IF EXISTS password_reveals_status;
ALTER TABLE did.password_reveals ADD CONSTRAINT password_reveals_status
    CHECK (status IN ('pending', 'approved', 'denied', 'expired', 'shown', 'checked_in', 'ended'));
ALTER TABLE did.password_reveals DROP CONSTRAINT IF EXISTS password_reveals_ended_how;
ALTER TABLE did.password_reveals ADD CONSTRAINT password_reveals_ended_how
    CHECK (ended_how IS NULL OR ended_how IN ('checked_in', 'expired', 'revoked', 'lost_access'));
CREATE INDEX IF NOT EXISTS password_reveals_open ON did.password_reveals (org_id, endpoint_id, account) WHERE status = 'shown';

ALTER TABLE did.ad_password_checkouts ADD COLUMN IF NOT EXISTS request_id uuid;
ALTER TABLE did.ad_password_checkouts ADD COLUMN IF NOT EXISTS minutes integer;
ALTER TABLE did.ad_password_checkouts ADD COLUMN IF NOT EXISTS ends_at timestamptz;
ALTER TABLE did.ad_password_checkouts ADD COLUMN IF NOT EXISTS ended_how text;
ALTER TABLE did.ad_password_checkouts DROP CONSTRAINT IF EXISTS ad_password_checkouts_status;
ALTER TABLE did.ad_password_checkouts ADD CONSTRAINT ad_password_checkouts_status
    CHECK (status IN ('pending', 'approved', 'denied', 'expired', 'shown', 'checked_in', 'ended'));
ALTER TABLE did.ad_password_checkouts DROP CONSTRAINT IF EXISTS ad_password_checkouts_ended_how;
ALTER TABLE did.ad_password_checkouts ADD CONSTRAINT ad_password_checkouts_ended_how
    CHECK (ended_how IS NULL OR ended_how IN ('checked_in', 'expired', 'revoked', 'lost_access'));
CREATE INDEX IF NOT EXISTS ad_password_checkouts_open ON did.ad_password_checkouts (org_id, ad_domain_id, object_guid) WHERE status = 'shown';

-- A gateway session's request and end (PR C fills them).
ALTER TABLE did.rdp_sessions ADD COLUMN IF NOT EXISTS access_request_id uuid;
ALTER TABLE did.rdp_sessions ADD COLUMN IF NOT EXISTS ends_at timestamptz;

-- ----------------------------------------------------------------------------
-- 148_mfa_prompt_names_target.sql
-- ----------------------------------------------------------------------------

-- 148: the default MFA push prompt names what is being reached (design "Windows PAM -- System
-- Design", P13; authn-service fills $service, $server and $account).
--
-- Policies whose prompt is still the previous default -- nobody edited it -- move to the new one:
--   "$username is signing in to $destination. Approve if this was you."
--   -> "$service on $server as $account from $source. Approve if this was you."
-- Every other prompt is the author's and is left alone. updated_at is not touched: the policy's
-- meaning (who, what, MFA or not) is unchanged.
--
-- Lives in each org's database. Replayed on every start: idempotent.

UPDATE did.auth_policy_json
   SET policy_json = jsonb_set(policy_json::jsonb, '{mfaPromptTemplate}',
                               to_jsonb('$service on $server as $account from $source. Approve if this was you.'::text))
 WHERE policy_json::jsonb ->> 'mfaPromptTemplate' = '$username is signing in to $destination. Approve if this was you.';

-- ----------------------------------------------------------------------------
-- 149_admin_credential_rotation.sql
-- ----------------------------------------------------------------------------

-- 149: the gateway's admin account on a Windows endpoint is rotated too (design "Windows PAM --
-- System Design" P2; spec "P2 -- Servers and domain controllers", P2-1).
--
-- The local admin account an administrator gives AuthNull for WinRM (042, vault kind
-- admin_credential) used never to change: whoever typed it still knew it. A rotate_admin_password
-- job now changes it: the gateway stages the new password (vault kind admin_credential_staged),
-- sets it with the old one, logs on with the new one in a fresh connection, and only then is the
-- staged credential promoted and the old one retired. A change not yet proven leaves the endpoint
-- 'unconfirmed' with both kept; the next job tries the staged one first, then the old.
--
-- The vault and job kinds are listed in 042, which owns those constraints.
--
-- Lives in each org's database. Replayed on every start: idempotent.

ALTER TABLE did.epm_machines ADD COLUMN IF NOT EXISTS admin_rotation_days integer;  -- null: off
ALTER TABLE did.epm_machines DROP CONSTRAINT IF EXISTS epm_machines_admin_rotation_days;
ALTER TABLE did.epm_machines ADD CONSTRAINT epm_machines_admin_rotation_days
    CHECK (admin_rotation_days IS NULL OR admin_rotation_days BETWEEN 1 AND 365);
ALTER TABLE did.epm_machines ADD COLUMN IF NOT EXISTS admin_rotated_at timestamptz;
ALTER TABLE did.epm_machines ADD COLUMN IF NOT EXISTS admin_next_due_at timestamptz;
ALTER TABLE did.epm_machines ADD COLUMN IF NOT EXISTS admin_rotation_state text;
ALTER TABLE did.epm_machines DROP CONSTRAINT IF EXISTS epm_machines_admin_rotation_state;
ALTER TABLE did.epm_machines ADD CONSTRAINT epm_machines_admin_rotation_state
    CHECK (admin_rotation_state IS NULL OR admin_rotation_state IN ('ok', 'unconfirmed', 'failed'));
ALTER TABLE did.epm_machines ADD COLUMN IF NOT EXISTS admin_rotation_detail text;

-- ----------------------------------------------------------------------------
-- 150_dsrm_sync.sql
-- ----------------------------------------------------------------------------

-- 150: each DC's DSRM password, synced from one domain account AuthNull rotates (design "Windows
-- PAM -- System Design" P2; spec "P2 -- Servers and domain controllers", P2-4).
--
-- An administrator creates one disabled domain account per directory and enrols it, marked as the
-- directory's DSRM source. After every rotation of it, each DC of the directory gets a sync_dsrm
-- job: its own DC sensor runs `ntdsutil "set dsrm password" "sync from domain account <name>"`,
-- verified on the lab DC (Windows Server 2022, as SYSTEM, from a disabled account, 29 Dec 2026).
-- Checking the DSRM password out is checking that account out (P1), approval required by default.
--
-- Lives in each org's database. Replayed on every start: idempotent.

ALTER TABLE did.ad_managed_accounts ADD COLUMN IF NOT EXISTS dsrm_source boolean NOT NULL DEFAULT false;
CREATE UNIQUE INDEX IF NOT EXISTS ad_managed_accounts_one_dsrm_source
    ON did.ad_managed_accounts (org_id, ad_domain_id) WHERE dsrm_source;

-- A sync job names the DC (its computer name, upper case) whose sensor runs it.
ALTER TABLE did.ad_sensor_jobs ADD COLUMN IF NOT EXISTS target_host text;
ALTER TABLE did.ad_sensor_jobs DROP CONSTRAINT IF EXISTS ad_sensor_jobs_kind;
ALTER TABLE did.ad_sensor_jobs ADD CONSTRAINT ad_sensor_jobs_kind CHECK (kind IN ('rotate_password', 'sync_dsrm'));
-- One open job per account, kind and DC: a rotation still joins an open rotation; a DC's sync
-- joins its own open sync; neither holds the other back.
DROP INDEX IF EXISTS did.ad_sensor_jobs_one_open;
CREATE UNIQUE INDEX IF NOT EXISTS ad_sensor_jobs_one_open_kind
    ON did.ad_sensor_jobs (org_id, ad_domain_id, object_guid, kind, coalesce(target_host, '')) WHERE status IN ('queued', 'claimed');

-- Each DC's last sync, or why it failed.
CREATE TABLE IF NOT EXISTS did.ad_dsrm_sync (
    org_id       integer     NOT NULL,
    ad_domain_id integer     NOT NULL,
    dc_host      text        NOT NULL, -- the DC's computer name, upper case
    object_guid  text        NOT NULL, -- the DSRM source it was synced from
    synced_at    timestamptz,
    error        text,
    error_at     timestamptz,
    PRIMARY KEY (org_id, ad_domain_id, dc_host)
);

-- ----------------------------------------------------------------------------
-- 151_kdc_addresses.sql
-- ----------------------------------------------------------------------------

-- 151: the KDCs a gateway reaches for each directory (spec "P3 -- Gateway Kerberos logon", K3).
--
-- rdpgw logs on to a domain-joined server with Kerberos when it knows the directory's realm and a
-- KDC it can reach. KDC addresses come from this per-directory setting first, then from the
-- addresses of targets linked to the directory's domain controllers. A directory with neither is
-- left out of the gateway's Kerberos config, so its servers keep using NTLM.
--
-- Lives in each org's database. Replayed on every start: idempotent.

ALTER TABLE did.active_directories ADD COLUMN IF NOT EXISTS kdc_addresses text[] NOT NULL DEFAULT '{}';
ALTER TABLE did.active_directories ADD COLUMN IF NOT EXISTS kdc_addresses_updated_by integer;
ALTER TABLE did.active_directories ADD COLUMN IF NOT EXISTS kdc_addresses_updated_at timestamptz;

-- ----------------------------------------------------------------------------
-- 152_gateway_only.sql
-- ----------------------------------------------------------------------------

-- 152: "Gateway only" server groups (spec "P4 -- Gateway only", G2).
--
-- A server group set to report or enforce gets one managed AD sign-in policy
-- (policy_template_type 'gateway_only', policy_scope 'server_group:<id>') that blocks Kerberos
-- service tickets for its servers' Remote Desktop, WinRM, file sharing, WMI and SSH unless they
-- are asked for from a gateway's source address. Exempt accounts (break-glass) are left out of it.
--
-- A gateway's source addresses are what servers and DCs see it connect from: its private,
-- public and last-seen addresses, plus source_addresses an admin sets for NAT.
--
-- Lives in each org's database. Replayed on every start: idempotent.

ALTER TABLE did.epm_server_group ADD COLUMN IF NOT EXISTS gateway_only text NOT NULL DEFAULT 'off';
ALTER TABLE did.epm_server_group DROP CONSTRAINT IF EXISTS epm_server_group_gateway_only;
ALTER TABLE did.epm_server_group ADD CONSTRAINT epm_server_group_gateway_only
    CHECK (gateway_only IN ('off', 'report', 'enforce'));
ALTER TABLE did.epm_server_group ADD COLUMN IF NOT EXISTS gateway_only_exempt text[] NOT NULL DEFAULT '{}';

ALTER TABLE did.jump_server ADD COLUMN IF NOT EXISTS source_addresses text[] NOT NULL DEFAULT '{}';

--
-- PostgreSQL database dump complete
--
