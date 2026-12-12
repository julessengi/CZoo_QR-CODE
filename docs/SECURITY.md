# Sécurité — exigences minimales

## QR et billets
- Jetons cryptographiquement aléatoires (cible : 256 bits d'entropie).
- Stocker le hash du jeton, jamais de données personnelles dans le QR.
- Révocation, expiration et remplacement.
- Validation atomique en base contre les doubles scans simultanés.
- Limitation de débit et journalisation des anomalies.

## Comptes
Rôles envisagés : administrateur système, administrateur événement, organisateur, agent de contrôle, lecteur de rapports. Permissions limitées par événement et point d'accès. Utiliser `password_hash()`/`password_verify()`, sessions sécurisées, régénération d'identifiant, CSRF, autorisation côté serveur et requêtes PDO préparées.

## Données et exploitation
Collecte minimale ; règles de conservation/export/suppression ; aucun secret, donnée personnelle, billet réel ou backup dans Git ; HTTPS en staging/production ; sauvegardes chiffrées et restaurations testées ; journaux sans jetons en clair.

## Hors connexion
Hors MVP initial. Exige une stratégie de synchronisation, révocation et prévention des doubles validations. Une décision locale ne sera jamais présentée comme définitive avant confirmation serveur.