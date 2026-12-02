CREATE ROLE nova_lecture NOLOGIN;
CREATE ROLE nova_application NOLOGIN;

CREATE ROLE alice_analyste LOGIN INHERIT NOSUPERUSER NOCREATEDB NOCREATEROLE NOREPLICATION NOBYPASSRLS;
CREATE ROLE nova_app LOGIN INHERIT NOSUPERUSER NOCREATEDB NOCREATEROLE NOREPLICATION NOBYPASSRLS;

GRANT nova_lecture TO alice_analyste;
GRANT nova_application TO nova_app;

REVOKE ALL PRIVILEGES ON DATABASE nova_services FROM PUBLIC;
REVOKE ALL PRIVILEGES ON SCHEMA ventes FROM PUBLIC;
REVOKE CREATE ON SCHEMA public FROM PUBLIC;
REVOKE ALL PRIVILEGES ON ALL TABLES IN SCHEMA ventes FROM PUBLIC;

GRANT CONNECT ON DATABASE nova_services TO nova_lecture, nova_application;
GRANT USAGE ON SCHEMA ventes TO nova_lecture, nova_application;

GRANT SELECT ON TABLE ventes.clients, ventes.produits, ventes.commandes, ventes.lignes_commande TO nova_lecture, nova_application;
GRANT INSERT ON TABLE ventes.clients, ventes.commandes, ventes.lignes_commande TO nova_application;
GRANT UPDATE (stock) ON TABLE ventes.produits TO nova_application;
GRANT UPDATE (statut) ON TABLE ventes.commandes TO nova_application;
