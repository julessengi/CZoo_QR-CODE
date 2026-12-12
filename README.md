# CZoo QR — Event & Access Management

Plateforme du Centre Culturel Congolais « Le Zoo » (CCCZ) pour gérer événements, inscriptions, invitations, QR codes et contrôle d'accès.

## Socle technique
- PHP 8.2+ / PDO / MySQL, compatible cPanel.
- Interface responsive ; PWA ultérieure.
- Docker réservé au développement local ; Node.js non requis en production.
- n8n facultatif pour les notifications, sans rôle de base métier.

## Modules
Événements et sessions ; participants et inscriptions ; billets QR ; contrôle d'accès ; communications ; statistiques ; extensions QR pour espaces, activités et ressources.

## Structure
`app/` logique applicative ; `config/` configuration non secrète ; `database/migrations/` migrations ; `docs/` documentation ; `public/` seul répertoire exposé ; `storage/` journaux non publics ; `tests/` tests.

## Démarrage
Copier `.env.example` vers `.env`, configurer une base locale et définir `public/` comme document root. Vérifier `/health`. Ne jamais committer de secrets ni de données réelles.

## Gouvernance
Local puis staging avant production. QR sans données personnelles. Validation côté serveur, journalisation et prévention atomique des doubles scans. Migrations explicites, sauvegarde vérifiée et rollback avant déploiement.

Phase 0 : socle initial. Aucune connexion à la base de production ni aucun déploiement.