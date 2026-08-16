<div align="center">
  <h1>ITASH (IT Asset & Service Hub)</h1>
  <p>Plateforme orientée client pour la gestion et la commande d'actifs informatiques.</p>
</div>

---

## 1. Qu'est-ce que ITASH ?

**ITASH** est une application Fullstack permettant de transformer la gestion traditionnelle des équipements informatiques. 
Elle offre :
- Aux **employés** : Un catalogue en ligne pour faire des demandes d'accès logiciels ou d'équipements matériels.
- Aux **administrateurs IT** : Un tableau de bord pour gérer le catalogue, valider les requêtes et suivre l'inventaire.

### Stack Technique
- **Backend :** Golang (Gin, Gorm) structuré en Architecture Hexagonale (Clean Architecture).
- **Frontend :** React, TypeScript, Tailwind CSS, Shadcn UI.
- **Infrastructure :** PostgreSQL (Base de données relationnelle), Redis (Cache et Sessions), Kafka (Broker pour l'asynchronisme), Docker (Conteneurisation).

---

## 2. Comment récupérer le projet ?

### Prérequis
- [Git](https://git-scm.com/)
- [Docker](https://www.docker.com/) & Docker Compose
- [Go](https://golang.org/) (Version 1.21+)
- [Node.js](https://nodejs.org/) (Version 18+)

### Installation locale

1. **Cloner le dépôt :**
   ```bash
   git clone https://github.com/kingcrud12/ITASH.git
   cd ITASH
   ```

2. **Lancer l'infrastructure (Base de données, Cache, Broker) :**
   ```bash
   cd api
   docker-compose up -d
   ```
   *Note : Le script SQL d'initialisation (dans `api/base_de_donnees/init.sql`) s'exécute automatiquement lors du premier lancement du conteneur PostgreSQL.*

3. *(Le backend Go et le frontend React sont en cours de construction. Leurs instructions de lancement seront ajoutées ici prochainement).*

---

## 3. Comment y contribuer ?

Nous travaillons en méthodologie Agile et utilisons Git Flow (ou Feature Branch Workflow). Afin de garder un historique propre, merci de respecter les conventions suivantes.

### Conventions de branches
Le nom de vos branches doit indiquer le type de modification :
- `feature/nom-de-la-fonctionnalite` : Pour l'ajout d'une nouvelle fonctionnalité.
- `fix/nom-du-bug` : Pour la résolution d'un bug.
- `docs/mise-a-jour-readme` : Pour les modifications de la documentation.
- `refactor/nom-du-composant` : Pour l'optimisation ou la restructuration du code existant.

### Conventions de Commits
Veuillez utiliser les **Conventional Commits** pour vos messages :
- `feat: ajouter la page de connexion` (Nouvelle fonctionnalité)
- `fix: corriger l'erreur de connexion à la DB` (Correction de bug)
- `docs: mettre à jour le README` (Documentation)
- `chore: mettre à jour les dépendances` (Tâches de maintenance)
- `style: formater le code Go` (Mise en forme)

### Processus de Pull Request (PR)
1. Créez votre branche depuis `main`.
2. Développez et commitez vos changements.
3. Poussez votre branche (`git push origin feature/votre-fonctionnalite`).
4. Ouvrez une PR sur GitHub et demandez une relecture avant la fusion.
