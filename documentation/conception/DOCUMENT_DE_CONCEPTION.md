<div align="center">

# DOCUMENT DE CONCEPTION
## Projet : IT Asset & Service Hub (ITASH)

</div>

<br>

Ce document regroupe les différents schémas techniques modélisant l'application ITASH. Il sert de référence pour le développement Frontend et Backend.

---

## 1. Diagramme des Cas d'Utilisation (UML Use Cases)

Ce diagramme illustre les interactions possibles entre les acteurs (les utilisateurs du système) et l'application ITASH.

```mermaid
flowchart LR
    %% Définition des Acteurs
    User([Employé / Utilisateur])
    Admin([Administrateur IT])
    
    %% Système
    subgraph ITASH [Système : IT Asset & Service Hub]
        UC1(S'authentifier)
        UC2(Consulter le catalogue de produits)
        UC3(Soumettre une demande d'accès/matériel)
        UC4(Suivre l'état de ses demandes)
        UC5(Gérer le catalogue : CRUD)
        UC6(Traiter les demandes : Approuver/Rejeter)
        UC7(Consulter les statistiques d'utilisation)
    end
    
    %% Relations Employé
    User --> UC1
    User --> UC2
    User --> UC3
    User --> UC4
    
    %% Relations Administrateur
    Admin --> UC1
    Admin --> UC2
    Admin --> UC5
    Admin --> UC6
    Admin --> UC7
```

---

## 2. Schéma de la Base de Données (DB Schema)

Le schéma relationnel suivant (Entity-Relationship) représente la structure de notre base de données **PostgreSQL**.

```mermaid
erDiagram
    USERS {
        uuid id PK
        string first_name
        string last_name
        string email
        string password_hash
        string role "USER ou ADMIN"
        datetime created_at
        datetime updated_at
    }
    
    PRODUCTS {
        uuid id PK
        uuid author_id FK
        string name
        text description
        string category "Hardware, Software, Cloud"
        int stock_quantity
        boolean is_active
        datetime created_at
        datetime updated_at
    }
    
    REQUESTS {
        uuid id PK
        uuid user_id FK
        uuid product_id FK
        string status "PENDING, APPROVED, REJECTED, DELIVERED"
        text justification
        text admin_comment
        datetime created_at
        datetime updated_at
    }
    
    %% Relations
    USERS ||--o{ REQUESTS : "crée"
    PRODUCTS ||--o{ REQUESTS : "est inclus dans"
    USERS ||--o{ PRODUCTS : "crée"
```

---

## 3. Schémas d'Architecture

### 3.1 Architecture Système Globale

Ce schéma montre comment les différentes briques technologiques (imposées par l'offre d'emploi) communiquent entre elles.

```mermaid
flowchart TD
    Client[Frontend Web\nReact / TypeScript / Shadcn UI]
    
    subgraph Infrastructure Backend
        API[API REST Principale\nGolang / Gin]
        DB[(Base de données relationnelle\nPostgreSQL)]
        Cache[(Cache & Sessions\nRedis)]
        Broker{Message Broker\nKafka}
        Worker[Worker de Notifications\nGolang]
    end
    
    Client -- "Requêtes HTTP / REST\n(Auth via JWT)" --> API
    API -- "Lecture / Écriture\n(via GORM)" --> DB
    API -- "Mise en cache du catalogue\nSessions Utilisateurs" --> Cache
    
    %% Asynchronisme
    API -- "Publie événement\nex: request_approved" --> Broker
    Broker -- "Consomme événement" --> Worker
    Worker -- "Envoie Email/Slack" --> User([Utilisateur Final])
```

### 3.2 Architecture Hexagonale (Code Backend Golang)

Ce schéma détaille l'organisation interne du code de notre API Go, respectant la **Clean Architecture** (Architecture Hexagonale). L'objectif est d'isoler la logique métier des détails d'infrastructure.

```mermaid
flowchart LR
    subgraph Côté Gauche : Ports Primaires (Driving)
        HTTP[Handlers HTTP Gin\nControllers]
    end
    
    subgraph Centre : Cœur Métier (Domain)
        Services[Services Métier\nex: RequestService]
        Entities[Entités du Domaine\nex: Request, Product]
        Interfaces[Interfaces des Repositories]
    end
    
    subgraph Côté Droit : Ports Secondaires (Driven)
        PostgresRepo[PostgreSQL Repository\nImplémentation GORM]
        RedisRepo[Redis Repository]
        KafkaPub[Kafka Publisher]
    end
    
    %% Flux de dépendance (vers l'intérieur)
    HTTP -->|Appelle| Services
    Services -->|Manipule| Entities
    Services -->|Utilise| Interfaces
    
    %% Inversion de dépendance
    PostgresRepo -.->|Implémente| Interfaces
    RedisRepo -.->|Implémente| Interfaces
    KafkaPub -.->|Implémente| Interfaces
```
