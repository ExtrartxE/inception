# User Documentation

## Services provided

The stack runs a WordPress website made of three services, each in its own Docker container:

- **NGINX**: the only entry point. It serves the website over HTTPS (port 443, TLS 1.2 / 1.3 only).
- **WordPress + PHP-FPM**: generates the pages of the website.
- **MariaDB**: the database where WordPress stores its content and users.

## Start and stop the project

All commands are run from the root of the project.

- Start (build and launch everything): `make`
- Stop the containers (data is kept): `make down`
- Restart everything: `make re`
- Stop and remove containers, images and volumes: `make clean`
- Full reset, including the stored data: `make fclean` (this deletes the website content)

## Access the website and the administration panel

1. Add this line to the hosts file of the machine you browse from: `127.0.0.1 paboute.42.fr`
2. Open `https://paboute.42.fr` in a browser.
3. The certificate is self-signed, so the browser shows a warning. Accept it to continue.
4. The administration panel is at `https://paboute.42.fr/wp-admin`.

There are two WordPress users: an administrator and a regular author. Their logins are stored in `srcs/.env` (variables `WP_ADMIN_USER` and `WP_USER`).

## Locate and manage credentials

- Passwords are stored as Docker secrets in the `secrets/` folder, and other settings (logins, domain) in `srcs/.env`. Both are not versioned in Git.
- Password files: `secrets/db_password.txt`, `secrets/db_root_password.txt`, `secrets/wp_admin_password.txt`, `secrets/wp_user_password.txt`. Logins are in `srcs/.env` (`MDB_USER`, `WP_ADMIN_USER`, `WP_USER`).
- Changing a password file only applies to a fresh installation. To apply it, run `make fclean` then `make`.
- Never commit this file or share it.

## Check that the services are running

- List the containers: `docker ps`. The three containers `nginx`, `wordpress` and `mariadb` must have the status `Up`.
- Check the logs of a service: `docker logs nginx`, `docker logs wordpress` or `docker logs mariadb`.
- Check the website: `curl -k https://paboute.42.fr` must return the HTML of the site.
- Containers restart automatically if they crash.

---

# Documentation utilisateur (version francaise)

## Services fournis

La stack fait tourner un site WordPress compose de trois services, chacun dans son propre container Docker :

- **NGINX** : la seule porte d entree. Il sert le site en HTTPS (port 443, TLS 1.2 / 1.3 uniquement).
- **WordPress + PHP-FPM** : il fabrique les pages du site.
- **MariaDB** : la base de donnees ou WordPress range son contenu et ses utilisateurs.

## Demarrer et arreter le projet

Toutes les commandes se lancent depuis la racine du projet.

- Demarrer (construit et lance tout) : `make`
- Arreter les containers (les donnees restent) : `make down`
- Tout relancer : `make re`
- Arreter et supprimer containers, images et volumes : `make clean`
- Remise a zero complete, donnees comprises : `make fclean` (le contenu du site est efface)

## Acceder au site et a l administration

1. Ajouter `127.0.0.1 paboute.42.fr` au fichier hosts de la machine depuis laquelle on navigue.
2. Ouvrir `https://paboute.42.fr` dans un navigateur.
3. Le certificat est auto-signe, donc le navigateur affiche un avertissement : l accepter pour continuer.
4. L administration est sur `https://paboute.42.fr/wp-admin`.

Il y a deux utilisateurs WordPress : un administrateur et un auteur. Leurs identifiants sont dans `srcs/.env` (variables `WP_ADMIN_USER` et `WP_USER`).

## Trouver et gerer les identifiants

- Les mots de passe sont des secrets Docker dans le dossier `secrets/`, et les autres reglages (logins, domaine) dans `srcs/.env`. Ni l un ni l autre ne sont versionnes dans Git.
- Fichiers de mots de passe : `secrets/db_password.txt`, `secrets/db_root_password.txt`, `secrets/wp_admin_password.txt`, `secrets/wp_user_password.txt`. Les logins sont dans `srcs/.env` (`MDB_USER`, `WP_ADMIN_USER`, `WP_USER`).
- Changer un fichier de mot de passe ne s applique qu a une nouvelle installation : il faut faire `make fclean` puis `make`.
- Ne jamais envoyer ce fichier sur Git ni le partager.

## Verifier que les services fonctionnent

- `docker ps` : les trois containers `nginx`, `wordpress` et `mariadb` doivent etre `Up`.
- `docker logs nginx`, `docker logs wordpress` ou `docker logs mariadb` affichent les logs de chaque service.
- `curl -k https://paboute.42.fr` doit renvoyer le HTML du site.
- Les containers redemarrent automatiquement en cas de plantage.
