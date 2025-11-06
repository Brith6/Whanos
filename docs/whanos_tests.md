# Exemples : `whanos_tests`

Ce dossier contient plusieurs petites applications et leurs Dockerfiles pour tester le pipeline CI/CD.

- befunge_app
  - Chemin : `whanos_tests/befunge_app/`
  - Contenu notable : `app/main.bf`, `Dockerfile`
  - But : petit exemple ludique (Befunge) pour vérifier le build d'image.

- c_app
  - Chemin : `whanos_tests/c_app/`
  - Contenu notable : `main.c`, `Makefile`, `Dockerfile`
  - But : démonstration d'une application C compilée dans une image.

- java_app
  - Chemin : `whanos_tests/java_app/`
  - Contenu notable : `app/pom.xml`, `app/src/main/java/...`
  - But : exemple Maven/Java pour test de build et packaging Docker.

- js_app
  - Chemin : `whanos_tests/js_app/`
  - Contenu notable : `index.js`, `package.json`, `Dockerfile`
  - But : application Node.js simple pour tests d'intégration.

- python_app
  - Chemin : `whanos_tests/python_app/`
  - Contenu notable : `app/__main__.py`, `requirements.txt`, `Dockerfile`
  - But : exemple Python exécutable pour pipeline.

Chaque sous-dossier contient un `Dockerfile` prêt à être utilisé localement pour construire et tester les images.
