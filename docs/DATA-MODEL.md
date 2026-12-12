# Modèle de données — CZoo QR MVP

## Entités et relations
- Un événement possède un ou plusieurs créneaux/sessions.
- Une session se déroule dans un lieu et possède une capacité et une fenêtre d'inscription.
- Un participant peut s'inscrire à plusieurs sessions.
- Une inscription appartient à une session et à un participant ; une seule inscription par participant/session.
- Une inscription confirmée possède un billet.
- Un billet contient un hash de jeton opaque, jamais le jeton QR en clair.
- Un point d'accès appartient à une session.
- Chaque scan est journalisé, y compris les refus.
- Les actions administratives sensibles alimentent le journal d'audit.

## Tables
users, roles, user_roles, venues, events, event_sessions, participants, registrations, tickets, access_points, scan_logs, audit_logs.

## Contraintes
- InnoDB et utf8mb4.
- Clés étrangères explicites et index sur dates, statuts, sessions et hash.
- Unicité de tickets.registration_id : un billet par inscription.
- Unicité de tickets.token_hash : un jeton par billet.
- Unicité de (registrations.event_session_id, registrations.participant_id).
- Contrôle de capacité dans une transaction avec verrouillage de la session.
- Contrôle d'accès dans une transaction avec SELECT FOR UPDATE sur le billet, mise à jour du statut et insertion du scan.

## Données personnelles
Nom complet et contact collectés uniquement pour l'inscription et l'information du participant. Le contact n'est pas globalement unique. La politique de conservation, la durée de rétention et les droits d'accès aux exports devront être validés avant production.

## Migration
database/migrations/001_initial_schema.sql est un artefact de conception versionné. Il n'a pas été exécuté sur une base locale ou de production.
