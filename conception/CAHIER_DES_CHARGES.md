<div align="center">

# CAHIER DES CHARGES
## Projet : IT Asset & Service Hub (ITASH)

**Version :** 1.0
**Date :** 15 Août 2026
**Auteur :** Hugo Testas (Candidat Ingénieur Fullstack)
**Destinataire :** Département IT & Customer Care

---
</div>

<br><br>

## Historique des révisions

| Version | Date | Auteur | Description des modifications |
|---------|------|--------|-------------------------------|
| 1.0 | 15/08/2026 | H. Testas | Création initiale du document |

<br>

## Sommaire

1. [Contexte et Objectifs](#1-contexte-et-objectifs)
2. [Périmètre du projet](#2-périmètre-du-projet)
3. [Besoins Fonctionnels (Cas d'utilisation)](#3-besoins-fonctionnels-cas-dutilisation)
4. [Besoins Non Fonctionnels (Techniques)](#4-besoins-non-fonctionnels-techniques)
5. [Contraintes et Sécurité](#5-contraintes-et-sécurité)
6. [Livrables](#6-livrables)

---

## 1. Contexte et Objectifs

### 1.1 Contexte
Dans le cadre de la transformation numérique du département, la gestion traditionnelle des actifs informatiques doit évoluer vers une approche "Produits et Services orientés client". Actuellement, les processus de demande et de suivi manquent d'outils centralisés pour automatiser la livraison, fournir des données d'utilisation précises et récolter les retours clients.

### 1.2 Objectifs
Créer **ITASH**, une plateforme de bout en bout permettant :
- Aux employés de commander du matériel ou des accès logiciels via un catalogue ergonomique.
- Aux producteurs/administrateurs de gérer l'inventaire, d'approuver les requêtes et d'obtenir des statistiques d'utilisation.
- De désengorger l'équipe Customer Care en offrant un suivi transparent des problèmes et des demandes.

## 2. Périmètre du projet

Le projet se concentre sur le développement d'un Minimum Viable Product (MVP) incluant une interface web (Frontend) et une API (Backend). 
**Sont exclus du périmètre de ce MVP :** L'intégration avec des fournisseurs externes de matériel (achats réels) et le déploiement physique du matériel.

## 3. Besoins Fonctionnels (Cas d'utilisation)

### 3.1 Acteurs
- **Utilisateur (Employé) :** Souhaite commander un équipement ou demander un accès.
- **Administrateur (IT Support / Manager) :** Gère le catalogue, valide les demandes et suit l'état du parc.

### 3.2 Cas d'utilisation (Uses Cases) détaillés

**UC-01 : Authentification et Gestion de profil**
- L'utilisateur doit pouvoir se connecter avec un email et mot de passe.
- Le système doit gérer les rôles (Utilisateur classique vs Administrateur).

**UC-02 : Consultation du catalogue**
- L'utilisateur peut parcourir la liste des produits/services actifs.
- Il peut rechercher, filtrer par catégorie (ex: Hardware, Software, Cloud).

**UC-03 : Soumission d'une demande**
- L'utilisateur sélectionne un produit et fait une demande justifiée.
- L'utilisateur reçoit une confirmation et peut voir l'état de sa demande (En attente).

**UC-04 : Gestion du catalogue (Admin)**
- L'administrateur peut créer (Create), lire (Read), mettre à jour (Update) et supprimer/désactiver (Delete) des produits.

**UC-05 : Traitement des demandes (Admin)**
- L'administrateur visualise toutes les demandes.
- Il peut les approuver ou les rejeter (avec motif).
- *Action métier complexe* : Lors d'une approbation, un événement de "préparation" doit être émis pour notifier d'autres systèmes (simulé via messagerie).

## 4. Besoins Non Fonctionnels (Techniques)

Afin de garantir la robustesse, l'évolutivité et la maintenabilité du code, les choix techniques suivants sont imposés (en adéquation avec les standards de l'entreprise) :

### 4.1 Architecture Backend
- **Langage :** Golang
- **Architecture :** Hexagonale (Clean Architecture) permettant l'isolation de la logique métier.
- **API :** RESTful bien conçue (utilisation de `Gin`).
- **Base de données relationnelle :** PostgreSQL (interfacée avec `Gorm`).
- **Base de données NoSQL / Cache :** Redis (pour la gestion des sessions ou la mise en cache du catalogue).
- **Système de messagerie (Event-Driven) :** Kafka (pour gérer les événements asynchrones, ex: `request_approved`).

### 4.2 Architecture Frontend
- **Langages :** TypeScript, JavaScript, HTML/CSS moderne.
- **Framework :** React.
- **UI/UX :** Design system basé sur des composants réutilisables, en utilisant **Shadcn UI** et **Tailwind CSS**. 
- Les interfaces devront être élégantes et responsive.

### 4.3 Outillage et Workflow
- **Gestion de version :** Git (Workflow basé sur les Feature Branches : `feature/nom-fonctionnalite`).
- **Méthodologie :** Agile (développement itératif).

## 5. Contraintes et Sécurité

- **Authentification :** Mise en œuvre de mécanismes modernes (JWT - JSON Web Tokens) pour sécuriser l'API REST.
- **Performance :** Le catalogue produit doit répondre en moins de 100ms (utilisation de Redis recommandée).
- **Fiabilité :** Le backend doit être tolérant aux pannes (gestion propre des erreurs en Go).

## 6. Livrables

1. Dépôt Git contenant le code source complet (Frontend + Backend).
2. Schémas d'architecture et SQL (inclus dans la documentation).
3. Script ou configuration `docker-compose` pour lancer l'environnement complet (Postgres, Redis, Kafka, Go, React) en local.
