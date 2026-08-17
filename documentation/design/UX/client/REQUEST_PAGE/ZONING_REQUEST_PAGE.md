# Wireframe UX : Page de Demande (Request Page)

*Objectif de cette page :* Permettre à l'employé de sélectionner un ou plusieurs équipements et de justifier sa demande pour la soumettre à validation.

Ce "Zoning" applique une architecture en deux colonnes pour garder les informations importantes toujours visibles à l'écran.

---

```text
+-----------------------------------------------------------------------------------+
|                                                                                   |
|  [Logo ITASH]             [ 🔍 Rechercher...               ]      [ 🔔 ] [ Profil ]|
|                                                                                   |
+-----------------------------------------------------------------------------------+
|  ⬅️ Retour au catalogue                                                           |
|                                                                                   |
|  📝 NOUVELLE DEMANDE D'ÉQUIPEMENT                                                 |
|                                                                                   |
|  +---------------------------------------+  +----------------------------------+  |
|  | ÉTAPE 1 : SÉLECTION DU PRODUIT        |  | 🛒 RÉCAPITULATIF (VOTRE PANIER)  |  |
|  |                                       |  |                                  |  |
|  | [ 🔍 Chercher un produit (ex: Souris)]|  | Vous avez sélectionné :          |  |
|  |                                       |  |                                  |  |
|  | Suggestions :                         |  |  +----------------------------+  |  |
|  | +----------------------------------+  |  |  | Écran Dell 27"      [ 🗑️ ] |  |  |
|  | | [Image] Écran Dell 27"  [Ajouter]|  |  |  +----------------------------+  |  |
|  | +----------------------------------+  |  |  +----------------------------+  |  |
|  | +----------------------------------+  |  |  | Souris MX Master    [ 🗑️ ] |  |  |
|  | | [Image] Souris MX Master[Ajouter]|  |  |  +----------------------------+  |  |
|  | +----------------------------------+  |  |                                  |  |
|  |                                       |  +----------------------------------+  |
|  +---------------------------------------+                                        |
|                                                                                   |
|  +---------------------------------------+                                        |
|  | ÉTAPE 2 : DÉTAILS ET JUSTIFICATION    |                                        |
|  |                                       |                                        |
|  | Priorité de la demande :              |                                        |
|  | [ ▼ Normale (SLA : 3 à 5 jours)    ]  |                                        |
|  |                                       |                                        |
|  | Motif / Justification (Obligatoire) : |                                        |
|  | Expliquez pourquoi vous avez besoin de|                                        |
|  | cet équipement pour votre travail...  |                                        |
|  | +----------------------------------+  |                                        |
|  | | Je suis nouveau dans le projet X |  |                                        |
|  | | et j'ai besoin d'un double écran.|  |                                        |
|  | +----------------------------------+  |                                        |
|  |                                       |                                        |
|  |        [ ENVOYER LA DEMANDE POUR VALIDATION MANAGER ]                          |
|  +---------------------------------------+                                        |
|                                                                                   |
+-----------------------------------------------------------------------------------+
```

---

## 🧠 Analyse UX :
1. **Layout en 2 colonnes :** Le résumé de la demande (le "panier") est dans la colonne de droite. S'il y a beaucoup de texte dans le formulaire à gauche, la colonne de droite restera "collée" (sticky) pour que l'utilisateur n'oublie jamais ce qu'il est en train de demander.
2. **Prévention des erreurs :** Le bouton d'envoi est tout en bas, de manière logique à la fin du flux de lecture, et indique clairement la prochaine étape ("Validation Manager") pour ne pas créer de fausses attentes sur une livraison immédiate.
