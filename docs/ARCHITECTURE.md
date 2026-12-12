# Architecture initiale

## Principes
1. PHP 8.2+ et MySQL ; document root limité à `public/`.
2. Monolithe modulaire au départ, sans microservices inutiles.
3. Services métier réutilisables par l'interface, le scanner et les intégrations.
4. Le serveur décide seul de la validité d'un billet.
5. Base CZoo QR distincte des bases des autres applications CCCZ.

## Domaines
- Événements : événements, éditions, lieux, sessions, capacité, publication.
- Participants : fiches minimales, inscriptions et consentements.
- Billets : émission, révocation, renvoi et statut.
- Accès : agents, points d'entrée, scans et décisions.
- Communication : modèles, e-mails et orchestration n8n.
- Rapports : inscrits, billets, entrées, refus et présence.
- Extensions QR : espaces, activités et ressources, avec permissions dédiées.

## Architecture logique
Navigateur/PWA/scanner -> HTTPS -> front controller -> routes/contrôleurs -> services métier -> repositories PDO/MySQL. n8n facultatif pour tâches asynchrones.

## Structure cible
`app/Http`, `app/Domain`, `app/Services`, `app/Infrastructure`, `config`, `database/migrations`, `public`, `storage`, `tests`.

## Modèle de données à concevoir
`users`, `roles`, `user_roles`, `events`, `event_sessions`, `venues`, `participants`, `registrations`, `tickets`, `access_points`, `scan_logs`, `notification_logs`, `audit_logs`.

Les billets utilisent un jeton opaque dont seul le hash est conservé. Une transaction atomique empêche deux validations concurrentes.

## Flux de contrôle
Agent authentifié -> choix événement/point -> scan -> envoi du jeton via HTTPS -> recherche par hash -> vérification période/session/révocation -> transaction atomique -> décision acceptée, déjà utilisée, invalide ou non autorisée.

## Environnements
Local avec données fictives ; staging isolé ; production CCCZ après sauvegarde vérifiée, validation et rollback.