-- DKLab database — sinh bởi npm run db:export-sql. Nạp: psql "$DATABASE_URL" -v ON_ERROR_STOP=1 -f <file>
-- Yêu cầu PostgreSQL >= 13 và extension btree_gist (gói postgresql-contrib).
CREATE EXTENSION IF NOT EXISTS btree_gist WITH SCHEMA public;
-- Cấu trúc + dữ liệu demo. Tài khoản: dklab/Dklab@123 (/superdklab), admin@dulichdemo.vn (và admin@<domain> từng ngành) / Admin@123. ĐỔI MẬT KHẨU khi chạy thật.
--
-- PostgreSQL database dump
--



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
-- Name: drizzle; Type: SCHEMA; Schema: -; Owner: -
--

CREATE SCHEMA IF NOT EXISTS "drizzle";


--
-- Name: public; Type: SCHEMA; Schema: -; Owner: -
--

CREATE SCHEMA IF NOT EXISTS "public";


SET default_tablespace = '';

SET default_table_access_method = "heap";

--
-- Name: __drizzle_migrations; Type: TABLE; Schema: drizzle; Owner: -
--

CREATE TABLE "drizzle"."__drizzle_migrations" (
    "id" integer NOT NULL,
    "hash" "text" NOT NULL,
    "created_at" bigint
);


--
-- Name: __drizzle_migrations_id_seq; Type: SEQUENCE; Schema: drizzle; Owner: -
--

CREATE SEQUENCE "drizzle"."__drizzle_migrations_id_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: __drizzle_migrations_id_seq; Type: SEQUENCE OWNED BY; Schema: drizzle; Owner: -
--

ALTER SEQUENCE "drizzle"."__drizzle_migrations_id_seq" OWNED BY "drizzle"."__drizzle_migrations"."id";


--
-- Name: addon_orders; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE "public"."addon_orders" (
    "id" "uuid" DEFAULT "gen_random_uuid"() NOT NULL,
    "tenant_id" "uuid" NOT NULL,
    "kind" "text" NOT NULL,
    "target" "text" NOT NULL,
    "months" integer DEFAULT 1 NOT NULL,
    "amount" bigint DEFAULT 0 NOT NULL,
    "code" "text" NOT NULL,
    "status" "text" DEFAULT 'pending'::"text" NOT NULL,
    "created_by" "uuid",
    "approved_by" "uuid",
    "paid_at" timestamp with time zone,
    "note" "text",
    "created_at" timestamp with time zone DEFAULT "now"() NOT NULL
);


--
-- Name: audit_logs; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE "public"."audit_logs" (
    "id" "uuid" DEFAULT "gen_random_uuid"() NOT NULL,
    "tenant_id" "uuid" NOT NULL,
    "user_id" "uuid",
    "action" "text" NOT NULL,
    "entity" "text" NOT NULL,
    "entity_id" "text",
    "data" "jsonb",
    "ip" "text",
    "created_at" timestamp with time zone DEFAULT "now"() NOT NULL
);


--
-- Name: booking_requests; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE "public"."booking_requests" (
    "id" "uuid" DEFAULT "gen_random_uuid"() NOT NULL,
    "tenant_id" "uuid" NOT NULL,
    "code" "text" NOT NULL,
    "resource_type" "text" NOT NULL,
    "resource_id" "uuid",
    "slot_id" "uuid",
    "resource_label" "text",
    "booking_date" "date",
    "booking_time" "text",
    "adults" integer DEFAULT 1 NOT NULL,
    "children" integer DEFAULT 0 NOT NULL,
    "full_name" "text" NOT NULL,
    "phone" "text",
    "email" "text",
    "note" "text",
    "status" "text" DEFAULT 'new'::"text" NOT NULL,
    "source" "text" DEFAULT 'website'::"text" NOT NULL,
    "estimated_total" bigint DEFAULT 0 NOT NULL,
    "customer_id" "uuid",
    "assigned_to" "uuid",
    "staff_note" "text",
    "handled_at" timestamp with time zone,
    "created_at" timestamp with time zone DEFAULT "now"() NOT NULL,
    "updated_at" timestamp with time zone DEFAULT "now"() NOT NULL,
    "item_id" "uuid",
    "start_at" timestamp with time zone,
    "end_at" timestamp with time zone,
    "items" "jsonb"
);


--
-- Name: branches; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE "public"."branches" (
    "id" "uuid" DEFAULT "gen_random_uuid"() NOT NULL,
    "tenant_id" "uuid" NOT NULL,
    "name" "text" NOT NULL,
    "address" "text",
    "phone" "text",
    "is_active" boolean DEFAULT true NOT NULL,
    "created_at" timestamp with time zone DEFAULT "now"() NOT NULL
);


--
-- Name: catalog_categories; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE "public"."catalog_categories" (
    "id" "uuid" DEFAULT "gen_random_uuid"() NOT NULL,
    "tenant_id" "uuid" NOT NULL,
    "name" "text" NOT NULL,
    "sort_order" integer DEFAULT 0 NOT NULL,
    "is_active" boolean DEFAULT true NOT NULL,
    "created_at" timestamp with time zone DEFAULT "now"() NOT NULL
);


--
-- Name: catalog_items; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE "public"."catalog_items" (
    "id" "uuid" DEFAULT "gen_random_uuid"() NOT NULL,
    "tenant_id" "uuid" NOT NULL,
    "category_id" "uuid",
    "name" "text" NOT NULL,
    "description" "text",
    "price" bigint DEFAULT 0 NOT NULL,
    "duration_min" integer,
    "capacity" integer,
    "image_url" "text",
    "tags" "text"[] DEFAULT '{}'::"text"[] NOT NULL,
    "is_active" boolean DEFAULT true NOT NULL,
    "sort_order" integer DEFAULT 0 NOT NULL,
    "created_at" timestamp with time zone DEFAULT "now"() NOT NULL,
    "updated_at" timestamp with time zone DEFAULT "now"() NOT NULL
);


--
-- Name: contracts; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE "public"."contracts" (
    "id" "uuid" DEFAULT "gen_random_uuid"() NOT NULL,
    "tenant_id" "uuid" NOT NULL,
    "customer_id" "uuid" NOT NULL,
    "item_id" "uuid",
    "code" "text" NOT NULL,
    "title" "text" NOT NULL,
    "monthly_fee" bigint DEFAULT 0 NOT NULL,
    "tax_period" "text" DEFAULT 'quarterly'::"text" NOT NULL,
    "start_date" "date" NOT NULL,
    "end_date" "date",
    "status" "text" DEFAULT 'active'::"text" NOT NULL,
    "last_billed_period" "text",
    "note" "text",
    "created_at" timestamp with time zone DEFAULT "now"() NOT NULL,
    "updated_at" timestamp with time zone DEFAULT "now"() NOT NULL
);


--
-- Name: customers; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE "public"."customers" (
    "id" "uuid" DEFAULT "gen_random_uuid"() NOT NULL,
    "tenant_id" "uuid" NOT NULL,
    "full_name" "text" NOT NULL,
    "phone" "text",
    "email" "text",
    "tax_code" "text",
    "address" "text",
    "note" "text",
    "tags" "text"[] DEFAULT '{}'::"text"[] NOT NULL,
    "source" "text",
    "total_spent" bigint DEFAULT 0 NOT NULL,
    "booking_count" integer DEFAULT 0 NOT NULL,
    "consent_at" timestamp with time zone,
    "created_at" timestamp with time zone DEFAULT "now"() NOT NULL,
    "updated_at" timestamp with time zone DEFAULT "now"() NOT NULL
);


--
-- Name: employees; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE "public"."employees" (
    "id" "uuid" DEFAULT "gen_random_uuid"() NOT NULL,
    "tenant_id" "uuid" NOT NULL,
    "branch_id" "uuid",
    "user_id" "uuid",
    "code" "text" NOT NULL,
    "full_name" "text" NOT NULL,
    "phone" "text",
    "email" "text",
    "position" "text",
    "department" "text",
    "start_date" "date",
    "status" "text" DEFAULT 'working'::"text" NOT NULL,
    "base_salary" bigint DEFAULT 0 NOT NULL,
    "note" "text",
    "created_at" timestamp with time zone DEFAULT "now"() NOT NULL,
    "updated_at" timestamp with time zone DEFAULT "now"() NOT NULL,
    "show_on_website" boolean DEFAULT false NOT NULL,
    "photo_url" "text",
    "bio" "text"
);


--
-- Name: invoice_items; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE "public"."invoice_items" (
    "id" "uuid" DEFAULT "gen_random_uuid"() NOT NULL,
    "invoice_id" "uuid" NOT NULL,
    "line_no" integer NOT NULL,
    "item_code" "text",
    "item_name" "text" NOT NULL,
    "unit" "text" DEFAULT 'Khách'::"text" NOT NULL,
    "quantity" integer DEFAULT 1 NOT NULL,
    "unit_price" bigint DEFAULT 0 NOT NULL,
    "vat_rate" integer DEFAULT 8 NOT NULL,
    "amount" bigint DEFAULT 0 NOT NULL,
    "vat_amount" bigint DEFAULT 0 NOT NULL
);


--
-- Name: invoices; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE "public"."invoices" (
    "id" "uuid" DEFAULT "gen_random_uuid"() NOT NULL,
    "tenant_id" "uuid" NOT NULL,
    "code" "text" NOT NULL,
    "booking_id" "uuid",
    "customer_id" "uuid",
    "buyer_name" "text" NOT NULL,
    "buyer_legal_name" "text",
    "buyer_tax_code" "text",
    "buyer_address" "text",
    "buyer_email" "text",
    "buyer_phone" "text",
    "issue_date" "date" NOT NULL,
    "status" "text" DEFAULT 'issued'::"text" NOT NULL,
    "subtotal" bigint DEFAULT 0 NOT NULL,
    "discount" bigint DEFAULT 0 NOT NULL,
    "vat_amount" bigint DEFAULT 0 NOT NULL,
    "total" bigint DEFAULT 0 NOT NULL,
    "paid_amount" bigint DEFAULT 0 NOT NULL,
    "bank_account_id" "text",
    "payment_ref" "text" NOT NULL,
    "public_token" "text" NOT NULL,
    "einvoice_status" "text" DEFAULT 'none'::"text" NOT NULL,
    "einvoice_data" "jsonb",
    "note" "text",
    "created_by" "uuid",
    "created_at" timestamp with time zone DEFAULT "now"() NOT NULL,
    "updated_at" timestamp with time zone DEFAULT "now"() NOT NULL
);


--
-- Name: payments; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE "public"."payments" (
    "id" "uuid" DEFAULT "gen_random_uuid"() NOT NULL,
    "tenant_id" "uuid" NOT NULL,
    "invoice_id" "uuid" NOT NULL,
    "method" "text" NOT NULL,
    "amount" bigint DEFAULT 0 NOT NULL,
    "reference" "text",
    "received_by" "uuid",
    "paid_at" timestamp with time zone DEFAULT "now"() NOT NULL
);


--
-- Name: platform_admins; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE "public"."platform_admins" (
    "id" "uuid" DEFAULT "gen_random_uuid"() NOT NULL,
    "username" "text" NOT NULL,
    "full_name" "text" NOT NULL,
    "password_hash" "text" NOT NULL,
    "token_version" integer DEFAULT 0 NOT NULL,
    "failed_logins" integer DEFAULT 0 NOT NULL,
    "locked_until" timestamp with time zone,
    "last_login_at" timestamp with time zone,
    "created_at" timestamp with time zone DEFAULT "now"() NOT NULL
);


--
-- Name: platform_audit_logs; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE "public"."platform_audit_logs" (
    "id" "uuid" DEFAULT "gen_random_uuid"() NOT NULL,
    "admin_id" "uuid",
    "action" "text" NOT NULL,
    "tenant_id" "uuid",
    "data" "jsonb",
    "ip" "text",
    "created_at" timestamp with time zone DEFAULT "now"() NOT NULL
);


--
-- Name: reservations; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE "public"."reservations" (
    "id" "uuid" DEFAULT "gen_random_uuid"() NOT NULL,
    "tenant_id" "uuid" NOT NULL,
    "resource_id" "uuid" NOT NULL,
    "booking_id" "uuid",
    "item_id" "uuid",
    "start_at" timestamp with time zone NOT NULL,
    "end_at" timestamp with time zone NOT NULL,
    "status" "text" DEFAULT 'pending'::"text" NOT NULL,
    "party_size" integer DEFAULT 1 NOT NULL,
    "label" "text",
    "created_at" timestamp with time zone DEFAULT "now"() NOT NULL,
    CONSTRAINT "reservations_time_valid" CHECK (("end_at" > "start_at"))
);


--
-- Name: resources; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE "public"."resources" (
    "id" "uuid" DEFAULT "gen_random_uuid"() NOT NULL,
    "tenant_id" "uuid" NOT NULL,
    "kind" "text" NOT NULL,
    "name" "text" NOT NULL,
    "area" "text",
    "capacity" integer DEFAULT 1 NOT NULL,
    "item_id" "uuid",
    "x" integer DEFAULT 0 NOT NULL,
    "y" integer DEFAULT 0 NOT NULL,
    "shape" "text" DEFAULT 'square'::"text" NOT NULL,
    "housekeeping" "text" DEFAULT 'clean'::"text" NOT NULL,
    "is_active" boolean DEFAULT true NOT NULL,
    "sort_order" integer DEFAULT 0 NOT NULL,
    "created_at" timestamp with time zone DEFAULT "now"() NOT NULL
);


--
-- Name: roles; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE "public"."roles" (
    "id" "uuid" DEFAULT "gen_random_uuid"() NOT NULL,
    "tenant_id" "uuid" NOT NULL,
    "key" "text" NOT NULL,
    "name" "text" NOT NULL,
    "description" "text",
    "is_system" boolean DEFAULT false NOT NULL,
    "permissions" "text"[] DEFAULT '{}'::"text"[] NOT NULL,
    "created_at" timestamp with time zone DEFAULT "now"() NOT NULL
);


--
-- Name: sessions; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE "public"."sessions" (
    "id" "uuid" DEFAULT "gen_random_uuid"() NOT NULL,
    "tenant_id" "uuid" NOT NULL,
    "user_id" "uuid" NOT NULL,
    "refresh_hash" "text" NOT NULL,
    "previous_hash" "text",
    "user_agent" "text",
    "ip" "text",
    "expires_at" timestamp with time zone NOT NULL,
    "revoked_at" timestamp with time zone,
    "last_used_at" timestamp with time zone DEFAULT "now"() NOT NULL,
    "created_at" timestamp with time zone DEFAULT "now"() NOT NULL,
    "impersonated_by" "uuid"
);


--
-- Name: tax_tasks; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE "public"."tax_tasks" (
    "id" "uuid" DEFAULT "gen_random_uuid"() NOT NULL,
    "tenant_id" "uuid" NOT NULL,
    "contract_id" "uuid" NOT NULL,
    "customer_id" "uuid" NOT NULL,
    "kind" "text" NOT NULL,
    "period" "text" NOT NULL,
    "due_date" "date" NOT NULL,
    "status" "text" DEFAULT 'pending'::"text" NOT NULL,
    "done_at" timestamp with time zone,
    "note" "text"
);


--
-- Name: tenant_domains; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE "public"."tenant_domains" (
    "id" "uuid" DEFAULT "gen_random_uuid"() NOT NULL,
    "tenant_id" "uuid" NOT NULL,
    "domain" "text" NOT NULL,
    "is_primary" boolean DEFAULT false NOT NULL,
    "verified_at" timestamp with time zone,
    "created_at" timestamp with time zone DEFAULT "now"() NOT NULL,
    "verify_token" "text"
);


--
-- Name: tenant_modules; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE "public"."tenant_modules" (
    "tenant_id" "uuid" NOT NULL,
    "module_key" "text" NOT NULL,
    "enabled" boolean DEFAULT true NOT NULL,
    "config" "jsonb" DEFAULT '{}'::"jsonb" NOT NULL,
    "source" "text" DEFAULT 'industry'::"text" NOT NULL,
    "expires_at" timestamp with time zone
);


--
-- Name: tenants; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE "public"."tenants" (
    "id" "uuid" DEFAULT "gen_random_uuid"() NOT NULL,
    "slug" "text" NOT NULL,
    "name" "text" NOT NULL,
    "industry" "text" NOT NULL,
    "status" "text" DEFAULT 'active'::"text" NOT NULL,
    "plan" "text" DEFAULT 'basic'::"text" NOT NULL,
    "settings" "jsonb" DEFAULT '{}'::"jsonb" NOT NULL,
    "created_at" timestamp with time zone DEFAULT "now"() NOT NULL,
    "updated_at" timestamp with time zone DEFAULT "now"() NOT NULL,
    "plan_expires_at" timestamp with time zone
);


--
-- Name: tour_departures; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE "public"."tour_departures" (
    "id" "uuid" DEFAULT "gen_random_uuid"() NOT NULL,
    "tenant_id" "uuid" NOT NULL,
    "tour_id" "uuid" NOT NULL,
    "depart_date" "date" NOT NULL,
    "seats_total" integer NOT NULL,
    "seats_booked" integer DEFAULT 0 NOT NULL,
    "price" bigint,
    "status" "text" DEFAULT 'open'::"text" NOT NULL
);


--
-- Name: tours; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE "public"."tours" (
    "id" "uuid" DEFAULT "gen_random_uuid"() NOT NULL,
    "tenant_id" "uuid" NOT NULL,
    "slug" "text" NOT NULL,
    "title" "text" NOT NULL,
    "summary" "text",
    "description" "text",
    "location" "text",
    "depart_from" "text",
    "duration_days" integer DEFAULT 1 NOT NULL,
    "duration_nights" integer DEFAULT 0 NOT NULL,
    "base_price" bigint DEFAULT 0 NOT NULL,
    "child_price" bigint DEFAULT 0 NOT NULL,
    "image_url" "text",
    "highlights" "jsonb" DEFAULT '[]'::"jsonb" NOT NULL,
    "itinerary" "jsonb" DEFAULT '[]'::"jsonb" NOT NULL,
    "is_published" boolean DEFAULT true NOT NULL,
    "sort_order" integer DEFAULT 0 NOT NULL,
    "created_at" timestamp with time zone DEFAULT "now"() NOT NULL,
    "updated_at" timestamp with time zone DEFAULT "now"() NOT NULL
);


--
-- Name: user_roles; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE "public"."user_roles" (
    "user_id" "uuid" NOT NULL,
    "role_id" "uuid" NOT NULL
);


--
-- Name: users; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE "public"."users" (
    "id" "uuid" DEFAULT "gen_random_uuid"() NOT NULL,
    "tenant_id" "uuid" NOT NULL,
    "email" "text",
    "phone" "text",
    "full_name" "text" NOT NULL,
    "password_hash" "text" NOT NULL,
    "status" "text" DEFAULT 'active'::"text" NOT NULL,
    "token_version" integer DEFAULT 0 NOT NULL,
    "failed_logins" integer DEFAULT 0 NOT NULL,
    "locked_until" timestamp with time zone,
    "last_login_at" timestamp with time zone,
    "created_at" timestamp with time zone DEFAULT "now"() NOT NULL,
    "updated_at" timestamp with time zone DEFAULT "now"() NOT NULL
);


--
-- Name: __drizzle_migrations id; Type: DEFAULT; Schema: drizzle; Owner: -
--

ALTER TABLE ONLY "drizzle"."__drizzle_migrations" ALTER COLUMN "id" SET DEFAULT "nextval"('"drizzle"."__drizzle_migrations_id_seq"'::"regclass");


--
-- Data for Name: __drizzle_migrations; Type: TABLE DATA; Schema: drizzle; Owner: -
--

COPY "drizzle"."__drizzle_migrations" ("id", "hash", "created_at") FROM stdin;
1	1600488008166881813c677a2269420116555e5a439662515c7e01fd6e26f2d2	1793700232381
2	d895c5b16126a97d4e246b041c468c4e9deb1f886853d020ad07bf7f0bfdb62d	1793710211112
3	b9ab3d37bcc2801eaac3ddaa6f3c1bd8c069e0946cf0576b09e152041db64b5f	1793782508313
4	16468f53f1a52cedf841b7fc7ac6f7cd7f0443be32db3af84f768b876ecc1a6e	1793782509173
5	78f16f0fd90da4dcf3885c31a2a62ff889038dc5b9b10834035c9e6fe296b3f1	1793783515841
6	05731524b3ee57684addc6185b4f07276aae41ff3214a76d1f1e416f571b7d25	1793784288766
7	84608c6b30f78e5af2d35d064f8c19955c9b4f9ed6c2b6c2662c10df6cea7a90	1796029210415
\.


--
-- Data for Name: addon_orders; Type: TABLE DATA; Schema: public; Owner: -
--

COPY "public"."addon_orders" ("id", "tenant_id", "kind", "target", "months", "amount", "code", "status", "created_by", "approved_by", "paid_at", "note", "created_at") FROM stdin;
\.


--
-- Data for Name: audit_logs; Type: TABLE DATA; Schema: public; Owner: -
--

COPY "public"."audit_logs" ("id", "tenant_id", "user_id", "action", "entity", "entity_id", "data", "ip", "created_at") FROM stdin;
\.


--
-- Data for Name: booking_requests; Type: TABLE DATA; Schema: public; Owner: -
--

COPY "public"."booking_requests" ("id", "tenant_id", "code", "resource_type", "resource_id", "slot_id", "resource_label", "booking_date", "booking_time", "adults", "children", "full_name", "phone", "email", "note", "status", "source", "estimated_total", "customer_id", "assigned_to", "staff_note", "handled_at", "created_at", "updated_at", "item_id", "start_at", "end_at", "items") FROM stdin;
d1e81c27-17cc-4473-adf8-9eccad70bc1f	36a3370b-74a2-4118-98d0-325707c77da7	DC261117-MAYR	tour	beab0ab1-87bc-4899-99c9-d667df8f2f19	\N	Đà Lạt – Thành phố ngàn hoa	2026-11-17	\N	2	1	Nguyễn Thu Hà	0988000101	thuha@example.com	\N	completed	phone	9070000	9bccf752-9acf-433a-a414-6a3d55fc30af	\N	\N	2026-11-17 01:40:00+00	2026-11-17 01:10:00+00	2026-11-17 01:10:00+00	\N	\N	\N	\N
c951ebf3-50be-409a-91be-c0025386d074	36a3370b-74a2-4118-98d0-325707c77da7	DC261119-MGUV	tour	bfa1469f-1201-4510-bb42-3e7ef5352d9c	\N	Đà Nẵng – Hội An – Bà Nà Hills	2026-11-19	\N	2	0	Trần Quốc Việt	0988000102	\N	Gọi lại sau 17h giúp mình	completed	website	9180000	743d2c22-dd10-4080-aeda-b7dd147ffea5	\N	\N	2026-11-19 01:41:00+00	2026-11-19 01:11:00+00	2026-11-19 01:11:00+00	\N	\N	\N	\N
a0eee4be-b61e-4121-b142-4bdffb1ce1dc	36a3370b-74a2-4118-98d0-325707c77da7	DC261119-MVF3	tour	5e7e8aa0-f5e0-4754-a3c0-e02f3169e6ba	\N	Hạ Long – Ngủ đêm du thuyền 5 sao	2026-11-19	\N	2	0	Lê Minh Châu	0988000103	minhchau@example.com	Khách quen, ưu tiên chỗ yên tĩnh	completed	website	5780000	2cd71ad1-e57f-4310-8124-838358c9f27f	\N	\N	2026-11-19 01:42:00+00	2026-11-19 01:12:00+00	2026-11-19 01:12:00+00	\N	\N	\N	\N
d2eb88fd-7ee2-4cb5-a53a-e167b9c9b5c6	36a3370b-74a2-4118-98d0-325707c77da7	DC261120-MN9H	tour	57906658-ed9b-4b42-8640-aedb532eb68f	\N	Miền Tây – Cần Thơ – Chợ nổi Cái Răng	2026-11-20	\N	2	1	Phạm Gia Bảo	0988000104	\N	\N	cancelled	phone	5070000	dc0f7590-e193-4c0a-8395-6dd202427052	\N	\N	2026-11-20 01:43:00+00	2026-11-20 01:13:00+00	2026-11-20 01:13:00+00	\N	\N	\N	\N
864bc4a0-0489-4587-bb03-a4c0df00188a	36a3370b-74a2-4118-98d0-325707c77da7	DC261122-M47Z	tour	68dc5ce0-825f-43b7-88e9-405bd2794018	\N	Phú Quốc – Grand World – Hòn Thơm	2026-11-22	\N	2	0	Hoàng Thị Mai	0988000105	mai.hoang@example.com	\N	completed	website	13980000	525c09cd-1237-4ee5-be86-ff97bdd597ab	\N	\N	2026-11-22 01:44:00+00	2026-11-22 01:14:00+00	2026-11-22 01:14:00+00	\N	\N	\N	\N
ed0f4e5e-5846-4e44-966d-e87ad74900f3	36a3370b-74a2-4118-98d0-325707c77da7	DC261123-MFP2	tour	4e84e74d-842f-4bb1-8699-061707e306dc	\N	Sa Pa – Chinh phục Fansipan	2026-11-23	\N	2	0	Võ Đức Thắng	0988000106	\N	Gọi lại sau 17h giúp mình	completed	website	7580000	1636d007-73c2-4fd8-b6a9-e75c624ca602	\N	\N	2026-11-23 01:45:00+00	2026-11-23 01:15:00+00	2026-11-23 01:15:00+00	\N	\N	\N	\N
64ffec11-e63f-4a5d-820b-122f813612e3	36a3370b-74a2-4118-98d0-325707c77da7	DC261123-M8V6	tour	beab0ab1-87bc-4899-99c9-d667df8f2f19	\N	Đà Lạt – Thành phố ngàn hoa	2026-11-23	\N	2	1	Đặng Ngọc Ánh	0988000107	ngocanh@example.com	Khách quen, ưu tiên chỗ yên tĩnh	completed	phone	9070000	fe9d3ffd-0336-40f1-8a81-cb7428c3a1fa	\N	\N	2026-11-23 01:46:00+00	2026-11-23 01:16:00+00	2026-11-23 01:16:00+00	\N	\N	\N	\N
631ad4d9-5ba8-4a86-a7af-e97fc985dced	36a3370b-74a2-4118-98d0-325707c77da7	DC261124-MJMR	tour	bfa1469f-1201-4510-bb42-3e7ef5352d9c	\N	Đà Nẵng – Hội An – Bà Nà Hills	2026-11-24	\N	2	0	Bùi Thanh Tùng	0988000108	\N	\N	completed	website	9180000	9c589863-970f-4e7d-b1ba-e88fd4ac7338	\N	\N	2026-11-24 01:47:00+00	2026-11-24 01:17:00+00	2026-11-24 01:17:00+00	\N	\N	\N	\N
b0c15e41-cdd2-4180-8790-11966dde6e48	36a3370b-74a2-4118-98d0-325707c77da7	DC261126-M8KD	tour	5e7e8aa0-f5e0-4754-a3c0-e02f3169e6ba	\N	Hạ Long – Ngủ đêm du thuyền 5 sao	2026-11-26	\N	2	0	Nguyễn Thu Hà	0988000101	thuha@example.com	\N	completed	website	5780000	9bccf752-9acf-433a-a414-6a3d55fc30af	\N	\N	2026-11-26 01:48:00+00	2026-11-26 01:18:00+00	2026-11-26 01:18:00+00	\N	\N	\N	\N
cc1cae1d-c82a-47f6-b674-a47bf8d9ece3	36a3370b-74a2-4118-98d0-325707c77da7	DC261127-M6W6	tour	57906658-ed9b-4b42-8640-aedb532eb68f	\N	Miền Tây – Cần Thơ – Chợ nổi Cái Răng	2026-11-27	\N	2	1	Trần Quốc Việt	0988000102	\N	Gọi lại sau 17h giúp mình	completed	phone	5070000	743d2c22-dd10-4080-aeda-b7dd147ffea5	\N	\N	2026-11-27 01:49:00+00	2026-11-27 01:19:00+00	2026-11-27 01:19:00+00	\N	\N	\N	\N
05b5d0c0-d4ac-4f0b-8145-15fa911822b4	36a3370b-74a2-4118-98d0-325707c77da7	DC261127-ML6D	tour	68dc5ce0-825f-43b7-88e9-405bd2794018	\N	Phú Quốc – Grand World – Hòn Thơm	2026-11-27	\N	2	0	Lê Minh Châu	0988000103	minhchau@example.com	Khách quen, ưu tiên chỗ yên tĩnh	cancelled	website	13980000	2cd71ad1-e57f-4310-8124-838358c9f27f	\N	\N	2026-11-27 01:50:00+00	2026-11-27 01:20:00+00	2026-11-27 01:20:00+00	\N	\N	\N	\N
509305b6-0ad8-4dd5-bc04-5380109f5715	36a3370b-74a2-4118-98d0-325707c77da7	DC261128-MDBP	tour	4e84e74d-842f-4bb1-8699-061707e306dc	\N	Sa Pa – Chinh phục Fansipan	2026-11-28	\N	2	0	Phạm Gia Bảo	0988000104	\N	\N	confirmed	website	7580000	dc0f7590-e193-4c0a-8395-6dd202427052	\N	\N	2026-11-28 01:51:00+00	2026-11-28 01:21:00+00	2026-11-28 01:21:00+00	\N	\N	\N	\N
878ad22b-b98b-49c7-8849-0a1bbcd74953	36a3370b-74a2-4118-98d0-325707c77da7	DC261129-MNF3	tour	beab0ab1-87bc-4899-99c9-d667df8f2f19	\N	Đà Lạt – Thành phố ngàn hoa	2026-11-29	\N	2	1	Hoàng Thị Mai	0988000105	mai.hoang@example.com	\N	confirmed	phone	9070000	525c09cd-1237-4ee5-be86-ff97bdd597ab	\N	\N	2026-11-29 01:52:00+00	2026-11-29 01:22:00+00	2026-11-29 01:22:00+00	\N	\N	\N	\N
32a9fd2f-aeef-49a0-ba15-f4978808e60b	36a3370b-74a2-4118-98d0-325707c77da7	DC261130-ML24	tour	bfa1469f-1201-4510-bb42-3e7ef5352d9c	\N	Đà Nẵng – Hội An – Bà Nà Hills	2026-11-30	\N	2	0	Võ Đức Thắng	0988000106	\N	Gọi lại sau 17h giúp mình	new	website	9180000	1636d007-73c2-4fd8-b6a9-e75c624ca602	\N	\N	\N	2026-11-30 01:23:00+00	2026-11-30 01:23:00+00	\N	\N	\N	\N
519a8eac-1838-44f0-adb5-7b514f389914	36a3370b-74a2-4118-98d0-325707c77da7	DC261130-MRLZ	tour	5e7e8aa0-f5e0-4754-a3c0-e02f3169e6ba	\N	Hạ Long – Ngủ đêm du thuyền 5 sao	2026-11-30	\N	2	0	Đặng Ngọc Ánh	0988000107	ngocanh@example.com	Khách quen, ưu tiên chỗ yên tĩnh	contacted	website	5780000	fe9d3ffd-0336-40f1-8a81-cb7428c3a1fa	\N	\N	2026-11-30 01:54:00+00	2026-11-30 01:24:00+00	2026-11-30 01:24:00+00	\N	\N	\N	\N
6fd5bad0-80bb-488a-9d6c-dd3a1be72fe5	36a3370b-74a2-4118-98d0-325707c77da7	DC261201-MJ52	tour	57906658-ed9b-4b42-8640-aedb532eb68f	5c9cbf88-4f34-49d6-a6ef-470b06be10d5	Miền Tây – Cần Thơ – Chợ nổi Cái Răng	2026-12-01	\N	2	1	Bùi Thanh Tùng	0988000108	\N	\N	new	phone	5070000	9c589863-970f-4e7d-b1ba-e88fd4ac7338	\N	\N	\N	2026-11-30 07:14:32.834+00	2026-11-30 07:14:32.834+00	\N	\N	\N	\N
64a5a6c3-7630-456f-a732-cd03a51b8da6	36a3370b-74a2-4118-98d0-325707c77da7	DC261202-M66V	tour	68dc5ce0-825f-43b7-88e9-405bd2794018	2621ac74-1968-46bf-b3f7-d827bc8229a7	Phú Quốc – Grand World – Hòn Thơm	2026-12-02	\N	2	0	Nguyễn Thu Hà	0988000101	thuha@example.com	\N	confirmed	website	13980000	9bccf752-9acf-433a-a414-6a3d55fc30af	\N	\N	2026-11-30 08:44:32.837+00	2026-11-30 08:14:32.837+00	2026-11-30 08:14:32.837+00	\N	\N	\N	\N
25d66063-25cb-468f-98d4-13aa9ca30555	36a3370b-74a2-4118-98d0-325707c77da7	DC261203-MHBH	tour	4e84e74d-842f-4bb1-8699-061707e306dc	952fb2d0-ce5e-44cf-817f-978a72cbca85	Sa Pa – Chinh phục Fansipan	2026-12-03	\N	2	0	Trần Quốc Việt	0988000102	\N	Gọi lại sau 17h giúp mình	confirmed	website	7580000	743d2c22-dd10-4080-aeda-b7dd147ffea5	\N	\N	2026-11-30 09:44:32.838+00	2026-11-30 09:14:32.838+00	2026-11-30 09:14:32.838+00	\N	\N	\N	\N
42d2cb96-d3a4-45ec-936a-73a83bc016ef	89315cd1-5f2c-4307-b1f5-721d003bce5d	DC261117-MR7M	service	\N	\N	Kê khai thuế trọn gói (DN nhỏ) · CV. Lê Thu Hà	2026-11-17	09:00	1	0	Nguyễn Thu Hà	0988000101	thuha@example.com	\N	completed	phone	1000000	07b89856-4c55-4023-ae36-dc0b478c506b	\N	\N	2026-11-17 01:40:00+00	2026-11-17 01:10:00+00	2026-11-17 01:10:00+00	644d9e84-326b-45f8-932c-2f3a4307e8ec	2026-11-17 02:00:00+00	2026-11-17 02:30:00+00	\N
ffdc3c66-5b69-43fc-ac96-6409ec3093b1	89315cd1-5f2c-4307-b1f5-721d003bce5d	DC261119-MSHE	service	\N	\N	Kế toán dịch vụ trọn gói · CV. Phạm Quốc Bảo	2026-11-19	11:00	1	0	Trần Quốc Việt	0988000102	\N	Gọi lại sau 17h giúp mình	completed	website	2500000	4a65a893-f776-424b-9f35-9b67ba0f112d	\N	\N	2026-11-19 01:41:00+00	2026-11-19 01:11:00+00	2026-11-19 01:11:00+00	e6b05508-5fe8-4afb-8db8-6b4f2f114673	2026-11-19 04:00:00+00	2026-11-19 04:30:00+00	\N
36be3fc4-868f-40f9-a9af-ca9180066817	89315cd1-5f2c-4307-b1f5-721d003bce5d	DC261119-MZR5	service	\N	\N	Thành lập doanh nghiệp · CV. Lê Thu Hà	2026-11-19	14:00	1	0	Lê Minh Châu	0988000103	minhchau@example.com	Khách quen, ưu tiên chỗ yên tĩnh	completed	website	1500000	feb098ec-6751-416b-b593-2eba57cfc807	\N	\N	2026-11-19 01:42:00+00	2026-11-19 01:12:00+00	2026-11-19 01:12:00+00	48775208-4a04-4c07-9ae3-6427300f14be	2026-11-19 07:00:00+00	2026-11-19 07:30:00+00	\N
7f360072-9dd4-47e7-b73e-b7537055f14e	89315cd1-5f2c-4307-b1f5-721d003bce5d	DC261120-MGVN	service	\N	\N	Quyết toán thuế TNDN cuối năm · CV. Phạm Quốc Bảo	2026-11-20	17:00	1	0	Phạm Gia Bảo	0988000104	\N	\N	cancelled	phone	3000000	b31ae069-4e08-4945-a8ea-21bf5be2b120	\N	\N	2026-11-20 01:43:00+00	2026-11-20 01:13:00+00	2026-11-20 01:13:00+00	f946d402-30b5-4b25-9256-8b70e54f0d34	2026-11-20 10:00:00+00	2026-11-20 11:00:00+00	\N
9b0b0c21-ff2d-4591-99f1-d3e90cd1dcd1	89315cd1-5f2c-4307-b1f5-721d003bce5d	DC261122-MWWK	service	\N	\N	Tư vấn miễn phí 30 phút · CV. Lê Thu Hà	2026-11-22	19:00	1	0	Hoàng Thị Mai	0988000105	mai.hoang@example.com	\N	completed	website	0	2b2f603d-4fc9-491e-8b39-1d114205047a	\N	\N	2026-11-22 01:44:00+00	2026-11-22 01:14:00+00	2026-11-22 01:14:00+00	25b5a382-ef55-4830-89a4-c02031ee0fab	2026-11-22 12:00:00+00	2026-11-22 12:30:00+00	\N
a8aacaba-185d-4240-a24c-fb87d1076767	89315cd1-5f2c-4307-b1f5-721d003bce5d	DC261123-MD88	service	\N	\N	Kê khai thuế trọn gói (DN nhỏ) · CV. Phạm Quốc Bảo	2026-11-23	09:00	1	0	Võ Đức Thắng	0988000106	\N	Gọi lại sau 17h giúp mình	completed	website	1000000	747212e0-7fbf-43fe-86e1-3ec34b412b7c	\N	\N	2026-11-23 01:45:00+00	2026-11-23 01:15:00+00	2026-11-23 01:15:00+00	644d9e84-326b-45f8-932c-2f3a4307e8ec	2026-11-23 02:00:00+00	2026-11-23 02:30:00+00	\N
9a7ce3f2-6905-4c17-a556-9e6becdacb65	89315cd1-5f2c-4307-b1f5-721d003bce5d	DC261123-MB5E	service	\N	\N	Kế toán dịch vụ trọn gói · CV. Lê Thu Hà	2026-11-23	11:00	1	0	Đặng Ngọc Ánh	0988000107	ngocanh@example.com	Khách quen, ưu tiên chỗ yên tĩnh	completed	phone	2500000	7b1fa80c-c206-4918-a117-2b0df4ba6961	\N	\N	2026-11-23 01:46:00+00	2026-11-23 01:16:00+00	2026-11-23 01:16:00+00	e6b05508-5fe8-4afb-8db8-6b4f2f114673	2026-11-23 04:00:00+00	2026-11-23 04:30:00+00	\N
24a44e40-19f7-4621-9095-2d73bd3a6eec	89315cd1-5f2c-4307-b1f5-721d003bce5d	DC261124-MPPS	service	\N	\N	Thành lập doanh nghiệp · CV. Phạm Quốc Bảo	2026-11-24	14:00	1	0	Bùi Thanh Tùng	0988000108	\N	\N	completed	website	1500000	f5706b5e-18f6-4909-9ef6-a88eeabaa65a	\N	\N	2026-11-24 01:47:00+00	2026-11-24 01:17:00+00	2026-11-24 01:17:00+00	48775208-4a04-4c07-9ae3-6427300f14be	2026-11-24 07:00:00+00	2026-11-24 07:30:00+00	\N
17fbd88d-fdff-4b4f-bf54-9eebfea15fc1	89315cd1-5f2c-4307-b1f5-721d003bce5d	DC261126-MJ5P	service	\N	\N	Quyết toán thuế TNDN cuối năm · CV. Lê Thu Hà	2026-11-26	17:00	1	0	Nguyễn Thu Hà	0988000101	thuha@example.com	\N	completed	website	3000000	07b89856-4c55-4023-ae36-dc0b478c506b	\N	\N	2026-11-26 01:48:00+00	2026-11-26 01:18:00+00	2026-11-26 01:18:00+00	f946d402-30b5-4b25-9256-8b70e54f0d34	2026-11-26 10:00:00+00	2026-11-26 11:00:00+00	\N
78617825-5332-4d24-b584-31c8d54bf7d7	89315cd1-5f2c-4307-b1f5-721d003bce5d	DC261127-MX49	service	\N	\N	Tư vấn miễn phí 30 phút · CV. Phạm Quốc Bảo	2026-11-27	19:00	1	0	Trần Quốc Việt	0988000102	\N	Gọi lại sau 17h giúp mình	completed	phone	0	4a65a893-f776-424b-9f35-9b67ba0f112d	\N	\N	2026-11-27 01:49:00+00	2026-11-27 01:19:00+00	2026-11-27 01:19:00+00	25b5a382-ef55-4830-89a4-c02031ee0fab	2026-11-27 12:00:00+00	2026-11-27 12:30:00+00	\N
9e53fd2b-246d-4564-8578-e949aa72c1b0	89315cd1-5f2c-4307-b1f5-721d003bce5d	DC261127-MEVL	service	\N	\N	Kê khai thuế trọn gói (DN nhỏ) · CV. Lê Thu Hà	2026-11-27	09:00	1	0	Lê Minh Châu	0988000103	minhchau@example.com	Khách quen, ưu tiên chỗ yên tĩnh	cancelled	website	1000000	feb098ec-6751-416b-b593-2eba57cfc807	\N	\N	2026-11-27 01:50:00+00	2026-11-27 01:20:00+00	2026-11-27 01:20:00+00	644d9e84-326b-45f8-932c-2f3a4307e8ec	2026-11-27 02:00:00+00	2026-11-27 02:30:00+00	\N
714789c9-5e4a-472b-97c7-6d9e98df12de	89315cd1-5f2c-4307-b1f5-721d003bce5d	DC261128-MQ97	service	\N	\N	Kế toán dịch vụ trọn gói · CV. Phạm Quốc Bảo	2026-11-28	11:00	1	0	Phạm Gia Bảo	0988000104	\N	\N	confirmed	website	2500000	b31ae069-4e08-4945-a8ea-21bf5be2b120	\N	\N	2026-11-28 01:51:00+00	2026-11-28 01:21:00+00	2026-11-28 01:21:00+00	e6b05508-5fe8-4afb-8db8-6b4f2f114673	2026-11-28 04:00:00+00	2026-11-28 04:30:00+00	\N
3968e108-fe33-480f-8b77-d562026c29a7	89315cd1-5f2c-4307-b1f5-721d003bce5d	DC261129-MUNA	service	\N	\N	Thành lập doanh nghiệp · CV. Lê Thu Hà	2026-11-29	14:00	1	0	Hoàng Thị Mai	0988000105	mai.hoang@example.com	\N	confirmed	phone	1500000	2b2f603d-4fc9-491e-8b39-1d114205047a	\N	\N	2026-11-29 01:52:00+00	2026-11-29 01:22:00+00	2026-11-29 01:22:00+00	48775208-4a04-4c07-9ae3-6427300f14be	2026-11-29 07:00:00+00	2026-11-29 07:30:00+00	\N
4881bfd7-9946-4064-b94e-86a088ba607a	89315cd1-5f2c-4307-b1f5-721d003bce5d	DC261130-M6LY	service	\N	\N	Quyết toán thuế TNDN cuối năm · CV. Phạm Quốc Bảo	2026-11-30	17:00	1	0	Võ Đức Thắng	0988000106	\N	Gọi lại sau 17h giúp mình	new	website	3000000	747212e0-7fbf-43fe-86e1-3ec34b412b7c	\N	\N	\N	2026-11-30 01:23:00+00	2026-11-30 01:23:00+00	f946d402-30b5-4b25-9256-8b70e54f0d34	2026-11-30 10:00:00+00	2026-11-30 11:00:00+00	\N
4a0caf36-41b4-4d40-a345-c8dca3af0144	89315cd1-5f2c-4307-b1f5-721d003bce5d	DC261130-MPEU	service	\N	\N	Tư vấn miễn phí 30 phút · CV. Lê Thu Hà	2026-11-30	19:00	1	0	Đặng Ngọc Ánh	0988000107	ngocanh@example.com	Khách quen, ưu tiên chỗ yên tĩnh	contacted	website	0	7b1fa80c-c206-4918-a117-2b0df4ba6961	\N	\N	2026-11-30 01:54:00+00	2026-11-30 01:24:00+00	2026-11-30 01:24:00+00	25b5a382-ef55-4830-89a4-c02031ee0fab	2026-11-30 12:00:00+00	2026-11-30 12:30:00+00	\N
e7cb8637-3902-4d33-b1a9-bbe42eb51e52	89315cd1-5f2c-4307-b1f5-721d003bce5d	DC261201-MCMU	service	\N	\N	Kê khai thuế trọn gói (DN nhỏ) · CV. Phạm Quốc Bảo	2026-12-01	10:00	1	0	Bùi Thanh Tùng	0988000108	\N	\N	new	phone	1000000	f5706b5e-18f6-4909-9ef6-a88eeabaa65a	\N	\N	\N	2026-11-30 07:14:32.976+00	2026-11-30 07:14:32.976+00	644d9e84-326b-45f8-932c-2f3a4307e8ec	2026-12-01 03:00:00+00	2026-12-01 03:30:00+00	\N
3a2ddc81-d3cd-45c7-a772-ef99964def91	89315cd1-5f2c-4307-b1f5-721d003bce5d	DC261202-MM77	service	\N	\N	Kế toán dịch vụ trọn gói · CV. Lê Thu Hà	2026-12-02	15:00	1	0	Nguyễn Thu Hà	0988000101	thuha@example.com	\N	confirmed	website	2500000	07b89856-4c55-4023-ae36-dc0b478c506b	\N	\N	2026-11-30 08:44:32.983+00	2026-11-30 08:14:32.983+00	2026-11-30 08:14:32.983+00	e6b05508-5fe8-4afb-8db8-6b4f2f114673	2026-12-02 08:00:00+00	2026-12-02 08:30:00+00	\N
e9646fd0-9434-440a-ae38-833e67eb77cf	89315cd1-5f2c-4307-b1f5-721d003bce5d	DC261203-M4XF	service	\N	\N	Thành lập doanh nghiệp · CV. Phạm Quốc Bảo	2026-12-03	19:00	1	0	Trần Quốc Việt	0988000102	\N	Gọi lại sau 17h giúp mình	confirmed	website	1500000	4a65a893-f776-424b-9f35-9b67ba0f112d	\N	\N	2026-11-30 09:44:32.987+00	2026-11-30 09:14:32.987+00	2026-11-30 09:14:32.987+00	48775208-4a04-4c07-9ae3-6427300f14be	2026-12-03 12:00:00+00	2026-12-03 12:30:00+00	\N
98d829be-3e9a-44da-b127-82e2cfa89d79	596ba8db-78c6-42b9-a0be-7d22d213afc4	DC261117-MD4Z	table	5ed77bff-939a-43e5-94ae-af96988e53a9	\N	Bàn B1	2026-11-17	09:00	2	0	Nguyễn Thu Hà	0988000101	thuha@example.com	\N	completed	phone	292000	c34d5341-3143-4ba6-9eb8-644265c2a8fb	\N	\N	2026-11-17 01:40:00+00	2026-11-17 01:10:00+00	2026-11-17 01:10:00+00	\N	2026-11-17 02:00:00+00	2026-11-17 03:30:00+00	\N
14302152-ecb3-4cd5-b5d0-992bfddac7c4	596ba8db-78c6-42b9-a0be-7d22d213afc4	DC261119-MC2S	table	2262c18d-c75b-452d-a842-ded339310eec	\N	Bàn B2	2026-11-19	11:00	3	0	Trần Quốc Việt	0988000102	\N	Gọi lại sau 17h giúp mình	completed	website	272000	0c58b36f-14e7-4d80-a36d-2873a8ebccdd	\N	\N	2026-11-19 01:41:00+00	2026-11-19 01:11:00+00	2026-11-19 01:11:00+00	\N	2026-11-19 04:00:00+00	2026-11-19 05:30:00+00	\N
79d4c2bb-1a83-4bc8-b6b7-59415824a4bd	596ba8db-78c6-42b9-a0be-7d22d213afc4	DC261119-MW4U	table	a45cc76e-4716-416c-bfd2-28a949652ae9	\N	Bàn B3	2026-11-19	14:00	4	0	Lê Minh Châu	0988000103	minhchau@example.com	Khách quen, ưu tiên chỗ yên tĩnh	completed	website	254000	702198af-0ea6-49c8-979b-a6288072ae04	\N	\N	2026-11-19 01:42:00+00	2026-11-19 01:12:00+00	2026-11-19 01:12:00+00	\N	2026-11-19 07:00:00+00	2026-11-19 08:30:00+00	\N
479af679-8b3a-44f5-a1c4-b3d099522e26	596ba8db-78c6-42b9-a0be-7d22d213afc4	DC261120-M37C	table	723d6362-4416-4686-af17-d5dea969dc4d	\N	Bàn B4	2026-11-20	17:00	5	0	Phạm Gia Bảo	0988000104	\N	\N	cancelled	phone	320000	ae4c21c1-9025-4ea2-ad2d-75620de89f19	\N	\N	2026-11-20 01:43:00+00	2026-11-20 01:13:00+00	2026-11-20 01:13:00+00	\N	2026-11-20 10:00:00+00	2026-11-20 11:30:00+00	\N
e9cec80b-a871-4c2a-89c0-fabe3064ff1b	596ba8db-78c6-42b9-a0be-7d22d213afc4	DC261122-M7G6	table	ef815eb2-9c9e-4a08-b649-37de38fa488e	\N	Bàn B5	2026-11-22	19:00	2	0	Hoàng Thị Mai	0988000105	mai.hoang@example.com	\N	completed	website	230000	e6119840-3b75-4a1a-8fc1-bf27ffc36eb0	\N	\N	2026-11-22 01:44:00+00	2026-11-22 01:14:00+00	2026-11-22 01:14:00+00	\N	2026-11-22 12:00:00+00	2026-11-22 13:30:00+00	\N
b67c2441-6b80-4875-8217-a3bd17cb6efe	596ba8db-78c6-42b9-a0be-7d22d213afc4	DC261123-MYRS	table	72ef6c2c-55e3-4b9f-83d3-afc08690bb81	\N	Bàn B6	2026-11-23	09:00	3	0	Võ Đức Thắng	0988000106	\N	Gọi lại sau 17h giúp mình	completed	website	274000	97b51bc2-329a-478a-825c-47e9aede0b97	\N	\N	2026-11-23 01:45:00+00	2026-11-23 01:15:00+00	2026-11-23 01:15:00+00	\N	2026-11-23 02:00:00+00	2026-11-23 03:30:00+00	\N
64f09c3e-67df-478e-accb-8584ee6226b6	596ba8db-78c6-42b9-a0be-7d22d213afc4	DC261123-MWTX	table	326ce253-6a1e-4373-ae6b-a9d48eda7af5	\N	Bàn V1	2026-11-23	11:00	4	0	Đặng Ngọc Ánh	0988000107	ngocanh@example.com	Khách quen, ưu tiên chỗ yên tĩnh	completed	phone	264000	238a77c0-fcec-4635-8bdc-db05135c2ab6	\N	\N	2026-11-23 01:46:00+00	2026-11-23 01:16:00+00	2026-11-23 01:16:00+00	\N	2026-11-23 04:00:00+00	2026-11-23 05:30:00+00	\N
c2a85fd8-bad7-47bb-a64d-9a9e34cabfd0	596ba8db-78c6-42b9-a0be-7d22d213afc4	DC261124-M83S	table	07cf092b-6f3c-4984-b044-2a4807ca7aac	\N	Bàn V2	2026-11-24	14:00	5	0	Bùi Thanh Tùng	0988000108	\N	\N	completed	website	242000	953194ce-5d8a-4918-90b1-ae6e8806a986	\N	\N	2026-11-24 01:47:00+00	2026-11-24 01:17:00+00	2026-11-24 01:17:00+00	\N	2026-11-24 07:00:00+00	2026-11-24 08:30:00+00	\N
3755a393-426e-4a38-8c4c-c7112d2b0619	596ba8db-78c6-42b9-a0be-7d22d213afc4	DC261126-M6RK	table	f29001bb-a375-4b70-adc4-d3b14489ba2d	\N	Bàn V3	2026-11-26	17:00	2	0	Nguyễn Thu Hà	0988000101	thuha@example.com	\N	completed	website	282000	c34d5341-3143-4ba6-9eb8-644265c2a8fb	\N	\N	2026-11-26 01:48:00+00	2026-11-26 01:18:00+00	2026-11-26 01:18:00+00	\N	2026-11-26 10:00:00+00	2026-11-26 11:30:00+00	\N
a50fe2d1-ad58-45c7-a3a3-5c720161a405	596ba8db-78c6-42b9-a0be-7d22d213afc4	DC261127-MCM2	table	5ed77bff-939a-43e5-94ae-af96988e53a9	\N	Bàn B1	2026-11-27	19:00	3	0	Trần Quốc Việt	0988000102	\N	Gọi lại sau 17h giúp mình	completed	phone	292000	0c58b36f-14e7-4d80-a36d-2873a8ebccdd	\N	\N	2026-11-27 01:49:00+00	2026-11-27 01:19:00+00	2026-11-27 01:19:00+00	\N	2026-11-27 12:00:00+00	2026-11-27 13:30:00+00	\N
0dc8bf1a-9d78-4792-a0b1-65ed13445720	596ba8db-78c6-42b9-a0be-7d22d213afc4	DC261127-MXMS	table	2262c18d-c75b-452d-a842-ded339310eec	\N	Bàn B2	2026-11-27	09:00	4	0	Lê Minh Châu	0988000103	minhchau@example.com	Khách quen, ưu tiên chỗ yên tĩnh	cancelled	website	272000	702198af-0ea6-49c8-979b-a6288072ae04	\N	\N	2026-11-27 01:50:00+00	2026-11-27 01:20:00+00	2026-11-27 01:20:00+00	\N	2026-11-27 02:00:00+00	2026-11-27 03:30:00+00	\N
4fdc9c33-3b62-4793-8a1c-64537a14e72d	596ba8db-78c6-42b9-a0be-7d22d213afc4	DC261128-MW9N	table	a45cc76e-4716-416c-bfd2-28a949652ae9	\N	Bàn B3	2026-11-28	11:00	5	0	Phạm Gia Bảo	0988000104	\N	\N	confirmed	website	254000	ae4c21c1-9025-4ea2-ad2d-75620de89f19	\N	\N	2026-11-28 01:51:00+00	2026-11-28 01:21:00+00	2026-11-28 01:21:00+00	\N	2026-11-28 04:00:00+00	2026-11-28 05:30:00+00	\N
ac326b3c-6630-4ce8-8de4-f57410bf198b	596ba8db-78c6-42b9-a0be-7d22d213afc4	DC261129-M74T	table	723d6362-4416-4686-af17-d5dea969dc4d	\N	Bàn B4	2026-11-29	14:00	2	0	Hoàng Thị Mai	0988000105	mai.hoang@example.com	\N	confirmed	phone	320000	e6119840-3b75-4a1a-8fc1-bf27ffc36eb0	\N	\N	2026-11-29 01:52:00+00	2026-11-29 01:22:00+00	2026-11-29 01:22:00+00	\N	2026-11-29 07:00:00+00	2026-11-29 08:30:00+00	\N
c6008693-2056-4dd4-aa2c-121234970535	596ba8db-78c6-42b9-a0be-7d22d213afc4	DC261130-MF87	table	ef815eb2-9c9e-4a08-b649-37de38fa488e	\N	Bàn B5	2026-11-30	17:00	3	0	Võ Đức Thắng	0988000106	\N	Gọi lại sau 17h giúp mình	new	website	230000	97b51bc2-329a-478a-825c-47e9aede0b97	\N	\N	\N	2026-11-30 01:23:00+00	2026-11-30 01:23:00+00	\N	2026-11-30 10:00:00+00	2026-11-30 11:30:00+00	\N
05a9de93-02be-492a-a70f-ccdf3e91adef	596ba8db-78c6-42b9-a0be-7d22d213afc4	DC261130-MQDM	table	72ef6c2c-55e3-4b9f-83d3-afc08690bb81	\N	Bàn B6	2026-11-30	19:00	4	0	Đặng Ngọc Ánh	0988000107	ngocanh@example.com	Khách quen, ưu tiên chỗ yên tĩnh	contacted	website	274000	238a77c0-fcec-4635-8bdc-db05135c2ab6	\N	\N	2026-11-30 01:54:00+00	2026-11-30 01:24:00+00	2026-11-30 01:24:00+00	\N	2026-11-30 12:00:00+00	2026-11-30 13:30:00+00	\N
bb87f21f-75ab-4c43-9851-b4a46c99c43e	596ba8db-78c6-42b9-a0be-7d22d213afc4	DC261201-MN4U	table	326ce253-6a1e-4373-ae6b-a9d48eda7af5	\N	Bàn V1	2026-12-01	10:00	5	0	Bùi Thanh Tùng	0988000108	\N	\N	new	phone	264000	953194ce-5d8a-4918-90b1-ae6e8806a986	\N	\N	\N	2026-11-30 07:14:33.136+00	2026-11-30 07:14:33.136+00	\N	2026-12-01 03:00:00+00	2026-12-01 04:30:00+00	\N
1f353de2-9e40-470c-86e5-856f8b803278	596ba8db-78c6-42b9-a0be-7d22d213afc4	DC261202-MXWW	table	07cf092b-6f3c-4984-b044-2a4807ca7aac	\N	Bàn V2	2026-12-02	15:00	2	0	Nguyễn Thu Hà	0988000101	thuha@example.com	\N	confirmed	website	242000	c34d5341-3143-4ba6-9eb8-644265c2a8fb	\N	\N	2026-11-30 08:44:33.14+00	2026-11-30 08:14:33.14+00	2026-11-30 08:14:33.14+00	\N	2026-12-02 08:00:00+00	2026-12-02 09:30:00+00	\N
fca54f6e-aae1-4aba-926d-4889ee12bec3	596ba8db-78c6-42b9-a0be-7d22d213afc4	DC261203-MN27	table	f29001bb-a375-4b70-adc4-d3b14489ba2d	\N	Bàn V3	2026-12-03	19:00	3	0	Trần Quốc Việt	0988000102	\N	Gọi lại sau 17h giúp mình	confirmed	website	282000	0c58b36f-14e7-4d80-a36d-2873a8ebccdd	\N	\N	2026-11-30 09:44:33.144+00	2026-11-30 09:14:33.144+00	2026-11-30 09:14:33.144+00	\N	2026-12-03 12:00:00+00	2026-12-03 13:30:00+00	\N
462af9e9-8bea-4f20-9ebf-880d4856696f	fe13d339-0afb-4987-9a07-12d518361de7	DC261117-MPW7	room	\N	\N	Standard · Phòng 101	2026-11-17	14:00	2	0	Nguyễn Thu Hà	0988000101	thuha@example.com	\N	completed	phone	650000	22a58783-e61a-43b0-a11e-85b337cdacb5	\N	\N	2026-11-17 01:40:00+00	2026-11-17 01:10:00+00	2026-11-17 01:10:00+00	19aee4e0-eb96-493d-b1af-776643157133	2026-11-17 07:00:00+00	2026-11-18 05:00:00+00	\N
a593f98d-1a14-4589-b148-efae291ad7c9	fe13d339-0afb-4987-9a07-12d518361de7	DC261119-M4K8	room	\N	\N	Deluxe hướng biển · Phòng 202	2026-11-19	14:00	2	0	Trần Quốc Việt	0988000102	\N	Gọi lại sau 17h giúp mình	completed	website	2300000	792ac903-bb4a-4b6a-9324-b21d6d390dfd	\N	\N	2026-11-19 01:41:00+00	2026-11-19 01:11:00+00	2026-11-19 01:11:00+00	935025b0-5894-4348-addd-b223164fe1e5	2026-11-19 07:00:00+00	2026-11-21 05:00:00+00	\N
878c73ce-e0fa-48da-a33d-ffa94ee571f0	fe13d339-0afb-4987-9a07-12d518361de7	DC261119-MNTD	room	\N	\N	Family · Phòng 301	2026-11-19	14:00	2	0	Lê Minh Châu	0988000103	minhchau@example.com	Khách quen, ưu tiên chỗ yên tĩnh	completed	website	1550000	d83bd61c-1c60-4c33-9a39-d782ffd5a524	\N	\N	2026-11-19 01:42:00+00	2026-11-19 01:12:00+00	2026-11-19 01:12:00+00	8ca78eba-bcc7-404b-a968-61c3fd55fbd5	2026-11-19 07:00:00+00	2026-11-20 05:00:00+00	\N
6c723635-178e-4046-b29a-dd8911d41974	fe13d339-0afb-4987-9a07-12d518361de7	DC261120-M7H9	room	\N	\N	Standard · Phòng 101	2026-11-20	14:00	2	0	Phạm Gia Bảo	0988000104	\N	\N	cancelled	phone	1300000	2edd8f7e-9b45-4990-950d-e3ffcef1b520	\N	\N	2026-11-20 01:43:00+00	2026-11-20 01:13:00+00	2026-11-20 01:13:00+00	19aee4e0-eb96-493d-b1af-776643157133	2026-11-20 07:00:00+00	2026-11-22 05:00:00+00	\N
10e11073-4608-49f8-ac64-b060cadca594	fe13d339-0afb-4987-9a07-12d518361de7	DC261122-MHZB	room	\N	\N	Deluxe hướng biển · Phòng 202	2026-11-22	14:00	2	0	Hoàng Thị Mai	0988000105	mai.hoang@example.com	\N	completed	website	1150000	35b0d41b-10c2-48a8-8c49-f6e09e98156c	\N	\N	2026-11-22 01:44:00+00	2026-11-22 01:14:00+00	2026-11-22 01:14:00+00	935025b0-5894-4348-addd-b223164fe1e5	2026-11-22 07:00:00+00	2026-11-23 05:00:00+00	\N
2df6f854-7d07-4069-adb4-fb9814831780	fe13d339-0afb-4987-9a07-12d518361de7	DC261123-MJNW	room	\N	\N	Family · Phòng 302	2026-11-23	14:00	2	0	Võ Đức Thắng	0988000106	\N	Gọi lại sau 17h giúp mình	completed	website	3100000	ceba4917-fb13-4a69-bd65-b3f258a0dd98	\N	\N	2026-11-23 01:45:00+00	2026-11-23 01:15:00+00	2026-11-23 01:15:00+00	8ca78eba-bcc7-404b-a968-61c3fd55fbd5	2026-11-23 07:00:00+00	2026-11-25 05:00:00+00	\N
2f2f6936-ba7f-4915-926d-0f2fb8ae52ec	fe13d339-0afb-4987-9a07-12d518361de7	DC261123-MVB5	room	\N	\N	Standard · Phòng 101	2026-11-23	14:00	2	0	Đặng Ngọc Ánh	0988000107	ngocanh@example.com	Khách quen, ưu tiên chỗ yên tĩnh	completed	phone	650000	ee7f1ec1-9e5c-405b-ab6b-18f36783c949	\N	\N	2026-11-23 01:46:00+00	2026-11-23 01:16:00+00	2026-11-23 01:16:00+00	19aee4e0-eb96-493d-b1af-776643157133	2026-11-23 07:00:00+00	2026-11-24 05:00:00+00	\N
8d90892d-2388-4eaf-8c05-1e82380a446e	fe13d339-0afb-4987-9a07-12d518361de7	DC261124-MB36	room	\N	\N	Deluxe hướng biển · Phòng 202	2026-11-24	14:00	2	0	Bùi Thanh Tùng	0988000108	\N	\N	completed	website	2300000	2657cfeb-0a3d-4e7f-a220-948aff44d7cb	\N	\N	2026-11-24 01:47:00+00	2026-11-24 01:17:00+00	2026-11-24 01:17:00+00	935025b0-5894-4348-addd-b223164fe1e5	2026-11-24 07:00:00+00	2026-11-26 05:00:00+00	\N
9d667ed3-bce9-472e-91c9-cd7aeddb6e22	fe13d339-0afb-4987-9a07-12d518361de7	DC261126-MZ8X	room	\N	\N	Family · Phòng 301	2026-11-26	14:00	2	0	Nguyễn Thu Hà	0988000101	thuha@example.com	\N	completed	website	1550000	22a58783-e61a-43b0-a11e-85b337cdacb5	\N	\N	2026-11-26 01:48:00+00	2026-11-26 01:18:00+00	2026-11-26 01:18:00+00	8ca78eba-bcc7-404b-a968-61c3fd55fbd5	2026-11-26 07:00:00+00	2026-11-27 05:00:00+00	\N
990f8165-f786-4f80-8408-d69b442d4a01	fe13d339-0afb-4987-9a07-12d518361de7	DC261127-MPNC	room	\N	\N	Standard · Phòng 101	2026-11-27	14:00	2	0	Trần Quốc Việt	0988000102	\N	Gọi lại sau 17h giúp mình	completed	phone	1300000	792ac903-bb4a-4b6a-9324-b21d6d390dfd	\N	\N	2026-11-27 01:49:00+00	2026-11-27 01:19:00+00	2026-11-27 01:19:00+00	19aee4e0-eb96-493d-b1af-776643157133	2026-11-27 07:00:00+00	2026-11-29 05:00:00+00	\N
62bb8ffc-7bb0-4b07-ab3a-366509669b06	fe13d339-0afb-4987-9a07-12d518361de7	DC261127-MRF6	room	\N	\N	Deluxe hướng biển · Phòng 202	2026-11-27	14:00	2	0	Lê Minh Châu	0988000103	minhchau@example.com	Khách quen, ưu tiên chỗ yên tĩnh	cancelled	website	1150000	d83bd61c-1c60-4c33-9a39-d782ffd5a524	\N	\N	2026-11-27 01:50:00+00	2026-11-27 01:20:00+00	2026-11-27 01:20:00+00	935025b0-5894-4348-addd-b223164fe1e5	2026-11-27 07:00:00+00	2026-11-28 05:00:00+00	\N
f478200b-0630-45f4-a622-342d536ab93e	fe13d339-0afb-4987-9a07-12d518361de7	DC261128-MQBD	room	\N	\N	Family · Phòng 302	2026-11-28	14:00	2	0	Phạm Gia Bảo	0988000104	\N	\N	confirmed	website	3100000	2edd8f7e-9b45-4990-950d-e3ffcef1b520	\N	\N	2026-11-28 01:51:00+00	2026-11-28 01:21:00+00	2026-11-28 01:21:00+00	8ca78eba-bcc7-404b-a968-61c3fd55fbd5	2026-11-28 07:00:00+00	2026-11-30 05:00:00+00	\N
e169f81c-6ef4-4494-8fca-194acbafd03d	fe13d339-0afb-4987-9a07-12d518361de7	DC261129-MKAQ	room	\N	\N	Standard · Phòng 101	2026-11-29	14:00	2	0	Hoàng Thị Mai	0988000105	mai.hoang@example.com	\N	confirmed	phone	650000	35b0d41b-10c2-48a8-8c49-f6e09e98156c	\N	\N	2026-11-29 01:52:00+00	2026-11-29 01:22:00+00	2026-11-29 01:22:00+00	19aee4e0-eb96-493d-b1af-776643157133	2026-11-29 07:00:00+00	2026-11-30 05:00:00+00	\N
fea7fead-81a7-4ba8-b5bf-d642ee6c45bd	fe13d339-0afb-4987-9a07-12d518361de7	DC261130-MT7N	room	\N	\N	Deluxe hướng biển · Phòng 202	2026-11-30	14:00	2	0	Võ Đức Thắng	0988000106	\N	Gọi lại sau 17h giúp mình	new	website	2300000	ceba4917-fb13-4a69-bd65-b3f258a0dd98	\N	\N	\N	2026-11-30 01:23:00+00	2026-11-30 01:23:00+00	935025b0-5894-4348-addd-b223164fe1e5	2026-11-30 07:00:00+00	2026-12-02 05:00:00+00	\N
c3218720-a5ae-4149-b3da-28ff0c06a4ba	fe13d339-0afb-4987-9a07-12d518361de7	DC261130-MNBY	room	\N	\N	Family · Phòng 301	2026-11-30	14:00	2	0	Đặng Ngọc Ánh	0988000107	ngocanh@example.com	Khách quen, ưu tiên chỗ yên tĩnh	contacted	website	1550000	ee7f1ec1-9e5c-405b-ab6b-18f36783c949	\N	\N	2026-11-30 01:54:00+00	2026-11-30 01:24:00+00	2026-11-30 01:24:00+00	8ca78eba-bcc7-404b-a968-61c3fd55fbd5	2026-11-30 07:00:00+00	2026-12-01 05:00:00+00	\N
13df2dcd-ed22-4580-8d98-2a848a216d22	fe13d339-0afb-4987-9a07-12d518361de7	DC261201-M2XG	room	\N	\N	Standard · Phòng 101	2026-12-01	14:00	2	0	Bùi Thanh Tùng	0988000108	\N	\N	new	phone	1300000	2657cfeb-0a3d-4e7f-a220-948aff44d7cb	\N	\N	\N	2026-11-30 07:14:33.271+00	2026-11-30 07:14:33.271+00	19aee4e0-eb96-493d-b1af-776643157133	2026-12-01 07:00:00+00	2026-12-03 05:00:00+00	\N
b862cb87-1911-43b8-bd51-76474a1b4def	fe13d339-0afb-4987-9a07-12d518361de7	DC261202-MJHS	room	\N	\N	Deluxe hướng biển · Phòng 202	2026-12-02	14:00	2	0	Nguyễn Thu Hà	0988000101	thuha@example.com	\N	confirmed	website	1150000	22a58783-e61a-43b0-a11e-85b337cdacb5	\N	\N	2026-11-30 08:44:33.274+00	2026-11-30 08:14:33.274+00	2026-11-30 08:14:33.274+00	935025b0-5894-4348-addd-b223164fe1e5	2026-12-02 07:00:00+00	2026-12-03 05:00:00+00	\N
aa3e9253-ae5b-4085-9004-1b958e1def7f	fe13d339-0afb-4987-9a07-12d518361de7	DC261203-MW73	room	\N	\N	Family · Phòng 302	2026-12-03	14:00	2	0	Trần Quốc Việt	0988000102	\N	Gọi lại sau 17h giúp mình	confirmed	website	3100000	792ac903-bb4a-4b6a-9324-b21d6d390dfd	\N	\N	2026-11-30 09:44:33.279+00	2026-11-30 09:14:33.279+00	2026-11-30 09:14:33.279+00	8ca78eba-bcc7-404b-a968-61c3fd55fbd5	2026-12-03 07:00:00+00	2026-12-05 05:00:00+00	\N
d3c0cc5c-1f36-4f7e-b2cf-7a77b6f14285	f9a24496-bdb5-4615-a045-0d0b4e35b36a	DC261117-ME38	table	d55c7880-8019-4a1e-945f-d74dbd6bb533	\N	Bàn T1	2026-11-17	09:00	2	0	Nguyễn Thu Hà	0988000101	thuha@example.com	\N	completed	phone	1660000	5e3f9385-dcd3-4a25-b90d-5ca63614483e	\N	\N	2026-11-17 01:40:00+00	2026-11-17 01:10:00+00	2026-11-17 01:10:00+00	\N	2026-11-17 02:00:00+00	2026-11-17 04:00:00+00	[{"qty": 1, "name": "Gỏi cuốn tôm thịt", "price": 65000, "itemId": "2974831e-3ef3-4924-8c06-670cb830d3ed"}, {"qty": 2, "name": "Gà nướng mật ong", "price": 199000, "itemId": "f843d4c8-048f-4fbc-b6f3-5d048db6fb77"}]
893b3d81-ac8c-4d37-bc8f-3b0cc5254b50	f9a24496-bdb5-4615-a045-0d0b4e35b36a	DC261119-M752	table	60c183bd-380b-43be-a4c7-68d26b8509e0	\N	Bàn T2	2026-11-19	11:00	3	0	Trần Quốc Việt	0988000102	\N	Gọi lại sau 17h giúp mình	completed	website	880000	f4110faa-5172-46e0-834e-88ad8dabe061	\N	\N	2026-11-19 01:41:00+00	2026-11-19 01:11:00+00	2026-11-19 01:11:00+00	\N	2026-11-19 04:00:00+00	2026-11-19 06:00:00+00	[{"qty": 2, "name": "Chả giò hải sản", "price": 89000, "itemId": "16da2258-40af-4f2d-939a-b063aee52889"}, {"qty": 1, "name": "Bò lúc lắc", "price": 219000, "itemId": "20627de8-a680-4dca-8bd4-54601a913643"}]
c3ef87dd-38c9-4aa7-958f-42d614431801	f9a24496-bdb5-4615-a045-0d0b4e35b36a	DC261119-MZXV	table	6901f86e-1956-4e0c-bab9-af4def61f84b	\N	Bàn T3	2026-11-19	14:00	4	0	Lê Minh Châu	0988000103	minhchau@example.com	Khách quen, ưu tiên chỗ yên tĩnh	completed	website	944000	8323e6ac-f547-4aa9-af28-3beb643bcc98	\N	\N	2026-11-19 01:42:00+00	2026-11-19 01:12:00+00	2026-11-19 01:12:00+00	\N	2026-11-19 07:00:00+00	2026-11-19 09:00:00+00	[{"qty": 1, "name": "Cá kho tộ", "price": 149000, "itemId": "cd40db80-aac9-4c95-8721-22b70bd4d41d"}, {"qty": 2, "name": "Lẩu thái hải sản", "price": 399000, "itemId": "0c5bc4c6-9b62-447b-a629-ec7b93c077b6"}]
7f79ddee-0296-46dd-9638-93f6e29fbea7	f9a24496-bdb5-4615-a045-0d0b4e35b36a	DC261120-M2XH	table	3c14ac02-3142-4ec4-b4e9-888eb1d522af	\N	Bàn T4	2026-11-20	17:00	5	0	Phạm Gia Bảo	0988000104	\N	\N	cancelled	phone	484000	6af9dd2a-d8be-43f7-9587-c4c7e22b623a	\N	\N	2026-11-20 01:43:00+00	2026-11-20 01:13:00+00	2026-11-20 01:13:00+00	\N	2026-11-20 10:00:00+00	2026-11-20 12:00:00+00	[{"qty": 2, "name": "Gà nướng mật ong", "price": 199000, "itemId": "f843d4c8-048f-4fbc-b6f3-5d048db6fb77"}, {"qty": 1, "name": "Chè khúc bạch", "price": 45000, "itemId": "5882f652-65c8-49b7-8351-2fcb6dd48cce"}]
8f7a67e0-eb11-4e85-8a3f-bc027b1fb6d8	f9a24496-bdb5-4615-a045-0d0b4e35b36a	DC261122-MWL6	table	829c7862-c545-42c5-b313-e95f225651ed	\N	Bàn T5	2026-11-22	19:00	2	0	Hoàng Thị Mai	0988000105	mai.hoang@example.com	\N	completed	website	674000	254899cc-010f-4728-a5a4-79d39e612d1f	\N	\N	2026-11-22 01:44:00+00	2026-11-22 01:14:00+00	2026-11-22 01:14:00+00	\N	2026-11-22 12:00:00+00	2026-11-22 14:00:00+00	[{"qty": 1, "name": "Bò lúc lắc", "price": 219000, "itemId": "20627de8-a680-4dca-8bd4-54601a913643"}, {"qty": 2, "name": "Nước ép cam", "price": 49000, "itemId": "55a75953-7a85-41a9-967b-0423a60fc345"}]
c8a4b838-b2f3-4363-9b95-afffda103653	78d93078-c24e-4897-b9ca-7100e591121b	DC261119-MB6U	service	\N	\N	Bấm huyệt chân · KTV Minh	2026-11-19	14:00	1	0	Lê Minh Châu	0988000103	minhchau@example.com	Khách quen, ưu tiên chỗ yên tĩnh	completed	website	200000	03a13fda-846c-49cb-9fb6-611597f3153b	\N	\N	2026-11-19 01:42:00+00	2026-11-19 01:12:00+00	2026-11-19 01:12:00+00	9f780627-c385-47ef-9ac6-1ff511b39e5b	2026-11-19 07:00:00+00	2026-11-19 08:00:00+00	\N
ac190a85-0a89-4e2f-bd79-ac64e5f01861	f9a24496-bdb5-4615-a045-0d0b4e35b36a	DC261123-MMBG	table	03d28fe7-c069-4f5b-82b9-6eb0c3cbe923	\N	Bàn T6	2026-11-23	09:00	3	0	Võ Đức Thắng	0988000106	\N	Gọi lại sau 17h giúp mình	completed	website	1560000	e4098cf2-1d50-4c56-a72b-97d4863f6111	\N	\N	2026-11-23 01:45:00+00	2026-11-23 01:15:00+00	2026-11-23 01:15:00+00	\N	2026-11-23 02:00:00+00	2026-11-23 04:00:00+00	[{"qty": 2, "name": "Lẩu thái hải sản", "price": 399000, "itemId": "0c5bc4c6-9b62-447b-a629-ec7b93c077b6"}, {"qty": 1, "name": "Gỏi cuốn tôm thịt", "price": 65000, "itemId": "2974831e-3ef3-4924-8c06-670cb830d3ed"}]
e4226307-aa7d-40e1-8be3-63a76aec2f69	f9a24496-bdb5-4615-a045-0d0b4e35b36a	DC261123-MZGH	table	7a46e5e9-3ed8-43df-98fc-8437ecdf0809	\N	Bàn VIP1	2026-11-23	11:00	4	0	Đặng Ngọc Ánh	0988000107	ngocanh@example.com	Khách quen, ưu tiên chỗ yên tĩnh	completed	phone	820000	27b74a9c-e28c-4b82-8c8c-614d77ace503	\N	\N	2026-11-23 01:46:00+00	2026-11-23 01:16:00+00	2026-11-23 01:16:00+00	\N	2026-11-23 04:00:00+00	2026-11-23 06:00:00+00	[{"qty": 1, "name": "Chè khúc bạch", "price": 45000, "itemId": "5882f652-65c8-49b7-8351-2fcb6dd48cce"}, {"qty": 2, "name": "Chả giò hải sản", "price": 89000, "itemId": "16da2258-40af-4f2d-939a-b063aee52889"}]
1f29333a-f86b-49f4-87c2-b5db5ed57009	f9a24496-bdb5-4615-a045-0d0b4e35b36a	DC261124-MJAV	table	a55e2c39-45e6-4292-9bb3-b1eb54a1e6ea	\N	Bàn VIP2	2026-11-24	14:00	5	0	Bùi Thanh Tùng	0988000108	\N	\N	completed	website	764000	b08d7df9-d36e-4e92-8d74-9537af58a3c7	\N	\N	2026-11-24 01:47:00+00	2026-11-24 01:17:00+00	2026-11-24 01:17:00+00	\N	2026-11-24 07:00:00+00	2026-11-24 09:00:00+00	[{"qty": 2, "name": "Nước ép cam", "price": 49000, "itemId": "55a75953-7a85-41a9-967b-0423a60fc345"}, {"qty": 1, "name": "Cá kho tộ", "price": 149000, "itemId": "cd40db80-aac9-4c95-8721-22b70bd4d41d"}]
000809bf-b415-4bb6-86ca-3997bd9abda2	f9a24496-bdb5-4615-a045-0d0b4e35b36a	DC261126-MQ6J	table	d55c7880-8019-4a1e-945f-d74dbd6bb533	\N	Bàn T1	2026-11-26	17:00	2	0	Nguyễn Thu Hà	0988000101	thuha@example.com	\N	completed	website	1192000	5e3f9385-dcd3-4a25-b90d-5ca63614483e	\N	\N	2026-11-26 01:48:00+00	2026-11-26 01:18:00+00	2026-11-26 01:18:00+00	\N	2026-11-26 10:00:00+00	2026-11-26 12:00:00+00	[{"qty": 1, "name": "Gỏi cuốn tôm thịt", "price": 65000, "itemId": "2974831e-3ef3-4924-8c06-670cb830d3ed"}, {"qty": 2, "name": "Gà nướng mật ong", "price": 199000, "itemId": "f843d4c8-048f-4fbc-b6f3-5d048db6fb77"}]
36ebd497-e9b6-4131-a186-c70ff492df57	f9a24496-bdb5-4615-a045-0d0b4e35b36a	DC261127-MFCT	table	60c183bd-380b-43be-a4c7-68d26b8509e0	\N	Bàn T2	2026-11-27	19:00	3	0	Trần Quốc Việt	0988000102	\N	Gọi lại sau 17h giúp mình	completed	phone	662000	f4110faa-5172-46e0-834e-88ad8dabe061	\N	\N	2026-11-27 01:49:00+00	2026-11-27 01:19:00+00	2026-11-27 01:19:00+00	\N	2026-11-27 12:00:00+00	2026-11-27 14:00:00+00	[{"qty": 2, "name": "Chả giò hải sản", "price": 89000, "itemId": "16da2258-40af-4f2d-939a-b063aee52889"}, {"qty": 1, "name": "Bò lúc lắc", "price": 219000, "itemId": "20627de8-a680-4dca-8bd4-54601a913643"}]
c3494638-e931-4b4b-bc57-9d3543e839c3	f9a24496-bdb5-4615-a045-0d0b4e35b36a	DC261127-MBJV	table	6901f86e-1956-4e0c-bab9-af4def61f84b	\N	Bàn T3	2026-11-27	09:00	4	0	Lê Minh Châu	0988000103	minhchau@example.com	Khách quen, ưu tiên chỗ yên tĩnh	cancelled	website	1544000	8323e6ac-f547-4aa9-af28-3beb643bcc98	\N	\N	2026-11-27 01:50:00+00	2026-11-27 01:20:00+00	2026-11-27 01:20:00+00	\N	2026-11-27 02:00:00+00	2026-11-27 04:00:00+00	[{"qty": 1, "name": "Cá kho tộ", "price": 149000, "itemId": "cd40db80-aac9-4c95-8721-22b70bd4d41d"}, {"qty": 2, "name": "Lẩu thái hải sản", "price": 399000, "itemId": "0c5bc4c6-9b62-447b-a629-ec7b93c077b6"}]
7ab80d86-5d0c-48a8-a400-ed5046c9b410	f9a24496-bdb5-4615-a045-0d0b4e35b36a	DC261128-M62S	table	3c14ac02-3142-4ec4-b4e9-888eb1d522af	\N	Bàn T4	2026-11-28	11:00	5	0	Phạm Gia Bảo	0988000104	\N	\N	confirmed	website	772000	6af9dd2a-d8be-43f7-9587-c4c7e22b623a	\N	\N	2026-11-28 01:51:00+00	2026-11-28 01:21:00+00	2026-11-28 01:21:00+00	\N	2026-11-28 04:00:00+00	2026-11-28 06:00:00+00	[{"qty": 2, "name": "Gà nướng mật ong", "price": 199000, "itemId": "f843d4c8-048f-4fbc-b6f3-5d048db6fb77"}, {"qty": 1, "name": "Chè khúc bạch", "price": 45000, "itemId": "5882f652-65c8-49b7-8351-2fcb6dd48cce"}]
3a9a827b-08e1-4862-b4ed-b2349fd220cd	f9a24496-bdb5-4615-a045-0d0b4e35b36a	DC261129-MC4D	table	829c7862-c545-42c5-b313-e95f225651ed	\N	Bàn T5	2026-11-29	14:00	2	0	Hoàng Thị Mai	0988000105	mai.hoang@example.com	\N	confirmed	phone	584000	254899cc-010f-4728-a5a4-79d39e612d1f	\N	\N	2026-11-29 01:52:00+00	2026-11-29 01:22:00+00	2026-11-29 01:22:00+00	\N	2026-11-29 07:00:00+00	2026-11-29 09:00:00+00	[{"qty": 1, "name": "Bò lúc lắc", "price": 219000, "itemId": "20627de8-a680-4dca-8bd4-54601a913643"}, {"qty": 2, "name": "Nước ép cam", "price": 49000, "itemId": "55a75953-7a85-41a9-967b-0423a60fc345"}]
40fcf2c5-a8d2-4b21-976b-b16871a98ac1	f9a24496-bdb5-4615-a045-0d0b4e35b36a	DC261130-M5VU	table	03d28fe7-c069-4f5b-82b9-6eb0c3cbe923	\N	Bàn T6	2026-11-30	17:00	3	0	Võ Đức Thắng	0988000106	\N	Gọi lại sau 17h giúp mình	new	website	1142000	e4098cf2-1d50-4c56-a72b-97d4863f6111	\N	\N	\N	2026-11-30 01:23:00+00	2026-11-30 01:23:00+00	\N	2026-11-30 10:00:00+00	2026-11-30 12:00:00+00	[{"qty": 2, "name": "Lẩu thái hải sản", "price": 399000, "itemId": "0c5bc4c6-9b62-447b-a629-ec7b93c077b6"}, {"qty": 1, "name": "Gỏi cuốn tôm thịt", "price": 65000, "itemId": "2974831e-3ef3-4924-8c06-670cb830d3ed"}]
3922df2e-1799-45d2-b09c-95ee7bb9704b	f9a24496-bdb5-4615-a045-0d0b4e35b36a	DC261130-MU2T	table	7a46e5e9-3ed8-43df-98fc-8437ecdf0809	\N	Bàn VIP1	2026-11-30	19:00	4	0	Đặng Ngọc Ánh	0988000107	ngocanh@example.com	Khách quen, ưu tiên chỗ yên tĩnh	contacted	website	622000	27b74a9c-e28c-4b82-8c8c-614d77ace503	\N	\N	2026-11-30 01:54:00+00	2026-11-30 01:24:00+00	2026-11-30 01:24:00+00	\N	2026-11-30 12:00:00+00	2026-11-30 14:00:00+00	[{"qty": 1, "name": "Chè khúc bạch", "price": 45000, "itemId": "5882f652-65c8-49b7-8351-2fcb6dd48cce"}, {"qty": 2, "name": "Chả giò hải sản", "price": 89000, "itemId": "16da2258-40af-4f2d-939a-b063aee52889"}]
75044502-e0df-43ac-a8d8-5ebd632fb172	f9a24496-bdb5-4615-a045-0d0b4e35b36a	DC261201-MRZN	table	a55e2c39-45e6-4292-9bb3-b1eb54a1e6ea	\N	Bàn VIP2	2026-12-01	10:00	5	0	Bùi Thanh Tùng	0988000108	\N	\N	new	phone	1004000	b08d7df9-d36e-4e92-8d74-9537af58a3c7	\N	\N	\N	2026-11-30 07:14:33.42+00	2026-11-30 07:14:33.42+00	\N	2026-12-01 03:00:00+00	2026-12-01 05:00:00+00	[{"qty": 2, "name": "Nước ép cam", "price": 49000, "itemId": "55a75953-7a85-41a9-967b-0423a60fc345"}, {"qty": 1, "name": "Cá kho tộ", "price": 149000, "itemId": "cd40db80-aac9-4c95-8721-22b70bd4d41d"}]
80d8b782-119d-48ee-b9bc-043ea09557b6	f9a24496-bdb5-4615-a045-0d0b4e35b36a	DC261202-MN5L	table	d55c7880-8019-4a1e-945f-d74dbd6bb533	\N	Bàn T1	2026-12-02	15:00	2	0	Nguyễn Thu Hà	0988000101	thuha@example.com	\N	confirmed	website	1126000	5e3f9385-dcd3-4a25-b90d-5ca63614483e	\N	\N	2026-11-30 08:44:33.423+00	2026-11-30 08:14:33.423+00	2026-11-30 08:14:33.423+00	\N	2026-12-02 08:00:00+00	2026-12-02 10:00:00+00	[{"qty": 1, "name": "Gỏi cuốn tôm thịt", "price": 65000, "itemId": "2974831e-3ef3-4924-8c06-670cb830d3ed"}, {"qty": 2, "name": "Gà nướng mật ong", "price": 199000, "itemId": "f843d4c8-048f-4fbc-b6f3-5d048db6fb77"}]
9790898a-2216-4c0c-8f37-8567652349e9	f9a24496-bdb5-4615-a045-0d0b4e35b36a	DC261203-MLEP	table	60c183bd-380b-43be-a4c7-68d26b8509e0	\N	Bàn T2	2026-12-03	19:00	3	0	Trần Quốc Việt	0988000102	\N	Gọi lại sau 17h giúp mình	confirmed	website	576000	f4110faa-5172-46e0-834e-88ad8dabe061	\N	\N	2026-11-30 09:44:33.426+00	2026-11-30 09:14:33.426+00	2026-11-30 09:14:33.426+00	\N	2026-12-03 12:00:00+00	2026-12-03 14:00:00+00	[{"qty": 2, "name": "Chả giò hải sản", "price": 89000, "itemId": "16da2258-40af-4f2d-939a-b063aee52889"}, {"qty": 1, "name": "Bò lúc lắc", "price": 219000, "itemId": "20627de8-a680-4dca-8bd4-54601a913643"}]
71377c47-d97c-4ce3-b25a-f573b7a2f39b	78d93078-c24e-4897-b9ca-7100e591121b	DC261117-M77L	service	\N	\N	Massage body đá nóng · KTV Ngọc Anh	2026-11-17	09:00	1	0	Nguyễn Thu Hà	0988000101	thuha@example.com	\N	completed	phone	450000	15027e3c-996f-4e17-bf8e-db98b3a068ba	\N	\N	2026-11-17 01:40:00+00	2026-11-17 01:10:00+00	2026-11-17 01:10:00+00	07bf13ed-1a0f-4f99-b3a4-9bd1e333167d	2026-11-17 02:00:00+00	2026-11-17 03:30:00+00	\N
4472887e-ff1c-42c1-8bcd-e562843a24e0	78d93078-c24e-4897-b9ca-7100e591121b	DC261119-MRUP	service	\N	\N	Massage cổ vai gáy · KTV Thảo	2026-11-19	11:00	1	0	Trần Quốc Việt	0988000102	\N	Gọi lại sau 17h giúp mình	completed	website	250000	589ce54c-e228-4d5e-9888-cd17444c9301	\N	\N	2026-11-19 01:41:00+00	2026-11-19 01:11:00+00	2026-11-19 01:11:00+00	99ac3fc7-8149-49a5-9bcd-f56a833bfe9f	2026-11-19 04:00:00+00	2026-11-19 04:45:00+00	\N
08e87433-8ebb-499f-914e-7c512ba1bb0d	78d93078-c24e-4897-b9ca-7100e591121b	DC261120-MSRM	service	\N	\N	Chăm sóc da mặt cơ bản · KTV Ngọc Anh	2026-11-20	17:00	1	0	Phạm Gia Bảo	0988000104	\N	\N	cancelled	phone	350000	1d10df0a-d165-4404-814d-9385d2769d98	\N	\N	2026-11-20 01:43:00+00	2026-11-20 01:13:00+00	2026-11-20 01:13:00+00	baa9d28f-6f62-40af-a0ca-b157e5c492ea	2026-11-20 10:00:00+00	2026-11-20 11:00:00+00	\N
0ea97ac1-17b5-4062-aa5d-4e1bf245bd12	78d93078-c24e-4897-b9ca-7100e591121b	DC261122-MW2T	service	\N	\N	Trị mụn chuẩn y khoa · KTV Thảo	2026-11-22	19:00	1	0	Hoàng Thị Mai	0988000105	mai.hoang@example.com	\N	completed	website	550000	bf932153-673a-49e2-b0d4-6413836e6842	\N	\N	2026-11-22 01:44:00+00	2026-11-22 01:14:00+00	2026-11-22 01:14:00+00	3fe10732-8606-4235-910e-11f92af95cfb	2026-11-22 12:00:00+00	2026-11-22 13:15:00+00	\N
7a90c683-e2bd-4077-997e-d199923f9093	78d93078-c24e-4897-b9ca-7100e591121b	DC261123-M492	service	\N	\N	Gói Lotus 2 giờ · KTV Minh	2026-11-23	09:00	1	0	Võ Đức Thắng	0988000106	\N	Gọi lại sau 17h giúp mình	completed	website	990000	cf115e32-f459-46ee-8a6b-6d07fee968b7	\N	\N	2026-11-23 01:45:00+00	2026-11-23 01:15:00+00	2026-11-23 01:15:00+00	c4b36419-13af-4a98-b825-0a79cb2d250b	2026-11-23 02:00:00+00	2026-11-23 04:00:00+00	\N
f5bd2827-36fc-435f-831e-4a030af09b80	78d93078-c24e-4897-b9ca-7100e591121b	DC261123-MWNQ	service	\N	\N	Massage body đá nóng · KTV Ngọc Anh	2026-11-23	11:00	1	0	Đặng Ngọc Ánh	0988000107	ngocanh@example.com	Khách quen, ưu tiên chỗ yên tĩnh	completed	phone	450000	8289bdae-17e0-4fea-af8a-4cace7858f32	\N	\N	2026-11-23 01:46:00+00	2026-11-23 01:16:00+00	2026-11-23 01:16:00+00	07bf13ed-1a0f-4f99-b3a4-9bd1e333167d	2026-11-23 04:00:00+00	2026-11-23 05:30:00+00	\N
fc0cf811-7381-4d38-8119-681d022d7f5f	78d93078-c24e-4897-b9ca-7100e591121b	DC261124-MBLN	service	\N	\N	Massage cổ vai gáy · KTV Thảo	2026-11-24	14:00	1	0	Bùi Thanh Tùng	0988000108	\N	\N	completed	website	250000	495bc8fb-547f-4252-80f2-225fed50c24a	\N	\N	2026-11-24 01:47:00+00	2026-11-24 01:17:00+00	2026-11-24 01:17:00+00	99ac3fc7-8149-49a5-9bcd-f56a833bfe9f	2026-11-24 07:00:00+00	2026-11-24 07:45:00+00	\N
38acf455-bc8d-4070-a8ad-5b9fceeb0df6	78d93078-c24e-4897-b9ca-7100e591121b	DC261126-M28X	service	\N	\N	Bấm huyệt chân · KTV Minh	2026-11-26	17:00	1	0	Nguyễn Thu Hà	0988000101	thuha@example.com	\N	completed	website	200000	15027e3c-996f-4e17-bf8e-db98b3a068ba	\N	\N	2026-11-26 01:48:00+00	2026-11-26 01:18:00+00	2026-11-26 01:18:00+00	9f780627-c385-47ef-9ac6-1ff511b39e5b	2026-11-26 10:00:00+00	2026-11-26 11:00:00+00	\N
cd42ba89-b393-44ee-b954-306d21b451f5	78d93078-c24e-4897-b9ca-7100e591121b	DC261127-MXQ3	service	\N	\N	Chăm sóc da mặt cơ bản · KTV Ngọc Anh	2026-11-27	19:00	1	0	Trần Quốc Việt	0988000102	\N	Gọi lại sau 17h giúp mình	completed	phone	350000	589ce54c-e228-4d5e-9888-cd17444c9301	\N	\N	2026-11-27 01:49:00+00	2026-11-27 01:19:00+00	2026-11-27 01:19:00+00	baa9d28f-6f62-40af-a0ca-b157e5c492ea	2026-11-27 12:00:00+00	2026-11-27 13:00:00+00	\N
2d944d1a-7ea5-40f6-9392-8f34ef655f7e	78d93078-c24e-4897-b9ca-7100e591121b	DC261127-M4AW	service	\N	\N	Trị mụn chuẩn y khoa · KTV Thảo	2026-11-27	09:00	1	0	Lê Minh Châu	0988000103	minhchau@example.com	Khách quen, ưu tiên chỗ yên tĩnh	cancelled	website	550000	03a13fda-846c-49cb-9fb6-611597f3153b	\N	\N	2026-11-27 01:50:00+00	2026-11-27 01:20:00+00	2026-11-27 01:20:00+00	3fe10732-8606-4235-910e-11f92af95cfb	2026-11-27 02:00:00+00	2026-11-27 03:15:00+00	\N
a29f70f2-9908-43ac-8127-af5f1f86de2e	78d93078-c24e-4897-b9ca-7100e591121b	DC261128-MVES	service	\N	\N	Gói Lotus 2 giờ · KTV Minh	2026-11-28	11:00	1	0	Phạm Gia Bảo	0988000104	\N	\N	confirmed	website	990000	1d10df0a-d165-4404-814d-9385d2769d98	\N	\N	2026-11-28 01:51:00+00	2026-11-28 01:21:00+00	2026-11-28 01:21:00+00	c4b36419-13af-4a98-b825-0a79cb2d250b	2026-11-28 04:00:00+00	2026-11-28 06:00:00+00	\N
caa0f328-f12f-43c3-8672-6cee16332367	78d93078-c24e-4897-b9ca-7100e591121b	DC261129-MWBF	service	\N	\N	Massage body đá nóng · KTV Ngọc Anh	2026-11-29	14:00	1	0	Hoàng Thị Mai	0988000105	mai.hoang@example.com	\N	confirmed	phone	450000	bf932153-673a-49e2-b0d4-6413836e6842	\N	\N	2026-11-29 01:52:00+00	2026-11-29 01:22:00+00	2026-11-29 01:22:00+00	07bf13ed-1a0f-4f99-b3a4-9bd1e333167d	2026-11-29 07:00:00+00	2026-11-29 08:30:00+00	\N
c5d25120-9d68-48aa-9108-e55fbbd9561a	78d93078-c24e-4897-b9ca-7100e591121b	DC261130-MMK4	service	\N	\N	Massage cổ vai gáy · KTV Thảo	2026-11-30	17:00	1	0	Võ Đức Thắng	0988000106	\N	Gọi lại sau 17h giúp mình	new	website	250000	cf115e32-f459-46ee-8a6b-6d07fee968b7	\N	\N	\N	2026-11-30 01:23:00+00	2026-11-30 01:23:00+00	99ac3fc7-8149-49a5-9bcd-f56a833bfe9f	2026-11-30 10:00:00+00	2026-11-30 10:45:00+00	\N
0183b376-8f91-4e9b-9e57-4314e088c7f0	78d93078-c24e-4897-b9ca-7100e591121b	DC261130-M2GF	service	\N	\N	Bấm huyệt chân · KTV Minh	2026-11-30	19:00	1	0	Đặng Ngọc Ánh	0988000107	ngocanh@example.com	Khách quen, ưu tiên chỗ yên tĩnh	contacted	website	200000	8289bdae-17e0-4fea-af8a-4cace7858f32	\N	\N	2026-11-30 01:54:00+00	2026-11-30 01:24:00+00	2026-11-30 01:24:00+00	9f780627-c385-47ef-9ac6-1ff511b39e5b	2026-11-30 12:00:00+00	2026-11-30 13:00:00+00	\N
f14aed57-07c7-40e4-8d33-cddeddfb38b6	78d93078-c24e-4897-b9ca-7100e591121b	DC261201-MXEW	service	\N	\N	Chăm sóc da mặt cơ bản · KTV Ngọc Anh	2026-12-01	10:00	1	0	Bùi Thanh Tùng	0988000108	\N	\N	new	phone	350000	495bc8fb-547f-4252-80f2-225fed50c24a	\N	\N	\N	2026-11-30 07:14:33.54+00	2026-11-30 07:14:33.54+00	baa9d28f-6f62-40af-a0ca-b157e5c492ea	2026-12-01 03:00:00+00	2026-12-01 04:00:00+00	\N
32ae5b2c-d9a3-4eaa-b611-fc357867b8b0	78d93078-c24e-4897-b9ca-7100e591121b	DC261202-MDJ5	service	\N	\N	Trị mụn chuẩn y khoa · KTV Thảo	2026-12-02	15:00	1	0	Nguyễn Thu Hà	0988000101	thuha@example.com	\N	confirmed	website	550000	15027e3c-996f-4e17-bf8e-db98b3a068ba	\N	\N	2026-11-30 08:44:33.544+00	2026-11-30 08:14:33.544+00	2026-11-30 08:14:33.544+00	3fe10732-8606-4235-910e-11f92af95cfb	2026-12-02 08:00:00+00	2026-12-02 09:15:00+00	\N
68b7b3f9-750a-48ab-a5c3-b0cfc7826987	78d93078-c24e-4897-b9ca-7100e591121b	DC261203-MCBY	service	\N	\N	Gói Lotus 2 giờ · KTV Minh	2026-12-03	19:00	1	0	Trần Quốc Việt	0988000102	\N	Gọi lại sau 17h giúp mình	confirmed	website	990000	589ce54c-e228-4d5e-9888-cd17444c9301	\N	\N	2026-11-30 09:44:33.546+00	2026-11-30 09:14:33.546+00	2026-11-30 09:14:33.546+00	c4b36419-13af-4a98-b825-0a79cb2d250b	2026-12-03 12:00:00+00	2026-12-03 14:00:00+00	\N
\.


--
-- Data for Name: branches; Type: TABLE DATA; Schema: public; Owner: -
--

COPY "public"."branches" ("id", "tenant_id", "name", "address", "phone", "is_active", "created_at") FROM stdin;
290153d6-6b76-42f0-9a34-71840b2649b5	36a3370b-74a2-4118-98d0-325707c77da7	Văn phòng TP.HCM	123 Nguyễn Huệ, Q.1	0901234567	t	2026-11-30 09:14:32.674809+00
0e17d066-82a1-4c28-828f-1db5743ef473	89315cd1-5f2c-4307-b1f5-721d003bce5d	Cơ sở chính	150 Cộng Hòa, Tân Bình, TP.HCM	0906789012	t	2026-11-30 09:14:32.876497+00
2f18f7c1-e15f-4de8-b6d9-b9c0ecd727b8	596ba8db-78c6-42b9-a0be-7d22d213afc4	Cơ sở chính	12 Nguyễn Thị Minh Khai, Quận 3, TP.HCM	0903456789	t	2026-11-30 09:14:33.029342+00
9cb2ea5c-76ee-46bd-8cbc-3ec55aee22dd	fe13d339-0afb-4987-9a07-12d518361de7	Cơ sở chính	20 Võ Nguyên Giáp, Sơn Trà, Đà Nẵng	0905678901	t	2026-11-30 09:14:33.173493+00
9813150b-c5ab-48b0-a4de-ae1c1fed04ca	f9a24496-bdb5-4615-a045-0d0b4e35b36a	Cơ sở chính	88 Hai Bà Trưng, Quận 1, TP.HCM	0904567890	t	2026-11-30 09:14:33.314546+00
1ecb3c24-3c8c-40ce-8336-85e13f40eae8	78d93078-c24e-4897-b9ca-7100e591121b	Cơ sở chính	45 Lê Lợi, Quận 1, TP.HCM	0902345678	t	2026-11-30 09:14:33.456087+00
\.


--
-- Data for Name: catalog_categories; Type: TABLE DATA; Schema: public; Owner: -
--

COPY "public"."catalog_categories" ("id", "tenant_id", "name", "sort_order", "is_active", "created_at") FROM stdin;
9af6223e-06e5-4219-8204-8dd3cdb28eb3	89315cd1-5f2c-4307-b1f5-721d003bce5d	Gói hàng tháng	0	t	2026-11-30 09:14:32.892247+00
2d57a58a-c84a-40f4-9b97-5cba98e26c3e	89315cd1-5f2c-4307-b1f5-721d003bce5d	Dịch vụ một lần	1	t	2026-11-30 09:14:32.892247+00
e04109fc-915a-4357-806e-1d6e903edb4d	596ba8db-78c6-42b9-a0be-7d22d213afc4	Cà phê	0	t	2026-11-30 09:14:33.042394+00
6f89ad46-6749-4671-ba81-737806acb17c	596ba8db-78c6-42b9-a0be-7d22d213afc4	Trà & Đá xay	1	t	2026-11-30 09:14:33.042394+00
748c2740-68ed-41ca-99f6-3f9bb428a22a	596ba8db-78c6-42b9-a0be-7d22d213afc4	Bánh	2	t	2026-11-30 09:14:33.042394+00
82a8a74c-3d1d-41ff-80a0-00365d36c4e9	fe13d339-0afb-4987-9a07-12d518361de7	Phòng	0	t	2026-11-30 09:14:33.187853+00
346daae9-fee1-4c9e-8d78-574d500afdcf	f9a24496-bdb5-4615-a045-0d0b4e35b36a	Khai vị	0	t	2026-11-30 09:14:33.337387+00
f27e0634-e241-48ae-a035-1bdcbf6214c5	f9a24496-bdb5-4615-a045-0d0b4e35b36a	Món chính	1	t	2026-11-30 09:14:33.337387+00
815d89be-c6bb-4d2c-bbe8-b24387d8bc7e	f9a24496-bdb5-4615-a045-0d0b4e35b36a	Tráng miệng & Đồ uống	2	t	2026-11-30 09:14:33.337387+00
f95560ce-9e75-4dde-8f5c-4c88a9cd1782	78d93078-c24e-4897-b9ca-7100e591121b	Massage trị liệu	0	t	2026-11-30 09:14:33.471675+00
4b40ef98-4d28-4c99-a657-34db993aff2d	78d93078-c24e-4897-b9ca-7100e591121b	Chăm sóc da	1	t	2026-11-30 09:14:33.471675+00
874e626c-70c5-4f19-bb6b-0ddfceda2687	78d93078-c24e-4897-b9ca-7100e591121b	Gói thư giãn	2	t	2026-11-30 09:14:33.471675+00
\.


--
-- Data for Name: catalog_items; Type: TABLE DATA; Schema: public; Owner: -
--

COPY "public"."catalog_items" ("id", "tenant_id", "category_id", "name", "description", "price", "duration_min", "capacity", "image_url", "tags", "is_active", "sort_order", "created_at", "updated_at") FROM stdin;
644d9e84-326b-45f8-932c-2f3a4307e8ec	89315cd1-5f2c-4307-b1f5-721d003bce5d	9af6223e-06e5-4219-8204-8dd3cdb28eb3	Kê khai thuế trọn gói (DN nhỏ)	Kê khai GTGT, TNCN, nộp tờ khai đúng hạn, tư vấn qua Zalo.	1000000	30	\N	\N	{"Phổ biến"}	t	0	2026-11-30 09:14:32.892247+00	2026-11-30 09:14:32.892247+00
e6b05508-5fe8-4afb-8db8-6b4f2f114673	89315cd1-5f2c-4307-b1f5-721d003bce5d	9af6223e-06e5-4219-8204-8dd3cdb28eb3	Kế toán dịch vụ trọn gói	Sổ sách, kê khai, báo cáo tài chính cuối năm.	2500000	30	\N	\N	{}	t	1	2026-11-30 09:14:32.892247+00	2026-11-30 09:14:32.892247+00
48775208-4a04-4c07-9ae3-6427300f14be	89315cd1-5f2c-4307-b1f5-721d003bce5d	2d57a58a-c84a-40f4-9b97-5cba98e26c3e	Thành lập doanh nghiệp	Hồ sơ, đăng ký, khắc dấu, chữ ký số.	1500000	30	\N	\N	{}	t	0	2026-11-30 09:14:32.892247+00	2026-11-30 09:14:32.892247+00
f946d402-30b5-4b25-9256-8b70e54f0d34	89315cd1-5f2c-4307-b1f5-721d003bce5d	2d57a58a-c84a-40f4-9b97-5cba98e26c3e	Quyết toán thuế TNDN cuối năm	\N	3000000	60	\N	\N	{}	t	1	2026-11-30 09:14:32.892247+00	2026-11-30 09:14:32.892247+00
25b5a382-ef55-4830-89a4-c02031ee0fab	89315cd1-5f2c-4307-b1f5-721d003bce5d	2d57a58a-c84a-40f4-9b97-5cba98e26c3e	Tư vấn miễn phí 30 phút	\N	0	30	\N	\N	{}	t	2	2026-11-30 09:14:32.892247+00	2026-11-30 09:14:32.892247+00
6f47a15d-162f-4aa7-82df-ddab2c358339	596ba8db-78c6-42b9-a0be-7d22d213afc4	e04109fc-915a-4357-806e-1d6e903edb4d	Cà phê sữa đá	\N	35000	\N	\N	\N	{"Bán chạy"}	t	0	2026-11-30 09:14:33.042394+00	2026-11-30 09:14:33.042394+00
ae2d2611-a595-4ad3-9793-eddf10813c59	596ba8db-78c6-42b9-a0be-7d22d213afc4	e04109fc-915a-4357-806e-1d6e903edb4d	Bạc xỉu	\N	39000	\N	\N	\N	{}	t	1	2026-11-30 09:14:33.042394+00	2026-11-30 09:14:33.042394+00
4d755a67-caa2-49ad-87b9-82a0199fd8c7	596ba8db-78c6-42b9-a0be-7d22d213afc4	e04109fc-915a-4357-806e-1d6e903edb4d	Cà phê muối	\N	45000	\N	\N	\N	{Mới}	t	2	2026-11-30 09:14:33.042394+00	2026-11-30 09:14:33.042394+00
2f559d8a-4edd-4e64-9050-fd093d19d02a	596ba8db-78c6-42b9-a0be-7d22d213afc4	e04109fc-915a-4357-806e-1d6e903edb4d	Cold brew cam sả	\N	55000	\N	\N	\N	{}	t	3	2026-11-30 09:14:33.042394+00	2026-11-30 09:14:33.042394+00
feb6c295-21c8-4f47-b4d1-13a60bb7bf57	596ba8db-78c6-42b9-a0be-7d22d213afc4	6f89ad46-6749-4671-ba81-737806acb17c	Trà đào cam sả	\N	45000	\N	\N	\N	{}	t	0	2026-11-30 09:14:33.042394+00	2026-11-30 09:14:33.042394+00
4f0d5465-b5b5-4854-b636-860c12dd6062	596ba8db-78c6-42b9-a0be-7d22d213afc4	6f89ad46-6749-4671-ba81-737806acb17c	Trà sen vàng	\N	49000	\N	\N	\N	{}	t	1	2026-11-30 09:14:33.042394+00	2026-11-30 09:14:33.042394+00
3c5227c2-0942-4515-ac04-333d3250c10d	596ba8db-78c6-42b9-a0be-7d22d213afc4	6f89ad46-6749-4671-ba81-737806acb17c	Matcha đá xay	\N	59000	\N	\N	\N	{}	t	2	2026-11-30 09:14:33.042394+00	2026-11-30 09:14:33.042394+00
2e02c5c9-90c3-4457-8f3e-48cbeadac145	596ba8db-78c6-42b9-a0be-7d22d213afc4	748c2740-68ed-41ca-99f6-3f9bb428a22a	Croissant bơ	\N	35000	\N	\N	\N	{}	t	0	2026-11-30 09:14:33.042394+00	2026-11-30 09:14:33.042394+00
228fad18-e118-4504-8678-6c3de4f7a5f6	596ba8db-78c6-42b9-a0be-7d22d213afc4	748c2740-68ed-41ca-99f6-3f9bb428a22a	Tiramisu	\N	49000	\N	\N	\N	{}	t	1	2026-11-30 09:14:33.042394+00	2026-11-30 09:14:33.042394+00
19aee4e0-eb96-493d-b1af-776643157133	fe13d339-0afb-4987-9a07-12d518361de7	82a8a74c-3d1d-41ff-80a0-00365d36c4e9	Standard	1 giường đôi, 22m², cửa sổ thành phố.	650000	\N	2	\N	{}	t	0	2026-11-30 09:14:33.187853+00	2026-11-30 09:14:33.187853+00
935025b0-5894-4348-addd-b223164fe1e5	fe13d339-0afb-4987-9a07-12d518361de7	82a8a74c-3d1d-41ff-80a0-00365d36c4e9	Deluxe hướng biển	1 giường King, 30m², ban công hướng biển.	1150000	\N	2	\N	{"Được yêu thích"}	t	1	2026-11-30 09:14:33.187853+00	2026-11-30 09:14:33.187853+00
8ca78eba-bcc7-404b-a968-61c3fd55fbd5	fe13d339-0afb-4987-9a07-12d518361de7	82a8a74c-3d1d-41ff-80a0-00365d36c4e9	Family	2 giường đôi, 40m², phù hợp gia đình 4 người.	1550000	\N	4	\N	{}	t	2	2026-11-30 09:14:33.187853+00	2026-11-30 09:14:33.187853+00
2974831e-3ef3-4924-8c06-670cb830d3ed	f9a24496-bdb5-4615-a045-0d0b4e35b36a	346daae9-fee1-4c9e-8d78-574d500afdcf	Gỏi cuốn tôm thịt	\N	65000	\N	\N	\N	{}	t	0	2026-11-30 09:14:33.337387+00	2026-11-30 09:14:33.337387+00
16da2258-40af-4f2d-939a-b063aee52889	f9a24496-bdb5-4615-a045-0d0b4e35b36a	346daae9-fee1-4c9e-8d78-574d500afdcf	Chả giò hải sản	\N	89000	\N	\N	\N	{}	t	1	2026-11-30 09:14:33.337387+00	2026-11-30 09:14:33.337387+00
cd40db80-aac9-4c95-8721-22b70bd4d41d	f9a24496-bdb5-4615-a045-0d0b4e35b36a	f27e0634-e241-48ae-a035-1bdcbf6214c5	Cá kho tộ	\N	149000	\N	\N	\N	{"Đặc sản"}	t	0	2026-11-30 09:14:33.337387+00	2026-11-30 09:14:33.337387+00
f843d4c8-048f-4fbc-b6f3-5d048db6fb77	f9a24496-bdb5-4615-a045-0d0b4e35b36a	f27e0634-e241-48ae-a035-1bdcbf6214c5	Gà nướng mật ong	\N	199000	\N	\N	\N	{}	t	1	2026-11-30 09:14:33.337387+00	2026-11-30 09:14:33.337387+00
20627de8-a680-4dca-8bd4-54601a913643	f9a24496-bdb5-4615-a045-0d0b4e35b36a	f27e0634-e241-48ae-a035-1bdcbf6214c5	Bò lúc lắc	\N	219000	\N	\N	\N	{"Bán chạy"}	t	2	2026-11-30 09:14:33.337387+00	2026-11-30 09:14:33.337387+00
0c5bc4c6-9b62-447b-a629-ec7b93c077b6	f9a24496-bdb5-4615-a045-0d0b4e35b36a	f27e0634-e241-48ae-a035-1bdcbf6214c5	Lẩu thái hải sản	2–4 người	399000	\N	\N	\N	{}	t	3	2026-11-30 09:14:33.337387+00	2026-11-30 09:14:33.337387+00
5882f652-65c8-49b7-8351-2fcb6dd48cce	f9a24496-bdb5-4615-a045-0d0b4e35b36a	815d89be-c6bb-4d2c-bbe8-b24387d8bc7e	Chè khúc bạch	\N	45000	\N	\N	\N	{}	t	0	2026-11-30 09:14:33.337387+00	2026-11-30 09:14:33.337387+00
55a75953-7a85-41a9-967b-0423a60fc345	f9a24496-bdb5-4615-a045-0d0b4e35b36a	815d89be-c6bb-4d2c-bbe8-b24387d8bc7e	Nước ép cam	\N	49000	\N	\N	\N	{}	t	1	2026-11-30 09:14:33.337387+00	2026-11-30 09:14:33.337387+00
07bf13ed-1a0f-4f99-b3a4-9bd1e333167d	78d93078-c24e-4897-b9ca-7100e591121b	f95560ce-9e75-4dde-8f5c-4c88a9cd1782	Massage body đá nóng	Đá bazan nóng giúp giãn cơ, lưu thông khí huyết.	450000	90	\N	\N	{}	t	0	2026-11-30 09:14:33.471675+00	2026-11-30 09:14:33.471675+00
99ac3fc7-8149-49a5-9bcd-f56a833bfe9f	78d93078-c24e-4897-b9ca-7100e591121b	f95560ce-9e75-4dde-8f5c-4c88a9cd1782	Massage cổ vai gáy	Giảm đau mỏi cho dân văn phòng.	250000	45	\N	\N	{}	t	1	2026-11-30 09:14:33.471675+00	2026-11-30 09:14:33.471675+00
9f780627-c385-47ef-9ac6-1ff511b39e5b	78d93078-c24e-4897-b9ca-7100e591121b	f95560ce-9e75-4dde-8f5c-4c88a9cd1782	Bấm huyệt chân	Thư giãn, ngủ ngon hơn.	200000	60	\N	\N	{}	t	2	2026-11-30 09:14:33.471675+00	2026-11-30 09:14:33.471675+00
baa9d28f-6f62-40af-a0ca-b157e5c492ea	78d93078-c24e-4897-b9ca-7100e591121b	4b40ef98-4d28-4c99-a657-34db993aff2d	Chăm sóc da mặt cơ bản	Làm sạch sâu, đắp mặt nạ, cấp ẩm.	350000	60	\N	\N	{}	t	0	2026-11-30 09:14:33.471675+00	2026-11-30 09:14:33.471675+00
3fe10732-8606-4235-910e-11f92af95cfb	78d93078-c24e-4897-b9ca-7100e591121b	4b40ef98-4d28-4c99-a657-34db993aff2d	Trị mụn chuẩn y khoa	Lấy nhân mụn, điện di, kháng viêm.	550000	75	\N	\N	{}	t	1	2026-11-30 09:14:33.471675+00	2026-11-30 09:14:33.471675+00
c4b36419-13af-4a98-b825-0a79cb2d250b	78d93078-c24e-4897-b9ca-7100e591121b	874e626c-70c5-4f19-bb6b-0ddfceda2687	Gói Lotus 2 giờ	Xông hơi + massage body + chăm sóc da mặt.	990000	120	\N	\N	{"Bán chạy"}	t	0	2026-11-30 09:14:33.471675+00	2026-11-30 09:14:33.471675+00
\.


--
-- Data for Name: contracts; Type: TABLE DATA; Schema: public; Owner: -
--

COPY "public"."contracts" ("id", "tenant_id", "customer_id", "item_id", "code", "title", "monthly_fee", "tax_period", "start_date", "end_date", "status", "last_billed_period", "note", "created_at", "updated_at") FROM stdin;
3c7736c0-3815-4969-8d64-9474d7d6b6a4	89315cd1-5f2c-4307-b1f5-721d003bce5d	718b4623-d000-4c89-8ca5-8a0f45611a24	644d9e84-326b-45f8-932c-2f3a4307e8ec	HD-MAU1HA	Dịch vụ kê khai thuế trọn gói	1000000	quarterly	2026-01-01	\N	active	\N	\N	2026-11-30 09:14:32.892247+00	2026-11-30 09:14:32.892247+00
b43815f8-ac7b-4b9b-9837-785fca5b59fc	89315cd1-5f2c-4307-b1f5-721d003bce5d	725931cf-81bf-420d-a7de-ce32231afb11	644d9e84-326b-45f8-932c-2f3a4307e8ec	HD-MAU2XQ	Dịch vụ kê khai thuế trọn gói	2500000	monthly	2026-01-01	\N	active	\N	\N	2026-11-30 09:14:32.892247+00	2026-11-30 09:14:32.892247+00
d2b99e0c-6c5a-45dd-ba1e-4305768625a0	89315cd1-5f2c-4307-b1f5-721d003bce5d	830036ae-3d3e-447e-ad88-be79c435c348	644d9e84-326b-45f8-932c-2f3a4307e8ec	HD-MAU3UK	Dịch vụ kê khai thuế trọn gói	600000	quarterly	2026-01-01	\N	active	\N	\N	2026-11-30 09:14:32.892247+00	2026-11-30 09:14:32.892247+00
\.


--
-- Data for Name: customers; Type: TABLE DATA; Schema: public; Owner: -
--

COPY "public"."customers" ("id", "tenant_id", "full_name", "phone", "email", "tax_code", "address", "note", "tags", "source", "total_spent", "booking_count", "consent_at", "created_at", "updated_at") FROM stdin;
9bccf752-9acf-433a-a414-6a3d55fc30af	36a3370b-74a2-4118-98d0-325707c77da7	Nguyễn Thu Hà	0988000101	thuha@example.com	\N	\N	\N	{"Dữ liệu mẫu"}	phone	16038000	3	2026-11-30 09:14:32.745+00	2026-11-16 01:00:00+00	2026-11-30 09:14:32.703987+00
743d2c22-dd10-4080-aeda-b7dd147ffea5	36a3370b-74a2-4118-98d0-325707c77da7	Trần Quốc Việt	0988000102	\N	\N	\N	\N	{"Dữ liệu mẫu"}	website	15390000	3	2026-11-30 09:14:32.747+00	2026-11-16 01:00:00+00	2026-11-30 09:14:32.703987+00
2cd71ad1-e57f-4310-8124-838358c9f27f	36a3370b-74a2-4118-98d0-325707c77da7	Lê Minh Châu	0988000103	minhchau@example.com	\N	\N	\N	{"Dữ liệu mẫu"}	website	6242400	2	2026-11-30 09:14:32.749+00	2026-11-16 01:00:00+00	2026-11-30 09:14:32.703987+00
dc0f7590-e193-4c0a-8395-6dd202427052	36a3370b-74a2-4118-98d0-325707c77da7	Phạm Gia Bảo	0988000104	\N	\N	\N	\N	{"Dữ liệu mẫu"}	phone	0	2	2026-11-30 09:14:32.75+00	2026-11-16 01:00:00+00	2026-11-30 09:14:32.703987+00
525c09cd-1237-4ee5-be86-ff97bdd597ab	36a3370b-74a2-4118-98d0-325707c77da7	Hoàng Thị Mai	0988000105	mai.hoang@example.com	\N	\N	\N	{"Dữ liệu mẫu"}	website	18037400	2	2026-11-30 09:14:32.751+00	2026-11-16 01:00:00+00	2026-11-30 09:14:32.703987+00
1636d007-73c2-4fd8-b6a9-e75c624ca602	36a3370b-74a2-4118-98d0-325707c77da7	Võ Đức Thắng	0988000106	\N	\N	\N	\N	{"Dữ liệu mẫu"}	website	8186400	2	2026-11-30 09:14:32.753+00	2026-11-16 01:00:00+00	2026-11-30 09:14:32.703987+00
fe9d3ffd-0336-40f1-8a81-cb7428c3a1fa	36a3370b-74a2-4118-98d0-325707c77da7	Đặng Ngọc Ánh	0988000107	ngocanh@example.com	\N	\N	\N	{"Dữ liệu mẫu"}	phone	9795600	2	2026-11-30 09:14:32.754+00	2026-11-16 01:00:00+00	2026-11-30 09:14:32.703987+00
9c589863-970f-4e7d-b1ba-e88fd4ac7338	36a3370b-74a2-4118-98d0-325707c77da7	Bùi Thanh Tùng	0988000108	\N	\N	\N	\N	{"Dữ liệu mẫu"}	website	9914400	2	2026-11-30 09:14:32.756+00	2026-11-16 01:00:00+00	2026-11-30 09:14:32.703987+00
07b89856-4c55-4023-ae36-dc0b478c506b	89315cd1-5f2c-4307-b1f5-721d003bce5d	Nguyễn Thu Hà	0988000101	thuha@example.com	\N	\N	\N	{"Dữ liệu mẫu"}	phone	4400000	3	2026-11-30 09:14:32.91+00	2026-11-16 01:00:00+00	2026-11-30 09:14:32.892247+00
4a65a893-f776-424b-9f35-9b67ba0f112d	89315cd1-5f2c-4307-b1f5-721d003bce5d	Trần Quốc Việt	0988000102	\N	\N	\N	\N	{"Dữ liệu mẫu"}	website	2750000	3	2026-11-30 09:14:32.912+00	2026-11-16 01:00:00+00	2026-11-30 09:14:32.892247+00
feb098ec-6751-416b-b593-2eba57cfc807	89315cd1-5f2c-4307-b1f5-721d003bce5d	Lê Minh Châu	0988000103	minhchau@example.com	\N	\N	\N	{"Dữ liệu mẫu"}	website	1650000	2	2026-11-30 09:14:32.914+00	2026-11-16 01:00:00+00	2026-11-30 09:14:32.892247+00
b31ae069-4e08-4945-a8ea-21bf5be2b120	89315cd1-5f2c-4307-b1f5-721d003bce5d	Phạm Gia Bảo	0988000104	\N	\N	\N	\N	{"Dữ liệu mẫu"}	phone	0	2	2026-11-30 09:14:32.915+00	2026-11-16 01:00:00+00	2026-11-30 09:14:32.892247+00
2b2f603d-4fc9-491e-8b39-1d114205047a	89315cd1-5f2c-4307-b1f5-721d003bce5d	Hoàng Thị Mai	0988000105	mai.hoang@example.com	\N	\N	\N	{"Dữ liệu mẫu"}	website	495000	2	2026-11-30 09:14:32.916+00	2026-11-16 01:00:00+00	2026-11-30 09:14:32.892247+00
747212e0-7fbf-43fe-86e1-3ec34b412b7c	89315cd1-5f2c-4307-b1f5-721d003bce5d	Võ Đức Thắng	0988000106	\N	\N	\N	\N	{"Dữ liệu mẫu"}	website	1100000	2	2026-11-30 09:14:32.918+00	2026-11-16 01:00:00+00	2026-11-30 09:14:32.892247+00
7b1fa80c-c206-4918-a117-2b0df4ba6961	89315cd1-5f2c-4307-b1f5-721d003bce5d	Đặng Ngọc Ánh	0988000107	ngocanh@example.com	\N	\N	\N	{"Dữ liệu mẫu"}	phone	2750000	2	2026-11-30 09:14:32.921+00	2026-11-16 01:00:00+00	2026-11-30 09:14:32.892247+00
f5706b5e-18f6-4909-9ef6-a88eeabaa65a	89315cd1-5f2c-4307-b1f5-721d003bce5d	Bùi Thanh Tùng	0988000108	\N	\N	\N	\N	{"Dữ liệu mẫu"}	website	1650000	2	2026-11-30 09:14:32.922+00	2026-11-16 01:00:00+00	2026-11-30 09:14:32.892247+00
718b4623-d000-4c89-8ca5-8a0f45611a24	89315cd1-5f2c-4307-b1f5-721d003bce5d	Công ty TNHH Thương mại Hải Đăng	0283800111	\N	0316789012	\N	\N	{"Doanh nghiệp","Dữ liệu mẫu"}	referral	0	0	\N	2026-11-30 09:14:32.892247+00	2026-11-30 09:14:32.892247+00
725931cf-81bf-420d-a7de-ce32231afb11	89315cd1-5f2c-4307-b1f5-721d003bce5d	Công ty CP Công nghệ Sao Mai	0283800222	\N	0317890123	\N	\N	{"Doanh nghiệp","Dữ liệu mẫu"}	referral	0	0	\N	2026-11-30 09:14:32.892247+00	2026-11-30 09:14:32.892247+00
830036ae-3d3e-447e-ad88-be79c435c348	89315cd1-5f2c-4307-b1f5-721d003bce5d	Hộ kinh doanh Cà phê Gió	0909111222	\N	8023456789	\N	\N	{"Doanh nghiệp","Dữ liệu mẫu"}	referral	0	0	\N	2026-11-30 09:14:32.892247+00	2026-11-30 09:14:32.892247+00
c34d5341-3143-4ba6-9eb8-644265c2a8fb	596ba8db-78c6-42b9-a0be-7d22d213afc4	Nguyễn Thu Hà	0988000101	thuha@example.com	\N	\N	\N	{"Dữ liệu mẫu"}	phone	619920	3	2026-11-30 09:14:33.071+00	2026-11-16 01:00:00+00	2026-11-30 09:14:33.042394+00
0c58b36f-14e7-4d80-a36d-2873a8ebccdd	596ba8db-78c6-42b9-a0be-7d22d213afc4	Trần Quốc Việt	0988000102	\N	\N	\N	\N	{"Dữ liệu mẫu"}	website	609120	3	2026-11-30 09:14:33.072+00	2026-11-16 01:00:00+00	2026-11-30 09:14:33.042394+00
702198af-0ea6-49c8-979b-a6288072ae04	596ba8db-78c6-42b9-a0be-7d22d213afc4	Lê Minh Châu	0988000103	minhchau@example.com	\N	\N	\N	{"Dữ liệu mẫu"}	website	274320	2	2026-11-30 09:14:33.073+00	2026-11-16 01:00:00+00	2026-11-30 09:14:33.042394+00
ae4c21c1-9025-4ea2-ad2d-75620de89f19	596ba8db-78c6-42b9-a0be-7d22d213afc4	Phạm Gia Bảo	0988000104	\N	\N	\N	\N	{"Dữ liệu mẫu"}	phone	0	2	2026-11-30 09:14:33.074+00	2026-11-16 01:00:00+00	2026-11-30 09:14:33.042394+00
e6119840-3b75-4a1a-8fc1-bf27ffc36eb0	596ba8db-78c6-42b9-a0be-7d22d213afc4	Hoàng Thị Mai	0988000105	mai.hoang@example.com	\N	\N	\N	{"Dữ liệu mẫu"}	website	352400	2	2026-11-30 09:14:33.075+00	2026-11-16 01:00:00+00	2026-11-30 09:14:33.042394+00
97b51bc2-329a-478a-825c-47e9aede0b97	596ba8db-78c6-42b9-a0be-7d22d213afc4	Võ Đức Thắng	0988000106	\N	\N	\N	\N	{"Dữ liệu mẫu"}	website	295920	2	2026-11-30 09:14:33.077+00	2026-11-16 01:00:00+00	2026-11-30 09:14:33.042394+00
238a77c0-fcec-4635-8bdc-db05135c2ab6	596ba8db-78c6-42b9-a0be-7d22d213afc4	Đặng Ngọc Ánh	0988000107	ngocanh@example.com	\N	\N	\N	{"Dữ liệu mẫu"}	phone	285120	2	2026-11-30 09:14:33.078+00	2026-11-16 01:00:00+00	2026-11-30 09:14:33.042394+00
953194ce-5d8a-4918-90b1-ae6e8806a986	596ba8db-78c6-42b9-a0be-7d22d213afc4	Bùi Thanh Tùng	0988000108	\N	\N	\N	\N	{"Dữ liệu mẫu"}	website	261360	2	2026-11-30 09:14:33.08+00	2026-11-16 01:00:00+00	2026-11-30 09:14:33.042394+00
22a58783-e61a-43b0-a11e-85b337cdacb5	fe13d339-0afb-4987-9a07-12d518361de7	Nguyễn Thu Hà	0988000101	thuha@example.com	\N	\N	\N	{"Dữ liệu mẫu"}	phone	2376000	3	2026-11-30 09:14:33.211+00	2026-11-16 01:00:00+00	2026-11-30 09:14:33.187853+00
792ac903-bb4a-4b6a-9324-b21d6d390dfd	fe13d339-0afb-4987-9a07-12d518361de7	Trần Quốc Việt	0988000102	\N	\N	\N	\N	{"Dữ liệu mẫu"}	website	3888000	3	2026-11-30 09:14:33.212+00	2026-11-16 01:00:00+00	2026-11-30 09:14:33.187853+00
d83bd61c-1c60-4c33-9a39-d782ffd5a524	fe13d339-0afb-4987-9a07-12d518361de7	Lê Minh Châu	0988000103	minhchau@example.com	\N	\N	\N	{"Dữ liệu mẫu"}	website	1674000	2	2026-11-30 09:14:33.213+00	2026-11-16 01:00:00+00	2026-11-30 09:14:33.187853+00
2edd8f7e-9b45-4990-950d-e3ffcef1b520	fe13d339-0afb-4987-9a07-12d518361de7	Phạm Gia Bảo	0988000104	\N	\N	\N	\N	{"Dữ liệu mẫu"}	phone	0	2	2026-11-30 09:14:33.214+00	2026-11-16 01:00:00+00	2026-11-30 09:14:33.187853+00
35b0d41b-10c2-48a8-8c49-f6e09e98156c	fe13d339-0afb-4987-9a07-12d518361de7	Hoàng Thị Mai	0988000105	mai.hoang@example.com	\N	\N	\N	{"Dữ liệu mẫu"}	website	1453000	2	2026-11-30 09:14:33.215+00	2026-11-16 01:00:00+00	2026-11-30 09:14:33.187853+00
ceba4917-fb13-4a69-bd65-b3f258a0dd98	fe13d339-0afb-4987-9a07-12d518361de7	Võ Đức Thắng	0988000106	\N	\N	\N	\N	{"Dữ liệu mẫu"}	website	3348000	2	2026-11-30 09:14:33.216+00	2026-11-16 01:00:00+00	2026-11-30 09:14:33.187853+00
ee7f1ec1-9e5c-405b-ab6b-18f36783c949	fe13d339-0afb-4987-9a07-12d518361de7	Đặng Ngọc Ánh	0988000107	ngocanh@example.com	\N	\N	\N	{"Dữ liệu mẫu"}	phone	702000	2	2026-11-30 09:14:33.217+00	2026-11-16 01:00:00+00	2026-11-30 09:14:33.187853+00
2657cfeb-0a3d-4e7f-a220-948aff44d7cb	fe13d339-0afb-4987-9a07-12d518361de7	Bùi Thanh Tùng	0988000108	\N	\N	\N	\N	{"Dữ liệu mẫu"}	website	2484000	2	2026-11-30 09:14:33.218+00	2026-11-16 01:00:00+00	2026-11-30 09:14:33.187853+00
5e3f9385-dcd3-4a25-b90d-5ca63614483e	f9a24496-bdb5-4615-a045-0d0b4e35b36a	Nguyễn Thu Hà	0988000101	thuha@example.com	\N	\N	\N	{"Dữ liệu mẫu"}	phone	3080160	3	2026-11-30 09:14:33.361+00	2026-11-16 01:00:00+00	2026-11-30 09:14:33.337387+00
f4110faa-5172-46e0-834e-88ad8dabe061	f9a24496-bdb5-4615-a045-0d0b4e35b36a	Trần Quốc Việt	0988000102	\N	\N	\N	\N	{"Dữ liệu mẫu"}	website	1665360	3	2026-11-30 09:14:33.362+00	2026-11-16 01:00:00+00	2026-11-30 09:14:33.337387+00
8323e6ac-f547-4aa9-af28-3beb643bcc98	f9a24496-bdb5-4615-a045-0d0b4e35b36a	Lê Minh Châu	0988000103	minhchau@example.com	\N	\N	\N	{"Dữ liệu mẫu"}	website	1019520	2	2026-11-30 09:14:33.363+00	2026-11-16 01:00:00+00	2026-11-30 09:14:33.337387+00
6af9dd2a-d8be-43f7-9587-c4c7e22b623a	f9a24496-bdb5-4615-a045-0d0b4e35b36a	Phạm Gia Bảo	0988000104	\N	\N	\N	\N	{"Dữ liệu mẫu"}	phone	0	2	2026-11-30 09:14:33.364+00	2026-11-16 01:00:00+00	2026-11-30 09:14:33.337387+00
254899cc-010f-4728-a5a4-79d39e612d1f	f9a24496-bdb5-4615-a045-0d0b4e35b36a	Hoàng Thị Mai	0988000105	mai.hoang@example.com	\N	\N	\N	{"Dữ liệu mẫu"}	website	916920	2	2026-11-30 09:14:33.365+00	2026-11-16 01:00:00+00	2026-11-30 09:14:33.337387+00
e4098cf2-1d50-4c56-a72b-97d4863f6111	f9a24496-bdb5-4615-a045-0d0b4e35b36a	Võ Đức Thắng	0988000106	\N	\N	\N	\N	{"Dữ liệu mẫu"}	website	1684800	2	2026-11-30 09:14:33.366+00	2026-11-16 01:00:00+00	2026-11-30 09:14:33.337387+00
27b74a9c-e28c-4b82-8c8c-614d77ace503	f9a24496-bdb5-4615-a045-0d0b4e35b36a	Đặng Ngọc Ánh	0988000107	ngocanh@example.com	\N	\N	\N	{"Dữ liệu mẫu"}	phone	885600	2	2026-11-30 09:14:33.367+00	2026-11-16 01:00:00+00	2026-11-30 09:14:33.337387+00
b08d7df9-d36e-4e92-8d74-9537af58a3c7	f9a24496-bdb5-4615-a045-0d0b4e35b36a	Bùi Thanh Tùng	0988000108	\N	\N	\N	\N	{"Dữ liệu mẫu"}	website	825120	2	2026-11-30 09:14:33.368+00	2026-11-16 01:00:00+00	2026-11-30 09:14:33.337387+00
15027e3c-996f-4e17-bf8e-db98b3a068ba	78d93078-c24e-4897-b9ca-7100e591121b	Nguyễn Thu Hà	0988000101	thuha@example.com	\N	\N	\N	{"Dữ liệu mẫu"}	phone	702000	3	2026-11-30 09:14:33.488+00	2026-11-16 01:00:00+00	2026-11-30 09:14:33.471675+00
589ce54c-e228-4d5e-9888-cd17444c9301	78d93078-c24e-4897-b9ca-7100e591121b	Trần Quốc Việt	0988000102	\N	\N	\N	\N	{"Dữ liệu mẫu"}	website	648000	3	2026-11-30 09:14:33.489+00	2026-11-16 01:00:00+00	2026-11-30 09:14:33.471675+00
03a13fda-846c-49cb-9fb6-611597f3153b	78d93078-c24e-4897-b9ca-7100e591121b	Lê Minh Châu	0988000103	minhchau@example.com	\N	\N	\N	{"Dữ liệu mẫu"}	website	216000	2	2026-11-30 09:14:33.49+00	2026-11-16 01:00:00+00	2026-11-30 09:14:33.471675+00
1d10df0a-d165-4404-814d-9385d2769d98	78d93078-c24e-4897-b9ca-7100e591121b	Phạm Gia Bảo	0988000104	\N	\N	\N	\N	{"Dữ liệu mẫu"}	phone	0	2	2026-11-30 09:14:33.491+00	2026-11-16 01:00:00+00	2026-11-30 09:14:33.471675+00
bf932153-673a-49e2-b0d4-6413836e6842	78d93078-c24e-4897-b9ca-7100e591121b	Hoàng Thị Mai	0988000105	mai.hoang@example.com	\N	\N	\N	{"Dữ liệu mẫu"}	website	740000	2	2026-11-30 09:14:33.492+00	2026-11-16 01:00:00+00	2026-11-30 09:14:33.471675+00
cf115e32-f459-46ee-8a6b-6d07fee968b7	78d93078-c24e-4897-b9ca-7100e591121b	Võ Đức Thắng	0988000106	\N	\N	\N	\N	{"Dữ liệu mẫu"}	website	1069200	2	2026-11-30 09:14:33.493+00	2026-11-16 01:00:00+00	2026-11-30 09:14:33.471675+00
8289bdae-17e0-4fea-af8a-4cace7858f32	78d93078-c24e-4897-b9ca-7100e591121b	Đặng Ngọc Ánh	0988000107	ngocanh@example.com	\N	\N	\N	{"Dữ liệu mẫu"}	phone	486000	2	2026-11-30 09:14:33.494+00	2026-11-16 01:00:00+00	2026-11-30 09:14:33.471675+00
495bc8fb-547f-4252-80f2-225fed50c24a	78d93078-c24e-4897-b9ca-7100e591121b	Bùi Thanh Tùng	0988000108	\N	\N	\N	\N	{"Dữ liệu mẫu"}	website	270000	2	2026-11-30 09:14:33.495+00	2026-11-16 01:00:00+00	2026-11-30 09:14:33.471675+00
\.


--
-- Data for Name: employees; Type: TABLE DATA; Schema: public; Owner: -
--

COPY "public"."employees" ("id", "tenant_id", "branch_id", "user_id", "code", "full_name", "phone", "email", "position", "department", "start_date", "status", "base_salary", "note", "created_at", "updated_at", "show_on_website", "photo_url", "bio") FROM stdin;
c15b0bf2-cc72-4767-af0b-12f21feefdcb	36a3370b-74a2-4118-98d0-325707c77da7	290153d6-6b76-42f0-9a34-71840b2649b5	2299883a-2dc2-4f25-a2ea-9bf641e004d5	NV001	Nguyễn Văn Chủ	0900000001	admin@dulichdemo.vn	Giám đốc	Kinh doanh	2025-11-30	working	12000000	\N	2026-11-30 09:14:32.674809+00	2026-11-30 09:14:32.674809+00	f	\N	\N
4b97719f-62db-4b1d-888d-d378e7def435	36a3370b-74a2-4118-98d0-325707c77da7	290153d6-6b76-42f0-9a34-71840b2649b5	5a9f7bfe-7e0f-4c10-a70b-90966751f805	NV002	Trần Thị Lễ Tân	0900000002	letan@dulichdemo.vn	Lễ tân / Sale tour	Kinh doanh	2025-11-30	working	12000000	\N	2026-11-30 09:14:32.674809+00	2026-11-30 09:14:32.674809+00	f	\N	\N
b6532d28-cc85-48c2-9134-77a0541e26b7	36a3370b-74a2-4118-98d0-325707c77da7	290153d6-6b76-42f0-9a34-71840b2649b5	4b2cd185-d55c-444f-be85-86916d077dac	NV003	Lê Văn Kế Toán	0900000003	ketoan@dulichdemo.vn	Kế toán	Kế toán	2025-11-30	working	12000000	\N	2026-11-30 09:14:32.674809+00	2026-11-30 09:14:32.674809+00	f	\N	\N
ef1bddb8-9f99-49db-b971-bd001ca08258	36a3370b-74a2-4118-98d0-325707c77da7	290153d6-6b76-42f0-9a34-71840b2649b5	35de7fb5-a2c6-4b8e-b4ea-c2c5145b5559	NV004	Phạm Hướng Dẫn	0900000004	hdv@dulichdemo.vn	Hướng dẫn viên	Kinh doanh	2025-11-30	working	12000000	\N	2026-11-30 09:14:32.674809+00	2026-11-30 09:14:32.674809+00	f	\N	\N
8e75351e-17ed-4f9a-9de6-ac0cb31a681b	36a3370b-74a2-4118-98d0-325707c77da7	290153d6-6b76-42f0-9a34-71840b2649b5	\N	MAU01	Phạm Hướng Dương	\N	\N	Hướng dẫn viên quốc tế	\N	2025-10-26	working	0	Dữ liệu mẫu	2026-11-30 09:14:32.703987+00	2026-11-30 09:14:32.703987+00	t	\N	8 năm dẫn đoàn miền Bắc – Trung, nói tiếng Anh và Hàn.
154d9f90-d509-4431-bba6-3651c5f5c5b7	36a3370b-74a2-4118-98d0-325707c77da7	290153d6-6b76-42f0-9a34-71840b2649b5	\N	MAU02	Lý Thu Ngân	\N	\N	Điều hành tour	\N	2026-01-24	working	0	Dữ liệu mẫu	2026-11-30 09:14:32.703987+00	2026-11-30 09:14:32.703987+00	t	\N	Lo trọn khâu xe, khách sạn, vé tham quan cho mọi đoàn.
a0ede5b1-a36f-45d4-95b8-2ebe8cfa239a	36a3370b-74a2-4118-98d0-325707c77da7	290153d6-6b76-42f0-9a34-71840b2649b5	\N	MAU03	Trịnh Bảo Long	\N	\N	Hướng dẫn viên	\N	2026-04-24	working	0	Dữ liệu mẫu	2026-11-30 09:14:32.703987+00	2026-11-30 09:14:32.703987+00	t	\N	Chuyên tuyến Tây Bắc và trekking Fansipan.
faffb044-6b5f-4443-9cc9-9aa0fbd2641a	89315cd1-5f2c-4307-b1f5-721d003bce5d	0e17d066-82a1-4c28-828f-1db5743ef473	5d6f7b3b-112d-4b2e-92aa-d77b4d0c362c	NV001	Chủ doanh nghiệp	\N	admin@ketoandemo.vn	Giám đốc	\N	\N	working	0	\N	2026-11-30 09:14:32.876497+00	2026-11-30 09:14:32.876497+00	f	\N	\N
5ce23a64-961e-44fe-b3e9-5da6e8d6100c	89315cd1-5f2c-4307-b1f5-721d003bce5d	0e17d066-82a1-4c28-828f-1db5743ef473	3bd56d06-748c-4bd4-80c9-ade411024ea3	NV002	Lễ tân	\N	letan@ketoandemo.vn	Lễ tân	\N	\N	working	0	\N	2026-11-30 09:14:32.876497+00	2026-11-30 09:14:32.876497+00	f	\N	\N
417555bc-3f60-4029-b13c-4c5f82ffe146	89315cd1-5f2c-4307-b1f5-721d003bce5d	0e17d066-82a1-4c28-828f-1db5743ef473	0016765c-15fb-4c20-89be-63fe7987b3b0	NV003	Kế toán	\N	ketoan@ketoandemo.vn	Kế toán	\N	\N	working	0	\N	2026-11-30 09:14:32.876497+00	2026-11-30 09:14:32.876497+00	f	\N	\N
e826620b-519d-4b7d-b4f7-6b64c3eab806	89315cd1-5f2c-4307-b1f5-721d003bce5d	0e17d066-82a1-4c28-828f-1db5743ef473	\N	MAU01	Vương Thị Hạnh	\N	\N	Kế toán trưởng	\N	2025-10-26	working	0	Dữ liệu mẫu	2026-11-30 09:14:32.892247+00	2026-11-30 09:14:32.892247+00	t	\N	Chứng chỉ hành nghề kế toán, 12 năm làm sổ sách doanh nghiệp.
d542ac02-128c-4964-8ffc-b733c803d3aa	89315cd1-5f2c-4307-b1f5-721d003bce5d	0e17d066-82a1-4c28-828f-1db5743ef473	\N	MAU02	Lương Đức Minh	\N	\N	Chuyên viên thuế	\N	2026-01-24	working	0	Dữ liệu mẫu	2026-11-30 09:14:32.892247+00	2026-11-30 09:14:32.892247+00	t	\N	Kê khai, quyết toán thuế GTGT – TNDN – TNCN đúng hạn.
0a85f1f9-9328-49fc-9319-9b26d6c08cba	89315cd1-5f2c-4307-b1f5-721d003bce5d	0e17d066-82a1-4c28-828f-1db5743ef473	\N	MAU03	Phan Mỹ Duyên	\N	\N	Chuyên viên tư vấn	\N	2026-04-24	working	0	Dữ liệu mẫu	2026-11-30 09:14:32.892247+00	2026-11-30 09:14:32.892247+00	t	\N	Tư vấn thành lập doanh nghiệp, hộ kinh doanh.
af4272b2-dc9e-494b-b678-9de735c2a622	596ba8db-78c6-42b9-a0be-7d22d213afc4	2f18f7c1-e15f-4de8-b6d9-b9c0ecd727b8	dbee4f5a-eb54-4085-94b4-345be8dd0732	NV001	Chủ doanh nghiệp	\N	admin@cafedemo.vn	Giám đốc	\N	\N	working	0	\N	2026-11-30 09:14:33.029342+00	2026-11-30 09:14:33.029342+00	f	\N	\N
ae96fc66-0e81-447a-ae6b-fa599958e4af	596ba8db-78c6-42b9-a0be-7d22d213afc4	2f18f7c1-e15f-4de8-b6d9-b9c0ecd727b8	106e6bcc-7475-4c09-aa05-6e8751255414	NV002	Lễ tân	\N	letan@cafedemo.vn	Lễ tân	\N	\N	working	0	\N	2026-11-30 09:14:33.029342+00	2026-11-30 09:14:33.029342+00	f	\N	\N
95603ce0-1697-425c-ae04-b23b12ce90aa	596ba8db-78c6-42b9-a0be-7d22d213afc4	2f18f7c1-e15f-4de8-b6d9-b9c0ecd727b8	10d819ff-6484-4548-a24b-93e6f70dddce	NV003	Kế toán	\N	ketoan@cafedemo.vn	Kế toán	\N	\N	working	0	\N	2026-11-30 09:14:33.029342+00	2026-11-30 09:14:33.029342+00	f	\N	\N
3f84b91d-2dc2-4f59-8f2f-c19586072f7a	596ba8db-78c6-42b9-a0be-7d22d213afc4	2f18f7c1-e15f-4de8-b6d9-b9c0ecd727b8	\N	MAU01	Huỳnh Văn Phúc	\N	\N	Bếp trưởng	\N	2025-10-26	working	0	Dữ liệu mẫu	2026-11-30 09:14:33.042394+00	2026-11-30 09:14:33.042394+00	t	\N	15 năm đứng bếp, giữ trọn vị món Việt truyền thống.
ee5ddf92-79d4-4a65-a137-e895cb1f2e1a	596ba8db-78c6-42b9-a0be-7d22d213afc4	2f18f7c1-e15f-4de8-b6d9-b9c0ecd727b8	\N	MAU02	Lâm Bảo Trâm	\N	\N	Quản lý ca	\N	2026-01-24	working	0	Dữ liệu mẫu	2026-11-30 09:14:33.042394+00	2026-11-30 09:14:33.042394+00	t	\N	Luôn có mặt để khách được phục vụ chu đáo nhất.
5f034092-d15d-4953-9219-5ec41ff5edf7	596ba8db-78c6-42b9-a0be-7d22d213afc4	2f18f7c1-e15f-4de8-b6d9-b9c0ecd727b8	\N	MAU03	Tạ Minh Khoa	\N	\N	Barista	\N	2026-04-24	working	0	Dữ liệu mẫu	2026-11-30 09:14:33.042394+00	2026-11-30 09:14:33.042394+00	t	\N	Pha chế cà phê phin, cold brew và trà trái cây.
2a9344fb-7e5c-433d-a512-a44c4e47fe4e	fe13d339-0afb-4987-9a07-12d518361de7	9cb2ea5c-76ee-46bd-8cbc-3ec55aee22dd	5369a4b3-fc44-44d3-8467-2cee5d542439	NV001	Chủ doanh nghiệp	\N	admin@khachsandemo.vn	Giám đốc	\N	\N	working	0	\N	2026-11-30 09:14:33.173493+00	2026-11-30 09:14:33.173493+00	f	\N	\N
ac75e723-19b5-429a-8213-42224f330bbd	fe13d339-0afb-4987-9a07-12d518361de7	9cb2ea5c-76ee-46bd-8cbc-3ec55aee22dd	c814a6a9-2300-40ca-ba83-456caa828168	NV002	Lễ tân	\N	letan@khachsandemo.vn	Lễ tân	\N	\N	working	0	\N	2026-11-30 09:14:33.173493+00	2026-11-30 09:14:33.173493+00	f	\N	\N
47276fdd-b6f0-4279-bbdb-a2db4379c988	fe13d339-0afb-4987-9a07-12d518361de7	9cb2ea5c-76ee-46bd-8cbc-3ec55aee22dd	42807396-0aee-4bee-9a90-f167bd86212e	NV003	Kế toán	\N	ketoan@khachsandemo.vn	Kế toán	\N	\N	working	0	\N	2026-11-30 09:14:33.173493+00	2026-11-30 09:14:33.173493+00	f	\N	\N
c3e98227-9d54-4099-ba6d-34d8911e0717	fe13d339-0afb-4987-9a07-12d518361de7	9cb2ea5c-76ee-46bd-8cbc-3ec55aee22dd	\N	MAU01	Châu Ngọc Diệp	\N	\N	Quản lý khách sạn	\N	2025-10-26	working	0	Dữ liệu mẫu	2026-11-30 09:14:33.187853+00	2026-11-30 09:14:33.187853+00	t	\N	Đảm bảo mỗi kỳ nghỉ của khách trọn vẹn và an tâm.
3842e76c-2309-43b5-9ca5-8d83f401bce1	fe13d339-0afb-4987-9a07-12d518361de7	9cb2ea5c-76ee-46bd-8cbc-3ec55aee22dd	\N	MAU02	Kiều Văn Hậu	\N	\N	Lễ tân trưởng	\N	2026-01-24	working	0	Dữ liệu mẫu	2026-11-30 09:14:33.187853+00	2026-11-30 09:14:33.187853+00	t	\N	Hỗ trợ khách 24/7, tư vấn điểm đi chơi quanh khu vực.
017d9315-77e8-4852-91f7-6e31982792ff	fe13d339-0afb-4987-9a07-12d518361de7	9cb2ea5c-76ee-46bd-8cbc-3ec55aee22dd	\N	MAU03	Ông Thị Lan	\N	\N	Trưởng bộ phận buồng phòng	\N	2026-04-24	working	0	Dữ liệu mẫu	2026-11-30 09:14:33.187853+00	2026-11-30 09:14:33.187853+00	t	\N	Phòng luôn sạch, thơm và sẵn sàng đón khách.
406376ce-479d-40da-af8f-ad6489a41461	f9a24496-bdb5-4615-a045-0d0b4e35b36a	9813150b-c5ab-48b0-a4de-ae1c1fed04ca	87339fbc-c2a7-42f6-b841-64428f336291	NV001	Chủ doanh nghiệp	\N	admin@nhahangdemo.vn	Giám đốc	\N	\N	working	0	\N	2026-11-30 09:14:33.314546+00	2026-11-30 09:14:33.314546+00	f	\N	\N
fec1eeda-057f-45e4-8f4d-674292beaf50	f9a24496-bdb5-4615-a045-0d0b4e35b36a	9813150b-c5ab-48b0-a4de-ae1c1fed04ca	82ea8f43-ee45-45e5-950b-04daca0c9231	NV002	Lễ tân	\N	letan@nhahangdemo.vn	Lễ tân	\N	\N	working	0	\N	2026-11-30 09:14:33.314546+00	2026-11-30 09:14:33.314546+00	f	\N	\N
210b288b-ead4-4071-b874-3399d220c700	f9a24496-bdb5-4615-a045-0d0b4e35b36a	9813150b-c5ab-48b0-a4de-ae1c1fed04ca	9b2806b2-a6c3-4945-99e0-88e96364ea2c	NV003	Kế toán	\N	ketoan@nhahangdemo.vn	Kế toán	\N	\N	working	0	\N	2026-11-30 09:14:33.314546+00	2026-11-30 09:14:33.314546+00	f	\N	\N
94e3fcb1-7cb8-4811-814e-e7a145f819d0	f9a24496-bdb5-4615-a045-0d0b4e35b36a	9813150b-c5ab-48b0-a4de-ae1c1fed04ca	\N	MAU01	Huỳnh Văn Phúc	\N	\N	Bếp trưởng	\N	2025-10-26	working	0	Dữ liệu mẫu	2026-11-30 09:14:33.337387+00	2026-11-30 09:14:33.337387+00	t	\N	15 năm đứng bếp, giữ trọn vị món Việt truyền thống.
ecc762fc-7025-452b-ba7d-092b5dae4d96	f9a24496-bdb5-4615-a045-0d0b4e35b36a	9813150b-c5ab-48b0-a4de-ae1c1fed04ca	\N	MAU02	Lâm Bảo Trâm	\N	\N	Quản lý ca	\N	2026-01-24	working	0	Dữ liệu mẫu	2026-11-30 09:14:33.337387+00	2026-11-30 09:14:33.337387+00	t	\N	Luôn có mặt để khách được phục vụ chu đáo nhất.
38b09828-eb54-499e-b5a8-c8f63586e78b	f9a24496-bdb5-4615-a045-0d0b4e35b36a	9813150b-c5ab-48b0-a4de-ae1c1fed04ca	\N	MAU03	Tạ Minh Khoa	\N	\N	Barista	\N	2026-04-24	working	0	Dữ liệu mẫu	2026-11-30 09:14:33.337387+00	2026-11-30 09:14:33.337387+00	t	\N	Pha chế cà phê phin, cold brew và trà trái cây.
a040f6e3-dd5c-4f04-9b50-4e4b545498c4	78d93078-c24e-4897-b9ca-7100e591121b	1ecb3c24-3c8c-40ce-8336-85e13f40eae8	7a98358e-e8f3-48a7-81f5-a6a1d7f59c1d	NV001	Chủ doanh nghiệp	\N	admin@spademo.vn	Giám đốc	\N	\N	working	0	\N	2026-11-30 09:14:33.456087+00	2026-11-30 09:14:33.456087+00	f	\N	\N
0a9a1092-9e4d-40dc-933c-342bfa5779ee	78d93078-c24e-4897-b9ca-7100e591121b	1ecb3c24-3c8c-40ce-8336-85e13f40eae8	e5410958-b26e-4b8e-9011-e296066bb4ba	NV002	Lễ tân	\N	letan@spademo.vn	Lễ tân	\N	\N	working	0	\N	2026-11-30 09:14:33.456087+00	2026-11-30 09:14:33.456087+00	f	\N	\N
e95c1404-09b8-4237-afe8-2d7a1b036fa2	78d93078-c24e-4897-b9ca-7100e591121b	1ecb3c24-3c8c-40ce-8336-85e13f40eae8	b1cb4458-c8d7-4739-a2ce-a484e95e6e63	NV003	Kế toán	\N	ketoan@spademo.vn	Kế toán	\N	\N	working	0	\N	2026-11-30 09:14:33.456087+00	2026-11-30 09:14:33.456087+00	f	\N	\N
f86cf421-6877-4a8b-9e2a-e1d5af779f04	78d93078-c24e-4897-b9ca-7100e591121b	1ecb3c24-3c8c-40ce-8336-85e13f40eae8	\N	MAU01	Ngô Thanh Thảo	\N	\N	Kỹ thuật viên trưởng	\N	2025-10-26	working	0	Dữ liệu mẫu	2026-11-30 09:14:33.471675+00	2026-11-30 09:14:33.471675+00	t	\N	10 năm kinh nghiệm massage trị liệu, chứng chỉ Thái Lan.
c65b9098-a134-479a-a4d2-3939d555a0bf	78d93078-c24e-4897-b9ca-7100e591121b	1ecb3c24-3c8c-40ce-8336-85e13f40eae8	\N	MAU02	Mai Ngọc Anh	\N	\N	Chuyên viên chăm sóc da	\N	2026-01-24	working	0	Dữ liệu mẫu	2026-11-30 09:14:33.471675+00	2026-11-30 09:14:33.471675+00	t	\N	Chuyên điều trị mụn và phục hồi da nhạy cảm.
3d12dd1c-5438-458a-b787-6a3a07b7aa41	78d93078-c24e-4897-b9ca-7100e591121b	1ecb3c24-3c8c-40ce-8336-85e13f40eae8	\N	MAU03	Đỗ Khánh Linh	\N	\N	Tư vấn viên	\N	2026-04-24	working	0	Dữ liệu mẫu	2026-11-30 09:14:33.471675+00	2026-11-30 09:14:33.471675+00	t	\N	Lắng nghe và gợi ý liệu trình phù hợp từng khách.
\.


--
-- Data for Name: invoice_items; Type: TABLE DATA; Schema: public; Owner: -
--

COPY "public"."invoice_items" ("id", "invoice_id", "line_no", "item_code", "item_name", "unit", "quantity", "unit_price", "vat_rate", "amount", "vat_amount") FROM stdin;
83f76625-2524-44b5-9616-ee96b95ebd7e	5db121b3-1f85-4f7a-9149-62333bc45a18	1	\N	Đà Lạt – Thành phố ngàn hoa – người lớn	Khách	2	3290000	8	6580000	526400
436d2528-7905-4360-aa53-4ddf6d612d69	5db121b3-1f85-4f7a-9149-62333bc45a18	2	\N	Đà Lạt – Thành phố ngàn hoa – trẻ em	Khách	1	2490000	8	2490000	199200
5ec61cc4-975b-47d9-8422-86b1c8ad52c2	603e2def-fac8-4e6c-8491-4995e3711f5d	1	\N	Đà Nẵng – Hội An – Bà Nà Hills – người lớn	Khách	2	4590000	8	9180000	734400
727e54a5-6753-4592-b302-02c14b41e9ad	10be1f6e-35be-4990-9feb-4f85778cf94b	1	\N	Hạ Long – Ngủ đêm du thuyền 5 sao – người lớn	Khách	2	2890000	8	5780000	462400
7f2d9109-0b2a-47ec-afa6-53088a4a3649	0589f537-8c9e-494c-8c58-474a5acbb06e	1	\N	Phú Quốc – Grand World – Hòn Thơm – người lớn	Khách	2	6990000	8	13980000	1118400
15c76e09-71cf-47b2-9359-2ae1f47ab938	7e568481-12f7-48ed-a77c-8c3d18068e3b	1	\N	Sa Pa – Chinh phục Fansipan – người lớn	Khách	2	3790000	8	7580000	606400
465e4c9a-b37d-4c48-bfbe-4d6b32816bd9	368704a5-28a7-4ebe-bd30-ab921d882395	1	\N	Đà Lạt – Thành phố ngàn hoa – người lớn	Khách	2	3290000	8	6580000	526400
9d5a3842-7db1-4822-918d-b3e6466a2296	368704a5-28a7-4ebe-bd30-ab921d882395	2	\N	Đà Lạt – Thành phố ngàn hoa – trẻ em	Khách	1	2490000	8	2490000	199200
e0c88962-63c5-4da4-9098-ff45570d238d	36d52305-4c70-48c8-b4bc-e59f42100610	1	\N	Đà Nẵng – Hội An – Bà Nà Hills – người lớn	Khách	2	4590000	8	9180000	734400
a00a318d-c16d-40c9-adee-c1070301fca6	be7ed60b-9be2-48a4-9fe0-f62bbb0a5a13	1	\N	Hạ Long – Ngủ đêm du thuyền 5 sao – người lớn	Khách	2	2890000	8	5780000	462400
b1d63f80-8953-44e7-9a46-ea683b5b168a	ed4beda9-5e1a-46a1-ad30-35d72f379949	1	\N	Miền Tây – Cần Thơ – Chợ nổi Cái Răng – người lớn	Khách	2	1890000	8	3780000	302400
a3ef8567-62f9-4f98-a324-b11fd935eaf1	ed4beda9-5e1a-46a1-ad30-35d72f379949	2	\N	Miền Tây – Cần Thơ – Chợ nổi Cái Răng – trẻ em	Khách	1	1290000	8	1290000	103200
f867bb7e-d023-463f-8562-1a731d169240	bfcaefd3-da40-4cb3-b7d1-c0ddd84ef101	1	\N	Sa Pa – Chinh phục Fansipan – người lớn	Khách	2	3790000	8	7580000	606400
213c137a-37bb-4d3b-bd26-9bedb89748bc	c0514a99-b2f5-45da-bee0-28fcb3f0ecd3	1	\N	Đà Lạt – Thành phố ngàn hoa – người lớn	Khách	2	3290000	8	6580000	526400
6b8ed9fc-a1ff-4965-8584-fd4e0f074d9d	c0514a99-b2f5-45da-bee0-28fcb3f0ecd3	2	\N	Đà Lạt – Thành phố ngàn hoa – trẻ em	Khách	1	2490000	8	2490000	199200
8d6d3278-415c-48f6-a5c0-3d95f96ef876	616f9a05-7f87-40be-a488-55eb5f8cce0a	1	\N	Sa Pa – Chinh phục Fansipan – người lớn	Khách	2	3790000	8	7580000	606400
17683fba-a838-4212-a23b-9c3b18363ed7	5c060e7b-3e1e-4632-ace8-eca2bf825095	1	\N	Kê khai thuế trọn gói (DN nhỏ)	Gói	1	1000000	10	1000000	100000
ea054123-3d27-47ba-8575-ed4017a58e95	3f602977-a4ea-4bb9-887b-6f5a0d90d2d9	1	\N	Kế toán dịch vụ trọn gói	Gói	1	2500000	10	2500000	250000
68d8746d-50cb-45a2-afa3-b32b0da6df96	8e23ce51-4196-46a2-ab60-c104cfaa5c15	1	\N	Thành lập doanh nghiệp	Gói	1	1500000	10	1500000	150000
f530161b-daef-4bfe-b88a-af36616c23d7	038dc484-1ef0-45e6-a9b8-ab07abe1e212	1	\N	Tư vấn miễn phí 30 phút	Gói	1	0	10	0	0
025925d9-2ac4-4a62-b200-cf24569b4389	0a13de4a-c391-41de-ba72-49f7b24dd232	1	\N	Kê khai thuế trọn gói (DN nhỏ)	Gói	1	1000000	10	1000000	100000
326fbc05-2561-429d-8cb0-349e97ecdcfe	60828c6f-1b64-42a3-b90e-399e37a15b68	1	\N	Kế toán dịch vụ trọn gói	Gói	1	2500000	10	2500000	250000
19c9b40f-ff80-48d5-b8a7-66b676e7f25e	39b7120e-3cc6-46eb-93a1-2fa754878323	1	\N	Thành lập doanh nghiệp	Gói	1	1500000	10	1500000	150000
44bddda5-175d-4710-b196-5337b64045cc	5ab2ca38-536a-4950-b0e8-890b17de49d6	1	\N	Quyết toán thuế TNDN cuối năm	Gói	1	3000000	10	3000000	300000
ab9cc6d9-127d-4bff-8ca5-315fec851bbd	4229e5ee-d397-4405-ad88-e4f24b2726af	1	\N	Tư vấn miễn phí 30 phút	Gói	1	0	10	0	0
4be253cc-a194-4544-91a4-3db2c8835a8e	146543b5-170f-4669-82bb-219a44810284	1	\N	Kế toán dịch vụ trọn gói	Gói	1	2500000	10	2500000	250000
322bb3d7-f1de-409c-a887-e013c3111910	19595e49-8ce2-47d0-9204-3dcb922531ee	1	\N	Thành lập doanh nghiệp	Gói	1	1500000	10	1500000	150000
414806a1-58c1-4c88-8d52-4b36741f0099	f007e4d1-a737-46cd-9626-cbea72a09e33	1	\N	Thành lập doanh nghiệp	Gói	1	1500000	10	1500000	150000
b52af1ad-ca02-43fb-837f-de32e92ab341	05d69b4a-d001-477d-910c-1d4e036d7c79	1	\N	Cà phê sữa đá	Phần	1	35000	8	35000	2800
bb167d4f-5d15-46d7-b9c1-bdd4960987dc	05d69b4a-d001-477d-910c-1d4e036d7c79	2	\N	Cold brew cam sả	Phần	2	55000	8	110000	8800
76ab0b5b-cd90-49fa-b947-c553fab92447	05d69b4a-d001-477d-910c-1d4e036d7c79	3	\N	Trà sen vàng	Phần	3	49000	8	147000	11760
9886e956-de27-45bc-a08d-45b383f1afbb	8021dbfd-7437-4a13-8a46-f45144f50634	1	\N	Bạc xỉu	Phần	2	39000	8	78000	6240
24bc36aa-b95d-4437-8c16-e5b1d1e3f6a6	8021dbfd-7437-4a13-8a46-f45144f50634	2	\N	Trà đào cam sả	Phần	3	45000	8	135000	10800
9ac7b01b-6c86-4278-9989-f04d581414c7	8021dbfd-7437-4a13-8a46-f45144f50634	3	\N	Matcha đá xay	Phần	1	59000	8	59000	4720
2afd5e1b-9aa4-4c00-a0fd-feec906d753d	41643ccf-f569-45fe-aa4a-722a37032406	1	\N	Cà phê muối	Phần	3	45000	8	135000	10800
1c4132a8-5461-4f18-bee0-386aa1a20052	41643ccf-f569-45fe-aa4a-722a37032406	2	\N	Trà sen vàng	Phần	1	49000	8	49000	3920
46cf10c7-0400-4b41-8d50-48cfae650e3f	41643ccf-f569-45fe-aa4a-722a37032406	3	\N	Croissant bơ	Phần	2	35000	8	70000	5600
65a5fbd0-f55a-48c8-a511-3af2b421007d	af0c2785-09c3-4cec-be29-791806be6081	1	\N	Trà đào cam sả	Phần	2	45000	8	90000	7200
bb91df8f-9cd8-4183-ae40-5b517581b643	af0c2785-09c3-4cec-be29-791806be6081	2	\N	Croissant bơ	Phần	3	35000	8	105000	8400
09789ced-7057-4d7d-9b97-9456772f6e76	af0c2785-09c3-4cec-be29-791806be6081	3	\N	Cà phê sữa đá	Phần	1	35000	8	35000	2800
4050d839-c48e-4049-8eb7-04526b50e79e	b2f19111-dfb9-4a8b-8dc6-7cab9a72aa46	1	\N	Trà sen vàng	Phần	3	49000	8	147000	11760
9e65810c-812c-4ae9-86dc-80ea6e55ecaf	b2f19111-dfb9-4a8b-8dc6-7cab9a72aa46	2	\N	Tiramisu	Phần	1	49000	8	49000	3920
bc9d049f-d56f-4306-ab89-e4822153d40c	b2f19111-dfb9-4a8b-8dc6-7cab9a72aa46	3	\N	Bạc xỉu	Phần	2	39000	8	78000	6240
5105ae9b-b4b5-4369-960a-87547553a430	9c88ef7a-4767-43f6-8fe4-7f95ed584cc2	1	\N	Matcha đá xay	Phần	1	59000	8	59000	4720
5f586777-69cf-4a22-a875-f5737705c6bc	9c88ef7a-4767-43f6-8fe4-7f95ed584cc2	2	\N	Cà phê sữa đá	Phần	2	35000	8	70000	5600
fe77fae1-5461-4ce2-b5bb-6f499abaf7e9	9c88ef7a-4767-43f6-8fe4-7f95ed584cc2	3	\N	Cà phê muối	Phần	3	45000	8	135000	10800
f9f69681-8e69-43e3-b722-e77bfada166f	a5e461c1-8b4a-48bc-899f-66f3d66344d9	1	\N	Croissant bơ	Phần	2	35000	8	70000	5600
1b9e9b4a-91c4-4bee-ac3e-a6e5ccc9c27d	a5e461c1-8b4a-48bc-899f-66f3d66344d9	2	\N	Bạc xỉu	Phần	3	39000	8	117000	9360
0957974b-4f5a-4266-a955-bede292960de	a5e461c1-8b4a-48bc-899f-66f3d66344d9	3	\N	Cold brew cam sả	Phần	1	55000	8	55000	4400
15a813c8-d1bd-49ec-8b29-53b9683d42b9	4ca5f6b7-1024-47e4-bb66-5880b696b0b2	1	\N	Tiramisu	Phần	3	49000	8	147000	11760
b34b1c64-bb84-4272-a40c-64d0be9c03ee	4ca5f6b7-1024-47e4-bb66-5880b696b0b2	2	\N	Cà phê muối	Phần	1	45000	8	45000	3600
8598b7e1-69bc-4918-8da3-af4a16358dc3	4ca5f6b7-1024-47e4-bb66-5880b696b0b2	3	\N	Trà đào cam sả	Phần	2	45000	8	90000	7200
cf194814-2fc6-4fdf-bb5a-1522a7c23852	a0a0471e-0af3-4af8-a0e9-8d09eaed3261	1	\N	Cà phê sữa đá	Phần	1	35000	8	35000	2800
be2d5bf9-7bd9-4267-b466-ed807c715280	a0a0471e-0af3-4af8-a0e9-8d09eaed3261	2	\N	Cold brew cam sả	Phần	2	55000	8	110000	8800
c1c1151e-4bfe-4aa7-85ef-7f7836440f76	a0a0471e-0af3-4af8-a0e9-8d09eaed3261	3	\N	Trà sen vàng	Phần	3	49000	8	147000	11760
3af9bb67-886e-46a2-aeb5-233562a0548b	a1bf4915-049a-4f05-bf22-dcaade58594b	1	\N	Cà phê muối	Phần	3	45000	8	135000	10800
68cb341e-843d-4298-9e1d-cefc33729a29	a1bf4915-049a-4f05-bf22-dcaade58594b	2	\N	Trà sen vàng	Phần	1	49000	8	49000	3920
cb6a1c05-d226-4918-b10a-40b6d4039e79	a1bf4915-049a-4f05-bf22-dcaade58594b	3	\N	Croissant bơ	Phần	2	35000	8	70000	5600
8038b32e-1c8b-4dd5-a9b0-9692110c5425	743d4745-f252-405d-a9b5-989aaa719167	1	\N	Cold brew cam sả	Phần	1	55000	8	55000	4400
03f62a06-f2a8-4467-bf24-f330aba53859	743d4745-f252-405d-a9b5-989aaa719167	2	\N	Matcha đá xay	Phần	2	59000	8	118000	9440
fd0f47bd-8e13-4e66-b87c-bbcad7775879	743d4745-f252-405d-a9b5-989aaa719167	3	\N	Tiramisu	Phần	3	49000	8	147000	11760
8292a6ce-2c30-4347-af34-be8df7989c71	411fb91b-e074-4adf-afa2-ce8bc7498e51	1	\N	Tiramisu	Phần	3	49000	8	147000	11760
bbf5c228-e35e-4861-93f5-7bc512f461fe	411fb91b-e074-4adf-afa2-ce8bc7498e51	2	\N	Cà phê muối	Phần	1	45000	8	45000	3600
148c4d97-d866-4264-9c9f-9e3791728d72	411fb91b-e074-4adf-afa2-ce8bc7498e51	3	\N	Trà đào cam sả	Phần	2	45000	8	90000	7200
2cc107ff-cbe4-4226-abe9-3ddba1f0031c	be49a3e1-4185-4ef8-8cea-19113ea9494b	1	\N	Phòng Standard	Đêm	1	650000	8	650000	52000
89b91beb-ad25-4c5d-aee9-04860629a4f6	e014a51b-0b62-4a18-905f-6a248bc60fbb	1	\N	Phòng Deluxe hướng biển	Đêm	2	1150000	8	2300000	184000
0cec0fc7-ee62-43a5-8534-a5f0aa0e1670	33f96439-ba88-4a97-88e4-a7ff8fbf832d	1	\N	Phòng Family	Đêm	1	1550000	8	1550000	124000
576aa4d3-540a-406b-ad9b-1f77b1d03247	650196d6-1a89-449c-8d60-a2ff08f8be8e	1	\N	Phòng Deluxe hướng biển	Đêm	1	1150000	8	1150000	92000
d28a962a-6197-406d-9a8f-0bf8aa505975	cc3b6170-bc50-4e9c-a06a-af60ad3b3c02	1	\N	Phòng Family	Đêm	2	1550000	8	3100000	248000
48e9cb48-8bee-48f7-83d4-27412ba0d04f	a766c9d7-64ab-4102-9752-671ddd0d162f	1	\N	Phòng Standard	Đêm	1	650000	8	650000	52000
8eaf2c32-ee3e-403c-ac93-b1623a755c7e	ed6fc4d1-1fd0-4ee4-82a8-69a951de12a7	1	\N	Phòng Deluxe hướng biển	Đêm	2	1150000	8	2300000	184000
ab5afe42-deef-47b0-ab6e-1aa5c21c72d6	4a26fb90-3a84-4c6b-8152-4a2278625029	1	\N	Phòng Family	Đêm	1	1550000	8	1550000	124000
49f11c75-6820-438b-aaaf-c76440dd2f72	9d8f6cdf-5267-4e4b-9e14-50bb931fddc0	1	\N	Phòng Standard	Đêm	2	650000	8	1300000	104000
13a78f6a-374e-43c2-ac66-08687b4f2ad5	c97dd1fd-e0bd-4c62-8d46-0bf86b312538	1	\N	Phòng Family	Đêm	2	1550000	8	3100000	248000
56c8c42f-0ae7-44ea-8e31-ff21dae258f6	e973de87-e298-41ec-a9c4-c635199a1565	1	\N	Phòng Standard	Đêm	1	650000	8	650000	52000
4cee4979-1ce4-4e0a-b2e2-7cd223b18015	a2834392-9389-4e4b-84b6-be741866a735	1	\N	Phòng Family	Đêm	2	1550000	8	3100000	248000
3ca6a965-0487-48c2-a4ef-4bf5631071b8	1d6dd45c-9f47-4e75-aa5f-ead7e392811b	1	\N	Gỏi cuốn tôm thịt	Phần	1	65000	8	65000	5200
1fad91d7-dddc-4d8f-bb83-960f1bb1a8b8	1d6dd45c-9f47-4e75-aa5f-ead7e392811b	2	\N	Gà nướng mật ong	Phần	2	199000	8	398000	31840
7dc61efc-3afc-4867-8f90-48a3582f3c13	1d6dd45c-9f47-4e75-aa5f-ead7e392811b	3	\N	Lẩu thái hải sản	Phần	3	399000	8	1197000	95760
f4b007c0-226a-4556-93f5-2a0af847a29c	1a61f404-5833-4519-9275-b92ff47ad229	1	\N	Chả giò hải sản	Phần	2	89000	8	178000	14240
d47a3d4a-0be4-4bd2-a352-8f4e9a97cf5f	1a61f404-5833-4519-9275-b92ff47ad229	2	\N	Bò lúc lắc	Phần	3	219000	8	657000	52560
c7bd14b7-4209-4814-8704-656b1aa16b5b	1a61f404-5833-4519-9275-b92ff47ad229	3	\N	Chè khúc bạch	Phần	1	45000	8	45000	3600
d8680642-e810-436e-b8dc-70101343bc56	ab2a8c10-ce3b-4cb3-9736-f5b110425074	1	\N	Cá kho tộ	Phần	3	149000	8	447000	35760
1bfa3242-10a2-4215-bf0d-d9102e61fbcb	ab2a8c10-ce3b-4cb3-9736-f5b110425074	2	\N	Lẩu thái hải sản	Phần	1	399000	8	399000	31920
633a3d66-7e89-478b-9d12-c7c000a7b4c7	ab2a8c10-ce3b-4cb3-9736-f5b110425074	3	\N	Nước ép cam	Phần	2	49000	8	98000	7840
0e4d1764-66d3-4020-a52d-34576ce3ec89	cedd66e6-3b5f-41e8-893b-26d9c9ff9f14	1	\N	Bò lúc lắc	Phần	2	219000	8	438000	35040
cc313569-655d-4a9d-9440-6eb94b35bbef	cedd66e6-3b5f-41e8-893b-26d9c9ff9f14	2	\N	Nước ép cam	Phần	3	49000	8	147000	11760
c0714c9c-2cba-41d4-9477-3b8f836d9902	cedd66e6-3b5f-41e8-893b-26d9c9ff9f14	3	\N	Chả giò hải sản	Phần	1	89000	8	89000	7120
cff0dc6f-2bd6-469d-952a-eedff4bd4066	1987de10-1686-46b1-a354-527f0d3e187e	1	\N	Lẩu thái hải sản	Phần	3	399000	8	1197000	95760
70213ee6-98fb-4d43-a709-065d966f2386	1987de10-1686-46b1-a354-527f0d3e187e	2	\N	Gỏi cuốn tôm thịt	Phần	1	65000	8	65000	5200
323da2b0-0dc6-4660-8239-3faa3e255964	1987de10-1686-46b1-a354-527f0d3e187e	3	\N	Cá kho tộ	Phần	2	149000	8	298000	23840
74544902-6b8c-4681-a0b2-fe858e3b7371	9e5540e3-dea8-442a-a258-f46c0e9e15df	1	\N	Chè khúc bạch	Phần	1	45000	8	45000	3600
b7274fe6-d35b-4f4d-b026-5b159dd536c6	9e5540e3-dea8-442a-a258-f46c0e9e15df	2	\N	Chả giò hải sản	Phần	2	89000	8	178000	14240
5ec7f13d-3dc7-42b8-959a-f88730061270	9e5540e3-dea8-442a-a258-f46c0e9e15df	3	\N	Gà nướng mật ong	Phần	3	199000	8	597000	47760
4eba1bc9-351b-4fc7-85fe-a36eaf53a53c	2e02025c-1c76-49d9-9bf7-26da4fc5a095	1	\N	Nước ép cam	Phần	2	49000	8	98000	7840
f485b6ac-f4e2-4352-bf1d-a28a676d4b75	2e02025c-1c76-49d9-9bf7-26da4fc5a095	2	\N	Cá kho tộ	Phần	3	149000	8	447000	35760
489806ee-7792-40cc-9ff5-306afcd00701	2e02025c-1c76-49d9-9bf7-26da4fc5a095	3	\N	Bò lúc lắc	Phần	1	219000	8	219000	17520
bbf26aca-c369-4e30-af62-f411324d63eb	c8d6a01a-7654-46c5-be83-4d6d2384d379	1	\N	Gỏi cuốn tôm thịt	Phần	3	65000	8	195000	15600
72fadf46-7b1d-44bc-a3e4-1cbc901a35c2	c8d6a01a-7654-46c5-be83-4d6d2384d379	2	\N	Gà nướng mật ong	Phần	1	199000	8	199000	15920
6c096f81-220a-4668-9ae5-64c871abe2c1	c8d6a01a-7654-46c5-be83-4d6d2384d379	3	\N	Lẩu thái hải sản	Phần	2	399000	8	798000	63840
b510d10f-6bc7-4065-b023-39223133cd18	b1fdc662-873b-4122-a874-e7566bb8d78f	1	\N	Chả giò hải sản	Phần	1	89000	8	89000	7120
6d373a50-c987-4755-8204-8fc1d2d5b69b	b1fdc662-873b-4122-a874-e7566bb8d78f	2	\N	Bò lúc lắc	Phần	2	219000	8	438000	35040
1111c863-8044-4f2a-a301-ad0eccecd765	b1fdc662-873b-4122-a874-e7566bb8d78f	3	\N	Chè khúc bạch	Phần	3	45000	8	135000	10800
a48f5593-d125-4f6a-a1c5-f86ed7336bac	14e95979-4fd8-4b3d-861a-7135f6b8e7f6	1	\N	Gà nướng mật ong	Phần	3	199000	8	597000	47760
acbb2456-f383-4929-8763-1be2f03c4453	14e95979-4fd8-4b3d-861a-7135f6b8e7f6	2	\N	Chè khúc bạch	Phần	1	45000	8	45000	3600
c2ffe06c-adf7-4298-9ea5-6ad8a2354a03	14e95979-4fd8-4b3d-861a-7135f6b8e7f6	3	\N	Gỏi cuốn tôm thịt	Phần	2	65000	8	130000	10400
f4ebe39c-889a-4965-a1e5-9d265c0e4e26	661e3ae9-ef1a-48c8-a0ed-7ccc01e7e35d	1	\N	Bò lúc lắc	Phần	1	219000	8	219000	17520
a92949d8-a888-4509-bd62-c077d5fe6f0d	661e3ae9-ef1a-48c8-a0ed-7ccc01e7e35d	2	\N	Nước ép cam	Phần	2	49000	8	98000	7840
97e645b4-afa8-4647-ad9c-a076c99bc9c5	661e3ae9-ef1a-48c8-a0ed-7ccc01e7e35d	3	\N	Chả giò hải sản	Phần	3	89000	8	267000	21360
6cac52b6-d307-4132-a429-eae324e4fb4b	0e2244d5-969a-4c75-ac80-b16195d11bdf	1	\N	Chả giò hải sản	Phần	3	89000	8	267000	21360
067f7e78-6240-4d05-86f9-dfd7e9180bf2	0e2244d5-969a-4c75-ac80-b16195d11bdf	2	\N	Bò lúc lắc	Phần	1	219000	8	219000	17520
71889b60-6052-4b9c-b0b8-ae90d7fa204b	0e2244d5-969a-4c75-ac80-b16195d11bdf	3	\N	Chè khúc bạch	Phần	2	45000	8	90000	7200
3b34ab0d-6295-4d84-b98d-bc2d4b15593c	f9555bf8-c5f5-4f38-bd29-91a0721c7361	1	\N	Massage body đá nóng	Lượt	1	450000	8	450000	36000
b579cf6a-f1ff-4c1a-9e9c-2fac9e9a3918	6e1effb8-cd2b-4ece-b9cd-a82a77c1dcdb	1	\N	Massage cổ vai gáy	Lượt	1	250000	8	250000	20000
b31c43d1-9487-4916-ad76-42a454f87946	5fbae44e-642f-4303-bcff-8695a295f820	1	\N	Bấm huyệt chân	Lượt	1	200000	8	200000	16000
720aae3f-f5a8-4c08-942c-9d19cb228f59	f9bdc81b-f43e-4945-a2da-a4cca68dc9e0	1	\N	Trị mụn chuẩn y khoa	Lượt	1	550000	8	550000	44000
c123b4fa-ca1c-44b7-83a1-1200faf08c8a	411d279d-4186-47db-8cd2-3a32520e8acc	1	\N	Gói Lotus 2 giờ	Lượt	1	990000	8	990000	79200
d60c6f23-222d-44d6-b24d-6f1a62a40b9d	3e633d5b-299e-4de1-a420-a55723c64b23	1	\N	Massage body đá nóng	Lượt	1	450000	8	450000	36000
0e6daee0-dc9b-4cdb-be70-8774bff2297d	fb64e93f-fc05-4ada-a965-5454e2d09b1d	1	\N	Massage cổ vai gáy	Lượt	1	250000	8	250000	20000
2fb423cd-68c1-42e2-88a6-b1bb2abc9a10	60923408-2e10-4ec9-83c9-0b9d78eaa76b	1	\N	Bấm huyệt chân	Lượt	1	200000	8	200000	16000
f17eb87b-2ae8-4614-98f0-01c9a3e12862	d9d28f7a-4b55-4047-a329-f839201970ef	1	\N	Chăm sóc da mặt cơ bản	Lượt	1	350000	8	350000	28000
34033799-430f-47d1-a9bb-65b9b79590e8	133314ab-d2c8-49f6-a4f8-83a09f496878	1	\N	Gói Lotus 2 giờ	Lượt	1	990000	8	990000	79200
389919ab-5374-45cf-b9a1-342660e69192	59536bf7-7d82-4e8a-8f63-e5573ca44a2c	1	\N	Massage body đá nóng	Lượt	1	450000	8	450000	36000
ca61536d-cb88-44fd-bce5-fe4182316970	1684fb32-6ee3-41e4-b95d-50beb2a45c57	1	\N	Gói Lotus 2 giờ	Lượt	1	990000	8	990000	79200
\.


--
-- Data for Name: invoices; Type: TABLE DATA; Schema: public; Owner: -
--

COPY "public"."invoices" ("id", "tenant_id", "code", "booking_id", "customer_id", "buyer_name", "buyer_legal_name", "buyer_tax_code", "buyer_address", "buyer_email", "buyer_phone", "issue_date", "status", "subtotal", "discount", "vat_amount", "total", "paid_amount", "bank_account_id", "payment_ref", "public_token", "einvoice_status", "einvoice_data", "note", "created_by", "created_at", "updated_at") FROM stdin;
5db121b3-1f85-4f7a-9149-62333bc45a18	36a3370b-74a2-4118-98d0-325707c77da7	DL261117-YNYQ	d1e81c27-17cc-4473-adf8-9eccad70bc1f	9bccf752-9acf-433a-a414-6a3d55fc30af	Nguyễn Thu Hà	\N	\N	\N	thuha@example.com	0988000101	2026-11-17	paid	9070000	0	725600	9795600	9795600	vcb-main	DL261117YNYQ DULICHDEMO	jD2NIhviJVhQ-KkSpXfBJhUr	none	\N	Dữ liệu mẫu	\N	2026-11-17 13:00:00+00	2026-11-17 13:00:00+00
603e2def-fac8-4e6c-8491-4995e3711f5d	36a3370b-74a2-4118-98d0-325707c77da7	DL261119-WEJM	c951ebf3-50be-409a-91be-c0025386d074	743d2c22-dd10-4080-aeda-b7dd147ffea5	Trần Quốc Việt	\N	\N	\N	\N	0988000102	2026-11-19	paid	9180000	0	734400	9914400	9914400	vcb-main	DL261119WEJM DULICHDEMO	cFV_ANhqPFVd7uvYqWoZsXK0	none	\N	Dữ liệu mẫu	\N	2026-11-19 13:00:00+00	2026-11-19 13:00:00+00
10be1f6e-35be-4990-9feb-4f85778cf94b	36a3370b-74a2-4118-98d0-325707c77da7	DL261119-6TMX	a0eee4be-b61e-4121-b142-4bdffb1ce1dc	2cd71ad1-e57f-4310-8124-838358c9f27f	Lê Minh Châu	\N	\N	\N	minhchau@example.com	0988000103	2026-11-19	paid	5780000	0	462400	6242400	6242400	vcb-main	DL2611196TMX DULICHDEMO	ljmGcqcDy17ItF2kDNr-6Fy9	none	\N	Dữ liệu mẫu	\N	2026-11-19 13:00:00+00	2026-11-19 13:00:00+00
0589f537-8c9e-494c-8c58-474a5acbb06e	36a3370b-74a2-4118-98d0-325707c77da7	DL261122-7A9W	864bc4a0-0489-4587-bb03-a4c0df00188a	525c09cd-1237-4ee5-be86-ff97bdd597ab	Hoàng Thị Mai	\N	\N	\N	mai.hoang@example.com	0988000105	2026-11-22	paid	13980000	0	1118400	15098400	15098400	vcb-main	DL2611227A9W DULICHDEMO	Wij9yiZ03GRLlx_gPLIB9-y0	none	\N	Dữ liệu mẫu	\N	2026-11-22 13:00:00+00	2026-11-22 13:00:00+00
7e568481-12f7-48ed-a77c-8c3d18068e3b	36a3370b-74a2-4118-98d0-325707c77da7	DL261123-637J	ed0f4e5e-5846-4e44-966d-e87ad74900f3	1636d007-73c2-4fd8-b6a9-e75c624ca602	Võ Đức Thắng	\N	\N	\N	\N	0988000106	2026-11-23	paid	7580000	0	606400	8186400	8186400	vcb-main	DL261123637J DULICHDEMO	7w-SbIJ5A1gwIqctvVzAhxII	none	\N	Dữ liệu mẫu	\N	2026-11-23 13:00:00+00	2026-11-23 13:00:00+00
368704a5-28a7-4ebe-bd30-ab921d882395	36a3370b-74a2-4118-98d0-325707c77da7	DL261123-ETU6	64ffec11-e63f-4a5d-820b-122f813612e3	fe9d3ffd-0336-40f1-8a81-cb7428c3a1fa	Đặng Ngọc Ánh	\N	\N	\N	ngocanh@example.com	0988000107	2026-11-23	paid	9070000	0	725600	9795600	9795600	vcb-main	DL261123ETU6 DULICHDEMO	52mBMznsFqotsH1FDIxscsre	none	\N	Dữ liệu mẫu	\N	2026-11-23 13:00:00+00	2026-11-23 13:00:00+00
36d52305-4c70-48c8-b4bc-e59f42100610	36a3370b-74a2-4118-98d0-325707c77da7	DL261124-4B2B	631ad4d9-5ba8-4a86-a7af-e97fc985dced	9c589863-970f-4e7d-b1ba-e88fd4ac7338	Bùi Thanh Tùng	\N	\N	\N	\N	0988000108	2026-11-24	paid	9180000	0	734400	9914400	9914400	vcb-main	DL2611244B2B DULICHDEMO	tY_qKgd4Z96Ogkz0v9QPQjbc	none	\N	Dữ liệu mẫu	\N	2026-11-24 13:00:00+00	2026-11-24 13:00:00+00
be7ed60b-9be2-48a4-9fe0-f62bbb0a5a13	36a3370b-74a2-4118-98d0-325707c77da7	DL261126-3TGP	b0c15e41-cdd2-4180-8790-11966dde6e48	9bccf752-9acf-433a-a414-6a3d55fc30af	Nguyễn Thu Hà	\N	\N	\N	thuha@example.com	0988000101	2026-11-26	paid	5780000	0	462400	6242400	6242400	vcb-main	DL2611263TGP DULICHDEMO	K3ji_hgAKVFXo7LGnpgCOn40	none	\N	Dữ liệu mẫu	\N	2026-11-26 13:00:00+00	2026-11-26 13:00:00+00
ed4beda9-5e1a-46a1-ad30-35d72f379949	36a3370b-74a2-4118-98d0-325707c77da7	DL261127-G2CS	cc1cae1d-c82a-47f6-b674-a47bf8d9ece3	743d2c22-dd10-4080-aeda-b7dd147ffea5	Trần Quốc Việt	\N	\N	\N	\N	0988000102	2026-11-27	paid	5070000	0	405600	5475600	5475600	vcb-main	DL261127G2CS DULICHDEMO	sjAYv-KUPHIGASuUjpZ3dyhe	none	\N	Dữ liệu mẫu	\N	2026-11-27 13:00:00+00	2026-11-27 13:00:00+00
bfcaefd3-da40-4cb3-b7d1-c0ddd84ef101	36a3370b-74a2-4118-98d0-325707c77da7	DL261128-TKF3	509305b6-0ad8-4dd5-bc04-5380109f5715	dc0f7590-e193-4c0a-8395-6dd202427052	Phạm Gia Bảo	\N	\N	\N	\N	0988000104	2026-11-28	issued	7580000	0	606400	8186400	0	vcb-main	DL261128TKF3 DULICHDEMO	Syec9ZnylZMkRsk0MddS57Aw	none	\N	Dữ liệu mẫu	\N	2026-11-28 13:00:00+00	2026-11-28 13:00:00+00
c0514a99-b2f5-45da-bee0-28fcb3f0ecd3	36a3370b-74a2-4118-98d0-325707c77da7	DL261129-2SXU	878ad22b-b98b-49c7-8849-0a1bbcd74953	525c09cd-1237-4ee5-be86-ff97bdd597ab	Hoàng Thị Mai	\N	\N	\N	mai.hoang@example.com	0988000105	2026-11-29	issued	9070000	0	725600	9795600	2939000	vcb-main	DL2611292SXU DULICHDEMO	6SvU9P_-29ue55cimo0rNZg6	none	\N	Dữ liệu mẫu	\N	2026-11-29 13:00:00+00	2026-11-29 13:00:00+00
616f9a05-7f87-40be-a488-55eb5f8cce0a	36a3370b-74a2-4118-98d0-325707c77da7	DL261203-N6XD	25d66063-25cb-468f-98d4-13aa9ca30555	743d2c22-dd10-4080-aeda-b7dd147ffea5	Trần Quốc Việt	\N	\N	\N	\N	0988000102	2026-11-30	issued	7580000	0	606400	8186400	0	vcb-main	DL261203N6XD DULICHDEMO	Z3Zrw7k8wNpcPGBi_rtUQM9w	none	\N	Dữ liệu mẫu	\N	2026-11-30 09:14:32.84+00	2026-11-30 09:14:32.84+00
5c060e7b-3e1e-4632-ace8-eca2bf825095	89315cd1-5f2c-4307-b1f5-721d003bce5d	KE261117-VVGJ	42d2cb96-d3a4-45ec-936a-73a83bc016ef	07b89856-4c55-4023-ae36-dc0b478c506b	Nguyễn Thu Hà	\N	\N	\N	thuha@example.com	0988000101	2026-11-17	paid	1000000	0	100000	1100000	1100000	vcb-main	KE261117VVGJ KETOANDEMO	RyZlWNkIe1azsAhrdIkbh-kW	none	\N	Dữ liệu mẫu	\N	2026-11-17 13:00:00+00	2026-11-17 13:00:00+00
3f602977-a4ea-4bb9-887b-6f5a0d90d2d9	89315cd1-5f2c-4307-b1f5-721d003bce5d	KE261119-97GZ	ffdc3c66-5b69-43fc-ac96-6409ec3093b1	4a65a893-f776-424b-9f35-9b67ba0f112d	Trần Quốc Việt	\N	\N	\N	\N	0988000102	2026-11-19	paid	2500000	0	250000	2750000	2750000	vcb-main	KE26111997GZ KETOANDEMO	GOFC9oLbVcI-UEkWpKgYLb8N	none	\N	Dữ liệu mẫu	\N	2026-11-19 13:00:00+00	2026-11-19 13:00:00+00
8e23ce51-4196-46a2-ab60-c104cfaa5c15	89315cd1-5f2c-4307-b1f5-721d003bce5d	KE261119-RQDR	36be3fc4-868f-40f9-a9af-ca9180066817	feb098ec-6751-416b-b593-2eba57cfc807	Lê Minh Châu	\N	\N	\N	minhchau@example.com	0988000103	2026-11-19	paid	1500000	0	150000	1650000	1650000	vcb-main	KE261119RQDR KETOANDEMO	5UBaO-cT2AcHs2lAmADGxtM2	none	\N	Dữ liệu mẫu	\N	2026-11-19 13:00:00+00	2026-11-19 13:00:00+00
038dc484-1ef0-45e6-a9b8-ab07abe1e212	89315cd1-5f2c-4307-b1f5-721d003bce5d	KE261122-P44C	9b0b0c21-ff2d-4591-99f1-d3e90cd1dcd1	2b2f603d-4fc9-491e-8b39-1d114205047a	Hoàng Thị Mai	\N	\N	\N	mai.hoang@example.com	0988000105	2026-11-22	paid	0	0	0	0	0	vcb-main	KE261122P44C KETOANDEMO	J_JZiscgUJIuYT1RCs2WFc0f	none	\N	Dữ liệu mẫu	\N	2026-11-22 13:00:00+00	2026-11-22 13:00:00+00
0a13de4a-c391-41de-ba72-49f7b24dd232	89315cd1-5f2c-4307-b1f5-721d003bce5d	KE261123-88WS	a8aacaba-185d-4240-a24c-fb87d1076767	747212e0-7fbf-43fe-86e1-3ec34b412b7c	Võ Đức Thắng	\N	\N	\N	\N	0988000106	2026-11-23	paid	1000000	0	100000	1100000	1100000	vcb-main	KE26112388WS KETOANDEMO	Z1CPRi10CUmmQkoqK7GiT86n	none	\N	Dữ liệu mẫu	\N	2026-11-23 13:00:00+00	2026-11-23 13:00:00+00
60828c6f-1b64-42a3-b90e-399e37a15b68	89315cd1-5f2c-4307-b1f5-721d003bce5d	KE261123-FZAQ	9a7ce3f2-6905-4c17-a556-9e6becdacb65	7b1fa80c-c206-4918-a117-2b0df4ba6961	Đặng Ngọc Ánh	\N	\N	\N	ngocanh@example.com	0988000107	2026-11-23	paid	2500000	0	250000	2750000	2750000	vcb-main	KE261123FZAQ KETOANDEMO	juAVK2qbYNg9rHkgebt0b2Pj	none	\N	Dữ liệu mẫu	\N	2026-11-23 13:00:00+00	2026-11-23 13:00:00+00
39b7120e-3cc6-46eb-93a1-2fa754878323	89315cd1-5f2c-4307-b1f5-721d003bce5d	KE261124-NCHQ	24a44e40-19f7-4621-9095-2d73bd3a6eec	f5706b5e-18f6-4909-9ef6-a88eeabaa65a	Bùi Thanh Tùng	\N	\N	\N	\N	0988000108	2026-11-24	paid	1500000	0	150000	1650000	1650000	vcb-main	KE261124NCHQ KETOANDEMO	1BId27eNXYeMfV0d3vh0CAad	none	\N	Dữ liệu mẫu	\N	2026-11-24 13:00:00+00	2026-11-24 13:00:00+00
5ab2ca38-536a-4950-b0e8-890b17de49d6	89315cd1-5f2c-4307-b1f5-721d003bce5d	KE261126-R982	17fbd88d-fdff-4b4f-bf54-9eebfea15fc1	07b89856-4c55-4023-ae36-dc0b478c506b	Nguyễn Thu Hà	\N	\N	\N	thuha@example.com	0988000101	2026-11-26	paid	3000000	0	300000	3300000	3300000	vcb-main	KE261126R982 KETOANDEMO	DhKG4Mw5dT-HSBEminX1bd3a	none	\N	Dữ liệu mẫu	\N	2026-11-26 13:00:00+00	2026-11-26 13:00:00+00
4229e5ee-d397-4405-ad88-e4f24b2726af	89315cd1-5f2c-4307-b1f5-721d003bce5d	KE261127-GCD7	78617825-5332-4d24-b584-31c8d54bf7d7	4a65a893-f776-424b-9f35-9b67ba0f112d	Trần Quốc Việt	\N	\N	\N	\N	0988000102	2026-11-27	paid	0	0	0	0	0	vcb-main	KE261127GCD7 KETOANDEMO	L8DJO9K9DbyLgdSAGmXkboTJ	none	\N	Dữ liệu mẫu	\N	2026-11-27 13:00:00+00	2026-11-27 13:00:00+00
146543b5-170f-4669-82bb-219a44810284	89315cd1-5f2c-4307-b1f5-721d003bce5d	KE261128-F6HU	714789c9-5e4a-472b-97c7-6d9e98df12de	b31ae069-4e08-4945-a8ea-21bf5be2b120	Phạm Gia Bảo	\N	\N	\N	\N	0988000104	2026-11-28	issued	2500000	0	250000	2750000	0	vcb-main	KE261128F6HU KETOANDEMO	cJoTrr3xhO5rDtWZbHyzCDlP	none	\N	Dữ liệu mẫu	\N	2026-11-28 13:00:00+00	2026-11-28 13:00:00+00
19595e49-8ce2-47d0-9204-3dcb922531ee	89315cd1-5f2c-4307-b1f5-721d003bce5d	KE261129-NMS3	3968e108-fe33-480f-8b77-d562026c29a7	2b2f603d-4fc9-491e-8b39-1d114205047a	Hoàng Thị Mai	\N	\N	\N	mai.hoang@example.com	0988000105	2026-11-29	issued	1500000	0	150000	1650000	495000	vcb-main	KE261129NMS3 KETOANDEMO	bzyqd0W7USml8fDxPjE2izzd	none	\N	Dữ liệu mẫu	\N	2026-11-29 13:00:00+00	2026-11-29 13:00:00+00
f007e4d1-a737-46cd-9626-cbea72a09e33	89315cd1-5f2c-4307-b1f5-721d003bce5d	KE261203-MAK4	e9646fd0-9434-440a-ae38-833e67eb77cf	4a65a893-f776-424b-9f35-9b67ba0f112d	Trần Quốc Việt	\N	\N	\N	\N	0988000102	2026-11-30	issued	1500000	0	150000	1650000	0	vcb-main	KE261203MAK4 KETOANDEMO	mJvmSx8cY69fmaIC_C7zuz8Z	none	\N	Dữ liệu mẫu	\N	2026-11-30 09:14:32.99+00	2026-11-30 09:14:32.99+00
05d69b4a-d001-477d-910c-1d4e036d7c79	596ba8db-78c6-42b9-a0be-7d22d213afc4	CA261117-87BA	98d829be-3e9a-44da-b127-82e2cfa89d79	c34d5341-3143-4ba6-9eb8-644265c2a8fb	Nguyễn Thu Hà	\N	\N	\N	thuha@example.com	0988000101	2026-11-17	paid	292000	0	23360	315360	315360	vcb-main	CA26111787BA CAFEDEMO	YGo1WDLZXHS9KISXqg_6ukFC	none	\N	Dữ liệu mẫu	\N	2026-11-17 13:00:00+00	2026-11-17 13:00:00+00
8021dbfd-7437-4a13-8a46-f45144f50634	596ba8db-78c6-42b9-a0be-7d22d213afc4	CA261119-TLPF	14302152-ecb3-4cd5-b5d0-992bfddac7c4	0c58b36f-14e7-4d80-a36d-2873a8ebccdd	Trần Quốc Việt	\N	\N	\N	\N	0988000102	2026-11-19	paid	272000	0	21760	293760	293760	vcb-main	CA261119TLPF CAFEDEMO	y8S3egTvXgV1hJSgyYrmjgik	none	\N	Dữ liệu mẫu	\N	2026-11-19 13:00:00+00	2026-11-19 13:00:00+00
41643ccf-f569-45fe-aa4a-722a37032406	596ba8db-78c6-42b9-a0be-7d22d213afc4	CA261119-GH9P	79d4c2bb-1a83-4bc8-b6b7-59415824a4bd	702198af-0ea6-49c8-979b-a6288072ae04	Lê Minh Châu	\N	\N	\N	minhchau@example.com	0988000103	2026-11-19	paid	254000	0	20320	274320	274320	vcb-main	CA261119GH9P CAFEDEMO	HO4ZJWr4tYcxM9HSIsFCe5Do	none	\N	Dữ liệu mẫu	\N	2026-11-19 13:00:00+00	2026-11-19 13:00:00+00
af0c2785-09c3-4cec-be29-791806be6081	596ba8db-78c6-42b9-a0be-7d22d213afc4	CA261122-77HE	e9cec80b-a871-4c2a-89c0-fabe3064ff1b	e6119840-3b75-4a1a-8fc1-bf27ffc36eb0	Hoàng Thị Mai	\N	\N	\N	mai.hoang@example.com	0988000105	2026-11-22	paid	230000	0	18400	248400	248400	vcb-main	CA26112277HE CAFEDEMO	hAcMSsuufIWF2EQOR-QrjYHe	none	\N	Dữ liệu mẫu	\N	2026-11-22 13:00:00+00	2026-11-22 13:00:00+00
b2f19111-dfb9-4a8b-8dc6-7cab9a72aa46	596ba8db-78c6-42b9-a0be-7d22d213afc4	CA261123-XB4T	b67c2441-6b80-4875-8217-a3bd17cb6efe	97b51bc2-329a-478a-825c-47e9aede0b97	Võ Đức Thắng	\N	\N	\N	\N	0988000106	2026-11-23	paid	274000	0	21920	295920	295920	vcb-main	CA261123XB4T CAFEDEMO	9Dfda8i4amId5jPGp7P1gDK0	none	\N	Dữ liệu mẫu	\N	2026-11-23 13:00:00+00	2026-11-23 13:00:00+00
9c88ef7a-4767-43f6-8fe4-7f95ed584cc2	596ba8db-78c6-42b9-a0be-7d22d213afc4	CA261123-QVRS	64f09c3e-67df-478e-accb-8584ee6226b6	238a77c0-fcec-4635-8bdc-db05135c2ab6	Đặng Ngọc Ánh	\N	\N	\N	ngocanh@example.com	0988000107	2026-11-23	paid	264000	0	21120	285120	285120	vcb-main	CA261123QVRS CAFEDEMO	yWGpZ6w8-BrWlScS_Jz0aIWZ	none	\N	Dữ liệu mẫu	\N	2026-11-23 13:00:00+00	2026-11-23 13:00:00+00
a5e461c1-8b4a-48bc-899f-66f3d66344d9	596ba8db-78c6-42b9-a0be-7d22d213afc4	CA261124-G5UL	c2a85fd8-bad7-47bb-a64d-9a9e34cabfd0	953194ce-5d8a-4918-90b1-ae6e8806a986	Bùi Thanh Tùng	\N	\N	\N	\N	0988000108	2026-11-24	paid	242000	0	19360	261360	261360	vcb-main	CA261124G5UL CAFEDEMO	d7ySEZ9uwZxWP6wzxbIu9ex7	none	\N	Dữ liệu mẫu	\N	2026-11-24 13:00:00+00	2026-11-24 13:00:00+00
4ca5f6b7-1024-47e4-bb66-5880b696b0b2	596ba8db-78c6-42b9-a0be-7d22d213afc4	CA261126-NE9E	3755a393-426e-4a38-8c4c-c7112d2b0619	c34d5341-3143-4ba6-9eb8-644265c2a8fb	Nguyễn Thu Hà	\N	\N	\N	thuha@example.com	0988000101	2026-11-26	paid	282000	0	22560	304560	304560	vcb-main	CA261126NE9E CAFEDEMO	syEqgNwD9gthkK_dxjWS5Fnu	none	\N	Dữ liệu mẫu	\N	2026-11-26 13:00:00+00	2026-11-26 13:00:00+00
a0a0471e-0af3-4af8-a0e9-8d09eaed3261	596ba8db-78c6-42b9-a0be-7d22d213afc4	CA261127-92QA	a50fe2d1-ad58-45c7-a3a3-5c720161a405	0c58b36f-14e7-4d80-a36d-2873a8ebccdd	Trần Quốc Việt	\N	\N	\N	\N	0988000102	2026-11-27	paid	292000	0	23360	315360	315360	vcb-main	CA26112792QA CAFEDEMO	tKxqZ3HINuWS-dnOifLn7Qwi	none	\N	Dữ liệu mẫu	\N	2026-11-27 13:00:00+00	2026-11-27 13:00:00+00
a1bf4915-049a-4f05-bf22-dcaade58594b	596ba8db-78c6-42b9-a0be-7d22d213afc4	CA261128-BCVA	4fdc9c33-3b62-4793-8a1c-64537a14e72d	ae4c21c1-9025-4ea2-ad2d-75620de89f19	Phạm Gia Bảo	\N	\N	\N	\N	0988000104	2026-11-28	issued	254000	0	20320	274320	0	vcb-main	CA261128BCVA CAFEDEMO	t4ribzq7a3Wd_gjqIl71hBsa	none	\N	Dữ liệu mẫu	\N	2026-11-28 13:00:00+00	2026-11-28 13:00:00+00
743d4745-f252-405d-a9b5-989aaa719167	596ba8db-78c6-42b9-a0be-7d22d213afc4	CA261129-RG7F	ac326b3c-6630-4ce8-8de4-f57410bf198b	e6119840-3b75-4a1a-8fc1-bf27ffc36eb0	Hoàng Thị Mai	\N	\N	\N	mai.hoang@example.com	0988000105	2026-11-29	issued	320000	0	25600	345600	104000	vcb-main	CA261129RG7F CAFEDEMO	dmqIOJRnjdtyVC9AzMOk6qpM	none	\N	Dữ liệu mẫu	\N	2026-11-29 13:00:00+00	2026-11-29 13:00:00+00
411fb91b-e074-4adf-afa2-ce8bc7498e51	596ba8db-78c6-42b9-a0be-7d22d213afc4	CA261203-FLXK	fca54f6e-aae1-4aba-926d-4889ee12bec3	0c58b36f-14e7-4d80-a36d-2873a8ebccdd	Trần Quốc Việt	\N	\N	\N	\N	0988000102	2026-11-30	issued	282000	0	22560	304560	0	vcb-main	CA261203FLXK CAFEDEMO	QBsFoTM4ueJPWsza52zZCliB	none	\N	Dữ liệu mẫu	\N	2026-11-30 09:14:33.147+00	2026-11-30 09:14:33.147+00
be49a3e1-4185-4ef8-8cea-19113ea9494b	fe13d339-0afb-4987-9a07-12d518361de7	KH261117-AK46	462af9e9-8bea-4f20-9ebf-880d4856696f	22a58783-e61a-43b0-a11e-85b337cdacb5	Nguyễn Thu Hà	\N	\N	\N	thuha@example.com	0988000101	2026-11-17	paid	650000	0	52000	702000	702000	vcb-main	KH261117AK46 KHACHSANDEMO	rl30iUpI70mcGI06MMyDoPX3	none	\N	Dữ liệu mẫu	\N	2026-11-17 13:00:00+00	2026-11-17 13:00:00+00
e014a51b-0b62-4a18-905f-6a248bc60fbb	fe13d339-0afb-4987-9a07-12d518361de7	KH261119-YDK9	a593f98d-1a14-4589-b148-efae291ad7c9	792ac903-bb4a-4b6a-9324-b21d6d390dfd	Trần Quốc Việt	\N	\N	\N	\N	0988000102	2026-11-19	paid	2300000	0	184000	2484000	2484000	vcb-main	KH261119YDK9 KHACHSANDEMO	kdeiO8NkHfrT2tsEK5mryfdh	none	\N	Dữ liệu mẫu	\N	2026-11-19 13:00:00+00	2026-11-19 13:00:00+00
33f96439-ba88-4a97-88e4-a7ff8fbf832d	fe13d339-0afb-4987-9a07-12d518361de7	KH261119-SBDS	878c73ce-e0fa-48da-a33d-ffa94ee571f0	d83bd61c-1c60-4c33-9a39-d782ffd5a524	Lê Minh Châu	\N	\N	\N	minhchau@example.com	0988000103	2026-11-19	paid	1550000	0	124000	1674000	1674000	vcb-main	KH261119SBDS KHACHSANDEMO	XzaK7kFMAwHG0vE6dJn5G7o0	none	\N	Dữ liệu mẫu	\N	2026-11-19 13:00:00+00	2026-11-19 13:00:00+00
650196d6-1a89-449c-8d60-a2ff08f8be8e	fe13d339-0afb-4987-9a07-12d518361de7	KH261122-73FA	10e11073-4608-49f8-ac64-b060cadca594	35b0d41b-10c2-48a8-8c49-f6e09e98156c	Hoàng Thị Mai	\N	\N	\N	mai.hoang@example.com	0988000105	2026-11-22	paid	1150000	0	92000	1242000	1242000	vcb-main	KH26112273FA KHACHSANDEMO	fng1FqlwWhtdA_MSyn_IbM0L	none	\N	Dữ liệu mẫu	\N	2026-11-22 13:00:00+00	2026-11-22 13:00:00+00
cc3b6170-bc50-4e9c-a06a-af60ad3b3c02	fe13d339-0afb-4987-9a07-12d518361de7	KH261123-Z3JW	2df6f854-7d07-4069-adb4-fb9814831780	ceba4917-fb13-4a69-bd65-b3f258a0dd98	Võ Đức Thắng	\N	\N	\N	\N	0988000106	2026-11-23	paid	3100000	0	248000	3348000	3348000	vcb-main	KH261123Z3JW KHACHSANDEMO	8Cd46uGI3GJLhMb_cIc3SbZp	none	\N	Dữ liệu mẫu	\N	2026-11-23 13:00:00+00	2026-11-23 13:00:00+00
a766c9d7-64ab-4102-9752-671ddd0d162f	fe13d339-0afb-4987-9a07-12d518361de7	KH261123-XXN2	2f2f6936-ba7f-4915-926d-0f2fb8ae52ec	ee7f1ec1-9e5c-405b-ab6b-18f36783c949	Đặng Ngọc Ánh	\N	\N	\N	ngocanh@example.com	0988000107	2026-11-23	paid	650000	0	52000	702000	702000	vcb-main	KH261123XXN2 KHACHSANDEMO	xn6DE9s2-SWOHtpoU7OWnWS9	none	\N	Dữ liệu mẫu	\N	2026-11-23 13:00:00+00	2026-11-23 13:00:00+00
ed6fc4d1-1fd0-4ee4-82a8-69a951de12a7	fe13d339-0afb-4987-9a07-12d518361de7	KH261124-FW7H	8d90892d-2388-4eaf-8c05-1e82380a446e	2657cfeb-0a3d-4e7f-a220-948aff44d7cb	Bùi Thanh Tùng	\N	\N	\N	\N	0988000108	2026-11-24	paid	2300000	0	184000	2484000	2484000	vcb-main	KH261124FW7H KHACHSANDEMO	8hHkEsom5PLv6En3ciMOYqBE	none	\N	Dữ liệu mẫu	\N	2026-11-24 13:00:00+00	2026-11-24 13:00:00+00
4a26fb90-3a84-4c6b-8152-4a2278625029	fe13d339-0afb-4987-9a07-12d518361de7	KH261126-XC8W	9d667ed3-bce9-472e-91c9-cd7aeddb6e22	22a58783-e61a-43b0-a11e-85b337cdacb5	Nguyễn Thu Hà	\N	\N	\N	thuha@example.com	0988000101	2026-11-26	paid	1550000	0	124000	1674000	1674000	vcb-main	KH261126XC8W KHACHSANDEMO	-bxfNMW0Xf8eDi0CfdotaIER	none	\N	Dữ liệu mẫu	\N	2026-11-26 13:00:00+00	2026-11-26 13:00:00+00
9d8f6cdf-5267-4e4b-9e14-50bb931fddc0	fe13d339-0afb-4987-9a07-12d518361de7	KH261127-GAS2	990f8165-f786-4f80-8408-d69b442d4a01	792ac903-bb4a-4b6a-9324-b21d6d390dfd	Trần Quốc Việt	\N	\N	\N	\N	0988000102	2026-11-27	paid	1300000	0	104000	1404000	1404000	vcb-main	KH261127GAS2 KHACHSANDEMO	fqaiYzu9BVC0pW8F3THQ8kxD	none	\N	Dữ liệu mẫu	\N	2026-11-27 13:00:00+00	2026-11-27 13:00:00+00
c97dd1fd-e0bd-4c62-8d46-0bf86b312538	fe13d339-0afb-4987-9a07-12d518361de7	KH261128-Z8BA	f478200b-0630-45f4-a622-342d536ab93e	2edd8f7e-9b45-4990-950d-e3ffcef1b520	Phạm Gia Bảo	\N	\N	\N	\N	0988000104	2026-11-28	issued	3100000	0	248000	3348000	0	vcb-main	KH261128Z8BA KHACHSANDEMO	6Jz1RUEMg5JlUWhF8xLyOgdk	none	\N	Dữ liệu mẫu	\N	2026-11-28 13:00:00+00	2026-11-28 13:00:00+00
e973de87-e298-41ec-a9c4-c635199a1565	fe13d339-0afb-4987-9a07-12d518361de7	KH261129-TZNH	e169f81c-6ef4-4494-8fca-194acbafd03d	35b0d41b-10c2-48a8-8c49-f6e09e98156c	Hoàng Thị Mai	\N	\N	\N	mai.hoang@example.com	0988000105	2026-11-29	issued	650000	0	52000	702000	211000	vcb-main	KH261129TZNH KHACHSANDEMO	zH-Ow7KwcwhzeCGpNfECP5rx	none	\N	Dữ liệu mẫu	\N	2026-11-29 13:00:00+00	2026-11-29 13:00:00+00
a2834392-9389-4e4b-84b6-be741866a735	fe13d339-0afb-4987-9a07-12d518361de7	KH261203-DU3W	aa3e9253-ae5b-4085-9004-1b958e1def7f	792ac903-bb4a-4b6a-9324-b21d6d390dfd	Trần Quốc Việt	\N	\N	\N	\N	0988000102	2026-11-30	issued	3100000	0	248000	3348000	0	vcb-main	KH261203DU3W KHACHSANDEMO	RgVuKyv7GSQoRa4XvJHKzZsc	none	\N	Dữ liệu mẫu	\N	2026-11-30 09:14:33.281+00	2026-11-30 09:14:33.281+00
1d6dd45c-9f47-4e75-aa5f-ead7e392811b	f9a24496-bdb5-4615-a045-0d0b4e35b36a	NH261117-QBR8	d3c0cc5c-1f36-4f7e-b2cf-7a77b6f14285	5e3f9385-dcd3-4a25-b90d-5ca63614483e	Nguyễn Thu Hà	\N	\N	\N	thuha@example.com	0988000101	2026-11-17	paid	1660000	0	132800	1792800	1792800	vcb-main	NH261117QBR8 NHAHANGDEMO	M2nKvtKiSBeVTjEpn3hNdBJS	none	\N	Dữ liệu mẫu	\N	2026-11-17 13:00:00+00	2026-11-17 13:00:00+00
1a61f404-5833-4519-9275-b92ff47ad229	f9a24496-bdb5-4615-a045-0d0b4e35b36a	NH261119-3HRF	893b3d81-ac8c-4d37-bc8f-3b0cc5254b50	f4110faa-5172-46e0-834e-88ad8dabe061	Trần Quốc Việt	\N	\N	\N	\N	0988000102	2026-11-19	paid	880000	0	70400	950400	950400	vcb-main	NH2611193HRF NHAHANGDEMO	b_3w4NtlE-LgJ5mAD5Za_mmp	none	\N	Dữ liệu mẫu	\N	2026-11-19 13:00:00+00	2026-11-19 13:00:00+00
ab2a8c10-ce3b-4cb3-9736-f5b110425074	f9a24496-bdb5-4615-a045-0d0b4e35b36a	NH261119-CNWZ	c3ef87dd-38c9-4aa7-958f-42d614431801	8323e6ac-f547-4aa9-af28-3beb643bcc98	Lê Minh Châu	\N	\N	\N	minhchau@example.com	0988000103	2026-11-19	paid	944000	0	75520	1019520	1019520	vcb-main	NH261119CNWZ NHAHANGDEMO	b1gkTdkJmfQKKe0qaJL7sj_2	none	\N	Dữ liệu mẫu	\N	2026-11-19 13:00:00+00	2026-11-19 13:00:00+00
cedd66e6-3b5f-41e8-893b-26d9c9ff9f14	f9a24496-bdb5-4615-a045-0d0b4e35b36a	NH261122-LQUF	8f7a67e0-eb11-4e85-8a3f-bc027b1fb6d8	254899cc-010f-4728-a5a4-79d39e612d1f	Hoàng Thị Mai	\N	\N	\N	mai.hoang@example.com	0988000105	2026-11-22	paid	674000	0	53920	727920	727920	vcb-main	NH261122LQUF NHAHANGDEMO	ukm4dseb2XvJiDJ8zqm0scuQ	none	\N	Dữ liệu mẫu	\N	2026-11-22 13:00:00+00	2026-11-22 13:00:00+00
1987de10-1686-46b1-a354-527f0d3e187e	f9a24496-bdb5-4615-a045-0d0b4e35b36a	NH261123-7KRB	ac190a85-0a89-4e2f-bd79-ac64e5f01861	e4098cf2-1d50-4c56-a72b-97d4863f6111	Võ Đức Thắng	\N	\N	\N	\N	0988000106	2026-11-23	paid	1560000	0	124800	1684800	1684800	vcb-main	NH2611237KRB NHAHANGDEMO	oY_gGoHxjczYkXIHqIuKwOjs	none	\N	Dữ liệu mẫu	\N	2026-11-23 13:00:00+00	2026-11-23 13:00:00+00
9e5540e3-dea8-442a-a258-f46c0e9e15df	f9a24496-bdb5-4615-a045-0d0b4e35b36a	NH261123-DAT4	e4226307-aa7d-40e1-8be3-63a76aec2f69	27b74a9c-e28c-4b82-8c8c-614d77ace503	Đặng Ngọc Ánh	\N	\N	\N	ngocanh@example.com	0988000107	2026-11-23	paid	820000	0	65600	885600	885600	vcb-main	NH261123DAT4 NHAHANGDEMO	Z0FF2Qpqz_qQilZv4Tmpi6Wk	none	\N	Dữ liệu mẫu	\N	2026-11-23 13:00:00+00	2026-11-23 13:00:00+00
2e02025c-1c76-49d9-9bf7-26da4fc5a095	f9a24496-bdb5-4615-a045-0d0b4e35b36a	NH261124-KDSH	1f29333a-f86b-49f4-87c2-b5db5ed57009	b08d7df9-d36e-4e92-8d74-9537af58a3c7	Bùi Thanh Tùng	\N	\N	\N	\N	0988000108	2026-11-24	paid	764000	0	61120	825120	825120	vcb-main	NH261124KDSH NHAHANGDEMO	Iz2bnFrqUyiqp2VKBBmUQtjg	none	\N	Dữ liệu mẫu	\N	2026-11-24 13:00:00+00	2026-11-24 13:00:00+00
c8d6a01a-7654-46c5-be83-4d6d2384d379	f9a24496-bdb5-4615-a045-0d0b4e35b36a	NH261126-4JZ9	000809bf-b415-4bb6-86ca-3997bd9abda2	5e3f9385-dcd3-4a25-b90d-5ca63614483e	Nguyễn Thu Hà	\N	\N	\N	thuha@example.com	0988000101	2026-11-26	paid	1192000	0	95360	1287360	1287360	vcb-main	NH2611264JZ9 NHAHANGDEMO	qFJdQhHGs1q83QlurUasicdE	none	\N	Dữ liệu mẫu	\N	2026-11-26 13:00:00+00	2026-11-26 13:00:00+00
b1fdc662-873b-4122-a874-e7566bb8d78f	f9a24496-bdb5-4615-a045-0d0b4e35b36a	NH261127-KWNX	36ebd497-e9b6-4131-a186-c70ff492df57	f4110faa-5172-46e0-834e-88ad8dabe061	Trần Quốc Việt	\N	\N	\N	\N	0988000102	2026-11-27	paid	662000	0	52960	714960	714960	vcb-main	NH261127KWNX NHAHANGDEMO	C5uSKH17I6EUCNvcprN9F1Pa	none	\N	Dữ liệu mẫu	\N	2026-11-27 13:00:00+00	2026-11-27 13:00:00+00
14e95979-4fd8-4b3d-861a-7135f6b8e7f6	f9a24496-bdb5-4615-a045-0d0b4e35b36a	NH261128-MLXD	7ab80d86-5d0c-48a8-a400-ed5046c9b410	6af9dd2a-d8be-43f7-9587-c4c7e22b623a	Phạm Gia Bảo	\N	\N	\N	\N	0988000104	2026-11-28	issued	772000	0	61760	833760	0	vcb-main	NH261128MLXD NHAHANGDEMO	Xnup5V_0hDdd4ZRNIAy0U_ZN	none	\N	Dữ liệu mẫu	\N	2026-11-28 13:00:00+00	2026-11-28 13:00:00+00
661e3ae9-ef1a-48c8-a0ed-7ccc01e7e35d	f9a24496-bdb5-4615-a045-0d0b4e35b36a	NH261129-V2ZP	3a9a827b-08e1-4862-b4ed-b2349fd220cd	254899cc-010f-4728-a5a4-79d39e612d1f	Hoàng Thị Mai	\N	\N	\N	mai.hoang@example.com	0988000105	2026-11-29	issued	584000	0	46720	630720	189000	vcb-main	NH261129V2ZP NHAHANGDEMO	MWx2-upuEkq_O-6jSszLw1-B	none	\N	Dữ liệu mẫu	\N	2026-11-29 13:00:00+00	2026-11-29 13:00:00+00
0e2244d5-969a-4c75-ac80-b16195d11bdf	f9a24496-bdb5-4615-a045-0d0b4e35b36a	NH261203-Q3Y4	9790898a-2216-4c0c-8f37-8567652349e9	f4110faa-5172-46e0-834e-88ad8dabe061	Trần Quốc Việt	\N	\N	\N	\N	0988000102	2026-11-30	issued	576000	0	46080	622080	0	vcb-main	NH261203Q3Y4 NHAHANGDEMO	xhNEHtogvIwf4rBXBDkYqPOC	none	\N	Dữ liệu mẫu	\N	2026-11-30 09:14:33.429+00	2026-11-30 09:14:33.429+00
f9555bf8-c5f5-4f38-bd29-91a0721c7361	78d93078-c24e-4897-b9ca-7100e591121b	SP261117-GM5K	71377c47-d97c-4ce3-b25a-f573b7a2f39b	15027e3c-996f-4e17-bf8e-db98b3a068ba	Nguyễn Thu Hà	\N	\N	\N	thuha@example.com	0988000101	2026-11-17	paid	450000	0	36000	486000	486000	vcb-main	SP261117GM5K SPADEMO	tZPAD9x4pF1zgaCXKrU6Frzp	none	\N	Dữ liệu mẫu	\N	2026-11-17 13:00:00+00	2026-11-17 13:00:00+00
6e1effb8-cd2b-4ece-b9cd-a82a77c1dcdb	78d93078-c24e-4897-b9ca-7100e591121b	SP261119-ERXT	4472887e-ff1c-42c1-8bcd-e562843a24e0	589ce54c-e228-4d5e-9888-cd17444c9301	Trần Quốc Việt	\N	\N	\N	\N	0988000102	2026-11-19	paid	250000	0	20000	270000	270000	vcb-main	SP261119ERXT SPADEMO	9aHd5fDR3H1vDHqPmXEIvnfG	none	\N	Dữ liệu mẫu	\N	2026-11-19 13:00:00+00	2026-11-19 13:00:00+00
5fbae44e-642f-4303-bcff-8695a295f820	78d93078-c24e-4897-b9ca-7100e591121b	SP261119-J32J	c8a4b838-b2f3-4363-9b95-afffda103653	03a13fda-846c-49cb-9fb6-611597f3153b	Lê Minh Châu	\N	\N	\N	minhchau@example.com	0988000103	2026-11-19	paid	200000	0	16000	216000	216000	vcb-main	SP261119J32J SPADEMO	D_A0OKvT9G-MsTJhjgrB1Ixc	none	\N	Dữ liệu mẫu	\N	2026-11-19 13:00:00+00	2026-11-19 13:00:00+00
f9bdc81b-f43e-4945-a2da-a4cca68dc9e0	78d93078-c24e-4897-b9ca-7100e591121b	SP261122-AA9F	0ea97ac1-17b5-4062-aa5d-4e1bf245bd12	bf932153-673a-49e2-b0d4-6413836e6842	Hoàng Thị Mai	\N	\N	\N	mai.hoang@example.com	0988000105	2026-11-22	paid	550000	0	44000	594000	594000	vcb-main	SP261122AA9F SPADEMO	oIvTwyeb8DMC1AV7KNeEMECQ	none	\N	Dữ liệu mẫu	\N	2026-11-22 13:00:00+00	2026-11-22 13:00:00+00
411d279d-4186-47db-8cd2-3a32520e8acc	78d93078-c24e-4897-b9ca-7100e591121b	SP261123-E6QM	7a90c683-e2bd-4077-997e-d199923f9093	cf115e32-f459-46ee-8a6b-6d07fee968b7	Võ Đức Thắng	\N	\N	\N	\N	0988000106	2026-11-23	paid	990000	0	79200	1069200	1069200	vcb-main	SP261123E6QM SPADEMO	adfpVzVvIjtr_dW91edN2TJx	none	\N	Dữ liệu mẫu	\N	2026-11-23 13:00:00+00	2026-11-23 13:00:00+00
3e633d5b-299e-4de1-a420-a55723c64b23	78d93078-c24e-4897-b9ca-7100e591121b	SP261123-QSJT	f5bd2827-36fc-435f-831e-4a030af09b80	8289bdae-17e0-4fea-af8a-4cace7858f32	Đặng Ngọc Ánh	\N	\N	\N	ngocanh@example.com	0988000107	2026-11-23	paid	450000	0	36000	486000	486000	vcb-main	SP261123QSJT SPADEMO	XLatY_o8au7kXLjAkJEsFL3q	none	\N	Dữ liệu mẫu	\N	2026-11-23 13:00:00+00	2026-11-23 13:00:00+00
fb64e93f-fc05-4ada-a965-5454e2d09b1d	78d93078-c24e-4897-b9ca-7100e591121b	SP261124-KBSN	fc0cf811-7381-4d38-8119-681d022d7f5f	495bc8fb-547f-4252-80f2-225fed50c24a	Bùi Thanh Tùng	\N	\N	\N	\N	0988000108	2026-11-24	paid	250000	0	20000	270000	270000	vcb-main	SP261124KBSN SPADEMO	Xpzgwpn61_bEpNrfq8JEOsNw	none	\N	Dữ liệu mẫu	\N	2026-11-24 13:00:00+00	2026-11-24 13:00:00+00
60923408-2e10-4ec9-83c9-0b9d78eaa76b	78d93078-c24e-4897-b9ca-7100e591121b	SP261126-DXS9	38acf455-bc8d-4070-a8ad-5b9fceeb0df6	15027e3c-996f-4e17-bf8e-db98b3a068ba	Nguyễn Thu Hà	\N	\N	\N	thuha@example.com	0988000101	2026-11-26	paid	200000	0	16000	216000	216000	vcb-main	SP261126DXS9 SPADEMO	NwynKxM4EnFwNqRJHTIzOjlw	none	\N	Dữ liệu mẫu	\N	2026-11-26 13:00:00+00	2026-11-26 13:00:00+00
d9d28f7a-4b55-4047-a329-f839201970ef	78d93078-c24e-4897-b9ca-7100e591121b	SP261127-5935	cd42ba89-b393-44ee-b954-306d21b451f5	589ce54c-e228-4d5e-9888-cd17444c9301	Trần Quốc Việt	\N	\N	\N	\N	0988000102	2026-11-27	paid	350000	0	28000	378000	378000	vcb-main	SP2611275935 SPADEMO	X0seI71sfNw3c8nkxXqGhbTb	none	\N	Dữ liệu mẫu	\N	2026-11-27 13:00:00+00	2026-11-27 13:00:00+00
133314ab-d2c8-49f6-a4f8-83a09f496878	78d93078-c24e-4897-b9ca-7100e591121b	SP261128-Y7CN	a29f70f2-9908-43ac-8127-af5f1f86de2e	1d10df0a-d165-4404-814d-9385d2769d98	Phạm Gia Bảo	\N	\N	\N	\N	0988000104	2026-11-28	issued	990000	0	79200	1069200	0	vcb-main	SP261128Y7CN SPADEMO	3_yVQoTxFKTx_py0kcl4Gri4	none	\N	Dữ liệu mẫu	\N	2026-11-28 13:00:00+00	2026-11-28 13:00:00+00
59536bf7-7d82-4e8a-8f63-e5573ca44a2c	78d93078-c24e-4897-b9ca-7100e591121b	SP261129-ERCQ	caa0f328-f12f-43c3-8672-6cee16332367	bf932153-673a-49e2-b0d4-6413836e6842	Hoàng Thị Mai	\N	\N	\N	mai.hoang@example.com	0988000105	2026-11-29	issued	450000	0	36000	486000	146000	vcb-main	SP261129ERCQ SPADEMO	GyNHqEb4HM7YxA_qLZnKYyhZ	none	\N	Dữ liệu mẫu	\N	2026-11-29 13:00:00+00	2026-11-29 13:00:00+00
1684fb32-6ee3-41e4-b95d-50beb2a45c57	78d93078-c24e-4897-b9ca-7100e591121b	SP261203-XCX9	68b7b3f9-750a-48ab-a5c3-b0cfc7826987	589ce54c-e228-4d5e-9888-cd17444c9301	Trần Quốc Việt	\N	\N	\N	\N	0988000102	2026-11-30	issued	990000	0	79200	1069200	0	vcb-main	SP261203XCX9 SPADEMO	Vj0VpUxCaK4xah1PhXmlGhhr	none	\N	Dữ liệu mẫu	\N	2026-11-30 09:14:33.55+00	2026-11-30 09:14:33.55+00
\.


--
-- Data for Name: payments; Type: TABLE DATA; Schema: public; Owner: -
--

COPY "public"."payments" ("id", "tenant_id", "invoice_id", "method", "amount", "reference", "received_by", "paid_at") FROM stdin;
32311d3b-f9e5-4219-b03e-105d2ee13140	36a3370b-74a2-4118-98d0-325707c77da7	5db121b3-1f85-4f7a-9149-62333bc45a18	cash	9795600	\N	\N	2026-11-17 13:00:00+00
16c3363d-fc2f-4af7-9923-f8cf75fa3f87	36a3370b-74a2-4118-98d0-325707c77da7	603e2def-fac8-4e6c-8491-4995e3711f5d	bank_transfer	9914400	DL261119WEJM DULICHDEMO	\N	2026-11-19 13:00:00+00
003e1bfc-ddb7-48ac-abe0-a111eb09ee6b	36a3370b-74a2-4118-98d0-325707c77da7	10be1f6e-35be-4990-9feb-4f85778cf94b	cash	6242400	\N	\N	2026-11-19 13:00:00+00
16fb5860-c609-48bf-a54e-f0f199353a64	36a3370b-74a2-4118-98d0-325707c77da7	0589f537-8c9e-494c-8c58-474a5acbb06e	cash	15098400	\N	\N	2026-11-22 13:00:00+00
d64c0f84-86eb-4cc8-ae92-aeee551c5d38	36a3370b-74a2-4118-98d0-325707c77da7	7e568481-12f7-48ed-a77c-8c3d18068e3b	bank_transfer	8186400	DL261123637J DULICHDEMO	\N	2026-11-23 13:00:00+00
9a53f838-a495-4434-8a4d-2eaf89623d59	36a3370b-74a2-4118-98d0-325707c77da7	368704a5-28a7-4ebe-bd30-ab921d882395	cash	9795600	\N	\N	2026-11-23 13:00:00+00
a541a1fe-1550-4f2a-9e64-1d60111844f5	36a3370b-74a2-4118-98d0-325707c77da7	36d52305-4c70-48c8-b4bc-e59f42100610	bank_transfer	9914400	DL2611244B2B DULICHDEMO	\N	2026-11-24 13:00:00+00
f64b604d-f82b-4d32-b4ad-6733e374f456	36a3370b-74a2-4118-98d0-325707c77da7	be7ed60b-9be2-48a4-9fe0-f62bbb0a5a13	cash	6242400	\N	\N	2026-11-26 13:00:00+00
79eda8f9-273c-41af-b604-bf15d4050150	36a3370b-74a2-4118-98d0-325707c77da7	ed4beda9-5e1a-46a1-ad30-35d72f379949	bank_transfer	5475600	DL261127G2CS DULICHDEMO	\N	2026-11-27 13:00:00+00
9af54a30-1dd3-422d-965d-2aab1a89238c	36a3370b-74a2-4118-98d0-325707c77da7	c0514a99-b2f5-45da-bee0-28fcb3f0ecd3	cash	2939000	\N	\N	2026-11-29 13:00:00+00
6947a852-53fc-4eda-b19f-e917d2235968	89315cd1-5f2c-4307-b1f5-721d003bce5d	5c060e7b-3e1e-4632-ace8-eca2bf825095	cash	1100000	\N	\N	2026-11-17 13:00:00+00
745c7d84-4a31-4086-9cde-ab855162f6a2	89315cd1-5f2c-4307-b1f5-721d003bce5d	3f602977-a4ea-4bb9-887b-6f5a0d90d2d9	bank_transfer	2750000	KE26111997GZ KETOANDEMO	\N	2026-11-19 13:00:00+00
21aae2c5-d5f9-4580-8e8c-99828bde6e3c	89315cd1-5f2c-4307-b1f5-721d003bce5d	8e23ce51-4196-46a2-ab60-c104cfaa5c15	cash	1650000	\N	\N	2026-11-19 13:00:00+00
7e1b2026-acac-4fbf-a7b0-a9dbbe4f2e0e	89315cd1-5f2c-4307-b1f5-721d003bce5d	0a13de4a-c391-41de-ba72-49f7b24dd232	bank_transfer	1100000	KE26112388WS KETOANDEMO	\N	2026-11-23 13:00:00+00
377d6f23-745f-4925-95f1-540b0e2082c2	89315cd1-5f2c-4307-b1f5-721d003bce5d	60828c6f-1b64-42a3-b90e-399e37a15b68	cash	2750000	\N	\N	2026-11-23 13:00:00+00
c95d6c7f-6a5f-417b-a601-abed39b58ffb	89315cd1-5f2c-4307-b1f5-721d003bce5d	39b7120e-3cc6-46eb-93a1-2fa754878323	bank_transfer	1650000	KE261124NCHQ KETOANDEMO	\N	2026-11-24 13:00:00+00
b6500282-9aee-4a77-ace1-6f10471de96b	89315cd1-5f2c-4307-b1f5-721d003bce5d	5ab2ca38-536a-4950-b0e8-890b17de49d6	cash	3300000	\N	\N	2026-11-26 13:00:00+00
e164c774-3eb7-4335-b465-8246faf7f256	89315cd1-5f2c-4307-b1f5-721d003bce5d	19595e49-8ce2-47d0-9204-3dcb922531ee	cash	495000	\N	\N	2026-11-29 13:00:00+00
d561baf5-0c72-476f-887a-ff439c3dae27	596ba8db-78c6-42b9-a0be-7d22d213afc4	05d69b4a-d001-477d-910c-1d4e036d7c79	cash	315360	\N	\N	2026-11-17 13:00:00+00
594fb9b2-27b4-4044-b738-f7beb64b742f	596ba8db-78c6-42b9-a0be-7d22d213afc4	8021dbfd-7437-4a13-8a46-f45144f50634	bank_transfer	293760	CA261119TLPF CAFEDEMO	\N	2026-11-19 13:00:00+00
6e26a0ac-e493-42a4-a39c-f6dfe29b0d52	596ba8db-78c6-42b9-a0be-7d22d213afc4	41643ccf-f569-45fe-aa4a-722a37032406	cash	274320	\N	\N	2026-11-19 13:00:00+00
1b4d1c34-abbd-4b62-8cc0-7889d222d916	596ba8db-78c6-42b9-a0be-7d22d213afc4	af0c2785-09c3-4cec-be29-791806be6081	cash	248400	\N	\N	2026-11-22 13:00:00+00
bbf2fdf4-aed2-4d3a-b30d-5f1cbdfc676a	596ba8db-78c6-42b9-a0be-7d22d213afc4	b2f19111-dfb9-4a8b-8dc6-7cab9a72aa46	bank_transfer	295920	CA261123XB4T CAFEDEMO	\N	2026-11-23 13:00:00+00
5e234242-5a4b-42a8-803e-85d3a4a10bab	596ba8db-78c6-42b9-a0be-7d22d213afc4	9c88ef7a-4767-43f6-8fe4-7f95ed584cc2	cash	285120	\N	\N	2026-11-23 13:00:00+00
85381afe-7403-4b92-aba1-8196f00bf740	596ba8db-78c6-42b9-a0be-7d22d213afc4	a5e461c1-8b4a-48bc-899f-66f3d66344d9	bank_transfer	261360	CA261124G5UL CAFEDEMO	\N	2026-11-24 13:00:00+00
96fbf543-9985-44f7-8887-90567230e7e1	596ba8db-78c6-42b9-a0be-7d22d213afc4	4ca5f6b7-1024-47e4-bb66-5880b696b0b2	cash	304560	\N	\N	2026-11-26 13:00:00+00
6fdd3d12-2434-497a-9fbd-0373f76c9902	596ba8db-78c6-42b9-a0be-7d22d213afc4	a0a0471e-0af3-4af8-a0e9-8d09eaed3261	bank_transfer	315360	CA26112792QA CAFEDEMO	\N	2026-11-27 13:00:00+00
2e047f47-37df-42bf-b00d-6e4a9a0e1b56	596ba8db-78c6-42b9-a0be-7d22d213afc4	743d4745-f252-405d-a9b5-989aaa719167	cash	104000	\N	\N	2026-11-29 13:00:00+00
d208d077-521d-4c78-92a5-1f16bb7b4888	fe13d339-0afb-4987-9a07-12d518361de7	be49a3e1-4185-4ef8-8cea-19113ea9494b	cash	702000	\N	\N	2026-11-17 13:00:00+00
bad04e6d-3ca7-4e72-9a87-08bdef83293a	fe13d339-0afb-4987-9a07-12d518361de7	e014a51b-0b62-4a18-905f-6a248bc60fbb	bank_transfer	2484000	KH261119YDK9 KHACHSANDEMO	\N	2026-11-19 13:00:00+00
ed3e590e-ace9-4fd1-a61b-a8bf64b35e89	fe13d339-0afb-4987-9a07-12d518361de7	33f96439-ba88-4a97-88e4-a7ff8fbf832d	cash	1674000	\N	\N	2026-11-19 13:00:00+00
2324712f-9f69-433b-b6b6-15b7eb8e1045	fe13d339-0afb-4987-9a07-12d518361de7	650196d6-1a89-449c-8d60-a2ff08f8be8e	cash	1242000	\N	\N	2026-11-22 13:00:00+00
5b50f12e-d594-44b3-a3dd-67505d004591	fe13d339-0afb-4987-9a07-12d518361de7	cc3b6170-bc50-4e9c-a06a-af60ad3b3c02	bank_transfer	3348000	KH261123Z3JW KHACHSANDEMO	\N	2026-11-23 13:00:00+00
98023a4a-ab0e-4829-9344-904e4e6635f0	fe13d339-0afb-4987-9a07-12d518361de7	a766c9d7-64ab-4102-9752-671ddd0d162f	cash	702000	\N	\N	2026-11-23 13:00:00+00
27211de2-4c5d-47c3-8da0-6cefdfd0e282	fe13d339-0afb-4987-9a07-12d518361de7	ed6fc4d1-1fd0-4ee4-82a8-69a951de12a7	bank_transfer	2484000	KH261124FW7H KHACHSANDEMO	\N	2026-11-24 13:00:00+00
e4f36480-b616-4fca-9990-c0ca7c76ece9	fe13d339-0afb-4987-9a07-12d518361de7	4a26fb90-3a84-4c6b-8152-4a2278625029	cash	1674000	\N	\N	2026-11-26 13:00:00+00
b5bb6c8e-c2b0-4e00-97aa-e65beed7f0f5	fe13d339-0afb-4987-9a07-12d518361de7	9d8f6cdf-5267-4e4b-9e14-50bb931fddc0	bank_transfer	1404000	KH261127GAS2 KHACHSANDEMO	\N	2026-11-27 13:00:00+00
ebafb637-40f3-4e11-a844-548ed3c088b2	fe13d339-0afb-4987-9a07-12d518361de7	e973de87-e298-41ec-a9c4-c635199a1565	cash	211000	\N	\N	2026-11-29 13:00:00+00
87aa7b5c-50d0-4a57-a729-b0adf71e8f7d	f9a24496-bdb5-4615-a045-0d0b4e35b36a	1d6dd45c-9f47-4e75-aa5f-ead7e392811b	cash	1792800	\N	\N	2026-11-17 13:00:00+00
25c39108-215f-4a79-9894-1478afc3ff42	f9a24496-bdb5-4615-a045-0d0b4e35b36a	1a61f404-5833-4519-9275-b92ff47ad229	bank_transfer	950400	NH2611193HRF NHAHANGDEMO	\N	2026-11-19 13:00:00+00
e3d356df-4ade-41ff-a90c-f0f2a2da953a	f9a24496-bdb5-4615-a045-0d0b4e35b36a	ab2a8c10-ce3b-4cb3-9736-f5b110425074	cash	1019520	\N	\N	2026-11-19 13:00:00+00
74414976-d11a-4256-94f1-42f2163d3a9a	f9a24496-bdb5-4615-a045-0d0b4e35b36a	cedd66e6-3b5f-41e8-893b-26d9c9ff9f14	cash	727920	\N	\N	2026-11-22 13:00:00+00
17044c42-9b20-42d6-9df6-b10ba93cbc66	f9a24496-bdb5-4615-a045-0d0b4e35b36a	1987de10-1686-46b1-a354-527f0d3e187e	bank_transfer	1684800	NH2611237KRB NHAHANGDEMO	\N	2026-11-23 13:00:00+00
ff4a0db3-d343-4f0c-941b-dde402b3bbdc	f9a24496-bdb5-4615-a045-0d0b4e35b36a	9e5540e3-dea8-442a-a258-f46c0e9e15df	cash	885600	\N	\N	2026-11-23 13:00:00+00
aaadff42-087b-4152-a107-f67a958b0700	f9a24496-bdb5-4615-a045-0d0b4e35b36a	2e02025c-1c76-49d9-9bf7-26da4fc5a095	bank_transfer	825120	NH261124KDSH NHAHANGDEMO	\N	2026-11-24 13:00:00+00
95070ecb-16fe-4946-9d37-69cf45b80da8	f9a24496-bdb5-4615-a045-0d0b4e35b36a	c8d6a01a-7654-46c5-be83-4d6d2384d379	cash	1287360	\N	\N	2026-11-26 13:00:00+00
e3d1cdb5-b4f2-4dd0-bea2-d5be1b4b4a1c	f9a24496-bdb5-4615-a045-0d0b4e35b36a	b1fdc662-873b-4122-a874-e7566bb8d78f	bank_transfer	714960	NH261127KWNX NHAHANGDEMO	\N	2026-11-27 13:00:00+00
3542a9e3-b3f6-4247-81f3-6c8dbb1ec8c6	f9a24496-bdb5-4615-a045-0d0b4e35b36a	661e3ae9-ef1a-48c8-a0ed-7ccc01e7e35d	cash	189000	\N	\N	2026-11-29 13:00:00+00
d1f77f7e-79bb-4876-9ab7-fe8e75b9af34	78d93078-c24e-4897-b9ca-7100e591121b	f9555bf8-c5f5-4f38-bd29-91a0721c7361	cash	486000	\N	\N	2026-11-17 13:00:00+00
8dce4bd5-9ebf-4162-8436-32d15b2314aa	78d93078-c24e-4897-b9ca-7100e591121b	6e1effb8-cd2b-4ece-b9cd-a82a77c1dcdb	bank_transfer	270000	SP261119ERXT SPADEMO	\N	2026-11-19 13:00:00+00
ba70c7b4-834c-4f0b-85e9-e4d905b85811	78d93078-c24e-4897-b9ca-7100e591121b	5fbae44e-642f-4303-bcff-8695a295f820	cash	216000	\N	\N	2026-11-19 13:00:00+00
da1b1e4c-8a85-4f7a-8ff1-e5a2170bd838	78d93078-c24e-4897-b9ca-7100e591121b	f9bdc81b-f43e-4945-a2da-a4cca68dc9e0	cash	594000	\N	\N	2026-11-22 13:00:00+00
b8ed5a3b-aae0-411f-a39d-7f35a27f996b	78d93078-c24e-4897-b9ca-7100e591121b	411d279d-4186-47db-8cd2-3a32520e8acc	bank_transfer	1069200	SP261123E6QM SPADEMO	\N	2026-11-23 13:00:00+00
2fcbf7ae-a9fd-4d0c-a03c-fac5c2ad2a29	78d93078-c24e-4897-b9ca-7100e591121b	3e633d5b-299e-4de1-a420-a55723c64b23	cash	486000	\N	\N	2026-11-23 13:00:00+00
f0aa537d-4144-4598-96e2-45e426ef1ae2	78d93078-c24e-4897-b9ca-7100e591121b	fb64e93f-fc05-4ada-a965-5454e2d09b1d	bank_transfer	270000	SP261124KBSN SPADEMO	\N	2026-11-24 13:00:00+00
af357767-99d2-4166-8776-f99a322d66fc	78d93078-c24e-4897-b9ca-7100e591121b	60923408-2e10-4ec9-83c9-0b9d78eaa76b	cash	216000	\N	\N	2026-11-26 13:00:00+00
ecb3f9a2-3e37-45c9-80c0-7816aa5b31ae	78d93078-c24e-4897-b9ca-7100e591121b	d9d28f7a-4b55-4047-a329-f839201970ef	bank_transfer	378000	SP2611275935 SPADEMO	\N	2026-11-27 13:00:00+00
6db2eada-b1a2-4409-a7f5-42d890d2854a	78d93078-c24e-4897-b9ca-7100e591121b	59536bf7-7d82-4e8a-8f63-e5573ca44a2c	cash	146000	\N	\N	2026-11-29 13:00:00+00
\.


--
-- Data for Name: platform_admins; Type: TABLE DATA; Schema: public; Owner: -
--

COPY "public"."platform_admins" ("id", "username", "full_name", "password_hash", "token_version", "failed_logins", "locked_until", "last_login_at", "created_at") FROM stdin;
43a338a0-efd0-47e5-bc56-dc724458ea6f	dklab	Quản trị nền tảng	$argon2id$v=19$m=19456,t=2,p=1$yEApUrvu/Fo6zi7N+joZvA$amTYWA804xzoCY5HMmO1BFErH2D3pQEtl58TurbGMK4	0	0	\N	\N	2026-11-30 09:14:32.655337+00
\.


--
-- Data for Name: platform_audit_logs; Type: TABLE DATA; Schema: public; Owner: -
--

COPY "public"."platform_audit_logs" ("id", "admin_id", "action", "tenant_id", "data", "ip", "created_at") FROM stdin;
\.


--
-- Data for Name: reservations; Type: TABLE DATA; Schema: public; Owner: -
--

COPY "public"."reservations" ("id", "tenant_id", "resource_id", "booking_id", "item_id", "start_at", "end_at", "status", "party_size", "label", "created_at") FROM stdin;
b8940b99-3940-47f3-aa0b-e51aac53963c	89315cd1-5f2c-4307-b1f5-721d003bce5d	9f49ac42-1cc1-4edc-8915-26272c24843a	e7cb8637-3902-4d33-b1a9-bbe42eb51e52	644d9e84-326b-45f8-932c-2f3a4307e8ec	2026-12-01 03:00:00+00	2026-12-01 03:30:00+00	pending	1	\N	2026-11-30 09:14:32.892247+00
041b46e7-e896-430d-9945-d6b6661a7269	89315cd1-5f2c-4307-b1f5-721d003bce5d	9f49ac42-1cc1-4edc-8915-26272c24843a	3a2ddc81-d3cd-45c7-a772-ef99964def91	e6b05508-5fe8-4afb-8db8-6b4f2f114673	2026-12-02 08:00:00+00	2026-12-02 08:30:00+00	confirmed	1	\N	2026-11-30 09:14:32.892247+00
b4704da3-d35e-47ff-b605-b590acb20a5b	89315cd1-5f2c-4307-b1f5-721d003bce5d	9f49ac42-1cc1-4edc-8915-26272c24843a	e9646fd0-9434-440a-ae38-833e67eb77cf	48775208-4a04-4c07-9ae3-6427300f14be	2026-12-03 12:00:00+00	2026-12-03 12:30:00+00	confirmed	1	\N	2026-11-30 09:14:32.892247+00
6d053a3e-73aa-4601-9d5d-dad7ce8ff56d	596ba8db-78c6-42b9-a0be-7d22d213afc4	326ce253-6a1e-4373-ae6b-a9d48eda7af5	bb87f21f-75ab-4c43-9851-b4a46c99c43e	\N	2026-12-01 03:00:00+00	2026-12-01 04:30:00+00	pending	5	\N	2026-11-30 09:14:33.042394+00
653eefa1-c470-4073-9117-2a168107878b	596ba8db-78c6-42b9-a0be-7d22d213afc4	07cf092b-6f3c-4984-b044-2a4807ca7aac	1f353de2-9e40-470c-86e5-856f8b803278	\N	2026-12-02 08:00:00+00	2026-12-02 09:30:00+00	confirmed	2	\N	2026-11-30 09:14:33.042394+00
c80fe149-beb6-4e11-9e4e-f84559acf904	596ba8db-78c6-42b9-a0be-7d22d213afc4	f29001bb-a375-4b70-adc4-d3b14489ba2d	fca54f6e-aae1-4aba-926d-4889ee12bec3	\N	2026-12-03 12:00:00+00	2026-12-03 13:30:00+00	confirmed	3	\N	2026-11-30 09:14:33.042394+00
582ea3e1-5a7b-4a56-82bd-065ffd33ed30	fe13d339-0afb-4987-9a07-12d518361de7	a1669949-d612-4de2-8e9b-8662a792be09	13df2dcd-ed22-4580-8d98-2a848a216d22	19aee4e0-eb96-493d-b1af-776643157133	2026-12-01 07:00:00+00	2026-12-03 05:00:00+00	pending	2	\N	2026-11-30 09:14:33.187853+00
ca2bc52a-a23e-4cf8-96ba-67a18a575452	fe13d339-0afb-4987-9a07-12d518361de7	6287c8a8-53a7-4981-8d1e-7d8ce82e693e	b862cb87-1911-43b8-bd51-76474a1b4def	935025b0-5894-4348-addd-b223164fe1e5	2026-12-02 07:00:00+00	2026-12-03 05:00:00+00	confirmed	2	\N	2026-11-30 09:14:33.187853+00
2afb1ad8-d968-49df-985f-6075b045ac36	fe13d339-0afb-4987-9a07-12d518361de7	a1669949-d612-4de2-8e9b-8662a792be09	aa3e9253-ae5b-4085-9004-1b958e1def7f	8ca78eba-bcc7-404b-a968-61c3fd55fbd5	2026-12-03 07:00:00+00	2026-12-05 05:00:00+00	confirmed	2	\N	2026-11-30 09:14:33.187853+00
0dad9036-7a1f-4a64-ab83-f491f1f65439	f9a24496-bdb5-4615-a045-0d0b4e35b36a	a55e2c39-45e6-4292-9bb3-b1eb54a1e6ea	75044502-e0df-43ac-a8d8-5ebd632fb172	\N	2026-12-01 03:00:00+00	2026-12-01 05:00:00+00	pending	5	\N	2026-11-30 09:14:33.337387+00
55267a73-5eae-458e-902d-188eac53770f	f9a24496-bdb5-4615-a045-0d0b4e35b36a	d55c7880-8019-4a1e-945f-d74dbd6bb533	80d8b782-119d-48ee-b9bc-043ea09557b6	\N	2026-12-02 08:00:00+00	2026-12-02 10:00:00+00	confirmed	2	\N	2026-11-30 09:14:33.337387+00
6db8f55d-5e3a-4125-8499-67eb1b21fd24	f9a24496-bdb5-4615-a045-0d0b4e35b36a	60c183bd-380b-43be-a4c7-68d26b8509e0	9790898a-2216-4c0c-8f37-8567652349e9	\N	2026-12-03 12:00:00+00	2026-12-03 14:00:00+00	confirmed	3	\N	2026-11-30 09:14:33.337387+00
b8df0e83-2732-458d-adbc-ceb926ec4954	78d93078-c24e-4897-b9ca-7100e591121b	4cd47fde-889a-48d1-813c-43722f654e69	f14aed57-07c7-40e4-8d33-cddeddfb38b6	baa9d28f-6f62-40af-a0ca-b157e5c492ea	2026-12-01 03:00:00+00	2026-12-01 04:00:00+00	pending	1	\N	2026-11-30 09:14:33.471675+00
01d19a7a-bb97-4b47-b04f-94c3f56bf92c	78d93078-c24e-4897-b9ca-7100e591121b	a7c16859-b679-44d2-bfe3-dfcacb0b361d	f14aed57-07c7-40e4-8d33-cddeddfb38b6	baa9d28f-6f62-40af-a0ca-b157e5c492ea	2026-12-01 03:00:00+00	2026-12-01 04:00:00+00	pending	1	\N	2026-11-30 09:14:33.471675+00
f4454088-19dd-4e5c-b7c8-d4baad694b30	78d93078-c24e-4897-b9ca-7100e591121b	4cd47fde-889a-48d1-813c-43722f654e69	32ae5b2c-d9a3-4eaa-b611-fc357867b8b0	3fe10732-8606-4235-910e-11f92af95cfb	2026-12-02 08:00:00+00	2026-12-02 09:15:00+00	confirmed	1	\N	2026-11-30 09:14:33.471675+00
43b328c7-695b-43d0-9cbe-d00def37fb47	78d93078-c24e-4897-b9ca-7100e591121b	a7c16859-b679-44d2-bfe3-dfcacb0b361d	32ae5b2c-d9a3-4eaa-b611-fc357867b8b0	3fe10732-8606-4235-910e-11f92af95cfb	2026-12-02 08:00:00+00	2026-12-02 09:15:00+00	confirmed	1	\N	2026-11-30 09:14:33.471675+00
334f994c-cfa0-4465-b89f-e3bfacf3da73	78d93078-c24e-4897-b9ca-7100e591121b	4cd47fde-889a-48d1-813c-43722f654e69	68b7b3f9-750a-48ab-a5c3-b0cfc7826987	c4b36419-13af-4a98-b825-0a79cb2d250b	2026-12-03 12:00:00+00	2026-12-03 14:00:00+00	confirmed	1	\N	2026-11-30 09:14:33.471675+00
134baf13-5dc8-4f10-b408-26cda5f86293	78d93078-c24e-4897-b9ca-7100e591121b	a7c16859-b679-44d2-bfe3-dfcacb0b361d	68b7b3f9-750a-48ab-a5c3-b0cfc7826987	c4b36419-13af-4a98-b825-0a79cb2d250b	2026-12-03 12:00:00+00	2026-12-03 14:00:00+00	confirmed	1	\N	2026-11-30 09:14:33.471675+00
\.


--
-- Data for Name: resources; Type: TABLE DATA; Schema: public; Owner: -
--

COPY "public"."resources" ("id", "tenant_id", "kind", "name", "area", "capacity", "item_id", "x", "y", "shape", "housekeeping", "is_active", "sort_order", "created_at") FROM stdin;
9f49ac42-1cc1-4edc-8915-26272c24843a	89315cd1-5f2c-4307-b1f5-721d003bce5d	staff	CV. Lê Thu Hà	\N	1	\N	0	0	square	clean	t	0	2026-11-30 09:14:32.892247+00
9aebb888-948e-4417-a142-940ca3a8aa0b	89315cd1-5f2c-4307-b1f5-721d003bce5d	staff	CV. Phạm Quốc Bảo	\N	1	\N	0	0	square	clean	t	1	2026-11-30 09:14:32.892247+00
5ed77bff-939a-43e5-94ae-af96988e53a9	596ba8db-78c6-42b9-a0be-7d22d213afc4	table	B1	Tầng 1	2	\N	1	1	round	clean	t	0	2026-11-30 09:14:33.042394+00
2262c18d-c75b-452d-a842-ded339310eec	596ba8db-78c6-42b9-a0be-7d22d213afc4	table	B2	Tầng 1	2	\N	4	1	round	clean	t	1	2026-11-30 09:14:33.042394+00
a45cc76e-4716-416c-bfd2-28a949652ae9	596ba8db-78c6-42b9-a0be-7d22d213afc4	table	B3	Tầng 1	4	\N	7	1	square	clean	t	2	2026-11-30 09:14:33.042394+00
723d6362-4416-4686-af17-d5dea969dc4d	596ba8db-78c6-42b9-a0be-7d22d213afc4	table	B4	Tầng 1	4	\N	1	4	square	clean	t	3	2026-11-30 09:14:33.042394+00
ef815eb2-9c9e-4a08-b649-37de38fa488e	596ba8db-78c6-42b9-a0be-7d22d213afc4	table	B5	Tầng 1	6	\N	5	4	rect	clean	t	4	2026-11-30 09:14:33.042394+00
72ef6c2c-55e3-4b9f-83d3-afc08690bb81	596ba8db-78c6-42b9-a0be-7d22d213afc4	table	B6	Tầng 1	2	\N	10	5	round	clean	t	5	2026-11-30 09:14:33.042394+00
326ce253-6a1e-4373-ae6b-a9d48eda7af5	596ba8db-78c6-42b9-a0be-7d22d213afc4	table	V1	Sân vườn	4	\N	1	1	square	clean	t	6	2026-11-30 09:14:33.042394+00
07cf092b-6f3c-4984-b044-2a4807ca7aac	596ba8db-78c6-42b9-a0be-7d22d213afc4	table	V2	Sân vườn	4	\N	5	1	square	clean	t	7	2026-11-30 09:14:33.042394+00
f29001bb-a375-4b70-adc4-d3b14489ba2d	596ba8db-78c6-42b9-a0be-7d22d213afc4	table	V3	Sân vườn	8	\N	3	4	rect	clean	t	8	2026-11-30 09:14:33.042394+00
a1669949-d612-4de2-8e9b-8662a792be09	fe13d339-0afb-4987-9a07-12d518361de7	room	101	Tầng 1	2	19aee4e0-eb96-493d-b1af-776643157133	0	0	square	clean	t	0	2026-11-30 09:14:33.187853+00
6287c8a8-53a7-4981-8d1e-7d8ce82e693e	fe13d339-0afb-4987-9a07-12d518361de7	room	102	Tầng 1	2	19aee4e0-eb96-493d-b1af-776643157133	0	0	square	clean	t	1	2026-11-30 09:14:33.187853+00
282caae3-cbb3-4581-9e72-c4b05bf78dd2	fe13d339-0afb-4987-9a07-12d518361de7	room	103	Tầng 1	2	19aee4e0-eb96-493d-b1af-776643157133	0	0	square	clean	t	2	2026-11-30 09:14:33.187853+00
dee3dfba-d06b-4da1-83ed-96dacdf80936	fe13d339-0afb-4987-9a07-12d518361de7	room	201	Tầng 2	2	935025b0-5894-4348-addd-b223164fe1e5	0	0	square	clean	t	3	2026-11-30 09:14:33.187853+00
68dcfcd2-d472-4f53-8998-2256948691e5	fe13d339-0afb-4987-9a07-12d518361de7	room	202	Tầng 2	2	935025b0-5894-4348-addd-b223164fe1e5	0	0	square	clean	t	4	2026-11-30 09:14:33.187853+00
46acb966-974a-4779-9535-6b8e82c5fc43	fe13d339-0afb-4987-9a07-12d518361de7	room	203	Tầng 2	2	935025b0-5894-4348-addd-b223164fe1e5	0	0	square	clean	t	5	2026-11-30 09:14:33.187853+00
36d9cd3b-456e-463e-975b-e0c4efbdf712	fe13d339-0afb-4987-9a07-12d518361de7	room	301	Tầng 3	2	8ca78eba-bcc7-404b-a968-61c3fd55fbd5	0	0	square	clean	t	6	2026-11-30 09:14:33.187853+00
9d0b5f10-7014-4ca7-9085-58037c3b496f	fe13d339-0afb-4987-9a07-12d518361de7	room	302	Tầng 3	2	8ca78eba-bcc7-404b-a968-61c3fd55fbd5	0	0	square	clean	t	7	2026-11-30 09:14:33.187853+00
d55c7880-8019-4a1e-945f-d74dbd6bb533	f9a24496-bdb5-4615-a045-0d0b4e35b36a	table	T1	Sảnh chính	4	\N	1	1	square	clean	t	0	2026-11-30 09:14:33.337387+00
60c183bd-380b-43be-a4c7-68d26b8509e0	f9a24496-bdb5-4615-a045-0d0b4e35b36a	table	T2	Sảnh chính	4	\N	4	1	square	clean	t	1	2026-11-30 09:14:33.337387+00
6901f86e-1956-4e0c-bab9-af4def61f84b	f9a24496-bdb5-4615-a045-0d0b4e35b36a	table	T3	Sảnh chính	4	\N	7	1	square	clean	t	2	2026-11-30 09:14:33.337387+00
3c14ac02-3142-4ec4-b4e9-888eb1d522af	f9a24496-bdb5-4615-a045-0d0b4e35b36a	table	T4	Sảnh chính	6	\N	1	4	rect	clean	t	3	2026-11-30 09:14:33.337387+00
829c7862-c545-42c5-b313-e95f225651ed	f9a24496-bdb5-4615-a045-0d0b4e35b36a	table	T5	Sảnh chính	6	\N	6	4	rect	clean	t	4	2026-11-30 09:14:33.337387+00
03d28fe7-c069-4f5b-82b9-6eb0c3cbe923	f9a24496-bdb5-4615-a045-0d0b4e35b36a	table	T6	Sảnh chính	2	\N	10	1	round	clean	t	5	2026-11-30 09:14:33.337387+00
7a46e5e9-3ed8-43df-98fc-8437ecdf0809	f9a24496-bdb5-4615-a045-0d0b4e35b36a	table	VIP1	Phòng VIP	10	\N	2	2	rect	clean	t	6	2026-11-30 09:14:33.337387+00
a55e2c39-45e6-4292-9bb3-b1eb54a1e6ea	f9a24496-bdb5-4615-a045-0d0b4e35b36a	table	VIP2	Phòng VIP	12	\N	7	2	round	clean	t	7	2026-11-30 09:14:33.337387+00
a7c16859-b679-44d2-bfe3-dfcacb0b361d	78d93078-c24e-4897-b9ca-7100e591121b	bed	Phòng 1	Tầng 2	1	\N	0	0	square	clean	t	0	2026-11-30 09:14:33.471675+00
730911e9-50e6-4334-9388-11e186da04fd	78d93078-c24e-4897-b9ca-7100e591121b	bed	Phòng 2	Tầng 2	1	\N	0	0	square	clean	t	1	2026-11-30 09:14:33.471675+00
2d487014-46f9-48ab-953e-12c2cabf73ea	78d93078-c24e-4897-b9ca-7100e591121b	bed	Phòng VIP	Tầng 3	2	\N	0	0	square	clean	t	2	2026-11-30 09:14:33.471675+00
4cd47fde-889a-48d1-813c-43722f654e69	78d93078-c24e-4897-b9ca-7100e591121b	staff	KTV Ngọc Anh	\N	1	\N	0	0	square	clean	t	3	2026-11-30 09:14:33.471675+00
862cfd9a-85d3-41f0-8767-be96e6bc95a3	78d93078-c24e-4897-b9ca-7100e591121b	staff	KTV Thảo	\N	1	\N	0	0	square	clean	t	4	2026-11-30 09:14:33.471675+00
81bba75b-0c84-47c0-989e-3aa0120ad7d6	78d93078-c24e-4897-b9ca-7100e591121b	staff	KTV Minh	\N	1	\N	0	0	square	clean	t	5	2026-11-30 09:14:33.471675+00
\.


--
-- Data for Name: roles; Type: TABLE DATA; Schema: public; Owner: -
--

COPY "public"."roles" ("id", "tenant_id", "key", "name", "description", "is_system", "permissions", "created_at") FROM stdin;
a024f7bf-93e9-4942-ba83-11db15f5dc9e	36a3370b-74a2-4118-98d0-325707c77da7	owner	Chủ doanh nghiệp	Toàn quyền trong doanh nghiệp	t	{*}	2026-11-30 09:14:32.674809+00
af3bea55-275a-48f9-bc27-0df8f3cf6fee	36a3370b-74a2-4118-98d0-325707c77da7	manager	Quản lý	Điều hành vận hành, không quản lý tài khoản	t	{dashboard.view,booking.view,booking.handle,booking.delete,customer.view,customer.manage,employee.view,employee.manage,invoice.view,invoice.create,invoice.payment,invoice.cancel,einvoice.publish,tour.view,tour.manage,audit.view,catalog.view,catalog.manage,resource.view,resource.manage,schedule.view,contract.view,contract.manage,tax.manage}	2026-11-30 09:14:32.674809+00
ae1daf94-8690-4762-a812-42ec76a3df72	36a3370b-74a2-4118-98d0-325707c77da7	receptionist	Lễ tân / Tiếp nhận	Tiếp nhận đặt chỗ, gọi khách xác nhận, lập hóa đơn	t	{dashboard.view,booking.view,booking.handle,customer.view,customer.manage,invoice.view,invoice.create,invoice.payment,tour.view,catalog.view,resource.view,schedule.view,contract.view}	2026-11-30 09:14:32.674809+00
2a7e9e1f-b1cf-46bd-85f3-719d924c3a1c	36a3370b-74a2-4118-98d0-325707c77da7	accountant	Kế toán	Hóa đơn, thanh toán, hóa đơn điện tử	t	{dashboard.view,invoice.view,invoice.create,invoice.payment,invoice.cancel,einvoice.publish,customer.view,contract.view,contract.manage,tax.manage}	2026-11-30 09:14:32.674809+00
7f8cb901-8eda-43eb-baf0-16c0335ec40e	36a3370b-74a2-4118-98d0-325707c77da7	staff	Nhân viên	Chỉ xem các đặt chỗ được giao cho mình	t	{booking.view:own,booking.handle:own,tour.view,schedule.view,resource.view}	2026-11-30 09:14:32.674809+00
d3e4764e-0b0c-4b58-93b4-78d10ffb71dc	89315cd1-5f2c-4307-b1f5-721d003bce5d	owner	Chủ doanh nghiệp	Toàn quyền trong doanh nghiệp	t	{*}	2026-11-30 09:14:32.876497+00
6eb6aed5-58be-4138-bdd8-7c126b070a4d	89315cd1-5f2c-4307-b1f5-721d003bce5d	manager	Quản lý	Điều hành vận hành, không quản lý tài khoản	t	{dashboard.view,booking.view,booking.handle,booking.delete,customer.view,customer.manage,employee.view,employee.manage,invoice.view,invoice.create,invoice.payment,invoice.cancel,einvoice.publish,tour.view,tour.manage,audit.view,catalog.view,catalog.manage,resource.view,resource.manage,schedule.view,contract.view,contract.manage,tax.manage}	2026-11-30 09:14:32.876497+00
e9cb5686-f001-4a35-bfa5-7320dc728545	89315cd1-5f2c-4307-b1f5-721d003bce5d	receptionist	Lễ tân / Tiếp nhận	Tiếp nhận đặt chỗ, gọi khách xác nhận, lập hóa đơn	t	{dashboard.view,booking.view,booking.handle,customer.view,customer.manage,invoice.view,invoice.create,invoice.payment,tour.view,catalog.view,resource.view,schedule.view,contract.view}	2026-11-30 09:14:32.876497+00
7d063e19-447e-4388-baee-dc39114c3b0e	89315cd1-5f2c-4307-b1f5-721d003bce5d	accountant	Kế toán	Hóa đơn, thanh toán, hóa đơn điện tử	t	{dashboard.view,invoice.view,invoice.create,invoice.payment,invoice.cancel,einvoice.publish,customer.view,contract.view,contract.manage,tax.manage}	2026-11-30 09:14:32.876497+00
87ef9334-70ff-45a8-9646-5ff136c48989	89315cd1-5f2c-4307-b1f5-721d003bce5d	staff	Nhân viên	Chỉ xem các đặt chỗ được giao cho mình	t	{booking.view:own,booking.handle:own,tour.view,schedule.view,resource.view}	2026-11-30 09:14:32.876497+00
e3fc5b75-9037-4fbe-907d-182800177918	596ba8db-78c6-42b9-a0be-7d22d213afc4	owner	Chủ doanh nghiệp	Toàn quyền trong doanh nghiệp	t	{*}	2026-11-30 09:14:33.029342+00
46563939-5eca-42b9-8250-e4d82f96f47e	596ba8db-78c6-42b9-a0be-7d22d213afc4	manager	Quản lý	Điều hành vận hành, không quản lý tài khoản	t	{dashboard.view,booking.view,booking.handle,booking.delete,customer.view,customer.manage,employee.view,employee.manage,invoice.view,invoice.create,invoice.payment,invoice.cancel,einvoice.publish,tour.view,tour.manage,audit.view,catalog.view,catalog.manage,resource.view,resource.manage,schedule.view,contract.view,contract.manage,tax.manage}	2026-11-30 09:14:33.029342+00
f17b5ab4-33e8-457a-8bbe-793bb5e01459	596ba8db-78c6-42b9-a0be-7d22d213afc4	receptionist	Lễ tân / Tiếp nhận	Tiếp nhận đặt chỗ, gọi khách xác nhận, lập hóa đơn	t	{dashboard.view,booking.view,booking.handle,customer.view,customer.manage,invoice.view,invoice.create,invoice.payment,tour.view,catalog.view,resource.view,schedule.view,contract.view}	2026-11-30 09:14:33.029342+00
3b32de25-38f1-4aeb-9422-df667188d7ff	596ba8db-78c6-42b9-a0be-7d22d213afc4	accountant	Kế toán	Hóa đơn, thanh toán, hóa đơn điện tử	t	{dashboard.view,invoice.view,invoice.create,invoice.payment,invoice.cancel,einvoice.publish,customer.view,contract.view,contract.manage,tax.manage}	2026-11-30 09:14:33.029342+00
b4c61eb1-af83-4fce-8412-cde0f249eb64	596ba8db-78c6-42b9-a0be-7d22d213afc4	staff	Nhân viên	Chỉ xem các đặt chỗ được giao cho mình	t	{booking.view:own,booking.handle:own,tour.view,schedule.view,resource.view}	2026-11-30 09:14:33.029342+00
6c420367-9e2d-420f-8356-a1190934dce9	fe13d339-0afb-4987-9a07-12d518361de7	owner	Chủ doanh nghiệp	Toàn quyền trong doanh nghiệp	t	{*}	2026-11-30 09:14:33.173493+00
2cc327bc-aa18-49b5-9aed-3ba50fe69563	fe13d339-0afb-4987-9a07-12d518361de7	manager	Quản lý	Điều hành vận hành, không quản lý tài khoản	t	{dashboard.view,booking.view,booking.handle,booking.delete,customer.view,customer.manage,employee.view,employee.manage,invoice.view,invoice.create,invoice.payment,invoice.cancel,einvoice.publish,tour.view,tour.manage,audit.view,catalog.view,catalog.manage,resource.view,resource.manage,schedule.view,contract.view,contract.manage,tax.manage}	2026-11-30 09:14:33.173493+00
8e739641-3aa6-4069-aa83-d5455f899975	fe13d339-0afb-4987-9a07-12d518361de7	receptionist	Lễ tân / Tiếp nhận	Tiếp nhận đặt chỗ, gọi khách xác nhận, lập hóa đơn	t	{dashboard.view,booking.view,booking.handle,customer.view,customer.manage,invoice.view,invoice.create,invoice.payment,tour.view,catalog.view,resource.view,schedule.view,contract.view}	2026-11-30 09:14:33.173493+00
616bea4c-ece5-4364-95e7-08c2a7bc27a5	fe13d339-0afb-4987-9a07-12d518361de7	accountant	Kế toán	Hóa đơn, thanh toán, hóa đơn điện tử	t	{dashboard.view,invoice.view,invoice.create,invoice.payment,invoice.cancel,einvoice.publish,customer.view,contract.view,contract.manage,tax.manage}	2026-11-30 09:14:33.173493+00
9bf44278-78e7-472c-ba30-c46718adbea8	fe13d339-0afb-4987-9a07-12d518361de7	staff	Nhân viên	Chỉ xem các đặt chỗ được giao cho mình	t	{booking.view:own,booking.handle:own,tour.view,schedule.view,resource.view}	2026-11-30 09:14:33.173493+00
93cf9947-0f80-4caf-9169-889f0093ac01	f9a24496-bdb5-4615-a045-0d0b4e35b36a	owner	Chủ doanh nghiệp	Toàn quyền trong doanh nghiệp	t	{*}	2026-11-30 09:14:33.314546+00
1cf01cf7-51b8-4630-9be8-f285afb809d7	f9a24496-bdb5-4615-a045-0d0b4e35b36a	manager	Quản lý	Điều hành vận hành, không quản lý tài khoản	t	{dashboard.view,booking.view,booking.handle,booking.delete,customer.view,customer.manage,employee.view,employee.manage,invoice.view,invoice.create,invoice.payment,invoice.cancel,einvoice.publish,tour.view,tour.manage,audit.view,catalog.view,catalog.manage,resource.view,resource.manage,schedule.view,contract.view,contract.manage,tax.manage}	2026-11-30 09:14:33.314546+00
97aef3ae-f4c8-487a-b06b-43fcc29321fc	f9a24496-bdb5-4615-a045-0d0b4e35b36a	receptionist	Lễ tân / Tiếp nhận	Tiếp nhận đặt chỗ, gọi khách xác nhận, lập hóa đơn	t	{dashboard.view,booking.view,booking.handle,customer.view,customer.manage,invoice.view,invoice.create,invoice.payment,tour.view,catalog.view,resource.view,schedule.view,contract.view}	2026-11-30 09:14:33.314546+00
be26a2c1-8f4f-4ae8-a6a4-cbc3060c4af2	f9a24496-bdb5-4615-a045-0d0b4e35b36a	accountant	Kế toán	Hóa đơn, thanh toán, hóa đơn điện tử	t	{dashboard.view,invoice.view,invoice.create,invoice.payment,invoice.cancel,einvoice.publish,customer.view,contract.view,contract.manage,tax.manage}	2026-11-30 09:14:33.314546+00
16e09039-3ccd-4054-9bb7-f816fcfc21e4	f9a24496-bdb5-4615-a045-0d0b4e35b36a	staff	Nhân viên	Chỉ xem các đặt chỗ được giao cho mình	t	{booking.view:own,booking.handle:own,tour.view,schedule.view,resource.view}	2026-11-30 09:14:33.314546+00
b1466159-1f26-439e-abbc-a49b05811cb3	78d93078-c24e-4897-b9ca-7100e591121b	owner	Chủ doanh nghiệp	Toàn quyền trong doanh nghiệp	t	{*}	2026-11-30 09:14:33.456087+00
ecee9a12-7ff8-4794-b66e-630d55abc124	78d93078-c24e-4897-b9ca-7100e591121b	manager	Quản lý	Điều hành vận hành, không quản lý tài khoản	t	{dashboard.view,booking.view,booking.handle,booking.delete,customer.view,customer.manage,employee.view,employee.manage,invoice.view,invoice.create,invoice.payment,invoice.cancel,einvoice.publish,tour.view,tour.manage,audit.view,catalog.view,catalog.manage,resource.view,resource.manage,schedule.view,contract.view,contract.manage,tax.manage}	2026-11-30 09:14:33.456087+00
8d5d7fb8-5409-4d33-952d-da13e33cc5f4	78d93078-c24e-4897-b9ca-7100e591121b	receptionist	Lễ tân / Tiếp nhận	Tiếp nhận đặt chỗ, gọi khách xác nhận, lập hóa đơn	t	{dashboard.view,booking.view,booking.handle,customer.view,customer.manage,invoice.view,invoice.create,invoice.payment,tour.view,catalog.view,resource.view,schedule.view,contract.view}	2026-11-30 09:14:33.456087+00
a24c57dc-6c61-4dc7-962a-81600dd22df2	78d93078-c24e-4897-b9ca-7100e591121b	accountant	Kế toán	Hóa đơn, thanh toán, hóa đơn điện tử	t	{dashboard.view,invoice.view,invoice.create,invoice.payment,invoice.cancel,einvoice.publish,customer.view,contract.view,contract.manage,tax.manage}	2026-11-30 09:14:33.456087+00
59307387-5e18-42a7-9474-4bc4005215c6	78d93078-c24e-4897-b9ca-7100e591121b	staff	Nhân viên	Chỉ xem các đặt chỗ được giao cho mình	t	{booking.view:own,booking.handle:own,tour.view,schedule.view,resource.view}	2026-11-30 09:14:33.456087+00
\.


--
-- Data for Name: tax_tasks; Type: TABLE DATA; Schema: public; Owner: -
--

COPY "public"."tax_tasks" ("id", "tenant_id", "contract_id", "customer_id", "kind", "period", "due_date", "status", "done_at", "note") FROM stdin;
ec860c99-6ee0-4437-8c9d-d0c99e9231e8	89315cd1-5f2c-4307-b1f5-721d003bce5d	3c7736c0-3815-4969-8d64-9474d7d6b6a4	718b4623-d000-4c89-8ca5-8a0f45611a24	vat	2026-Q3	2026-10-31	done	\N	\N
16aa608e-d979-403b-9fbd-434ca448455a	89315cd1-5f2c-4307-b1f5-721d003bce5d	3c7736c0-3815-4969-8d64-9474d7d6b6a4	718b4623-d000-4c89-8ca5-8a0f45611a24	pit	2026-Q3	2026-10-31	done	\N	\N
1386184a-5fa6-48d5-bc58-a7f72d7d45f3	89315cd1-5f2c-4307-b1f5-721d003bce5d	3c7736c0-3815-4969-8d64-9474d7d6b6a4	718b4623-d000-4c89-8ca5-8a0f45611a24	cit_prov	2026-Q3	2026-10-31	done	\N	\N
3aad5cd8-47b6-4d1e-90b8-98011b6e4fa8	89315cd1-5f2c-4307-b1f5-721d003bce5d	3c7736c0-3815-4969-8d64-9474d7d6b6a4	718b4623-d000-4c89-8ca5-8a0f45611a24	vat	2026-Q4	2027-01-31	pending	\N	\N
8d6ccdf7-0633-423f-86ba-582653b9d54a	89315cd1-5f2c-4307-b1f5-721d003bce5d	3c7736c0-3815-4969-8d64-9474d7d6b6a4	718b4623-d000-4c89-8ca5-8a0f45611a24	pit	2026-Q4	2027-01-31	pending	\N	\N
738fe28f-80cb-4c24-8ae7-32aeb16f01b8	89315cd1-5f2c-4307-b1f5-721d003bce5d	3c7736c0-3815-4969-8d64-9474d7d6b6a4	718b4623-d000-4c89-8ca5-8a0f45611a24	cit_prov	2026-Q4	2027-01-31	pending	\N	\N
c029c71a-15da-412c-bf83-f51215a7aa8a	89315cd1-5f2c-4307-b1f5-721d003bce5d	b43815f8-ac7b-4b9b-9837-785fca5b59fc	725931cf-81bf-420d-a7de-ce32231afb11	vat	2026-10	2026-11-20	done	\N	\N
a0dfb585-0c2f-46c5-a822-115409513e97	89315cd1-5f2c-4307-b1f5-721d003bce5d	b43815f8-ac7b-4b9b-9837-785fca5b59fc	725931cf-81bf-420d-a7de-ce32231afb11	pit	2026-10	2026-11-20	done	\N	\N
ba76ad2f-2fd5-496b-a79c-3f55ed86aaac	89315cd1-5f2c-4307-b1f5-721d003bce5d	b43815f8-ac7b-4b9b-9837-785fca5b59fc	725931cf-81bf-420d-a7de-ce32231afb11	vat	2026-11	2026-12-20	pending	\N	\N
bdb925eb-9a91-42d1-962b-9f762d1954d1	89315cd1-5f2c-4307-b1f5-721d003bce5d	b43815f8-ac7b-4b9b-9837-785fca5b59fc	725931cf-81bf-420d-a7de-ce32231afb11	pit	2026-11	2026-12-20	pending	\N	\N
88fb3c55-9f2e-4969-8c59-31d481c4fe9f	89315cd1-5f2c-4307-b1f5-721d003bce5d	b43815f8-ac7b-4b9b-9837-785fca5b59fc	725931cf-81bf-420d-a7de-ce32231afb11	vat	2026-12	2027-01-20	pending	\N	\N
07c4b2f9-c42d-428a-93d6-97a23e5ed921	89315cd1-5f2c-4307-b1f5-721d003bce5d	b43815f8-ac7b-4b9b-9837-785fca5b59fc	725931cf-81bf-420d-a7de-ce32231afb11	pit	2026-12	2027-01-20	pending	\N	\N
4625e508-9bc1-4926-b6dc-fdf533e3db85	89315cd1-5f2c-4307-b1f5-721d003bce5d	b43815f8-ac7b-4b9b-9837-785fca5b59fc	725931cf-81bf-420d-a7de-ce32231afb11	cit_prov	2026-Q3	2026-10-31	done	\N	\N
075c47e5-9a32-4348-81b6-e2654281f1d3	89315cd1-5f2c-4307-b1f5-721d003bce5d	b43815f8-ac7b-4b9b-9837-785fca5b59fc	725931cf-81bf-420d-a7de-ce32231afb11	cit_prov	2026-Q4	2027-01-31	pending	\N	\N
d4e41180-276e-43c3-a81f-808b15c2c31b	89315cd1-5f2c-4307-b1f5-721d003bce5d	b43815f8-ac7b-4b9b-9837-785fca5b59fc	725931cf-81bf-420d-a7de-ce32231afb11	vat	2027-01	2027-02-20	pending	\N	\N
7c473ef7-02c4-4927-ae58-eefe85c1c207	89315cd1-5f2c-4307-b1f5-721d003bce5d	b43815f8-ac7b-4b9b-9837-785fca5b59fc	725931cf-81bf-420d-a7de-ce32231afb11	pit	2027-01	2027-02-20	pending	\N	\N
84f0f7b0-6e6c-4583-bcf5-24aa21a41a1c	89315cd1-5f2c-4307-b1f5-721d003bce5d	d2b99e0c-6c5a-45dd-ba1e-4305768625a0	830036ae-3d3e-447e-ad88-be79c435c348	vat	2026-Q3	2026-10-31	done	\N	\N
98defe5c-5b1b-4b73-aaba-fb577ba2cd90	89315cd1-5f2c-4307-b1f5-721d003bce5d	d2b99e0c-6c5a-45dd-ba1e-4305768625a0	830036ae-3d3e-447e-ad88-be79c435c348	pit	2026-Q3	2026-10-31	done	\N	\N
23d54708-cf49-42f0-ab42-0d7c364b61ca	89315cd1-5f2c-4307-b1f5-721d003bce5d	d2b99e0c-6c5a-45dd-ba1e-4305768625a0	830036ae-3d3e-447e-ad88-be79c435c348	cit_prov	2026-Q3	2026-10-31	done	\N	\N
fd107b5b-7fb1-4d45-a623-56c6b84b30f8	89315cd1-5f2c-4307-b1f5-721d003bce5d	d2b99e0c-6c5a-45dd-ba1e-4305768625a0	830036ae-3d3e-447e-ad88-be79c435c348	vat	2026-Q4	2027-01-31	pending	\N	\N
aac4faea-8e78-4d4c-8fe9-f675c965626c	89315cd1-5f2c-4307-b1f5-721d003bce5d	d2b99e0c-6c5a-45dd-ba1e-4305768625a0	830036ae-3d3e-447e-ad88-be79c435c348	pit	2026-Q4	2027-01-31	pending	\N	\N
3f1b6a42-ee20-4347-95be-3cde8154e794	89315cd1-5f2c-4307-b1f5-721d003bce5d	d2b99e0c-6c5a-45dd-ba1e-4305768625a0	830036ae-3d3e-447e-ad88-be79c435c348	cit_prov	2026-Q4	2027-01-31	pending	\N	\N
\.


--
-- Data for Name: tenant_domains; Type: TABLE DATA; Schema: public; Owner: -
--

COPY "public"."tenant_domains" ("id", "tenant_id", "domain", "is_primary", "verified_at", "created_at", "verify_token") FROM stdin;
d484fd4a-3da4-47e7-96ec-82a5ca639a61	36a3370b-74a2-4118-98d0-325707c77da7	dulich-demo.dklab.vn	t	2026-11-30 09:14:32.678+00	2026-11-30 09:14:32.674809+00	\N
\.


--
-- Data for Name: tenant_modules; Type: TABLE DATA; Schema: public; Owner: -
--

COPY "public"."tenant_modules" ("tenant_id", "module_key", "enabled", "config", "source", "expires_at") FROM stdin;
36a3370b-74a2-4118-98d0-325707c77da7	core	t	{}	industry	\N
36a3370b-74a2-4118-98d0-325707c77da7	booking	t	{}	industry	\N
36a3370b-74a2-4118-98d0-325707c77da7	crm	t	{}	industry	\N
36a3370b-74a2-4118-98d0-325707c77da7	hr	t	{}	industry	\N
36a3370b-74a2-4118-98d0-325707c77da7	invoice	t	{}	industry	\N
36a3370b-74a2-4118-98d0-325707c77da7	tour	t	{}	industry	\N
36a3370b-74a2-4118-98d0-325707c77da7	team	t	{}	manual	\N
89315cd1-5f2c-4307-b1f5-721d003bce5d	core	t	{}	industry	\N
89315cd1-5f2c-4307-b1f5-721d003bce5d	booking	t	{}	industry	\N
89315cd1-5f2c-4307-b1f5-721d003bce5d	crm	t	{}	industry	\N
89315cd1-5f2c-4307-b1f5-721d003bce5d	hr	t	{}	industry	\N
89315cd1-5f2c-4307-b1f5-721d003bce5d	invoice	t	{}	industry	\N
89315cd1-5f2c-4307-b1f5-721d003bce5d	catalog	t	{}	industry	\N
89315cd1-5f2c-4307-b1f5-721d003bce5d	resource	t	{}	industry	\N
89315cd1-5f2c-4307-b1f5-721d003bce5d	schedule	t	{}	industry	\N
89315cd1-5f2c-4307-b1f5-721d003bce5d	accounting	t	{}	industry	\N
89315cd1-5f2c-4307-b1f5-721d003bce5d	team	t	{}	manual	\N
596ba8db-78c6-42b9-a0be-7d22d213afc4	core	t	{}	industry	\N
596ba8db-78c6-42b9-a0be-7d22d213afc4	booking	t	{}	industry	\N
596ba8db-78c6-42b9-a0be-7d22d213afc4	crm	t	{}	industry	\N
596ba8db-78c6-42b9-a0be-7d22d213afc4	hr	t	{}	industry	\N
596ba8db-78c6-42b9-a0be-7d22d213afc4	invoice	t	{}	industry	\N
596ba8db-78c6-42b9-a0be-7d22d213afc4	catalog	t	{}	industry	\N
596ba8db-78c6-42b9-a0be-7d22d213afc4	resource	t	{}	industry	\N
596ba8db-78c6-42b9-a0be-7d22d213afc4	schedule	t	{}	industry	\N
596ba8db-78c6-42b9-a0be-7d22d213afc4	team	t	{}	manual	\N
fe13d339-0afb-4987-9a07-12d518361de7	core	t	{}	industry	\N
fe13d339-0afb-4987-9a07-12d518361de7	booking	t	{}	industry	\N
fe13d339-0afb-4987-9a07-12d518361de7	crm	t	{}	industry	\N
fe13d339-0afb-4987-9a07-12d518361de7	hr	t	{}	industry	\N
fe13d339-0afb-4987-9a07-12d518361de7	invoice	t	{}	industry	\N
fe13d339-0afb-4987-9a07-12d518361de7	catalog	t	{}	industry	\N
fe13d339-0afb-4987-9a07-12d518361de7	resource	t	{}	industry	\N
fe13d339-0afb-4987-9a07-12d518361de7	schedule	t	{}	industry	\N
fe13d339-0afb-4987-9a07-12d518361de7	team	t	{}	manual	\N
f9a24496-bdb5-4615-a045-0d0b4e35b36a	core	t	{}	industry	\N
f9a24496-bdb5-4615-a045-0d0b4e35b36a	booking	t	{}	industry	\N
f9a24496-bdb5-4615-a045-0d0b4e35b36a	crm	t	{}	industry	\N
f9a24496-bdb5-4615-a045-0d0b4e35b36a	hr	t	{}	industry	\N
f9a24496-bdb5-4615-a045-0d0b4e35b36a	invoice	t	{}	industry	\N
f9a24496-bdb5-4615-a045-0d0b4e35b36a	catalog	t	{}	industry	\N
f9a24496-bdb5-4615-a045-0d0b4e35b36a	resource	t	{}	industry	\N
f9a24496-bdb5-4615-a045-0d0b4e35b36a	schedule	t	{}	industry	\N
f9a24496-bdb5-4615-a045-0d0b4e35b36a	team	t	{}	manual	\N
78d93078-c24e-4897-b9ca-7100e591121b	core	t	{}	industry	\N
78d93078-c24e-4897-b9ca-7100e591121b	booking	t	{}	industry	\N
78d93078-c24e-4897-b9ca-7100e591121b	crm	t	{}	industry	\N
78d93078-c24e-4897-b9ca-7100e591121b	hr	t	{}	industry	\N
78d93078-c24e-4897-b9ca-7100e591121b	invoice	t	{}	industry	\N
78d93078-c24e-4897-b9ca-7100e591121b	catalog	t	{}	industry	\N
78d93078-c24e-4897-b9ca-7100e591121b	resource	t	{}	industry	\N
78d93078-c24e-4897-b9ca-7100e591121b	schedule	t	{}	industry	\N
78d93078-c24e-4897-b9ca-7100e591121b	team	t	{}	manual	\N
\.


--
-- Data for Name: tenants; Type: TABLE DATA; Schema: public; Owner: -
--

COPY "public"."tenants" ("id", "slug", "name", "industry", "status", "plan", "settings", "created_at", "updated_at", "plan_expires_at") FROM stdin;
36a3370b-74a2-4118-98d0-325707c77da7	dulich_demo	Du Lịch Demo	travel	active	pro	{"misa": {"env": "mock", "enabled": true, "withCode": true, "invSeries": "1C26TDL"}, "brand": {"tagline": "Hành trình trọn vẹn – Giá minh bạch – Hỗ trợ 24/7", "primaryColor": "#0369a1"}, "sample": {"items": [], "tours": ["5e7e8aa0-f5e0-4754-a3c0-e02f3169e6ba", "bfa1469f-1201-4510-bb42-3e7ef5352d9c", "68dc5ce0-825f-43b7-88e9-405bd2794018", "4e84e74d-842f-4bb1-8699-061707e306dc", "57906658-ed9b-4b42-8640-aedb532eb68f", "beab0ab1-87bc-4899-99c9-d667df8f2f19"], "bookings": ["d1e81c27-17cc-4473-adf8-9eccad70bc1f", "c951ebf3-50be-409a-91be-c0025386d074", "a0eee4be-b61e-4121-b142-4bdffb1ce1dc", "d2eb88fd-7ee2-4cb5-a53a-e167b9c9b5c6", "864bc4a0-0489-4587-bb03-a4c0df00188a", "ed0f4e5e-5846-4e44-966d-e87ad74900f3", "64ffec11-e63f-4a5d-820b-122f813612e3", "631ad4d9-5ba8-4a86-a7af-e97fc985dced", "b0c15e41-cdd2-4180-8790-11966dde6e48", "cc1cae1d-c82a-47f6-b674-a47bf8d9ece3", "05b5d0c0-d4ac-4f0b-8145-15fa911822b4", "509305b6-0ad8-4dd5-bc04-5380109f5715", "878ad22b-b98b-49c7-8849-0a1bbcd74953", "32a9fd2f-aeef-49a0-ba15-f4978808e60b", "519a8eac-1838-44f0-adb5-7b514f389914", "6fd5bad0-80bb-488a-9d6c-dd3a1be72fe5", "64a5a6c3-7630-456f-a732-cd03a51b8da6", "25d66063-25cb-468f-98d4-13aa9ca30555"], "invoices": ["5db121b3-1f85-4f7a-9149-62333bc45a18", "603e2def-fac8-4e6c-8491-4995e3711f5d", "10be1f6e-35be-4990-9feb-4f85778cf94b", "0589f537-8c9e-494c-8c58-474a5acbb06e", "7e568481-12f7-48ed-a77c-8c3d18068e3b", "368704a5-28a7-4ebe-bd30-ab921d882395", "36d52305-4c70-48c8-b4bc-e59f42100610", "be7ed60b-9be2-48a4-9fe0-f62bbb0a5a13", "ed4beda9-5e1a-46a1-ad30-35d72f379949", "bfcaefd3-da40-4cb3-b7d1-c0ddd84ef101", "c0514a99-b2f5-45da-bee0-28fcb3f0ecd3", "616f9a05-7f87-40be-a488-55eb5f8cce0a"], "contracts": [], "createdAt": "2026-11-30T09:14:32.706Z", "customers": ["9bccf752-9acf-433a-a414-6a3d55fc30af", "743d2c22-dd10-4080-aeda-b7dd147ffea5", "2cd71ad1-e57f-4310-8124-838358c9f27f", "dc0f7590-e193-4c0a-8395-6dd202427052", "525c09cd-1237-4ee5-be86-ff97bdd597ab", "1636d007-73c2-4fd8-b6a9-e75c624ca602", "fe9d3ffd-0336-40f1-8a81-cb7428c3a1fa", "9c589863-970f-4e7d-b1ba-e88fd4ac7338"], "employees": ["8e75351e-17ed-4f9a-9de6-ac0cb31a681b", "154d9f90-d509-4431-bba6-3651c5f5c5b7", "a0ede5b1-a36f-45d4-95b8-2ebe8cfa239a"], "resources": [], "categories": []}, "company": {"address": "123 Nguyễn Huệ, Quận 1, TP.HCM", "taxCode": "0312345678", "legalName": "Công ty TNHH Du Lịch Demo"}, "contact": {"zalo": "0901234567", "email": "booking@dulichdemo.vn", "phone": "0901234567", "address": "123 Nguyễn Huệ, Quận 1, TP.HCM", "hotline": "1900 0000"}, "invoice": {"prefix": "DL", "defaultVatRate": 8}, "bankAccounts": [{"id": "vcb-main", "bankBin": "970436", "bankName": "Vietcombank", "isDefault": true, "accountName": "CONG TY TNHH DU LICH DEMO", "accountNumber": "0123456789"}]}	2026-11-30 09:14:32.674809+00	2026-11-30 09:14:32.849+00	\N
89315cd1-5f2c-4307-b1f5-721d003bce5d	ketoan_demo	Kế Toán Tín Việt Demo	accounting	active	pro	{"misa": {"env": "mock", "enabled": true, "withCode": true, "invSeries": "1C26TDV"}, "brand": {"tagline": "Sổ sách gọn gàng – Thuế đúng hạn", "primaryColor": "#1d4ed8"}, "sample": {"items": ["644d9e84-326b-45f8-932c-2f3a4307e8ec", "e6b05508-5fe8-4afb-8db8-6b4f2f114673", "48775208-4a04-4c07-9ae3-6427300f14be", "f946d402-30b5-4b25-9256-8b70e54f0d34", "25b5a382-ef55-4830-89a4-c02031ee0fab"], "tours": [], "bookings": ["42d2cb96-d3a4-45ec-936a-73a83bc016ef", "ffdc3c66-5b69-43fc-ac96-6409ec3093b1", "36be3fc4-868f-40f9-a9af-ca9180066817", "7f360072-9dd4-47e7-b73e-b7537055f14e", "9b0b0c21-ff2d-4591-99f1-d3e90cd1dcd1", "a8aacaba-185d-4240-a24c-fb87d1076767", "9a7ce3f2-6905-4c17-a556-9e6becdacb65", "24a44e40-19f7-4621-9095-2d73bd3a6eec", "17fbd88d-fdff-4b4f-bf54-9eebfea15fc1", "78617825-5332-4d24-b584-31c8d54bf7d7", "9e53fd2b-246d-4564-8578-e949aa72c1b0", "714789c9-5e4a-472b-97c7-6d9e98df12de", "3968e108-fe33-480f-8b77-d562026c29a7", "4881bfd7-9946-4064-b94e-86a088ba607a", "4a0caf36-41b4-4d40-a345-c8dca3af0144", "e7cb8637-3902-4d33-b1a9-bbe42eb51e52", "3a2ddc81-d3cd-45c7-a772-ef99964def91", "e9646fd0-9434-440a-ae38-833e67eb77cf"], "invoices": ["5c060e7b-3e1e-4632-ace8-eca2bf825095", "3f602977-a4ea-4bb9-887b-6f5a0d90d2d9", "8e23ce51-4196-46a2-ab60-c104cfaa5c15", "038dc484-1ef0-45e6-a9b8-ab07abe1e212", "0a13de4a-c391-41de-ba72-49f7b24dd232", "60828c6f-1b64-42a3-b90e-399e37a15b68", "39b7120e-3cc6-46eb-93a1-2fa754878323", "5ab2ca38-536a-4950-b0e8-890b17de49d6", "4229e5ee-d397-4405-ad88-e4f24b2726af", "146543b5-170f-4669-82bb-219a44810284", "19595e49-8ce2-47d0-9204-3dcb922531ee", "f007e4d1-a737-46cd-9626-cbea72a09e33"], "contracts": ["3c7736c0-3815-4969-8d64-9474d7d6b6a4", "b43815f8-ac7b-4b9b-9837-785fca5b59fc", "d2b99e0c-6c5a-45dd-ba1e-4305768625a0"], "createdAt": "2026-11-30T09:14:32.893Z", "customers": ["07b89856-4c55-4023-ae36-dc0b478c506b", "4a65a893-f776-424b-9f35-9b67ba0f112d", "feb098ec-6751-416b-b593-2eba57cfc807", "b31ae069-4e08-4945-a8ea-21bf5be2b120", "2b2f603d-4fc9-491e-8b39-1d114205047a", "747212e0-7fbf-43fe-86e1-3ec34b412b7c", "7b1fa80c-c206-4918-a117-2b0df4ba6961", "f5706b5e-18f6-4909-9ef6-a88eeabaa65a", "718b4623-d000-4c89-8ca5-8a0f45611a24", "725931cf-81bf-420d-a7de-ce32231afb11", "830036ae-3d3e-447e-ad88-be79c435c348"], "employees": ["e826620b-519d-4b7d-b4f7-6b64c3eab806", "d542ac02-128c-4964-8ffc-b733c803d3aa", "0a85f1f9-9328-49fc-9319-9b26d6c08cba"], "resources": ["9f49ac42-1cc1-4edc-8915-26272c24843a", "9aebb888-948e-4417-a142-940ca3a8aa0b"], "categories": ["9af6223e-06e5-4219-8204-8dd3cdb28eb3", "2d57a58a-c84a-40f4-9b97-5cba98e26c3e"]}, "company": {"address": "150 Cộng Hòa, Tân Bình, TP.HCM", "taxCode": "0315678901", "legalName": "Công ty TNHH Dịch vụ Kế toán Tín Việt Demo"}, "contact": {"email": "tuvan@ketoandemo.vn", "phone": "0906789012", "address": "150 Cộng Hòa, Tân Bình, TP.HCM"}, "invoice": {"prefix": "KE", "defaultVatRate": 10}, "bankAccounts": [{"id": "vcb-main", "bankBin": "970436", "bankName": "Vietcombank", "isDefault": true, "accountName": "CONG TY TNHH DICH VU KE TOAN TIN VIET DEMO", "accountNumber": "0123456789"}]}	2026-11-30 09:14:32.876497+00	2026-11-30 09:14:33.011+00	\N
596ba8db-78c6-42b9-a0be-7d22d213afc4	cafe_demo	Mộc Cà Phê Demo	cafe	active	pro	{"misa": {"env": "mock", "enabled": true, "withCode": true, "invSeries": "1C26TDV"}, "brand": {"tagline": "Góc nhỏ bình yên giữa phố", "primaryColor": "#92400e"}, "sample": {"items": ["6f47a15d-162f-4aa7-82df-ddab2c358339", "ae2d2611-a595-4ad3-9793-eddf10813c59", "4d755a67-caa2-49ad-87b9-82a0199fd8c7", "2f559d8a-4edd-4e64-9050-fd093d19d02a", "feb6c295-21c8-4f47-b4d1-13a60bb7bf57", "4f0d5465-b5b5-4854-b636-860c12dd6062", "3c5227c2-0942-4515-ac04-333d3250c10d", "2e02c5c9-90c3-4457-8f3e-48cbeadac145", "228fad18-e118-4504-8678-6c3de4f7a5f6"], "tours": [], "bookings": ["98d829be-3e9a-44da-b127-82e2cfa89d79", "14302152-ecb3-4cd5-b5d0-992bfddac7c4", "79d4c2bb-1a83-4bc8-b6b7-59415824a4bd", "479af679-8b3a-44f5-a1c4-b3d099522e26", "e9cec80b-a871-4c2a-89c0-fabe3064ff1b", "b67c2441-6b80-4875-8217-a3bd17cb6efe", "64f09c3e-67df-478e-accb-8584ee6226b6", "c2a85fd8-bad7-47bb-a64d-9a9e34cabfd0", "3755a393-426e-4a38-8c4c-c7112d2b0619", "a50fe2d1-ad58-45c7-a3a3-5c720161a405", "0dc8bf1a-9d78-4792-a0b1-65ed13445720", "4fdc9c33-3b62-4793-8a1c-64537a14e72d", "ac326b3c-6630-4ce8-8de4-f57410bf198b", "c6008693-2056-4dd4-aa2c-121234970535", "05a9de93-02be-492a-a70f-ccdf3e91adef", "bb87f21f-75ab-4c43-9851-b4a46c99c43e", "1f353de2-9e40-470c-86e5-856f8b803278", "fca54f6e-aae1-4aba-926d-4889ee12bec3"], "invoices": ["05d69b4a-d001-477d-910c-1d4e036d7c79", "8021dbfd-7437-4a13-8a46-f45144f50634", "41643ccf-f569-45fe-aa4a-722a37032406", "af0c2785-09c3-4cec-be29-791806be6081", "b2f19111-dfb9-4a8b-8dc6-7cab9a72aa46", "9c88ef7a-4767-43f6-8fe4-7f95ed584cc2", "a5e461c1-8b4a-48bc-899f-66f3d66344d9", "4ca5f6b7-1024-47e4-bb66-5880b696b0b2", "a0a0471e-0af3-4af8-a0e9-8d09eaed3261", "a1bf4915-049a-4f05-bf22-dcaade58594b", "743d4745-f252-405d-a9b5-989aaa719167", "411fb91b-e074-4adf-afa2-ce8bc7498e51"], "contracts": [], "createdAt": "2026-11-30T09:14:33.043Z", "customers": ["c34d5341-3143-4ba6-9eb8-644265c2a8fb", "0c58b36f-14e7-4d80-a36d-2873a8ebccdd", "702198af-0ea6-49c8-979b-a6288072ae04", "ae4c21c1-9025-4ea2-ad2d-75620de89f19", "e6119840-3b75-4a1a-8fc1-bf27ffc36eb0", "97b51bc2-329a-478a-825c-47e9aede0b97", "238a77c0-fcec-4635-8bdc-db05135c2ab6", "953194ce-5d8a-4918-90b1-ae6e8806a986"], "employees": ["3f84b91d-2dc2-4f59-8f2f-c19586072f7a", "ee5ddf92-79d4-4a65-a137-e895cb1f2e1a", "5f034092-d15d-4953-9219-5ec41ff5edf7"], "resources": ["5ed77bff-939a-43e5-94ae-af96988e53a9", "2262c18d-c75b-452d-a842-ded339310eec", "a45cc76e-4716-416c-bfd2-28a949652ae9", "723d6362-4416-4686-af17-d5dea969dc4d", "ef815eb2-9c9e-4a08-b649-37de38fa488e", "72ef6c2c-55e3-4b9f-83d3-afc08690bb81", "326ce253-6a1e-4373-ae6b-a9d48eda7af5", "07cf092b-6f3c-4984-b044-2a4807ca7aac", "f29001bb-a375-4b70-adc4-d3b14489ba2d"], "categories": ["e04109fc-915a-4357-806e-1d6e903edb4d", "6f89ad46-6749-4671-ba81-737806acb17c", "748c2740-68ed-41ca-99f6-3f9bb428a22a"]}, "company": {"address": "12 Nguyễn Thị Minh Khai, Quận 3, TP.HCM", "taxCode": "8012345678", "legalName": "Hộ kinh doanh Mộc Cà Phê"}, "contact": {"email": "hello@cafedemo.vn", "phone": "0903456789", "address": "12 Nguyễn Thị Minh Khai, Quận 3, TP.HCM"}, "invoice": {"prefix": "CA", "defaultVatRate": 8}, "bankAccounts": [{"id": "vcb-main", "bankBin": "970436", "bankName": "Vietcombank", "isDefault": true, "accountName": "HO KINH DOANH MOC CA PHE", "accountNumber": "0123456789"}]}	2026-11-30 09:14:33.029342+00	2026-11-30 09:14:33.153+00	\N
fe13d339-0afb-4987-9a07-12d518361de7	khachsan_demo	Sea Breeze Hotel Demo	hotel	active	pro	{"misa": {"env": "mock", "enabled": true, "withCode": true, "invSeries": "1C26TDV"}, "brand": {"tagline": "Nghỉ ngơi như ở nhà", "primaryColor": "#0f766e"}, "sample": {"items": ["19aee4e0-eb96-493d-b1af-776643157133", "935025b0-5894-4348-addd-b223164fe1e5", "8ca78eba-bcc7-404b-a968-61c3fd55fbd5"], "tours": [], "bookings": ["462af9e9-8bea-4f20-9ebf-880d4856696f", "a593f98d-1a14-4589-b148-efae291ad7c9", "878c73ce-e0fa-48da-a33d-ffa94ee571f0", "6c723635-178e-4046-b29a-dd8911d41974", "10e11073-4608-49f8-ac64-b060cadca594", "2df6f854-7d07-4069-adb4-fb9814831780", "2f2f6936-ba7f-4915-926d-0f2fb8ae52ec", "8d90892d-2388-4eaf-8c05-1e82380a446e", "9d667ed3-bce9-472e-91c9-cd7aeddb6e22", "990f8165-f786-4f80-8408-d69b442d4a01", "62bb8ffc-7bb0-4b07-ab3a-366509669b06", "f478200b-0630-45f4-a622-342d536ab93e", "e169f81c-6ef4-4494-8fca-194acbafd03d", "fea7fead-81a7-4ba8-b5bf-d642ee6c45bd", "c3218720-a5ae-4149-b3da-28ff0c06a4ba", "13df2dcd-ed22-4580-8d98-2a848a216d22", "b862cb87-1911-43b8-bd51-76474a1b4def", "aa3e9253-ae5b-4085-9004-1b958e1def7f"], "invoices": ["be49a3e1-4185-4ef8-8cea-19113ea9494b", "e014a51b-0b62-4a18-905f-6a248bc60fbb", "33f96439-ba88-4a97-88e4-a7ff8fbf832d", "650196d6-1a89-449c-8d60-a2ff08f8be8e", "cc3b6170-bc50-4e9c-a06a-af60ad3b3c02", "a766c9d7-64ab-4102-9752-671ddd0d162f", "ed6fc4d1-1fd0-4ee4-82a8-69a951de12a7", "4a26fb90-3a84-4c6b-8152-4a2278625029", "9d8f6cdf-5267-4e4b-9e14-50bb931fddc0", "c97dd1fd-e0bd-4c62-8d46-0bf86b312538", "e973de87-e298-41ec-a9c4-c635199a1565", "a2834392-9389-4e4b-84b6-be741866a735"], "contracts": [], "createdAt": "2026-11-30T09:14:33.189Z", "customers": ["22a58783-e61a-43b0-a11e-85b337cdacb5", "792ac903-bb4a-4b6a-9324-b21d6d390dfd", "d83bd61c-1c60-4c33-9a39-d782ffd5a524", "2edd8f7e-9b45-4990-950d-e3ffcef1b520", "35b0d41b-10c2-48a8-8c49-f6e09e98156c", "ceba4917-fb13-4a69-bd65-b3f258a0dd98", "ee7f1ec1-9e5c-405b-ab6b-18f36783c949", "2657cfeb-0a3d-4e7f-a220-948aff44d7cb"], "employees": ["c3e98227-9d54-4099-ba6d-34d8911e0717", "3842e76c-2309-43b5-9ca5-8d83f401bce1", "017d9315-77e8-4852-91f7-6e31982792ff"], "resources": ["a1669949-d612-4de2-8e9b-8662a792be09", "6287c8a8-53a7-4981-8d1e-7d8ce82e693e", "282caae3-cbb3-4581-9e72-c4b05bf78dd2", "dee3dfba-d06b-4da1-83ed-96dacdf80936", "68dcfcd2-d472-4f53-8998-2256948691e5", "46acb966-974a-4779-9535-6b8e82c5fc43", "36d9cd3b-456e-463e-975b-e0c4efbdf712", "9d0b5f10-7014-4ca7-9085-58037c3b496f"], "categories": ["82a8a74c-3d1d-41ff-80a0-00365d36c4e9"]}, "company": {"address": "20 Võ Nguyên Giáp, Sơn Trà, Đà Nẵng", "taxCode": "0401234567", "legalName": "Công ty TNHH Sea Breeze Demo"}, "contact": {"email": "reservation@khachsandemo.vn", "phone": "0905678901", "address": "20 Võ Nguyên Giáp, Sơn Trà, Đà Nẵng", "hotline": "1900 3333"}, "invoice": {"prefix": "KH", "defaultVatRate": 8}, "bankAccounts": [{"id": "vcb-main", "bankBin": "970436", "bankName": "Vietcombank", "isDefault": true, "accountName": "CONG TY TNHH SEA BREEZE DEMO", "accountNumber": "0123456789"}]}	2026-11-30 09:14:33.173493+00	2026-11-30 09:14:33.289+00	\N
f9a24496-bdb5-4615-a045-0d0b4e35b36a	nhahang_demo	Nhà Hàng Quê Nhà Demo	restaurant	active	pro	{"misa": {"env": "mock", "enabled": true, "withCode": true, "invSeries": "1C26TDV"}, "brand": {"tagline": "Hương vị Việt – Đậm đà từng món", "primaryColor": "#b91c1c"}, "sample": {"items": ["2974831e-3ef3-4924-8c06-670cb830d3ed", "16da2258-40af-4f2d-939a-b063aee52889", "cd40db80-aac9-4c95-8721-22b70bd4d41d", "f843d4c8-048f-4fbc-b6f3-5d048db6fb77", "20627de8-a680-4dca-8bd4-54601a913643", "0c5bc4c6-9b62-447b-a629-ec7b93c077b6", "5882f652-65c8-49b7-8351-2fcb6dd48cce", "55a75953-7a85-41a9-967b-0423a60fc345"], "tours": [], "bookings": ["d3c0cc5c-1f36-4f7e-b2cf-7a77b6f14285", "893b3d81-ac8c-4d37-bc8f-3b0cc5254b50", "c3ef87dd-38c9-4aa7-958f-42d614431801", "7f79ddee-0296-46dd-9638-93f6e29fbea7", "8f7a67e0-eb11-4e85-8a3f-bc027b1fb6d8", "ac190a85-0a89-4e2f-bd79-ac64e5f01861", "e4226307-aa7d-40e1-8be3-63a76aec2f69", "1f29333a-f86b-49f4-87c2-b5db5ed57009", "000809bf-b415-4bb6-86ca-3997bd9abda2", "36ebd497-e9b6-4131-a186-c70ff492df57", "c3494638-e931-4b4b-bc57-9d3543e839c3", "7ab80d86-5d0c-48a8-a400-ed5046c9b410", "3a9a827b-08e1-4862-b4ed-b2349fd220cd", "40fcf2c5-a8d2-4b21-976b-b16871a98ac1", "3922df2e-1799-45d2-b09c-95ee7bb9704b", "75044502-e0df-43ac-a8d8-5ebd632fb172", "80d8b782-119d-48ee-b9bc-043ea09557b6", "9790898a-2216-4c0c-8f37-8567652349e9"], "invoices": ["1d6dd45c-9f47-4e75-aa5f-ead7e392811b", "1a61f404-5833-4519-9275-b92ff47ad229", "ab2a8c10-ce3b-4cb3-9736-f5b110425074", "cedd66e6-3b5f-41e8-893b-26d9c9ff9f14", "1987de10-1686-46b1-a354-527f0d3e187e", "9e5540e3-dea8-442a-a258-f46c0e9e15df", "2e02025c-1c76-49d9-9bf7-26da4fc5a095", "c8d6a01a-7654-46c5-be83-4d6d2384d379", "b1fdc662-873b-4122-a874-e7566bb8d78f", "14e95979-4fd8-4b3d-861a-7135f6b8e7f6", "661e3ae9-ef1a-48c8-a0ed-7ccc01e7e35d", "0e2244d5-969a-4c75-ac80-b16195d11bdf"], "contracts": [], "createdAt": "2026-11-30T09:14:33.338Z", "customers": ["5e3f9385-dcd3-4a25-b90d-5ca63614483e", "f4110faa-5172-46e0-834e-88ad8dabe061", "8323e6ac-f547-4aa9-af28-3beb643bcc98", "6af9dd2a-d8be-43f7-9587-c4c7e22b623a", "254899cc-010f-4728-a5a4-79d39e612d1f", "e4098cf2-1d50-4c56-a72b-97d4863f6111", "27b74a9c-e28c-4b82-8c8c-614d77ace503", "b08d7df9-d36e-4e92-8d74-9537af58a3c7"], "employees": ["94e3fcb1-7cb8-4811-814e-e7a145f819d0", "ecc762fc-7025-452b-ba7d-092b5dae4d96", "38b09828-eb54-499e-b5a8-c8f63586e78b"], "resources": ["d55c7880-8019-4a1e-945f-d74dbd6bb533", "60c183bd-380b-43be-a4c7-68d26b8509e0", "6901f86e-1956-4e0c-bab9-af4def61f84b", "3c14ac02-3142-4ec4-b4e9-888eb1d522af", "829c7862-c545-42c5-b313-e95f225651ed", "03d28fe7-c069-4f5b-82b9-6eb0c3cbe923", "7a46e5e9-3ed8-43df-98fc-8437ecdf0809", "a55e2c39-45e6-4292-9bb3-b1eb54a1e6ea"], "categories": ["346daae9-fee1-4c9e-8d78-574d500afdcf", "f27e0634-e241-48ae-a035-1bdcbf6214c5", "815d89be-c6bb-4d2c-bbe8-b24387d8bc7e"]}, "company": {"address": "88 Hai Bà Trưng, Quận 1, TP.HCM", "taxCode": "0314567890", "legalName": "Công ty TNHH Quê Nhà Demo"}, "contact": {"email": "datban@nhahangdemo.vn", "phone": "0904567890", "address": "88 Hai Bà Trưng, Quận 1, TP.HCM", "hotline": "1900 2222"}, "invoice": {"prefix": "NH", "defaultVatRate": 8}, "bankAccounts": [{"id": "vcb-main", "bankBin": "970436", "bankName": "Vietcombank", "isDefault": true, "accountName": "CONG TY TNHH QUE NHA DEMO", "accountNumber": "0123456789"}]}	2026-11-30 09:14:33.314546+00	2026-11-30 09:14:33.434+00	\N
78d93078-c24e-4897-b9ca-7100e591121b	spa_demo	Lotus Spa Demo	spa	active	pro	{"misa": {"env": "mock", "enabled": true, "withCode": true, "invSeries": "1C26TDV"}, "brand": {"tagline": "Thư giãn trọn vẹn – Chăm sóc từ tâm", "primaryColor": "#be185d"}, "sample": {"items": ["07bf13ed-1a0f-4f99-b3a4-9bd1e333167d", "99ac3fc7-8149-49a5-9bcd-f56a833bfe9f", "9f780627-c385-47ef-9ac6-1ff511b39e5b", "baa9d28f-6f62-40af-a0ca-b157e5c492ea", "3fe10732-8606-4235-910e-11f92af95cfb", "c4b36419-13af-4a98-b825-0a79cb2d250b"], "tours": [], "bookings": ["71377c47-d97c-4ce3-b25a-f573b7a2f39b", "4472887e-ff1c-42c1-8bcd-e562843a24e0", "c8a4b838-b2f3-4363-9b95-afffda103653", "08e87433-8ebb-499f-914e-7c512ba1bb0d", "0ea97ac1-17b5-4062-aa5d-4e1bf245bd12", "7a90c683-e2bd-4077-997e-d199923f9093", "f5bd2827-36fc-435f-831e-4a030af09b80", "fc0cf811-7381-4d38-8119-681d022d7f5f", "38acf455-bc8d-4070-a8ad-5b9fceeb0df6", "cd42ba89-b393-44ee-b954-306d21b451f5", "2d944d1a-7ea5-40f6-9392-8f34ef655f7e", "a29f70f2-9908-43ac-8127-af5f1f86de2e", "caa0f328-f12f-43c3-8672-6cee16332367", "c5d25120-9d68-48aa-9108-e55fbbd9561a", "0183b376-8f91-4e9b-9e57-4314e088c7f0", "f14aed57-07c7-40e4-8d33-cddeddfb38b6", "32ae5b2c-d9a3-4eaa-b611-fc357867b8b0", "68b7b3f9-750a-48ab-a5c3-b0cfc7826987"], "invoices": ["f9555bf8-c5f5-4f38-bd29-91a0721c7361", "6e1effb8-cd2b-4ece-b9cd-a82a77c1dcdb", "5fbae44e-642f-4303-bcff-8695a295f820", "f9bdc81b-f43e-4945-a2da-a4cca68dc9e0", "411d279d-4186-47db-8cd2-3a32520e8acc", "3e633d5b-299e-4de1-a420-a55723c64b23", "fb64e93f-fc05-4ada-a965-5454e2d09b1d", "60923408-2e10-4ec9-83c9-0b9d78eaa76b", "d9d28f7a-4b55-4047-a329-f839201970ef", "133314ab-d2c8-49f6-a4f8-83a09f496878", "59536bf7-7d82-4e8a-8f63-e5573ca44a2c", "1684fb32-6ee3-41e4-b95d-50beb2a45c57"], "contracts": [], "createdAt": "2026-11-30T09:14:33.472Z", "customers": ["15027e3c-996f-4e17-bf8e-db98b3a068ba", "589ce54c-e228-4d5e-9888-cd17444c9301", "03a13fda-846c-49cb-9fb6-611597f3153b", "1d10df0a-d165-4404-814d-9385d2769d98", "bf932153-673a-49e2-b0d4-6413836e6842", "cf115e32-f459-46ee-8a6b-6d07fee968b7", "8289bdae-17e0-4fea-af8a-4cace7858f32", "495bc8fb-547f-4252-80f2-225fed50c24a"], "employees": ["f86cf421-6877-4a8b-9e2a-e1d5af779f04", "c65b9098-a134-479a-a4d2-3939d555a0bf", "3d12dd1c-5438-458a-b787-6a3a07b7aa41"], "resources": ["a7c16859-b679-44d2-bfe3-dfcacb0b361d", "730911e9-50e6-4334-9388-11e186da04fd", "2d487014-46f9-48ab-953e-12c2cabf73ea", "4cd47fde-889a-48d1-813c-43722f654e69", "862cfd9a-85d3-41f0-8767-be96e6bc95a3", "81bba75b-0c84-47c0-989e-3aa0120ad7d6"], "categories": ["f95560ce-9e75-4dde-8f5c-4c88a9cd1782", "4b40ef98-4d28-4c99-a657-34db993aff2d", "874e626c-70c5-4f19-bb6b-0ddfceda2687"]}, "company": {"address": "45 Lê Lợi, Quận 1, TP.HCM", "taxCode": "0313456789", "legalName": "Công ty TNHH Lotus Spa Demo"}, "contact": {"email": "booking@spademo.vn", "phone": "0902345678", "address": "45 Lê Lợi, Quận 1, TP.HCM", "hotline": "1900 1111"}, "invoice": {"prefix": "SP", "defaultVatRate": 8}, "bankAccounts": [{"id": "vcb-main", "bankBin": "970436", "bankName": "Vietcombank", "isDefault": true, "accountName": "CONG TY TNHH LOTUS SPA DEMO", "accountNumber": "0123456789"}]}	2026-11-30 09:14:33.456087+00	2026-11-30 09:14:33.556+00	\N
\.


--
-- Data for Name: tour_departures; Type: TABLE DATA; Schema: public; Owner: -
--

COPY "public"."tour_departures" ("id", "tenant_id", "tour_id", "depart_date", "seats_total", "seats_booked", "price", "status") FROM stdin;
4a5da2a1-407a-4d2f-aace-b741d06684e6	36a3370b-74a2-4118-98d0-325707c77da7	5e7e8aa0-f5e0-4754-a3c0-e02f3169e6ba	2026-12-05	20	0	\N	open
dbacbf30-a4a5-4aba-b2a6-60f368ae3bb4	36a3370b-74a2-4118-98d0-325707c77da7	5e7e8aa0-f5e0-4754-a3c0-e02f3169e6ba	2026-12-12	30	0	\N	open
9edd8d9a-4438-4948-9a96-d55a489aa8b2	36a3370b-74a2-4118-98d0-325707c77da7	5e7e8aa0-f5e0-4754-a3c0-e02f3169e6ba	2026-12-19	20	0	\N	open
177b7afb-114b-4f80-9e9b-2d920275fa62	36a3370b-74a2-4118-98d0-325707c77da7	5e7e8aa0-f5e0-4754-a3c0-e02f3169e6ba	2026-12-26	30	0	\N	open
583ca840-5034-42a5-8c15-b4138175bced	36a3370b-74a2-4118-98d0-325707c77da7	5e7e8aa0-f5e0-4754-a3c0-e02f3169e6ba	2027-01-09	20	0	2601000	open
0727b1c4-2f24-4a7e-86f0-12ca75e11b56	36a3370b-74a2-4118-98d0-325707c77da7	bfa1469f-1201-4510-bb42-3e7ef5352d9c	2026-12-06	20	0	\N	open
fce1ddb5-2cc2-4a9e-a59a-9a2adb9903c6	36a3370b-74a2-4118-98d0-325707c77da7	bfa1469f-1201-4510-bb42-3e7ef5352d9c	2026-12-13	30	0	\N	open
515a1936-aa14-4b39-89fe-05c249a47733	36a3370b-74a2-4118-98d0-325707c77da7	bfa1469f-1201-4510-bb42-3e7ef5352d9c	2026-12-20	20	0	\N	open
205ea394-7e92-4e71-89c2-c373202f043a	36a3370b-74a2-4118-98d0-325707c77da7	bfa1469f-1201-4510-bb42-3e7ef5352d9c	2026-12-27	30	0	\N	open
46af083b-c250-4615-ba75-0cb4416ce62c	36a3370b-74a2-4118-98d0-325707c77da7	bfa1469f-1201-4510-bb42-3e7ef5352d9c	2027-01-10	20	0	4131000	open
2621ac74-1968-46bf-b3f7-d827bc8229a7	36a3370b-74a2-4118-98d0-325707c77da7	68dc5ce0-825f-43b7-88e9-405bd2794018	2026-12-07	20	0	\N	open
04d7e5d1-027a-4fb9-827f-cceb124931ad	36a3370b-74a2-4118-98d0-325707c77da7	68dc5ce0-825f-43b7-88e9-405bd2794018	2026-12-14	30	0	\N	open
c6814845-f5f0-4496-b1aa-712695255cfa	36a3370b-74a2-4118-98d0-325707c77da7	68dc5ce0-825f-43b7-88e9-405bd2794018	2026-12-21	20	0	\N	open
1210ad9e-fd03-44ca-a36e-71efafbabbbf	36a3370b-74a2-4118-98d0-325707c77da7	68dc5ce0-825f-43b7-88e9-405bd2794018	2026-12-28	30	0	\N	open
48ba64d5-6460-445f-93ff-b9d8301274ec	36a3370b-74a2-4118-98d0-325707c77da7	68dc5ce0-825f-43b7-88e9-405bd2794018	2027-01-11	20	0	6291000	open
952fb2d0-ce5e-44cf-817f-978a72cbca85	36a3370b-74a2-4118-98d0-325707c77da7	4e84e74d-842f-4bb1-8699-061707e306dc	2026-12-08	20	0	\N	open
d9b6d20e-a4cf-4f06-bb56-74c8a432ec61	36a3370b-74a2-4118-98d0-325707c77da7	4e84e74d-842f-4bb1-8699-061707e306dc	2026-12-15	30	0	\N	open
624674b4-42f2-44c1-9310-7e98310d2b5a	36a3370b-74a2-4118-98d0-325707c77da7	4e84e74d-842f-4bb1-8699-061707e306dc	2026-12-22	20	0	\N	open
a4abd219-2d3b-4202-b34d-0b2f566dacda	36a3370b-74a2-4118-98d0-325707c77da7	4e84e74d-842f-4bb1-8699-061707e306dc	2026-12-29	30	0	\N	open
922d2f20-8701-4a22-b690-1afd5af91fe8	36a3370b-74a2-4118-98d0-325707c77da7	4e84e74d-842f-4bb1-8699-061707e306dc	2027-01-12	20	0	3411000	open
5c9cbf88-4f34-49d6-a6ef-470b06be10d5	36a3370b-74a2-4118-98d0-325707c77da7	57906658-ed9b-4b42-8640-aedb532eb68f	2026-12-09	20	0	\N	open
77f054b5-20f7-48a2-bdf5-b65e9068d723	36a3370b-74a2-4118-98d0-325707c77da7	57906658-ed9b-4b42-8640-aedb532eb68f	2026-12-16	30	0	\N	open
0011ba43-0ef7-4c0a-b8c0-04851cac8a01	36a3370b-74a2-4118-98d0-325707c77da7	57906658-ed9b-4b42-8640-aedb532eb68f	2026-12-23	20	0	\N	open
790e798e-f3cb-4f5e-b31b-259ac3081e52	36a3370b-74a2-4118-98d0-325707c77da7	57906658-ed9b-4b42-8640-aedb532eb68f	2026-12-30	30	0	\N	open
d3e9abc8-4d9c-42c0-af30-746143f44feb	36a3370b-74a2-4118-98d0-325707c77da7	57906658-ed9b-4b42-8640-aedb532eb68f	2027-01-13	20	0	1701000	open
3d17b53b-ea62-4fcf-bd18-7bf58a7eea6b	36a3370b-74a2-4118-98d0-325707c77da7	beab0ab1-87bc-4899-99c9-d667df8f2f19	2026-12-10	20	0	\N	open
5acd8fb7-7218-493d-8912-1b274814d4b3	36a3370b-74a2-4118-98d0-325707c77da7	beab0ab1-87bc-4899-99c9-d667df8f2f19	2026-12-17	30	0	\N	open
c8c2ec06-fb4f-47c0-ab78-d44ec797a449	36a3370b-74a2-4118-98d0-325707c77da7	beab0ab1-87bc-4899-99c9-d667df8f2f19	2026-12-24	20	0	\N	open
38913848-94b4-498d-8a86-2f0549e2bcd4	36a3370b-74a2-4118-98d0-325707c77da7	beab0ab1-87bc-4899-99c9-d667df8f2f19	2026-12-31	30	0	\N	open
c772d251-6293-4a0e-985a-b9eed6fbd5da	36a3370b-74a2-4118-98d0-325707c77da7	beab0ab1-87bc-4899-99c9-d667df8f2f19	2027-01-14	20	0	2961000	open
\.


--
-- Data for Name: tours; Type: TABLE DATA; Schema: public; Owner: -
--

COPY "public"."tours" ("id", "tenant_id", "slug", "title", "summary", "description", "location", "depart_from", "duration_days", "duration_nights", "base_price", "child_price", "image_url", "highlights", "itinerary", "is_published", "sort_order", "created_at", "updated_at") FROM stdin;
5e7e8aa0-f5e0-4754-a3c0-e02f3169e6ba	36a3370b-74a2-4118-98d0-325707c77da7	ha-long-du-thuyen-2n1d	Hạ Long – Ngủ đêm du thuyền 5 sao	Ngắm kỳ quan vịnh Hạ Long, chèo kayak hang Luồn, ngủ đêm trên du thuyền và tập Tai Chi lúc bình minh.	Ngắm kỳ quan vịnh Hạ Long, chèo kayak hang Luồn, ngủ đêm trên du thuyền và tập Tai Chi lúc bình minh.\n\nGiá bao gồm: xe đưa đón, khách sạn/du thuyền theo chương trình, các bữa ăn chính, vé tham quan, hướng dẫn viên, bảo hiểm du lịch.\nGiá không bao gồm: chi phí cá nhân, đồ uống, tiền tip, VAT (nếu xuất hóa đơn).	Quảng Ninh	Hà Nội	2	1	2890000	2190000	\N	["Du thuyền 5 sao, cabin ban công", "Chèo kayak hang Luồn", "Lớp nấu ăn trên boong", "Đón trả tận nơi tại Hà Nội"]	[{"day": "Ngày 1", "title": "Khởi hành – Quảng Ninh", "detail": "Đón khách tại điểm hẹn, di chuyển, nhận phòng và tham quan buổi chiều."}, {"day": "Ngày 2", "title": "Mua sắm đặc sản – Trở về", "detail": "Ăn sáng, tự do mua sắm, trả phòng và về lại điểm đón."}]	t	0	2026-11-30 09:14:32.703987+00	2026-11-30 09:14:32.703987+00
bfa1469f-1201-4510-bb42-3e7ef5352d9c	36a3370b-74a2-4118-98d0-325707c77da7	da-nang-hoi-an-ba-na-3n2d	Đà Nẵng – Hội An – Bà Nà Hills	Cầu Vàng Bà Nà, phố cổ Hội An lung linh đèn lồng, biển Mỹ Khê và bán đảo Sơn Trà.	Cầu Vàng Bà Nà, phố cổ Hội An lung linh đèn lồng, biển Mỹ Khê và bán đảo Sơn Trà.\n\nGiá bao gồm: xe đưa đón, khách sạn/du thuyền theo chương trình, các bữa ăn chính, vé tham quan, hướng dẫn viên, bảo hiểm du lịch.\nGiá không bao gồm: chi phí cá nhân, đồ uống, tiền tip, VAT (nếu xuất hóa đơn).	Đà Nẵng	TP.HCM / Hà Nội	3	2	4590000	3490000	\N	["Vé cáp treo Bà Nà + buffet trưa", "Thả đèn hoa đăng sông Hoài", "Khách sạn 4★ gần biển", "Xe đưa đón suốt hành trình"]	[{"day": "Ngày 1", "title": "Khởi hành – Đà Nẵng", "detail": "Đón khách tại điểm hẹn, di chuyển, nhận phòng và tham quan buổi chiều."}, {"day": "Ngày 2", "title": "Khám phá trọn ngày", "detail": "Tham quan các điểm nổi bật theo chương trình, ăn trưa và tối đặc sản địa phương."}, {"day": "Ngày 3", "title": "Mua sắm đặc sản – Trở về", "detail": "Ăn sáng, tự do mua sắm, trả phòng và về lại điểm đón."}]	t	1	2026-11-30 09:14:32.703987+00	2026-11-30 09:14:32.703987+00
68dc5ce0-825f-43b7-88e9-405bd2794018	36a3370b-74a2-4118-98d0-325707c77da7	phu-quoc-4n3d	Phú Quốc – Grand World – Hòn Thơm	Cáp treo vượt biển Hòn Thơm, lặn ngắm san hô An Thới, Grand World và hoàng hôn Sunset Town.	Cáp treo vượt biển Hòn Thơm, lặn ngắm san hô An Thới, Grand World và hoàng hôn Sunset Town.\n\nGiá bao gồm: xe đưa đón, khách sạn/du thuyền theo chương trình, các bữa ăn chính, vé tham quan, hướng dẫn viên, bảo hiểm du lịch.\nGiá không bao gồm: chi phí cá nhân, đồ uống, tiền tip, VAT (nếu xuất hóa đơn).	Kiên Giang	TP.HCM	4	3	6990000	5290000	\N	["Cáp treo vượt biển dài nhất thế giới", "Tour 4 đảo + lặn san hô", "Resort 4★ có hồ bơi", "Vé máy bay khứ hồi"]	[{"day": "Ngày 1", "title": "Khởi hành – Kiên Giang", "detail": "Đón khách tại điểm hẹn, di chuyển, nhận phòng và tham quan buổi chiều."}, {"day": "Ngày 2", "title": "Khám phá trọn ngày", "detail": "Tham quan các điểm nổi bật theo chương trình, ăn trưa và tối đặc sản địa phương."}, {"day": "Ngày 3", "title": "Khám phá trọn ngày", "detail": "Tham quan các điểm nổi bật theo chương trình, ăn trưa và tối đặc sản địa phương."}, {"day": "Ngày 4", "title": "Mua sắm đặc sản – Trở về", "detail": "Ăn sáng, tự do mua sắm, trả phòng và về lại điểm đón."}]	t	2	2026-11-30 09:14:32.703987+00	2026-11-30 09:14:32.703987+00
4e84e74d-842f-4bb1-8699-061707e306dc	36a3370b-74a2-4118-98d0-325707c77da7	sa-pa-fansipan-3n2d	Sa Pa – Chinh phục Fansipan	Nóc nhà Đông Dương, bản Cát Cát, ruộng bậc thang Mường Hoa và chợ đêm Sa Pa.	Nóc nhà Đông Dương, bản Cát Cát, ruộng bậc thang Mường Hoa và chợ đêm Sa Pa.\n\nGiá bao gồm: xe đưa đón, khách sạn/du thuyền theo chương trình, các bữa ăn chính, vé tham quan, hướng dẫn viên, bảo hiểm du lịch.\nGiá không bao gồm: chi phí cá nhân, đồ uống, tiền tip, VAT (nếu xuất hóa đơn).	Lào Cai	Hà Nội	3	2	3790000	2890000	\N	["Vé cáp treo Fansipan", "Xe giường nằm cao cấp", "Homestay view thung lũng", "Lẩu cá hồi đặc sản"]	[{"day": "Ngày 1", "title": "Khởi hành – Lào Cai", "detail": "Đón khách tại điểm hẹn, di chuyển, nhận phòng và tham quan buổi chiều."}, {"day": "Ngày 2", "title": "Khám phá trọn ngày", "detail": "Tham quan các điểm nổi bật theo chương trình, ăn trưa và tối đặc sản địa phương."}, {"day": "Ngày 3", "title": "Mua sắm đặc sản – Trở về", "detail": "Ăn sáng, tự do mua sắm, trả phòng và về lại điểm đón."}]	t	3	2026-11-30 09:14:32.703987+00	2026-11-30 09:14:32.703987+00
57906658-ed9b-4b42-8640-aedb532eb68f	36a3370b-74a2-4118-98d0-325707c77da7	mien-tay-can-tho-2n1d	Miền Tây – Cần Thơ – Chợ nổi Cái Răng	Chợ nổi Cái Răng lúc bình minh, vườn trái cây, đờn ca tài tử và bến Ninh Kiều về đêm.	Chợ nổi Cái Răng lúc bình minh, vườn trái cây, đờn ca tài tử và bến Ninh Kiều về đêm.\n\nGiá bao gồm: xe đưa đón, khách sạn/du thuyền theo chương trình, các bữa ăn chính, vé tham quan, hướng dẫn viên, bảo hiểm du lịch.\nGiá không bao gồm: chi phí cá nhân, đồ uống, tiền tip, VAT (nếu xuất hóa đơn).	Cần Thơ	TP.HCM	2	1	1890000	1290000	\N	["Ghe tham quan chợ nổi", "Vườn trái cây ăn thỏa thích", "Đờn ca tài tử Nam Bộ", "Khách sạn 3★ trung tâm"]	[{"day": "Ngày 1", "title": "Khởi hành – Cần Thơ", "detail": "Đón khách tại điểm hẹn, di chuyển, nhận phòng và tham quan buổi chiều."}, {"day": "Ngày 2", "title": "Mua sắm đặc sản – Trở về", "detail": "Ăn sáng, tự do mua sắm, trả phòng và về lại điểm đón."}]	t	4	2026-11-30 09:14:32.703987+00	2026-11-30 09:14:32.703987+00
beab0ab1-87bc-4899-99c9-d667df8f2f19	36a3370b-74a2-4118-98d0-325707c77da7	da-lat-3n2d	Đà Lạt – Thành phố ngàn hoa	Đồi chè Cầu Đất, thác Datanla, quảng trường Lâm Viên và săn mây Đồi Đa Phú.	Đồi chè Cầu Đất, thác Datanla, quảng trường Lâm Viên và săn mây Đồi Đa Phú.\n\nGiá bao gồm: xe đưa đón, khách sạn/du thuyền theo chương trình, các bữa ăn chính, vé tham quan, hướng dẫn viên, bảo hiểm du lịch.\nGiá không bao gồm: chi phí cá nhân, đồ uống, tiền tip, VAT (nếu xuất hóa đơn).	Lâm Đồng	TP.HCM	3	2	3290000	2490000	\N	["Săn mây lúc bình minh", "Máng trượt thác Datanla", "Cà phê view đồi chè", "Xe giường nằm khứ hồi"]	[{"day": "Ngày 1", "title": "Khởi hành – Lâm Đồng", "detail": "Đón khách tại điểm hẹn, di chuyển, nhận phòng và tham quan buổi chiều."}, {"day": "Ngày 2", "title": "Khám phá trọn ngày", "detail": "Tham quan các điểm nổi bật theo chương trình, ăn trưa và tối đặc sản địa phương."}, {"day": "Ngày 3", "title": "Mua sắm đặc sản – Trở về", "detail": "Ăn sáng, tự do mua sắm, trả phòng và về lại điểm đón."}]	t	5	2026-11-30 09:14:32.703987+00	2026-11-30 09:14:32.703987+00
\.


--
-- Data for Name: user_roles; Type: TABLE DATA; Schema: public; Owner: -
--

COPY "public"."user_roles" ("user_id", "role_id") FROM stdin;
2299883a-2dc2-4f25-a2ea-9bf641e004d5	a024f7bf-93e9-4942-ba83-11db15f5dc9e
5a9f7bfe-7e0f-4c10-a70b-90966751f805	ae1daf94-8690-4762-a812-42ec76a3df72
4b2cd185-d55c-444f-be85-86916d077dac	2a7e9e1f-b1cf-46bd-85f3-719d924c3a1c
35de7fb5-a2c6-4b8e-b4ea-c2c5145b5559	7f8cb901-8eda-43eb-baf0-16c0335ec40e
5d6f7b3b-112d-4b2e-92aa-d77b4d0c362c	d3e4764e-0b0c-4b58-93b4-78d10ffb71dc
3bd56d06-748c-4bd4-80c9-ade411024ea3	e9cb5686-f001-4a35-bfa5-7320dc728545
0016765c-15fb-4c20-89be-63fe7987b3b0	7d063e19-447e-4388-baee-dc39114c3b0e
dbee4f5a-eb54-4085-94b4-345be8dd0732	e3fc5b75-9037-4fbe-907d-182800177918
106e6bcc-7475-4c09-aa05-6e8751255414	f17b5ab4-33e8-457a-8bbe-793bb5e01459
10d819ff-6484-4548-a24b-93e6f70dddce	3b32de25-38f1-4aeb-9422-df667188d7ff
5369a4b3-fc44-44d3-8467-2cee5d542439	6c420367-9e2d-420f-8356-a1190934dce9
c814a6a9-2300-40ca-ba83-456caa828168	8e739641-3aa6-4069-aa83-d5455f899975
42807396-0aee-4bee-9a90-f167bd86212e	616bea4c-ece5-4364-95e7-08c2a7bc27a5
87339fbc-c2a7-42f6-b841-64428f336291	93cf9947-0f80-4caf-9169-889f0093ac01
82ea8f43-ee45-45e5-950b-04daca0c9231	97aef3ae-f4c8-487a-b06b-43fcc29321fc
9b2806b2-a6c3-4945-99e0-88e96364ea2c	be26a2c1-8f4f-4ae8-a6a4-cbc3060c4af2
7a98358e-e8f3-48a7-81f5-a6a1d7f59c1d	b1466159-1f26-439e-abbc-a49b05811cb3
e5410958-b26e-4b8e-9011-e296066bb4ba	8d5d7fb8-5409-4d33-952d-da13e33cc5f4
b1cb4458-c8d7-4739-a2ce-a484e95e6e63	a24c57dc-6c61-4dc7-962a-81600dd22df2
\.


--
-- Data for Name: users; Type: TABLE DATA; Schema: public; Owner: -
--

COPY "public"."users" ("id", "tenant_id", "email", "phone", "full_name", "password_hash", "status", "token_version", "failed_logins", "locked_until", "last_login_at", "created_at", "updated_at") FROM stdin;
2299883a-2dc2-4f25-a2ea-9bf641e004d5	36a3370b-74a2-4118-98d0-325707c77da7	admin@dulichdemo.vn	0900000001	Nguyễn Văn Chủ	$argon2id$v=19$m=19456,t=2,p=1$26mj2Pi4DmSGiV7rjqyBsw$tUqo8vEWbymHq0F0DJ4d4AEYjUfm2TnOI9eDnMW8HU8	active	0	0	\N	\N	2026-11-30 09:14:32.674809+00	2026-11-30 09:14:32.674809+00
5a9f7bfe-7e0f-4c10-a70b-90966751f805	36a3370b-74a2-4118-98d0-325707c77da7	letan@dulichdemo.vn	0900000002	Trần Thị Lễ Tân	$argon2id$v=19$m=19456,t=2,p=1$26mj2Pi4DmSGiV7rjqyBsw$tUqo8vEWbymHq0F0DJ4d4AEYjUfm2TnOI9eDnMW8HU8	active	0	0	\N	\N	2026-11-30 09:14:32.674809+00	2026-11-30 09:14:32.674809+00
4b2cd185-d55c-444f-be85-86916d077dac	36a3370b-74a2-4118-98d0-325707c77da7	ketoan@dulichdemo.vn	0900000003	Lê Văn Kế Toán	$argon2id$v=19$m=19456,t=2,p=1$26mj2Pi4DmSGiV7rjqyBsw$tUqo8vEWbymHq0F0DJ4d4AEYjUfm2TnOI9eDnMW8HU8	active	0	0	\N	\N	2026-11-30 09:14:32.674809+00	2026-11-30 09:14:32.674809+00
35de7fb5-a2c6-4b8e-b4ea-c2c5145b5559	36a3370b-74a2-4118-98d0-325707c77da7	hdv@dulichdemo.vn	0900000004	Phạm Hướng Dẫn	$argon2id$v=19$m=19456,t=2,p=1$26mj2Pi4DmSGiV7rjqyBsw$tUqo8vEWbymHq0F0DJ4d4AEYjUfm2TnOI9eDnMW8HU8	active	0	0	\N	\N	2026-11-30 09:14:32.674809+00	2026-11-30 09:14:32.674809+00
5d6f7b3b-112d-4b2e-92aa-d77b4d0c362c	89315cd1-5f2c-4307-b1f5-721d003bce5d	admin@ketoandemo.vn	\N	Chủ doanh nghiệp	$argon2id$v=19$m=19456,t=2,p=1$ul6PV0IEJZsyWTkUkwtnSQ$6vNnJq8CdIW9zN6EN6Ou1D/80g/MAna4UBbfr6XylEI	active	0	0	\N	\N	2026-11-30 09:14:32.876497+00	2026-11-30 09:14:32.876497+00
3bd56d06-748c-4bd4-80c9-ade411024ea3	89315cd1-5f2c-4307-b1f5-721d003bce5d	letan@ketoandemo.vn	\N	Lễ tân	$argon2id$v=19$m=19456,t=2,p=1$ul6PV0IEJZsyWTkUkwtnSQ$6vNnJq8CdIW9zN6EN6Ou1D/80g/MAna4UBbfr6XylEI	active	0	0	\N	\N	2026-11-30 09:14:32.876497+00	2026-11-30 09:14:32.876497+00
0016765c-15fb-4c20-89be-63fe7987b3b0	89315cd1-5f2c-4307-b1f5-721d003bce5d	ketoan@ketoandemo.vn	\N	Kế toán	$argon2id$v=19$m=19456,t=2,p=1$ul6PV0IEJZsyWTkUkwtnSQ$6vNnJq8CdIW9zN6EN6Ou1D/80g/MAna4UBbfr6XylEI	active	0	0	\N	\N	2026-11-30 09:14:32.876497+00	2026-11-30 09:14:32.876497+00
dbee4f5a-eb54-4085-94b4-345be8dd0732	596ba8db-78c6-42b9-a0be-7d22d213afc4	admin@cafedemo.vn	\N	Chủ doanh nghiệp	$argon2id$v=19$m=19456,t=2,p=1$VAxBpGv/r/azuubQy2uAJg$fY8e15RR94QRSH8gBdXISoQcl/g9rPmWiTLKyengMk0	active	0	0	\N	\N	2026-11-30 09:14:33.029342+00	2026-11-30 09:14:33.029342+00
106e6bcc-7475-4c09-aa05-6e8751255414	596ba8db-78c6-42b9-a0be-7d22d213afc4	letan@cafedemo.vn	\N	Lễ tân	$argon2id$v=19$m=19456,t=2,p=1$VAxBpGv/r/azuubQy2uAJg$fY8e15RR94QRSH8gBdXISoQcl/g9rPmWiTLKyengMk0	active	0	0	\N	\N	2026-11-30 09:14:33.029342+00	2026-11-30 09:14:33.029342+00
10d819ff-6484-4548-a24b-93e6f70dddce	596ba8db-78c6-42b9-a0be-7d22d213afc4	ketoan@cafedemo.vn	\N	Kế toán	$argon2id$v=19$m=19456,t=2,p=1$VAxBpGv/r/azuubQy2uAJg$fY8e15RR94QRSH8gBdXISoQcl/g9rPmWiTLKyengMk0	active	0	0	\N	\N	2026-11-30 09:14:33.029342+00	2026-11-30 09:14:33.029342+00
5369a4b3-fc44-44d3-8467-2cee5d542439	fe13d339-0afb-4987-9a07-12d518361de7	admin@khachsandemo.vn	\N	Chủ doanh nghiệp	$argon2id$v=19$m=19456,t=2,p=1$5mH10/XxwOkkRZsjW40ueA$2gAVXnilmQNA6ewKkyrQ0+0WGjCIiq0J6JiUSMTkW5k	active	0	0	\N	\N	2026-11-30 09:14:33.173493+00	2026-11-30 09:14:33.173493+00
c814a6a9-2300-40ca-ba83-456caa828168	fe13d339-0afb-4987-9a07-12d518361de7	letan@khachsandemo.vn	\N	Lễ tân	$argon2id$v=19$m=19456,t=2,p=1$5mH10/XxwOkkRZsjW40ueA$2gAVXnilmQNA6ewKkyrQ0+0WGjCIiq0J6JiUSMTkW5k	active	0	0	\N	\N	2026-11-30 09:14:33.173493+00	2026-11-30 09:14:33.173493+00
42807396-0aee-4bee-9a90-f167bd86212e	fe13d339-0afb-4987-9a07-12d518361de7	ketoan@khachsandemo.vn	\N	Kế toán	$argon2id$v=19$m=19456,t=2,p=1$5mH10/XxwOkkRZsjW40ueA$2gAVXnilmQNA6ewKkyrQ0+0WGjCIiq0J6JiUSMTkW5k	active	0	0	\N	\N	2026-11-30 09:14:33.173493+00	2026-11-30 09:14:33.173493+00
87339fbc-c2a7-42f6-b841-64428f336291	f9a24496-bdb5-4615-a045-0d0b4e35b36a	admin@nhahangdemo.vn	\N	Chủ doanh nghiệp	$argon2id$v=19$m=19456,t=2,p=1$T1Xh2qja2p+VuXXnzPm6nA$VQwrQo2cNp0OYOOymQBweFl8+VFOWBRu/wTpnaK/jNU	active	0	0	\N	\N	2026-11-30 09:14:33.314546+00	2026-11-30 09:14:33.314546+00
82ea8f43-ee45-45e5-950b-04daca0c9231	f9a24496-bdb5-4615-a045-0d0b4e35b36a	letan@nhahangdemo.vn	\N	Lễ tân	$argon2id$v=19$m=19456,t=2,p=1$T1Xh2qja2p+VuXXnzPm6nA$VQwrQo2cNp0OYOOymQBweFl8+VFOWBRu/wTpnaK/jNU	active	0	0	\N	\N	2026-11-30 09:14:33.314546+00	2026-11-30 09:14:33.314546+00
9b2806b2-a6c3-4945-99e0-88e96364ea2c	f9a24496-bdb5-4615-a045-0d0b4e35b36a	ketoan@nhahangdemo.vn	\N	Kế toán	$argon2id$v=19$m=19456,t=2,p=1$T1Xh2qja2p+VuXXnzPm6nA$VQwrQo2cNp0OYOOymQBweFl8+VFOWBRu/wTpnaK/jNU	active	0	0	\N	\N	2026-11-30 09:14:33.314546+00	2026-11-30 09:14:33.314546+00
7a98358e-e8f3-48a7-81f5-a6a1d7f59c1d	78d93078-c24e-4897-b9ca-7100e591121b	admin@spademo.vn	\N	Chủ doanh nghiệp	$argon2id$v=19$m=19456,t=2,p=1$UfJt7vrGtE92vp+LTcsSRg$1xDk2qJEw6LE1Akkh8E4SLuM3iKkrecny345q7iGcDY	active	0	0	\N	\N	2026-11-30 09:14:33.456087+00	2026-11-30 09:14:33.456087+00
e5410958-b26e-4b8e-9011-e296066bb4ba	78d93078-c24e-4897-b9ca-7100e591121b	letan@spademo.vn	\N	Lễ tân	$argon2id$v=19$m=19456,t=2,p=1$UfJt7vrGtE92vp+LTcsSRg$1xDk2qJEw6LE1Akkh8E4SLuM3iKkrecny345q7iGcDY	active	0	0	\N	\N	2026-11-30 09:14:33.456087+00	2026-11-30 09:14:33.456087+00
b1cb4458-c8d7-4739-a2ce-a484e95e6e63	78d93078-c24e-4897-b9ca-7100e591121b	ketoan@spademo.vn	\N	Kế toán	$argon2id$v=19$m=19456,t=2,p=1$UfJt7vrGtE92vp+LTcsSRg$1xDk2qJEw6LE1Akkh8E4SLuM3iKkrecny345q7iGcDY	active	0	0	\N	\N	2026-11-30 09:14:33.456087+00	2026-11-30 09:14:33.456087+00
\.


--
-- Name: __drizzle_migrations_id_seq; Type: SEQUENCE SET; Schema: drizzle; Owner: -
--

SELECT pg_catalog.setval('"drizzle"."__drizzle_migrations_id_seq"', 7, true);


--
-- Name: __drizzle_migrations __drizzle_migrations_pkey; Type: CONSTRAINT; Schema: drizzle; Owner: -
--

ALTER TABLE ONLY "drizzle"."__drizzle_migrations"
    ADD CONSTRAINT "__drizzle_migrations_pkey" PRIMARY KEY ("id");


--
-- Name: addon_orders addon_orders_code_unique; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY "public"."addon_orders"
    ADD CONSTRAINT "addon_orders_code_unique" UNIQUE ("code");


--
-- Name: addon_orders addon_orders_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY "public"."addon_orders"
    ADD CONSTRAINT "addon_orders_pkey" PRIMARY KEY ("id");


--
-- Name: audit_logs audit_logs_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY "public"."audit_logs"
    ADD CONSTRAINT "audit_logs_pkey" PRIMARY KEY ("id");


--
-- Name: booking_requests booking_requests_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY "public"."booking_requests"
    ADD CONSTRAINT "booking_requests_pkey" PRIMARY KEY ("id");


--
-- Name: branches branches_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY "public"."branches"
    ADD CONSTRAINT "branches_pkey" PRIMARY KEY ("id");


--
-- Name: catalog_categories catalog_categories_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY "public"."catalog_categories"
    ADD CONSTRAINT "catalog_categories_pkey" PRIMARY KEY ("id");


--
-- Name: catalog_items catalog_items_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY "public"."catalog_items"
    ADD CONSTRAINT "catalog_items_pkey" PRIMARY KEY ("id");


--
-- Name: contracts contracts_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY "public"."contracts"
    ADD CONSTRAINT "contracts_pkey" PRIMARY KEY ("id");


--
-- Name: customers customers_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY "public"."customers"
    ADD CONSTRAINT "customers_pkey" PRIMARY KEY ("id");


--
-- Name: employees employees_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY "public"."employees"
    ADD CONSTRAINT "employees_pkey" PRIMARY KEY ("id");


--
-- Name: invoice_items invoice_items_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY "public"."invoice_items"
    ADD CONSTRAINT "invoice_items_pkey" PRIMARY KEY ("id");


--
-- Name: invoices invoices_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY "public"."invoices"
    ADD CONSTRAINT "invoices_pkey" PRIMARY KEY ("id");


--
-- Name: invoices invoices_public_token_unique; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY "public"."invoices"
    ADD CONSTRAINT "invoices_public_token_unique" UNIQUE ("public_token");


--
-- Name: payments payments_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY "public"."payments"
    ADD CONSTRAINT "payments_pkey" PRIMARY KEY ("id");


--
-- Name: platform_admins platform_admins_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY "public"."platform_admins"
    ADD CONSTRAINT "platform_admins_pkey" PRIMARY KEY ("id");


--
-- Name: platform_admins platform_admins_username_unique; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY "public"."platform_admins"
    ADD CONSTRAINT "platform_admins_username_unique" UNIQUE ("username");


--
-- Name: platform_audit_logs platform_audit_logs_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY "public"."platform_audit_logs"
    ADD CONSTRAINT "platform_audit_logs_pkey" PRIMARY KEY ("id");


--
-- Name: reservations reservations_no_overlap; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY "public"."reservations"
    ADD CONSTRAINT "reservations_no_overlap" EXCLUDE USING "gist" ("resource_id" WITH =, "tstzrange"("start_at", "end_at", '[)'::"text") WITH &&) WHERE (("status" = ANY (ARRAY['pending'::"text", 'confirmed'::"text", 'checked_in'::"text"])));


--
-- Name: reservations reservations_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY "public"."reservations"
    ADD CONSTRAINT "reservations_pkey" PRIMARY KEY ("id");


--
-- Name: resources resources_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY "public"."resources"
    ADD CONSTRAINT "resources_pkey" PRIMARY KEY ("id");


--
-- Name: roles roles_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY "public"."roles"
    ADD CONSTRAINT "roles_pkey" PRIMARY KEY ("id");


--
-- Name: sessions sessions_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY "public"."sessions"
    ADD CONSTRAINT "sessions_pkey" PRIMARY KEY ("id");


--
-- Name: tax_tasks tax_tasks_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY "public"."tax_tasks"
    ADD CONSTRAINT "tax_tasks_pkey" PRIMARY KEY ("id");


--
-- Name: tenant_domains tenant_domains_domain_unique; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY "public"."tenant_domains"
    ADD CONSTRAINT "tenant_domains_domain_unique" UNIQUE ("domain");


--
-- Name: tenant_domains tenant_domains_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY "public"."tenant_domains"
    ADD CONSTRAINT "tenant_domains_pkey" PRIMARY KEY ("id");


--
-- Name: tenant_modules tenant_modules_tenant_id_module_key_pk; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY "public"."tenant_modules"
    ADD CONSTRAINT "tenant_modules_tenant_id_module_key_pk" PRIMARY KEY ("tenant_id", "module_key");


--
-- Name: tenants tenants_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY "public"."tenants"
    ADD CONSTRAINT "tenants_pkey" PRIMARY KEY ("id");


--
-- Name: tenants tenants_slug_unique; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY "public"."tenants"
    ADD CONSTRAINT "tenants_slug_unique" UNIQUE ("slug");


--
-- Name: tour_departures tour_departures_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY "public"."tour_departures"
    ADD CONSTRAINT "tour_departures_pkey" PRIMARY KEY ("id");


--
-- Name: tours tours_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY "public"."tours"
    ADD CONSTRAINT "tours_pkey" PRIMARY KEY ("id");


--
-- Name: user_roles user_roles_user_id_role_id_pk; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY "public"."user_roles"
    ADD CONSTRAINT "user_roles_user_id_role_id_pk" PRIMARY KEY ("user_id", "role_id");


--
-- Name: users users_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY "public"."users"
    ADD CONSTRAINT "users_pkey" PRIMARY KEY ("id");


--
-- Name: addon_orders_status_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX "addon_orders_status_idx" ON "public"."addon_orders" USING "btree" ("status");


--
-- Name: addon_orders_tenant_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX "addon_orders_tenant_idx" ON "public"."addon_orders" USING "btree" ("tenant_id", "created_at");


--
-- Name: audit_tenant_created_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX "audit_tenant_created_idx" ON "public"."audit_logs" USING "btree" ("tenant_id", "created_at");


--
-- Name: booking_tenant_code_uq; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX "booking_tenant_code_uq" ON "public"."booking_requests" USING "btree" ("tenant_id", "code");


--
-- Name: booking_tenant_status_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX "booking_tenant_status_idx" ON "public"."booking_requests" USING "btree" ("tenant_id", "status", "created_at");


--
-- Name: catalog_items_tenant_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX "catalog_items_tenant_idx" ON "public"."catalog_items" USING "btree" ("tenant_id", "category_id");


--
-- Name: customers_tenant_email_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX "customers_tenant_email_idx" ON "public"."customers" USING "btree" ("tenant_id", "email");


--
-- Name: customers_tenant_phone_uq; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX "customers_tenant_phone_uq" ON "public"."customers" USING "btree" ("tenant_id", "phone") WHERE ("phone" IS NOT NULL);


--
-- Name: departures_tour_date_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX "departures_tour_date_idx" ON "public"."tour_departures" USING "btree" ("tour_id", "depart_date");


--
-- Name: invoices_tenant_code_uq; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX "invoices_tenant_code_uq" ON "public"."invoices" USING "btree" ("tenant_id", "code");


--
-- Name: platform_audit_created_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX "platform_audit_created_idx" ON "public"."platform_audit_logs" USING "btree" ("created_at");


--
-- Name: reservations_booking_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX "reservations_booking_idx" ON "public"."reservations" USING "btree" ("booking_id");


--
-- Name: reservations_tenant_time_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX "reservations_tenant_time_idx" ON "public"."reservations" USING "btree" ("tenant_id", "start_at");


--
-- Name: resources_tenant_kind_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX "resources_tenant_kind_idx" ON "public"."resources" USING "btree" ("tenant_id", "kind");


--
-- Name: roles_tenant_key_uq; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX "roles_tenant_key_uq" ON "public"."roles" USING "btree" ("tenant_id", "key");


--
-- Name: sessions_refresh_uq; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX "sessions_refresh_uq" ON "public"."sessions" USING "btree" ("refresh_hash");


--
-- Name: sessions_user_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX "sessions_user_idx" ON "public"."sessions" USING "btree" ("user_id");


--
-- Name: tax_tasks_due_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX "tax_tasks_due_idx" ON "public"."tax_tasks" USING "btree" ("tenant_id", "due_date");


--
-- Name: tax_tasks_uq; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX "tax_tasks_uq" ON "public"."tax_tasks" USING "btree" ("contract_id", "kind", "period");


--
-- Name: tours_tenant_slug_uq; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX "tours_tenant_slug_uq" ON "public"."tours" USING "btree" ("tenant_id", "slug");


--
-- Name: users_tenant_email_uq; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX "users_tenant_email_uq" ON "public"."users" USING "btree" ("tenant_id", "email") WHERE ("email" IS NOT NULL);


--
-- Name: users_tenant_phone_uq; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX "users_tenant_phone_uq" ON "public"."users" USING "btree" ("tenant_id", "phone") WHERE ("phone" IS NOT NULL);


--
-- Name: addon_orders addon_orders_created_by_users_id_fk; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY "public"."addon_orders"
    ADD CONSTRAINT "addon_orders_created_by_users_id_fk" FOREIGN KEY ("created_by") REFERENCES "public"."users"("id") ON DELETE SET NULL;


--
-- Name: addon_orders addon_orders_tenant_id_tenants_id_fk; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY "public"."addon_orders"
    ADD CONSTRAINT "addon_orders_tenant_id_tenants_id_fk" FOREIGN KEY ("tenant_id") REFERENCES "public"."tenants"("id") ON DELETE CASCADE;


--
-- Name: audit_logs audit_logs_tenant_id_tenants_id_fk; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY "public"."audit_logs"
    ADD CONSTRAINT "audit_logs_tenant_id_tenants_id_fk" FOREIGN KEY ("tenant_id") REFERENCES "public"."tenants"("id") ON DELETE CASCADE;


--
-- Name: booking_requests booking_requests_assigned_to_users_id_fk; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY "public"."booking_requests"
    ADD CONSTRAINT "booking_requests_assigned_to_users_id_fk" FOREIGN KEY ("assigned_to") REFERENCES "public"."users"("id") ON DELETE SET NULL;


--
-- Name: booking_requests booking_requests_customer_id_customers_id_fk; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY "public"."booking_requests"
    ADD CONSTRAINT "booking_requests_customer_id_customers_id_fk" FOREIGN KEY ("customer_id") REFERENCES "public"."customers"("id") ON DELETE SET NULL;


--
-- Name: booking_requests booking_requests_tenant_id_tenants_id_fk; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY "public"."booking_requests"
    ADD CONSTRAINT "booking_requests_tenant_id_tenants_id_fk" FOREIGN KEY ("tenant_id") REFERENCES "public"."tenants"("id") ON DELETE CASCADE;


--
-- Name: branches branches_tenant_id_tenants_id_fk; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY "public"."branches"
    ADD CONSTRAINT "branches_tenant_id_tenants_id_fk" FOREIGN KEY ("tenant_id") REFERENCES "public"."tenants"("id") ON DELETE CASCADE;


--
-- Name: catalog_categories catalog_categories_tenant_id_tenants_id_fk; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY "public"."catalog_categories"
    ADD CONSTRAINT "catalog_categories_tenant_id_tenants_id_fk" FOREIGN KEY ("tenant_id") REFERENCES "public"."tenants"("id") ON DELETE CASCADE;


--
-- Name: catalog_items catalog_items_category_id_catalog_categories_id_fk; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY "public"."catalog_items"
    ADD CONSTRAINT "catalog_items_category_id_catalog_categories_id_fk" FOREIGN KEY ("category_id") REFERENCES "public"."catalog_categories"("id") ON DELETE SET NULL;


--
-- Name: catalog_items catalog_items_tenant_id_tenants_id_fk; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY "public"."catalog_items"
    ADD CONSTRAINT "catalog_items_tenant_id_tenants_id_fk" FOREIGN KEY ("tenant_id") REFERENCES "public"."tenants"("id") ON DELETE CASCADE;


--
-- Name: contracts contracts_customer_id_customers_id_fk; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY "public"."contracts"
    ADD CONSTRAINT "contracts_customer_id_customers_id_fk" FOREIGN KEY ("customer_id") REFERENCES "public"."customers"("id") ON DELETE CASCADE;


--
-- Name: contracts contracts_item_id_catalog_items_id_fk; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY "public"."contracts"
    ADD CONSTRAINT "contracts_item_id_catalog_items_id_fk" FOREIGN KEY ("item_id") REFERENCES "public"."catalog_items"("id") ON DELETE SET NULL;


--
-- Name: contracts contracts_tenant_id_tenants_id_fk; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY "public"."contracts"
    ADD CONSTRAINT "contracts_tenant_id_tenants_id_fk" FOREIGN KEY ("tenant_id") REFERENCES "public"."tenants"("id") ON DELETE CASCADE;


--
-- Name: customers customers_tenant_id_tenants_id_fk; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY "public"."customers"
    ADD CONSTRAINT "customers_tenant_id_tenants_id_fk" FOREIGN KEY ("tenant_id") REFERENCES "public"."tenants"("id") ON DELETE CASCADE;


--
-- Name: employees employees_branch_id_branches_id_fk; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY "public"."employees"
    ADD CONSTRAINT "employees_branch_id_branches_id_fk" FOREIGN KEY ("branch_id") REFERENCES "public"."branches"("id") ON DELETE SET NULL;


--
-- Name: employees employees_tenant_id_tenants_id_fk; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY "public"."employees"
    ADD CONSTRAINT "employees_tenant_id_tenants_id_fk" FOREIGN KEY ("tenant_id") REFERENCES "public"."tenants"("id") ON DELETE CASCADE;


--
-- Name: employees employees_user_id_users_id_fk; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY "public"."employees"
    ADD CONSTRAINT "employees_user_id_users_id_fk" FOREIGN KEY ("user_id") REFERENCES "public"."users"("id") ON DELETE SET NULL;


--
-- Name: invoice_items invoice_items_invoice_id_invoices_id_fk; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY "public"."invoice_items"
    ADD CONSTRAINT "invoice_items_invoice_id_invoices_id_fk" FOREIGN KEY ("invoice_id") REFERENCES "public"."invoices"("id") ON DELETE CASCADE;


--
-- Name: invoices invoices_booking_id_booking_requests_id_fk; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY "public"."invoices"
    ADD CONSTRAINT "invoices_booking_id_booking_requests_id_fk" FOREIGN KEY ("booking_id") REFERENCES "public"."booking_requests"("id") ON DELETE SET NULL;


--
-- Name: invoices invoices_created_by_users_id_fk; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY "public"."invoices"
    ADD CONSTRAINT "invoices_created_by_users_id_fk" FOREIGN KEY ("created_by") REFERENCES "public"."users"("id") ON DELETE SET NULL;


--
-- Name: invoices invoices_customer_id_customers_id_fk; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY "public"."invoices"
    ADD CONSTRAINT "invoices_customer_id_customers_id_fk" FOREIGN KEY ("customer_id") REFERENCES "public"."customers"("id") ON DELETE SET NULL;


--
-- Name: invoices invoices_tenant_id_tenants_id_fk; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY "public"."invoices"
    ADD CONSTRAINT "invoices_tenant_id_tenants_id_fk" FOREIGN KEY ("tenant_id") REFERENCES "public"."tenants"("id") ON DELETE CASCADE;


--
-- Name: payments payments_invoice_id_invoices_id_fk; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY "public"."payments"
    ADD CONSTRAINT "payments_invoice_id_invoices_id_fk" FOREIGN KEY ("invoice_id") REFERENCES "public"."invoices"("id") ON DELETE CASCADE;


--
-- Name: payments payments_received_by_users_id_fk; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY "public"."payments"
    ADD CONSTRAINT "payments_received_by_users_id_fk" FOREIGN KEY ("received_by") REFERENCES "public"."users"("id") ON DELETE SET NULL;


--
-- Name: payments payments_tenant_id_tenants_id_fk; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY "public"."payments"
    ADD CONSTRAINT "payments_tenant_id_tenants_id_fk" FOREIGN KEY ("tenant_id") REFERENCES "public"."tenants"("id") ON DELETE CASCADE;


--
-- Name: platform_audit_logs platform_audit_logs_admin_id_platform_admins_id_fk; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY "public"."platform_audit_logs"
    ADD CONSTRAINT "platform_audit_logs_admin_id_platform_admins_id_fk" FOREIGN KEY ("admin_id") REFERENCES "public"."platform_admins"("id") ON DELETE SET NULL;


--
-- Name: reservations reservations_booking_id_booking_requests_id_fk; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY "public"."reservations"
    ADD CONSTRAINT "reservations_booking_id_booking_requests_id_fk" FOREIGN KEY ("booking_id") REFERENCES "public"."booking_requests"("id") ON DELETE CASCADE;


--
-- Name: reservations reservations_item_id_catalog_items_id_fk; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY "public"."reservations"
    ADD CONSTRAINT "reservations_item_id_catalog_items_id_fk" FOREIGN KEY ("item_id") REFERENCES "public"."catalog_items"("id") ON DELETE SET NULL;


--
-- Name: reservations reservations_resource_id_resources_id_fk; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY "public"."reservations"
    ADD CONSTRAINT "reservations_resource_id_resources_id_fk" FOREIGN KEY ("resource_id") REFERENCES "public"."resources"("id") ON DELETE CASCADE;


--
-- Name: reservations reservations_tenant_id_tenants_id_fk; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY "public"."reservations"
    ADD CONSTRAINT "reservations_tenant_id_tenants_id_fk" FOREIGN KEY ("tenant_id") REFERENCES "public"."tenants"("id") ON DELETE CASCADE;


--
-- Name: resources resources_item_id_catalog_items_id_fk; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY "public"."resources"
    ADD CONSTRAINT "resources_item_id_catalog_items_id_fk" FOREIGN KEY ("item_id") REFERENCES "public"."catalog_items"("id") ON DELETE SET NULL;


--
-- Name: resources resources_tenant_id_tenants_id_fk; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY "public"."resources"
    ADD CONSTRAINT "resources_tenant_id_tenants_id_fk" FOREIGN KEY ("tenant_id") REFERENCES "public"."tenants"("id") ON DELETE CASCADE;


--
-- Name: roles roles_tenant_id_tenants_id_fk; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY "public"."roles"
    ADD CONSTRAINT "roles_tenant_id_tenants_id_fk" FOREIGN KEY ("tenant_id") REFERENCES "public"."tenants"("id") ON DELETE CASCADE;


--
-- Name: sessions sessions_tenant_id_tenants_id_fk; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY "public"."sessions"
    ADD CONSTRAINT "sessions_tenant_id_tenants_id_fk" FOREIGN KEY ("tenant_id") REFERENCES "public"."tenants"("id") ON DELETE CASCADE;


--
-- Name: sessions sessions_user_id_users_id_fk; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY "public"."sessions"
    ADD CONSTRAINT "sessions_user_id_users_id_fk" FOREIGN KEY ("user_id") REFERENCES "public"."users"("id") ON DELETE CASCADE;


--
-- Name: tax_tasks tax_tasks_contract_id_contracts_id_fk; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY "public"."tax_tasks"
    ADD CONSTRAINT "tax_tasks_contract_id_contracts_id_fk" FOREIGN KEY ("contract_id") REFERENCES "public"."contracts"("id") ON DELETE CASCADE;


--
-- Name: tax_tasks tax_tasks_customer_id_customers_id_fk; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY "public"."tax_tasks"
    ADD CONSTRAINT "tax_tasks_customer_id_customers_id_fk" FOREIGN KEY ("customer_id") REFERENCES "public"."customers"("id") ON DELETE CASCADE;


--
-- Name: tax_tasks tax_tasks_tenant_id_tenants_id_fk; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY "public"."tax_tasks"
    ADD CONSTRAINT "tax_tasks_tenant_id_tenants_id_fk" FOREIGN KEY ("tenant_id") REFERENCES "public"."tenants"("id") ON DELETE CASCADE;


--
-- Name: tenant_domains tenant_domains_tenant_id_tenants_id_fk; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY "public"."tenant_domains"
    ADD CONSTRAINT "tenant_domains_tenant_id_tenants_id_fk" FOREIGN KEY ("tenant_id") REFERENCES "public"."tenants"("id") ON DELETE CASCADE;


--
-- Name: tenant_modules tenant_modules_tenant_id_tenants_id_fk; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY "public"."tenant_modules"
    ADD CONSTRAINT "tenant_modules_tenant_id_tenants_id_fk" FOREIGN KEY ("tenant_id") REFERENCES "public"."tenants"("id") ON DELETE CASCADE;


--
-- Name: tour_departures tour_departures_tenant_id_tenants_id_fk; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY "public"."tour_departures"
    ADD CONSTRAINT "tour_departures_tenant_id_tenants_id_fk" FOREIGN KEY ("tenant_id") REFERENCES "public"."tenants"("id") ON DELETE CASCADE;


--
-- Name: tour_departures tour_departures_tour_id_tours_id_fk; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY "public"."tour_departures"
    ADD CONSTRAINT "tour_departures_tour_id_tours_id_fk" FOREIGN KEY ("tour_id") REFERENCES "public"."tours"("id") ON DELETE CASCADE;


--
-- Name: tours tours_tenant_id_tenants_id_fk; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY "public"."tours"
    ADD CONSTRAINT "tours_tenant_id_tenants_id_fk" FOREIGN KEY ("tenant_id") REFERENCES "public"."tenants"("id") ON DELETE CASCADE;


--
-- Name: user_roles user_roles_role_id_roles_id_fk; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY "public"."user_roles"
    ADD CONSTRAINT "user_roles_role_id_roles_id_fk" FOREIGN KEY ("role_id") REFERENCES "public"."roles"("id") ON DELETE CASCADE;


--
-- Name: user_roles user_roles_user_id_users_id_fk; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY "public"."user_roles"
    ADD CONSTRAINT "user_roles_user_id_users_id_fk" FOREIGN KEY ("user_id") REFERENCES "public"."users"("id") ON DELETE CASCADE;


--
-- Name: users users_tenant_id_tenants_id_fk; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY "public"."users"
    ADD CONSTRAINT "users_tenant_id_tenants_id_fk" FOREIGN KEY ("tenant_id") REFERENCES "public"."tenants"("id") ON DELETE CASCADE;


--
-- PostgreSQL database dump complete
--


