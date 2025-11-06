# Structure du dépôt

Voici les dossiers et fichiers principaux du projet avec une courte description.

- `ansible/` : playbooks, rôles et `inventory.ini` pour déployer Jenkins, Registry et K3s.
- `images/` : Dockerfiles de base pour `c`, `java`, `javascript`, `python`, `befunge` etc.
- `include/` : fichiers additionnels inclus dans le build (ex: images pour Python 3.12).
- `scripts/` : scripts utilitaires (`detect_language.sh`, `parse_whanos_yml.sh`).
- `whanos_tests/` : petits projets exemples pour tester les images et pipelines :
  - `befunge_app/` — exemple Befunge (fichier `app/main.bf`).
  - `c_app/` — exemple C avec `main.c` et `Makefile`.
  - `java_app/` — projet Java Maven (`pom.xml`).
  - `js_app/` — application Node.js (`index.js`, `package.json`).
  - `python_app/` — application Python (`app/__main__.py`, `requirements.txt`).
- `Readme.md` : documentation principale du projet (guide de déploiement Ansible + architecture).

Pour plus de détails, consultez les fichiers dans chaque dossier.
