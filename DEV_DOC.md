# Developer Documentation

## Set up the environment from scratch

Prerequisites:
- A Debian 12 virtual machine
- Docker and Docker Compose
- `make` and `git`

Configuration:
1. Add this line to `/etc/hosts`: `127.0.0.1 paboute.42.fr`
2. Create the data folders: `/home/paboute/data/mysql` and `/home/paboute/data/wordpress` (the Makefile also creates them if they are missing).
3. Create the file `srcs/.env`. It is not versioned in Git and must define:
   - `DOMAIN_NAME`
   - `MDB_DATABASE`, `MDB_USER`
   - `WP_ADMIN_USER`, `WP_ADMIN_EMAIL`
   - `WP_USER`, `WP_USER_EMAIL`
4. The administrator login must not contain "admin" or "administrator".

Secrets: passwords are Docker secrets. Create the folder `secrets/` with four files, one password each: `db_password.txt`, `db_root_password.txt`, `wp_admin_password.txt`, `wp_user_password.txt`. They are mounted in `/run/secrets/` and read by the init scripts. `srcs/.env` and `secrets/` are in `.gitignore`, so no credential is ever committed.

## Build and launch the project

- `make` builds the three images from their Dockerfiles and starts the containers in the background.
- The Makefile calls `docker compose -f srcs/docker-compose.yml`.
- Project layout:
  - `Makefile` at the root
  - `srcs/docker-compose.yml` and `srcs/.env`
  - `srcs/requirements/nginx`, `srcs/requirements/wordpress`, `srcs/requirements/mariadb`: one Dockerfile per service, with its configuration files and scripts

## Manage containers and volumes

- `make down`: stop and remove the containers (data is kept)
- `make re`: restart everything
- `make clean`: remove containers, images and volumes
- `make fclean`: also erase the stored data
- `docker ps`: list running containers
- `docker logs <name>`: show the logs of `nginx`, `wordpress` or `mariadb`
- `docker exec -it <name> bash`: open a shell in a container
- `docker volume ls` and `docker network ls`: list volumes and networks

## Data storage and persistence

- Two Docker named volumes are used: `db_data` (MariaDB database) and `wp_data` (WordPress files).
- They are configured so that their data is stored on the host in `/home/paboute/data/mysql` and `/home/paboute/data/wordpress`.
- Data survives `make down` and `make re`, and is only erased by `make fclean`.
- The WordPress site and its users are created only once, at the first start, by the scripts `mdb_init.sh` and `wp_init.sh`. On later starts, the existing data is reused.

---

# Documentation developpeur (version francaise)

## Mettre en place l environnement depuis zero

Prerequis :
- Une machine virtuelle Debian 12
- Docker et Docker Compose
- `make` et `git`

Configuration :
1. Ajouter `127.0.0.1 paboute.42.fr` dans `/etc/hosts`.
2. Creer les dossiers de donnees : `/home/paboute/data/mysql` et `/home/paboute/data/wordpress` (le Makefile les recree aussi s ils manquent).
3. Creer le fichier `srcs/.env`, qui n est pas versionne dans Git. Il doit definir :
   - `DOMAIN_NAME`
   - `MDB_DATABASE`, `MDB_USER`
   - `WP_ADMIN_USER`, `WP_ADMIN_EMAIL`
   - `WP_USER`, `WP_USER_EMAIL`
4. Le login de l administrateur ne doit pas contenir "admin" ni "administrator".

Secrets : les mots de passe sont des secrets Docker. Creer le dossier `secrets/` avec quatre fichiers, un mot de passe chacun : `db_password.txt`, `db_root_password.txt`, `wp_admin_password.txt`, `wp_user_password.txt`. Ils sont montes dans `/run/secrets/` et lus par les scripts d initialisation. `srcs/.env` et `secrets/` sont dans le `.gitignore`, donc aucun identifiant n est jamais envoye sur Git.

## Construire et lancer le projet

- `make` construit les trois images a partir des Dockerfiles et lance les containers en arriere-plan.
- Le Makefile appelle `docker compose -f srcs/docker-compose.yml`.
- Organisation du projet :
  - `Makefile` a la racine
  - `srcs/docker-compose.yml` et `srcs/.env`
  - `srcs/requirements/nginx`, `srcs/requirements/wordpress`, `srcs/requirements/mariadb` : un Dockerfile par service, avec ses fichiers de configuration et ses scripts

## Gerer les containers et les volumes

- `make down` : arrete et supprime les containers (les donnees restent)
- `make re` : relance tout
- `make clean` : supprime containers, images et volumes
- `make fclean` : efface aussi les donnees stockees
- `docker ps` : liste les containers qui tournent
- `docker logs <nom>` : affiche les logs de `nginx`, `wordpress` ou `mariadb`
- `docker exec -it <nom> bash` : ouvre un terminal dans un container
- `docker volume ls` et `docker network ls` : listent les volumes et les reseaux

## Stockage et persistance des donnees

- Deux volumes Docker nommes : `db_data` (base MariaDB) et `wp_data` (fichiers WordPress).
- Leurs donnees sont stockees sur la machine dans `/home/paboute/data/mysql` et `/home/paboute/data/wordpress`.
- Elles survivent a `make down` et a `make re`, et ne sont effacees que par `make fclean`.
- Le site WordPress et ses utilisateurs ne sont crees qu une seule fois, au premier demarrage, par les scripts `mdb_init.sh` et `wp_init.sh`. Aux demarrages suivants, les donnees existantes sont reutilisees.
