# Projet Fullstack – Frontend & Backend

## 📌 Présentation
Ce projet est une application fullstack composée :
- d’un **Frontend** développé avec **React**, **Vite**, **TailwindCSS** et une librairie de composants UI réutilisables,
- d’un **Backend unique** en **Node.js (Express)** pour simplifier le déploiement et la maintenance.

---

## 🖥️ Frontend

### 🚀 Technologies principales
- **React** (bibliothèque principale)
- **Vite** (build tool moderne)
- **TailwindCSS** (design utilitaire)
- **shadcn/ui & Radix** (composants UI avancés)
- **PostCSS** (traitement CSS)

Note: Si l’application n’utilise plus Create React App, vous pouvez supprimer les artefacts liés à CRACO.

### 📂 Structure des dossiers
frontend/
├─ public/ # Fichiers statiques
├─ src/ # Code source principal
│ ├─ assets/ # Images, icônes, ressources
│ ├─ components/ # Composants réutilisables
│ │ └─ ui/ # Large librairie de composants (button, dialog, toast, etc.)
│ ├─ hooks/ # Hooks personnalisés
│ ├─ lib/ # Fonctions utilitaires
│ ├─ pages/ # Pages principales de l’application
│ ├─ App.js # Composant racine
│ └─ index.js # Point d’entrée React
├─ vite.config.js # Configuration Vite
├─ tailwind.config.js # Configuration Tailwind
├─ postcss.config.js # Config PostCSS
└─ package.json # Dépendances & scripts



## Backend (Node.js uniquement)

### 🚀 Technologies principales
- **Node.js** + **Express** (API REST)
- **Multer** (upload fichiers) si nécessaire
- **dotenv** (variables d’environnement)

### 📂 Structure des dossiers
backend/
 ├─ routes/                # Routes Express
 ├─ uploads/               # Stockage des fichiers uploadés (images)
 ├─ server.js              # Point d’entrée serveur Express
 ├─ App.js                 # Configuration/initialisation d’Express
 ├─ createUser.js          # Script de création d’utilisateur
 ├─ seed_admin.js          # Script de seed administrateur
 ├─ package.json           # Dépendances Node.js
 └─ .env                   # Variables d’environnement


### ▶️ Lancement rapide
- Installation: `cd backend && npm i`
- Développement: `PORT=4000 npm run dev` (ou définissez PORT dans backend/.env)
- Production: `npm run start`

Variables d’environnement utiles (backend/.env):
- `PORT=4000` (par défaut recommandé pour éviter un conflit avec Vite en 3000)
- `APP_BASE_URL=http://localhost:4000` (utilisé pour les URLs absolues d’images)
- `CORS_ORIGIN=http://localhost:3000` (origines autorisées, séparées par des virgules)

Frontend (Vite):
- Définissez `VITE_API_URL=http://localhost:4000` dans `frontend/.env` ou `frontend/.env.development`.


## 🧹 Nettoyage et simplification
L’application a été refactorée pour ne garder qu’une seule API (Node.js/Express). Supprimez les éléments FastAPI/Python et autres fichiers obsolètes.

Éléments à supprimer côté backend (si présents):
- `backend/server.py`
- `backend/requirements.txt`
- Répertoires/artefacts Python: `backend/__pycache__/`, `backend/venv/`, `backend/.venv`, `pyproject.toml`, `poetry.lock`

Optionnel côté frontend (si vous n’utilisez pas CRA/CRACO):
- `frontend/craco.config.js`
- `frontend/config-overrides.js`

Script de nettoyage fourni: `scripts/cleanup_node_only.sh`
- Exécution: `bash scripts/cleanup_node_only.sh`
- Le script ne supprime que les éléments détectés comme présents.


## ✅ Objectif atteint
- Un seul backend (Node.js/Express) pour réduire la complexité.
- Dossiers et fichiers obsolètes identifiés pour suppression.
- Documentation alignée avec l’architecture simplifiée.