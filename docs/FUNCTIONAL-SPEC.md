# Spécification fonctionnelle — admission gratuite

## Décision produit
Tous les événements du MVP CZoo QR sont gratuits. Aucun prix, paiement, remboursement, caisse ou rapprochement financier n'est prévu.

## Parcours organisateur
1. Créer un événement en brouillon.
2. Renseigner titre, description, lieu, dates, horaires et capacité.
3. Définir l'ouverture et la fermeture des inscriptions.
4. Choisir confirmation automatique ou validation manuelle.
5. Publier l'événement et partager le formulaire d'inscription.
6. Suivre, confirmer ou annuler les inscriptions et réémettre une invitation.
7. Consulter les statistiques et exporter les listes autorisées.

## Parcours participant
1. Ouvrir le formulaire public.
2. Fournir le nom complet et au moins un contact (e-mail ou téléphone).
3. Accepter l'information de confidentialité.
4. Recevoir la confirmation après inscription ou approbation.
5. Recevoir un billet numérique avec QR individuel.
6. Présenter le QR à l'entrée. Aucun compte participant n'est nécessaire.

## Parcours agent d'accès
1. Se connecter avec un compte agent.
2. Choisir une session et un point d'accès autorisés.
3. Scanner avec la caméra du téléphone ou saisir le code de secours.
4. Voir une décision claire : AUTORISÉ, DÉJÀ UTILISÉ, INVALIDE, RÉVOQUÉ, MAUVAISE SESSION ou HORS PÉRIODE.
5. Le système journalise l'agent, le point d'accès, l'heure et le résultat.

## Règles métier MVP
- Tous les billets sont gratuits et liés à une inscription et une session.
- Une inscription confirmée donne droit à un billet QR individuel.
- Un billet actif est utilisable une seule fois.
- La validation est atomique côté serveur : deux scans simultanés ne peuvent pas être acceptés tous les deux.
- Une inscription en attente d'approbation ne donne pas accès.
- Une inscription annulée ou un billet révoqué est refusé.
- La capacité ne peut être dépassée par des inscriptions concurrentes.
- Un billet perdu peut être révoqué puis remplacé ; l'ancien QR devient invalide.
- Unicité d'inscription par participant/session, sans unicité globale du téléphone ou de l'e-mail (cas familiaux possibles).
- Les scans hors ligne ne sont pas des validations définitives dans le MVP.

## Statuts
- Événement : draft, published, registration_closed, cancelled, completed.
- Inscription : pending, confirmed, cancelled, waitlisted (liste d'attente à activer après validation).
- Billet : active, used, revoked.
- Point d'accès : active, disabled.

## Rôles
- Administrateur système : comptes, rôles et paramètres.
- Administrateur événement : gestion complète des événements.
- Organisateur : événements attribués.
- Agent de contrôle : scan et consultation minimale.
- Lecteur de rapports : statistiques et exports autorisés.

## Hors périmètre initial
Paiement, billets payants, remboursements, caisse, revente, transfert de billets, validation hors ligne définitive, reconnaissance faciale et collecte de pièces d'identité.
