*This project has been created as part of the 42 curriculum by paboute.*

# Inception

## Description

Inception is a system administration project from the 42 curriculum. The goal is to build a small web infrastructure with Docker, inside a virtual machine. It is made of three services, each running in its own container built from a custom Dockerfile based on Debian 12 (Bookworm):

- NGINX: the only entry point, listening on port 443 with TLS 1.2 and 1.3 only.
- WordPress + PHP-FPM: the website, without any web server inside the container.
- MariaDB: the database used by WordPress.

The containers talk to each other through a dedicated Docker network. Two named volumes keep the data: one for the database and one for the WordPress files. The website is available at https://paboute.42.fr

## Instructions

Prerequisites: a Debian 12 virtual machine with Docker, Docker Compose, make and git.

1. Add this line to /etc/hosts: 127.0.0.1 paboute.42.fr
2. Create the file srcs/.env (it is not versioned). The needed variables are listed in DEV_DOC.md.
3. Run: make

Main commands:

- make: build the images and start the containers
- make down: stop the containers
- make re: restart everything
- make clean: remove containers, images and volumes
- make fclean: full cleanup, including the stored data

Then open https://paboute.42.fr and accept the warning about the self-signed certificate. See USER_DOC.md for usage and DEV_DOC.md for development details.

## Resources

- Docker documentation: docs.docker.com
- Docker Compose documentation: docs.docker.com/compose
- NGINX documentation: nginx.org/en/docs
- MariaDB documentation: mariadb.com/kb
- WordPress and WP-CLI documentation: wordpress.org/documentation and wp-cli.org
- Debian releases: debian.org/releases

### Use of AI

AI (Claude) was used as a learning assistant: to explain Docker, NGINX, TLS, PHP-FPM and MariaDB concepts, to help debug errors (network, SSL, database authentication, port forwarding) and to help write the documentation. Every file was tested, and I can explain each part of the project.

## Project description

Docker is used to isolate each service in its own container. All Dockerfiles are written from scratch from debian:bookworm, and no ready-made image is pulled. The sources are in the srcs folder, with one sub-folder per service in srcs/requirements, and a Makefile at the root drives docker compose.

### Virtual Machines vs Docker

A virtual machine emulates a whole computer with its own kernel. It is heavy and slow to start but strongly isolated. A Docker container shares the kernel of the host and only packages an application with its dependencies. It is lighter and starts in seconds, but the isolation is weaker. Here, the VM is the safe environment and Docker runs the services inside it.

### Secrets vs Environment Variables

Environment variables are simple, but they can be read with docker inspect and may leak into logs or Git. Docker secrets are files mounted in /run/secrets inside the container, which is safer for passwords. In this project, passwords are Docker secrets (files in the secrets folder, mounted in /run/secrets), and only non-confidential values are in srcs/.env. Both are excluded from Git by .gitignore.

### Docker Network vs Host Network

With the host network, a container uses the network of the host directly, with no isolation. With a Docker bridge network, containers have a private network and reach each other by service name, for example wordpress:9000, and only published ports are visible from outside. This project uses a dedicated bridge network, and only NGINX publishes a port (443).

### Docker Volumes vs Bind Mounts

A bind mount links a precise folder of the host to a folder of the container. A named volume is created and managed by Docker, which makes it more portable. This project uses named volumes configured to store their data in /home/paboute/data on the host, as required by the subject. The data survives the removal of the containers.
