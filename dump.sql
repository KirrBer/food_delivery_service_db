--
-- PostgreSQL database dump
--



-- Dumped from database version 18.0
-- Dumped by pg_dump version 18.0


--
-- Name: "k.beresnev"; Type: DATABASE; Schema: -; Owner: postgres
--

DROP DATABASE IF EXISTS "k.beresnev";
CREATE DATABASE "k.beresnev" WITH TEMPLATE = template0 ENCODING = 'UTF8';


ALTER DATABASE "k.beresnev" OWNER TO postgres;


\connect "k.beresnev"




--
--
-- TABLES
--
--

--
-- Name: couriers; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.couriers (
    courier_id integer NOT NULL,
    first_name character varying(50) NOT NULL,
    last_name character varying(50) NOT NULL,
    phone character varying(20) NOT NULL,
    vehicle_type character varying(30) NOT NULL,
    is_active boolean DEFAULT true
);


ALTER TABLE public.couriers OWNER TO postgres;

--
-- Name: couriers_courier_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.couriers_courier_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.couriers_courier_id_seq OWNER TO postgres;

--
-- Name: couriers_courier_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.couriers_courier_id_seq OWNED BY public.couriers.courier_id;

--
-- Name: couriers courier_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.couriers ALTER COLUMN courier_id SET DEFAULT nextval('public.couriers_courier_id_seq'::regclass);

----------------------------------------------------------------

--
-- Name: customers; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.customers (
    customer_id integer NOT NULL,
    first_name character varying(50) NOT NULL,
    last_name character varying(50) NOT NULL,
    phone character varying(20) NOT NULL,
    email character varying(255) NOT NULL,
    registration_date date NOT NULL,
    loyalty_points integer DEFAULT 0,
    CONSTRAINT chk_customers_loyalty_points CHECK ((loyalty_points >= 0))
);


ALTER TABLE public.customers OWNER TO postgres;

--
-- Name: customers_customer_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.customers_customer_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.customers_customer_id_seq OWNER TO postgres;

--
-- Name: customers_customer_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.customers_customer_id_seq OWNED BY public.customers.customer_id;

--
-- Name: customers customer_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.customers ALTER COLUMN customer_id SET DEFAULT nextval('public.customers_customer_id_seq'::regclass);

--------------------------------------------------------------------------

--
-- Name: menu_items; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.menu_items (
    item_id integer NOT NULL,
    restaurant_id integer NOT NULL,
    name character varying(100) NOT NULL,
    description text,
    price numeric(10,2) NOT NULL,
    category character varying(50) NOT NULL,
    is_available boolean DEFAULT true,
    CONSTRAINT chk_menu_items_price CHECK ((price >= (0)::numeric))
);


ALTER TABLE public.menu_items OWNER TO postgres;

--
-- Name: menu_items_item_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.menu_items_item_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.menu_items_item_id_seq OWNER TO postgres;

--
-- Name: menu_items_item_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.menu_items_item_id_seq OWNED BY public.menu_items.item_id;

--
-- Name: menu_items item_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.menu_items ALTER COLUMN item_id SET DEFAULT nextval('public.menu_items_item_id_seq'::regclass);

-------------------------------------------------------------------

--
-- Name: order_items; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.order_items (
    order_item_id integer NOT NULL,
    order_id integer NOT NULL,
    item_id integer NOT NULL,
    quantity integer NOT NULL,
    unit_price numeric(10,2) NOT NULL,
    CONSTRAINT chk_order_items_quantity CHECK ((quantity > 0)),
    CONSTRAINT chk_order_items_unit_price CHECK ((unit_price >= (0)::numeric))
);


ALTER TABLE public.order_items OWNER TO postgres;

--
-- Name: order_items_order_item_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.order_items_order_item_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.order_items_order_item_id_seq OWNER TO postgres;

--
-- Name: order_items_order_item_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.order_items_order_item_id_seq OWNED BY public.order_items.order_item_id;

--
-- Name: order_items order_item_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.order_items ALTER COLUMN order_item_id SET DEFAULT nextval('public.order_items_order_item_id_seq'::regclass);

--------------------------------------------------------------------

--
-- Name: orders; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.orders (
    order_id integer NOT NULL,
    customer_id integer NOT NULL,
    restaurant_id integer NOT NULL,
    courier_id integer,
    order_date timestamp without time zone NOT NULL,
    delivery_address text NOT NULL,
    total_amount numeric(10,2) NOT NULL,
    status character varying(20) NOT NULL,
    CONSTRAINT chk_orders_total_amount CHECK ((total_amount >= (0)::numeric))
);


ALTER TABLE public.orders OWNER TO postgres;

--
-- Name: orders_order_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.orders_order_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.orders_order_id_seq OWNER TO postgres;

--
-- Name: orders_order_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.orders_order_id_seq OWNED BY public.orders.order_id;

--
-- Name: orders order_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.orders ALTER COLUMN order_id SET DEFAULT nextval('public.orders_order_id_seq'::regclass);

----------------------------------------------------------------

--
-- Name: restaurants; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.restaurants (
    restaurant_id integer NOT NULL,
    name character varying(100) NOT NULL,
    cuisine_type character varying(50) NOT NULL,
    address text NOT NULL,
    phone character varying(20) NOT NULL,
    rating numeric(3,2) DEFAULT 0.00,
    is_active boolean DEFAULT true,
    CONSTRAINT chk_restaurants_rating CHECK (((rating >= (0)::numeric) AND (rating <= (5)::numeric)))
);


ALTER TABLE public.restaurants OWNER TO postgres;

--
-- Name: restaurants_restaurant_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.restaurants_restaurant_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.restaurants_restaurant_id_seq OWNER TO postgres;

--
-- Name: restaurants_restaurant_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.restaurants_restaurant_id_seq OWNED BY public.restaurants.restaurant_id;

--
-- Name: restaurants restaurant_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.restaurants ALTER COLUMN restaurant_id SET DEFAULT nextval('public.restaurants_restaurant_id_seq'::regclass);


--
--
-- DATA
--
--


--
-- Data for Name: couriers; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.couriers (courier_id, first_name, last_name, phone, vehicle_type, is_active) FROM stdin;
1	Alex	Thompson	+1-555-2001	Bicycle	t
2	Sophia	Chen	+1-555-2002	Motorcycle	t
3	Kevin	Rodriguez	+1-555-2003	Car	t
4	Amanda	Lee	+1-555-2004	Bicycle	t
5	Brian	Wilson	+1-555-2005	Motorcycle	t
6	Nicole	Martinez	+1-555-2006	Car	t
7	Jason	Davis	+1-555-2007	Bicycle	t
8	Rachel	Kim	+1-555-2008	Motorcycle	t
9	Eric	Johnson	+1-555-2009	Car	t
\.


--
-- Data for Name: customers; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.customers (customer_id, first_name, last_name, phone, email, registration_date, loyalty_points) FROM stdin;
1	John	Smith	+1-555-0101	john.smith@email.com	2023-01-15	150
2	Maria	Garcia	+1-555-0102	maria.garcia@email.com	2023-02-20	75
3	David	Johnson	+1-555-0103	david.johnson@email.com	2023-01-10	200
4	Sarah	Williams	+1-555-0104	sarah.williams@email.com	2023-03-05	50
5	Michael	Brown	+1-555-0105	michael.brown@email.com	2023-02-28	125
6	Emily	Davis	+1-555-0106	emily.davis@email.com	2023-01-22	180
7	Robert	Miller	+1-555-0107	robert.miller@email.com	2023-03-15	90
8	Lisa	Wilson	+1-555-0108	lisa.wilson@email.com	2023-02-10	160
9	James	Taylor	+1-555-0109	james.taylor@email.com	2023-01-30	110
10	Jennifer	Anderson	+1-555-0110	jennifer.anderson@email.com	2023-03-01	70
11	Thomas	Thomas	+1-555-0111	thomas.thomas@email.com	2023-02-14	140
12	Jessica	Jackson	+1-555-0112	jessica.jackson@email.com	2023-01-18	95
13	Daniel	White	+1-555-0113	daniel.white@email.com	2023-03-10	175
14	Karen	Harris	+1-555-0114	karen.harris@email.com	2023-02-05	85
15	Christopher	Martin	+1-555-0115	christopher.martin@email.com	2023-01-25	195
\.


--
-- Data for Name: menu_items; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.menu_items (item_id, restaurant_id, name, description, price, category, is_available) FROM stdin;
1	1	Margherita Pizza	Classic pizza with tomato sauce and mozzarella	14.99	Pizza	t
2	1	Spaghetti Carbonara	Pasta with eggs, cheese, and pancetta	16.50	Pasta	t
3	1	Tiramisu	Classic Italian dessert	8.99	Dessert	t
4	1	Caesar Salad	Romaine lettuce with Caesar dressing	12.99	Salad	t
5	1	Lasagna	Layered pasta with meat and cheese	18.99	Pasta	t
6	1	Bruschetta	Toasted bread with tomato and basil	7.99	Appetizer	t
7	1	Chicken Parmesan	Breaded chicken with tomato sauce	19.99	Main Course	t
8	1	Minestrone Soup	Traditional Italian vegetable soup	6.99	Soup	t
9	1	Cannoli	Crispy tube with sweet ricotta	5.99	Dessert	t
10	2	Kung Pao Chicken	Spicy stir-fried chicken with peanuts	15.99	Main Course	t
11	2	Fried Rice	Stir-fried rice with vegetables and egg	12.99	Rice	t
12	2	Spring Rolls	Crispy vegetable rolls	6.99	Appetizer	t
13	2	Sweet and Sour Pork	Crispy pork in tangy sauce	16.99	Main Course	t
14	2	Mapo Tofu	Spicy tofu with minced meat	14.50	Main Course	t
15	2	Dumplings	Steamed pork and vegetable dumplings	8.99	Appetizer	t
16	2	Beef with Broccoli	Tender beef with fresh broccoli	17.99	Main Course	t
17	2	Hot and Sour Soup	Spicy and tangy soup	5.99	Soup	t
18	2	Fortune Cookies	Crispy cookies with fortunes	2.99	Dessert	t
19	3	Classic Cheeseburger	Beef patty with cheese and vegetables	11.99	Burger	t
20	3	Bacon Deluxe	Burger with bacon and special sauce	13.99	Burger	t
21	3	French Fries	Crispy golden fries	4.99	Side	t
22	3	Onion Rings	Breaded and fried onion rings	5.99	Side	t
23	3	Chicken Tenders	Crispy chicken strips	9.99	Main Course	t
24	3	Chocolate Shake	Creamy chocolate milkshake	6.99	Drink	t
25	3	Garden Salad	Fresh mixed greens with dressing	8.99	Salad	t
26	3	BBQ Burger	Burger with barbecue sauce	12.99	Burger	t
27	3	Apple Pie	Warm apple pie with cinnamon	5.99	Dessert	t
\.


--
-- Data for Name: order_items; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.order_items (order_item_id, order_id, item_id, quantity, unit_price) FROM stdin;
1	1	1	1	14.99
2	1	2	1	16.50
3	1	9	2	5.99
4	2	10	1	15.99
5	2	11	1	12.99
6	3	19	1	11.99
7	3	23	1	4.99
8	3	27	1	5.99
9	4	3	1	8.99
10	4	4	1	12.99
11	4	5	1	18.99
12	5	13	1	16.99
13	5	14	1	14.50
14	5	18	2	2.99
15	6	20	1	13.99
16	6	23	1	4.99
17	7	1	2	14.99
18	7	6	1	7.99
19	7	7	1	19.99
20	8	12	2	6.99
21	8	15	1	8.99
22	8	16	1	17.99
23	10	1	1	14.99
24	10	6	1	14.99
25	4	1	1	14.99
\.


--
-- Data for Name: orders; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.orders (order_id, customer_id, restaurant_id, courier_id, order_date, delivery_address, total_amount, status) FROM stdin;
1	1	1	1	2024-01-15 18:30:00	123 Main St, Apt 4B, New York	45.97	delivered
2	2	2	2	2024-01-15 19:15:00	456 Oak Ave, New York	28.97	delivered
3	3	3	3	2024-01-16 12:45:00	789 Pine Rd, New York	22.97	delivered
4	1	1	4	2024-01-17 20:00:00	123 Main St, Apt 4B, New York	38.50	delivered
5	4	2	5	2024-01-18 19:30:00	321 Elm St, New York	35.99	delivered
6	5	3	6	2024-01-19 13:15:00	654 Maple Dr, New York	18.98	delivered
7	2	1	7	2024-01-20 18:45:00	456 Oak Ave, New York	52.47	delivered
8	6	2	8	2024-01-21 20:30:00	987 Cedar Ln, New York	41.50	delivered
9	3	3	9	2024-01-22 12:30:00	789 Pine Rd, New York	26.97	delivered
10	7	1	1	2024-01-23 19:00:00	147 Birch Rd, New York	33.99	delivered
11	8	2	2	2024-01-24 20:15:00	258 Walnut St, New York	29.98	delivered
12	4	3	3	2024-01-25 13:45:00	321 Elm St, New York	21.97	delivered
13	9	1	4	2024-01-26 18:20:00	369 Spruce Ave, New York	47.96	delivered
14	5	2	5	2024-01-27 19:45:00	654 Maple Dr, New York	38.50	delivered
15	10	3	6	2024-01-28 14:00:00	123 Park Ave, New York	24.97	delivered
16	11	1	7	2024-01-29 18:30:00	456 Broadway, New York	41.99	delivered
17	12	2	8	2024-01-30 20:00:00	789 5th Ave, New York	32.97	delivered
18	6	3	9	2024-01-31 13:30:00	987 Cedar Ln, New York	19.98	delivered
19	13	1	1	2024-02-01 19:15:00	321 Central Park W, New York	55.47	delivered
20	14	2	2	2024-02-02 20:30:00	654 Madison Ave, New York	44.50	delivered
\.


--
-- Data for Name: restaurants; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.restaurants (restaurant_id, name, cuisine_type, address, phone, rating, is_active) FROM stdin;
1	Mario Italian Kitchen	Italian	123 Main Street, New York	+1-555-1001	4.50	t
2	Dragon Palace	Chinese	456 Oak Avenue, New York	+1-555-1002	4.20	t
3	Burger Haven	American	789 Pine Road, New York	+1-555-1003	4.00	t
4	Tokyo Sushi Bar	Japanese	321 Elm Street, New York	+1-555-1004	4.70	t
5	Taco Fiesta	Mexican	654 Maple Drive, New York	+1-555-1005	4.30	t
6	Parisian Bistro	French	987 Cedar Lane, New York	+1-555-1006	4.60	t
7	Spice Garden	Indian	147 Birch Road, New York	+1-555-1007	4.40	t
8	Athenian Grill	Greek	258 Walnut Street, New York	+1-555-1008	4.10	t
9	Seafood Market	Seafood	369 Spruce Avenue, New York	+1-555-1009	4.80	t
\.


--
-- Name: couriers_courier_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.couriers_courier_id_seq', 9, true);


--
-- Name: customers_customer_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.customers_customer_id_seq', 15, true);


--
-- Name: menu_items_item_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.menu_items_item_id_seq', 27, true);


--
-- Name: order_items_order_item_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.order_items_order_item_id_seq', 25, true);


--
-- Name: orders_order_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.orders_order_id_seq', 20, true);


--
-- Name: restaurants_restaurant_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.restaurants_restaurant_id_seq', 9, true);


--
--
-- INDEXES
--
--

--
-- Name: idx_menu_items_price; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_menu_items_price ON public.menu_items USING btree (price);


--
-- Name: idx_couriers_vehicle_active; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_couriers_vehicle_active ON public.couriers USING btree (vehicle_type, is_active);


--
-- Name: idx_menu_items_category; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_menu_items_category ON public.menu_items USING btree (category);


--
-- Name: idx_orders_order_date_hour; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_orders_order_date_hour ON public.orders USING btree (EXTRACT(HOUR FROM order_date));


--
-- Name: idx_orders_restaurant_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_orders_restaurant_id ON public.orders USING btree (restaurant_id);


--
-- Name: idx_orders_status; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_orders_status ON public.orders USING btree (status);


--
-- Name: idx_menu_items_restaurant_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_menu_items_restaurant_id ON public.menu_items USING btree (restaurant_id);


--
-- Name: idx_menu_items_name; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_menu_items_name ON public.menu_items USING btree (name);


--
-- Name: idx_order_items_item_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_order_items_item_id ON public.order_items USING btree (item_id);


--
-- Name: idx_restaurants_name; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_restaurants_name ON public.restaurants USING btree (name);


--
-- Name: idx_orders_customer_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_orders_customer_id ON public.orders USING btree (customer_id);


--
-- Name: idx_orders_courier_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_orders_courier_id ON public.orders USING btree (courier_id);


--
-- Name: idx_orders_order_date; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_orders_order_date ON public.orders USING btree (DATE_TRUNC('DAY', order_date));


--
-- Name: idx_order_items_order_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_order_items_order_id ON public.order_items USING btree (order_id);

--
--
-- CONSTRAINTS
--
--


--
-- Name: restaurants restaurants_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.restaurants
    ADD CONSTRAINT restaurants_pkey PRIMARY KEY (restaurant_id);

--
-- Name: restaurants uk_restaurants_phone; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.restaurants
    ADD CONSTRAINT uk_restaurants_phone UNIQUE (phone);

------------------------------------------------------------

--
-- Name: couriers couriers_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.couriers
    ADD CONSTRAINT couriers_pkey PRIMARY KEY (courier_id);

--
-- Name: couriers uk_couriers_phone; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.couriers
    ADD CONSTRAINT uk_couriers_phone UNIQUE (phone);

------------------------------------------------------------

--
-- Name: customers customers_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.customers
    ADD CONSTRAINT customers_pkey PRIMARY KEY (customer_id);

--
-- Name: customers uk_customers_email; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.customers
    ADD CONSTRAINT uk_customers_email UNIQUE (email);


--
-- Name: customers uk_customers_phone; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.customers
    ADD CONSTRAINT uk_customers_phone UNIQUE (phone);

------------------------------------------------------------

--
-- Name: menu_items menu_items_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.menu_items
    ADD CONSTRAINT menu_items_pkey PRIMARY KEY (item_id);
--
-- Name: menu_items fk_menu_items_restaurant; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.menu_items
    ADD CONSTRAINT fk_menu_items_restaurant FOREIGN KEY (restaurant_id) REFERENCES public.restaurants(restaurant_id);

-------------------------------------------------------------

--
-- Name: orders orders_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.orders
    ADD CONSTRAINT orders_pkey PRIMARY KEY (order_id);

--
-- Name: orders fk_orders_courier; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.orders
    ADD CONSTRAINT fk_orders_courier FOREIGN KEY (courier_id) REFERENCES public.couriers(courier_id);


--
-- Name: orders fk_orders_customer; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.orders
    ADD CONSTRAINT fk_orders_customer FOREIGN KEY (customer_id) REFERENCES public.customers(customer_id);


--
-- Name: orders fk_orders_restaurant; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.orders
    ADD CONSTRAINT fk_orders_restaurant FOREIGN KEY (restaurant_id) REFERENCES public.restaurants(restaurant_id);

------------------------------------------------------------

--
-- Name: order_items order_items_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.order_items
    ADD CONSTRAINT order_items_pkey PRIMARY KEY (order_item_id);
--
-- Name: order_items fk_order_items_item; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.order_items
    ADD CONSTRAINT fk_order_items_item FOREIGN KEY (item_id) REFERENCES public.menu_items(item_id);


--
-- Name: order_items fk_order_items_order; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.order_items
    ADD CONSTRAINT fk_order_items_order FOREIGN KEY (order_id) REFERENCES public.orders(order_id);

-------------------------------------------------------------







--
-- PostgreSQL database dump complete
--



