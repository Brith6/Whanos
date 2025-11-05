# Whanos : Déploiement d'une Plateforme CI/CD sur Azure avec Ansible

Ce dépôt contient l'ensemble des scripts et de la configuration nécessaires pour automatiser le déploiement d'une infrastructure d'intégration et de déploiement continus (CI/CD) sur Microsoft Azure. Le projet utilise Ansible pour orchestrer la configuration de machines virtuelles hébergeant Jenkins, un registre Docker privé, et un cluster Kubernetes (K3s).

![Ansible](https://img.shields.io/badge/Ansible-3B3B3B?style=for-the-badge&logo=ansible&logoColor=white)
![Azure](https://img.shields.io/badge/Microsoft_Azure-0078D4?style=for-the-badge&logo=microsoft-azure&logoColor=white)
![Docker](https://img.shields.io/badge/Docker-2496ED?style=for-the-badge&logo=docker&logoColor=white)
![Jenkins](https://img.shields.io/badge/Jenkins-D24939?style=for-the-badge&logo=jenkins&logoColor=white)
![Kubernetes](https://img.shields.io/badge/Kubernetes-326CE5?style=for-the-badge&logo=kubernetes&logoColor=white)
![Ubuntu](https://img.shields.io/badge/Ubuntu-E95420?style=for-the-badge&logo=ubuntu&logoColor=white)

---

## Table des Matières

1.  [Objectif du Projet](#-objectif-du-projet)
2.  [Architecture de l'Infrastructure](#️-architecture-de-linfrastructure)
3.  [Guide de Déploiement Complet](#-guide-de-déploiement-complet)
    -   [Prérequis](#prérequis)
    -   [Étape 1 : Création Manuelle de l'Infrastructure sur Azure](#étape-1--création-manuelle-de-linfrastructure-sur-azure)
    -   [Étape 2 : Configuration Manuelle des Prérequis Serveurs](#étape-2--configuration-manuelle-des-prérequis-serveurs)
    -   [Étape 3 : Configuration d'Ansible](#étape-3--configuration-dansible)
    -   [Étape 4 : Lancement de l'Automatisation](#étape-4--lancement-de-lautomatisation)
4.  [Répartition des Tâches : Personne A vs. Personne B](#-répartition-des-tâches--personne-a-vs-personne-b)
    -   [Mission de la Personne A : L'Architecte de l'Infrastructure](#-mission-de-la-personne-a--larchitecte-de-linfrastructure)
    -   [Mission de la Personne B : Le Développeur CI/CD](#-mission-de-la-personne-b--le-développeur-cicd)
5.  [Guide d'Utilisation des Services](#️-guide-dutilisation-des-services)
    -   [Jenkins](#jenkins)
    -   [Docker Registry](#docker-registry)
    -   [Kubernetes (K3s)](#kubernetes-k3s)
6.  [Choix Techniques et Retours d'Expérience](#-choix-techniques-et-retours-dexpérience)

---

## Objectif du Projet

L'objectif principal est de créer une chaîne CI/CD entièrement fonctionnelle, en séparant clairement les responsabilités entre l'infrastructure et l'application. Le processus doit permettre à un développeur de voir ses modifications de code automatiquement testées, packagées dans une image Docker, et déployées sur un cluster Kubernetes.

---

## Architecture de l'Infrastructure

L'architecture a été conçue pour être modulaire, stable et sécurisée, en isolant chaque service majeur sur sa propre machine virtuelle.

| Rôle | Machine Virtuelle | Adresse IP Publique | Taille | Région | Description |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **CI/CD** | `whanos-jenkins` | `20.199.43.189` | Standard_B2s | West Europe | Orchestre les builds, les tests et la création d'images. |
| **Registre** | `whanos-registry` | `20.74.82.130` | Standard_B1s | France Central | Stocke les images Docker de manière privée. |
| **Orchestration** | `whanos-k3s-master` | `4.233.91.217` | Standard_B2s | West Europe | Exécute les applications conteneurisées. |


---

## Guide de Déploiement Complet

### Prérequis

-   Un compte Microsoft Azure avec une souscription valide (le projet a été validé avec `Azure for Students`).
-   [Ansible](https://docs.ansible.com/ansible/latest/installation_guide/intro_installation.html) `v2.10+` installé localement.
-   [Microsoft Azure CLI] https://learn.microsoft.com/en-us/cli/azure/install-azure-clii pour l'authentification.
-   [kubectl](https://kubernetes.io/docs/tasks/tools/install-kubectl-linux/) installé localement.

### Étape 1 : Création Manuelle de l'Infrastructure sur Azure

En raison des limitations de quota de l'abonnement `Azure for Students` et des problèmes de capacité de la région `France Central`, les machines virtuelles doivent être créées manuellement.

1.  **Créer 3 Machines Virtuelles** avec les spécifications du tableau d'architecture.
    -   **Important :** Utiliser `Ubuntu Server 22.04 LTS` comme image et `azureuser` comme nom d'administrateur. L'authentification doit se faire par **Clé SSH**.
    -   **Conseil :** Utiliser la région `West Europe` a prouvé être plus stable et moins restrictif.

2.  **Télécharger les clés privées (`.pem`)** pour chaque machine lors de leur création.

### Étape 2 : Configuration Manuelle des Prérequis Serveurs

Cette étape est **cruciale** pour permettre à Ansible de fonctionner sans erreur. Elle doit être faite sur **chacune des 3 machines**.

1.  **Configuration du Pare-feu (Networking) :**
    -   **Règles Entrantes (`Inbound`):**
        -   `whanos-jenkins`: Autoriser le port **`8080`** (TCP).
        -   `whanos-registry`: Autoriser le port **`5000`** (TCP).
        -   `whanos-k3s-master`: Autoriser le port **`6443`** (TCP).
        -   *Note : Le port `22` (SSH) doit déjà être ouvert.*
    -   **Règles Sortantes (`Outbound`):**
        -   Sur les **3 machines**, ajouter une règle avec une priorité basse (ex: `400`) pour autoriser tout le trafic sortant vers le `Service Tag: Internet`.

2.  **Permissions `sudo` :**
    -   Se connecter en SSH à chaque machine et exécuter :
      ```bash
      echo 'azureuser ALL=(ALL) NOPASSWD:ALL' | sudo tee /etc/sudoers.d/99-ansible
      ```

### Étape 3 : Configuration d'Ansible

1.  **Préparer les clés SSH :**
    -   Placer les 3 fichiers `.pem` dans `~/.ssh/`.
    -   Appliquer les permissions strictes : `chmod 400 ~/.ssh/*.pem`.

2.  **Mettre à jour l'inventaire (`inventory.ini`) :**
    -   Remplir le fichier avec les adresses IP publiques et les chemins des clés correspondants pour chaque serveur.

### Étape 4 : Lancement de l'Automatisation

Une fois les machines prêtes, lancer le playbook principal depuis la racine du projet :
```bash
ansible-playbook main.yml
```
Le playbook s'occupe de tout le reste.

---

## Répartition des Tâches : Personne A vs. Personne B

### Mission de la Personne A : L'Architecte de l'Infrastructure

**Objectif :** Fournir une plateforme CI/CD stable, fonctionnelle et documentée.

**Checklist des Tâches :**
-   [x] **Définir l'architecture** cible (3 serveurs, rôles, tailles, régions).
-   [x] **Créer et configurer manuellement l'infrastructure de base** sur Azure (VMs, Réseaux, Pare-feu, `sudo`). *Cette étape manuelle a été rendue nécessaire par les contraintes de l'environnement.*
-   [x] **Développer le playbook Ansible** pour automatiser l'installation et la configuration des services :
    -   Rôle `common_setup` : Installation de Docker, ajout de `azureuser` au groupe Docker.
    -   Rôle `registry` : Déploiement du conteneur Docker Registry.
    -   Rôle `jenkins` : Déploiement du conteneur Jenkins avec les volumes nécessaires pour l'accès à Docker et au code source.
    -   Rôle `k3s` : Installation de K3s avec l'option `--tls-san` pour la validité des certificats, et récupération du `kubeconfig`.
-   [x] **Valider le bon fonctionnement** de chaque service après l'exécution du playbook.
-   [x] **Rédiger la documentation** et fournir à la Personne B tous les accès et instructions nécessaires.

### Mission de la Personne B : Le Développeur CI/CD

**Objectif :** Utiliser la plateforme fournie pour automatiser le cycle de vie d'une application.

**Checklist des Tâches :**
-   [ ] **Configurer Jenkins** via son interface web (mot de passe initial, plugins, création du compte `Admin`).
-   [ ] **Créer un Job de type Pipeline** dans Jenkins, lié au dépôt Git de l'application.
-   [ ] **Écrire un `Jenkinsfile`** qui automatise les étapes suivantes :
    1.  `Checkout` : Cloner le code.
    2.  `Test` : Lancer les tests unitaires.
    3.  `Build` : Construire l'image Docker de l'application.
    4.  `Push` : Pousser l'image vers le `whanos-registry`.
    5.  `Deploy` : Appliquer les manifestes Kubernetes pour déployer la nouvelle version sur `whanos-k3s-master`.
-   [ ] **Écrire les manifestes Kubernetes** (`deployment.yaml`, `service.yaml`, etc.) pour l'application.

---

## Guide d'Utilisation des Services

### Jenkins
-   **URL :** `http://20.199.43.189:8080`
-   **Mot de passe initial :** Se connecter en SSH à `whanos-jenkins` et exécuter `sudo docker logs jenkins`.

### Docker Registry
-   **URL (pour les commandes `docker`) :** `20.74.82.130:5000`
-   **Accès :** Le serveur Jenkins est déjà pré-configuré par Ansible pour faire confiance à ce registre.

### Kubernetes (K3s)
-   **Fichier de configuration :** Un fichier `kubeconfig` est généré à la racine de ce projet.
-   **Commande de test :**
  ```bash
  kubectl --kubeconfig ./kubeconfig get nodes
  ```

---

## Choix Techniques et Retours d'Expérience

-   **Azure `France Central` vs. `West Europe` :** De nombreux blocages (quota, capacité, performances disque) ont été rencontrés dans la région `France Central` avec l'abonnement `Azure for Students`. La migration de certaines ressources vers `West Europe` a prouvé être une solution efficace pour garantir la stabilité et la disponibilité des ressources.
-   **Taille des VM :** La taille `Standard_B1s` (1 vCPU, 1 Gio RAM) s'est avérée insuffisante pour Jenkins, causant des crashs dus à un manque de mémoire. Le passage en `Standard_B2s` (2 vCPU, 4 Gio RAM) a résolu ces problèmes de stabilité.
-   **Docker dans Docker :** L'accès de Jenkins au moteur Docker de l'hôte a été réalisé en montant les volumes `/var/run/docker.sock` et `/usr/bin/docker`, et en ajoutant l'utilisateur de l'hôte au groupe `docker` pour gérer les permissions, ce qui est une méthode plus stable que de modifier l'utilisateur du conteneur.
-   **Idempotence d'Ansible :** L'utilisation d'Ansible a permis de relancer le déploiement de manière sûre et répétée après chaque étape de diagnostic, sans affecter les composants déjà fonctionnels.