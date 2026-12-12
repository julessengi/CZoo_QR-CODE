# CZoo QR Ã¢â‚¬â€ Event & Access Management

Plateforme du Centre Culturel Congolais Ã‚Â« Le Zoo Ã‚Â» (CCCZ) pour gÃƒÂ©rer ÃƒÂ©vÃƒÂ©nements, inscriptions, invitations, QR codes et contrÃƒÂ´le d'accÃƒÂ¨s.

## Socle technique
- PHP 8.2+ / PDO / MySQL, compatible cPanel.
- Interface responsive ; PWA ultÃƒÂ©rieure.
- Docker rÃƒÂ©servÃƒÂ© au dÃƒÂ©veloppement local ; Node.js non requis en production.
- n8n facultatif pour les notifications, sans rÃƒÂ´le de base mÃƒÂ©tier.

## Modules
Ãƒâ€°vÃƒÂ©nements et sessions ; participants et inscriptions ; billets QR ; contrÃƒÂ´le d'accÃƒÂ¨s ; communications ; statistiques ; extensions QR pour espaces, activitÃƒÂ©s et ressources.

## Structure
`app/` logique applicative ; `config/` configuration non secrÃƒÂ¨te ; `database/migrations/` migrations ; `docs/` documentation ; `public/` seul rÃƒÂ©pertoire exposÃƒÂ© ; `storage/` journaux non publics ; `tests/` tests.

## DÃƒÂ©marrage
Copier `.env.example` vers `.env`, configurer une base locale et dÃƒÂ©finir `public/` comme document root. VÃƒÂ©rifier `/health`. Ne jamais committer de secrets ni de donnÃƒÂ©es rÃƒÂ©elles.

## Gouvernance
Local puis staging avant production. QR sans donnÃƒÂ©es personnelles. Validation cÃƒÂ´tÃƒÂ© serveur, journalisation et prÃƒÂ©vention atomique des doubles scans. Migrations explicites, sauvegarde vÃƒÂ©rifiÃƒÂ©e et rollback avant dÃƒÂ©ploiement.

Phase 0 : socle initial. Aucune connexion ÃƒÂ  la base de production ni aucun dÃƒÂ©ploiement.
## Documentation
- [Architecture](docs/ARCHITECTURE.md)
- [Functional specification](docs/FUNCTIONAL-SPEC.md)
- [Data model](docs/DATA-MODEL.md)
- [Security](docs/SECURITY.md)
- [Roadmap](docs/ROADMAP.md)
