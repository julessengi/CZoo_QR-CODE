-- CZoo QR / migration 001
-- DESIGN ONLY: do not execute against production. Review and test locally first.
SET NAMES utf8mb4;
SET time_zone = '+00:00';

CREATE TABLE users (
 id BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
 full_name VARCHAR(160) NOT NULL,
 email VARCHAR(190) NOT NULL,
 password_hash VARCHAR(255) NOT NULL,
 status ENUM('active','disabled') NOT NULL DEFAULT 'active',
 created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
 updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
 PRIMARY KEY (id), UNIQUE KEY uq_users_email (email)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE roles (
 id SMALLINT UNSIGNED NOT NULL AUTO_INCREMENT,
 code VARCHAR(50) NOT NULL,
 label VARCHAR(100) NOT NULL,
 PRIMARY KEY (id), UNIQUE KEY uq_roles_code (code)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE user_roles (
 user_id BIGINT UNSIGNED NOT NULL,
 role_id SMALLINT UNSIGNED NOT NULL,
 PRIMARY KEY (user_id, role_id),
 CONSTRAINT fk_user_roles_user FOREIGN KEY (user_id) REFERENCES users(id),
 CONSTRAINT fk_user_roles_role FOREIGN KEY (role_id) REFERENCES roles(id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE venues (
 id BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
 name VARCHAR(160) NOT NULL,
 address VARCHAR(255) NULL,
 capacity INT UNSIGNED NULL,
 created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
 PRIMARY KEY (id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE events (
 id BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
 slug VARCHAR(180) NOT NULL,
 title VARCHAR(200) NOT NULL,
 description TEXT NULL,
 status ENUM('draft','published','registration_closed','cancelled','completed') NOT NULL DEFAULT 'draft',
 registration_policy ENUM('auto_confirm','manual_approval') NOT NULL DEFAULT 'auto_confirm',
 created_by BIGINT UNSIGNED NOT NULL,
 created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
 updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
 PRIMARY KEY (id), UNIQUE KEY uq_events_slug (slug), KEY idx_events_status (status),
 CONSTRAINT fk_events_creator FOREIGN KEY (created_by) REFERENCES users(id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE event_sessions (
 id BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
 event_id BIGINT UNSIGNED NOT NULL,
 venue_id BIGINT UNSIGNED NULL,
 title VARCHAR(180) NOT NULL,
 starts_at DATETIME NOT NULL,
 ends_at DATETIME NOT NULL,
 registration_opens_at DATETIME NULL,
 registration_closes_at DATETIME NULL,
 capacity INT UNSIGNED NULL,
 status ENUM('scheduled','cancelled','completed') NOT NULL DEFAULT 'scheduled',
 created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
 PRIMARY KEY (id), KEY idx_sessions_event_start (event_id, starts_at),
 CONSTRAINT fk_sessions_event FOREIGN KEY (event_id) REFERENCES events(id),
 CONSTRAINT fk_sessions_venue FOREIGN KEY (venue_id) REFERENCES venues(id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE participants (
 id BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
 full_name VARCHAR(160) NOT NULL,
 email VARCHAR(190) NULL,
 phone VARCHAR(40) NULL,
 privacy_notice_accepted_at DATETIME NULL,
 created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
 PRIMARY KEY (id), KEY idx_participants_email (email), KEY idx_participants_phone (phone)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE registrations (
 id BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
 event_session_id BIGINT UNSIGNED NOT NULL,
 participant_id BIGINT UNSIGNED NOT NULL,
 status ENUM('pending','confirmed','cancelled','waitlisted') NOT NULL DEFAULT 'pending',
 registered_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
 confirmed_at DATETIME NULL,
 PRIMARY KEY (id),
 UNIQUE KEY uq_registration_session_participant (event_session_id, participant_id),
 KEY idx_registrations_session_status (event_session_id, status),
 CONSTRAINT fk_registrations_session FOREIGN KEY (event_session_id) REFERENCES event_sessions(id),
 CONSTRAINT fk_registrations_participant FOREIGN KEY (participant_id) REFERENCES participants(id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE tickets (
 id BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
 registration_id BIGINT UNSIGNED NOT NULL,
 token_hash CHAR(64) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
 status ENUM('active','used','revoked') NOT NULL DEFAULT 'active',
 issued_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
 used_at DATETIME NULL,
 revoked_at DATETIME NULL,
 PRIMARY KEY (id), UNIQUE KEY uq_tickets_registration (registration_id),
 UNIQUE KEY uq_tickets_token_hash (token_hash),
 CONSTRAINT fk_tickets_registration FOREIGN KEY (registration_id) REFERENCES registrations(id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE access_points (
 id BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
 event_session_id BIGINT UNSIGNED NOT NULL,
 name VARCHAR(120) NOT NULL,
 status ENUM('active','disabled') NOT NULL DEFAULT 'active',
 PRIMARY KEY (id), KEY idx_access_points_session (event_session_id),
 CONSTRAINT fk_access_points_session FOREIGN KEY (event_session_id) REFERENCES event_sessions(id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE scan_logs (
 id BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
 ticket_id BIGINT UNSIGNED NULL,
 token_hash CHAR(64) CHARACTER SET ascii COLLATE ascii_bin NULL,
 access_point_id BIGINT UNSIGNED NOT NULL,
 agent_user_id BIGINT UNSIGNED NOT NULL,
 result ENUM('accepted','already_used','invalid','revoked','wrong_session','outside_window','not_authorized') NOT NULL,
 scanned_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
 PRIMARY KEY (id), KEY idx_scan_ticket_time (ticket_id, scanned_at),
 KEY idx_scan_point_time (access_point_id, scanned_at),
 CONSTRAINT fk_scan_ticket FOREIGN KEY (ticket_id) REFERENCES tickets(id),
 CONSTRAINT fk_scan_access_point FOREIGN KEY (access_point_id) REFERENCES access_points(id),
 CONSTRAINT fk_scan_agent FOREIGN KEY (agent_user_id) REFERENCES users(id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE audit_logs (
 id BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
 actor_user_id BIGINT UNSIGNED NULL,
 action VARCHAR(100) NOT NULL,
 entity_type VARCHAR(80) NOT NULL,
 entity_id BIGINT UNSIGNED NULL,
 metadata JSON NULL,
 created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
 PRIMARY KEY (id), KEY idx_audit_entity (entity_type, entity_id, created_at),
 CONSTRAINT fk_audit_actor FOREIGN KEY (actor_user_id) REFERENCES users(id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
