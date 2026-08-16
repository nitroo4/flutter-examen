# Tontine Backend — Node / Express / MongoDB (ES6)

API pour une application mobile de gestion de tontines.

## Fonctionnalités
Membres · Cotisations · Calendrier · Contributions · Retards · Historique · Auth (JWT)

## Architecture (couches séparées)

```
src/
  config/         # env.js (variables d'env), db.js (connexion Mongoose)
  models/         # Schémas Mongoose (une classe/fichier par entité)
  repositories/   # Accès DB uniquement (BaseRepository générique + repo par entité)
  services/       # Logique métier (règles tontine, calculs, orchestration)
  controllers/    # Reçoivent req/res, appellent les services, renvoient ApiResponse
  routes/         # Définition des endpoints Express, montées dans routes/index.js
  middlewares/    # auth.middleware.js (JWT + rôles), errorHandler.js
  utils/          # ApiError, ApiResponse, asyncHandler, logger, pagination
  jobs/           # retardChecker.job.js (détection auto des retards) + scheduler.js (node-cron)
app.js / server.js
```

Flux d'une requête :
`route -> middleware auth -> controller -> service -> repository -> model Mongoose`

- **Modèles** : chaque entité (Member, Tontine, Calendrier, Cotisation, Contribution, Retard,
  Historique, User) a son propre fichier `*.model.js`. Le mot de passe de `User` est "protégé"
  via `select: false` + hooks bcrypt + `toSafeObject()`.
- **Repositories** : `BaseRepository` factorise create/find/update/delete ; chaque repo étend
  cette classe et ajoute ses requêtes spécifiques.
- **Services** : contiennent la logique métier (ex: génération du calendrier de tontine,
  calcul des paiements partiels, régularisation d'un retard, journalisation dans l'historique).
- **Job planifié** : `jobs/retardChecker.job.js` tourne chaque nuit (cron) et marque les
  cotisations impayées après échéance comme "en_retard", en créant une entrée `Retard`.

## Installation

```bash
npm install
cp .env.example .env   # configurer MONGO_URI, JWT_SECRET, etc.
npm run dev
```

## Endpoints principaux (préfixe `/api/v1`)

- `POST /auth/register`, `POST /auth/login`, `GET /auth/me`
- `POST/GET/PUT/DELETE /tontines`, `/tontines/:id`
- `POST /membres`, `GET /membres/tontine/:tontineId`, `GET/PUT/DELETE /membres/:id`
- `POST /calendrier/:tontineId/generer`, `GET /calendrier/:tontineId`
- `GET /cotisations/tontine/:tontineId`, `GET /cotisations/membre/:membreId`
- `POST /contributions`, `GET /contributions/cotisation/:cotisationId`
- `GET /retards/tontine/:tontineId`, `GET /retards/membre/:membreId`
- `GET /historique/:tontineId`
