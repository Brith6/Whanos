# Guide d'utilisation

Ce document explique comment lancer la documentation localement et fournit des repères rapides pour contribuer.

## Lancer la documentation en local

1. Installer les dépendances :

```bash
# depuis la racine du repo
npm install
```

2. Lancer le serveur de docs (mode développement) :

```bash
npm run docs:dev
```

3. Ouvrir `http://localhost:5173` (ou l'adresse indiquée par VitePress).

## Construire un site statique

```bash
npm run docs:build
# puis pour prévisualiser
npm run docs:serve
```

## Contribuer

- Ajoutez ou modifiez les fichiers `.md` dans `docs/`.
- Mettez à jour la configuration dans `docs/.vitepress/config.js` si besoin.
- Ouvrez une PR en expliquant les changements.

## Fichiers importants

- `ansible/` : playbooks, rôles et inventory.
- `whanos_tests/` : applications d'exemple (voir la page `Exemples`).
- `images/` : Dockerfiles de base pour langages.
