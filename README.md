# TP Docker PHP/Apache

Mini-application PHP servie par Apache, livrée dans une image Docker versionnée.
D-CLIC DevOps, semaine 3. Auteur : AMAH-TCHOUTCHOUI Ékué Donald.

Dépôt : https://github.com/donaldamah/docker-tp-php

## Prérequis
Docker Desktop (Windows, WSL 2) ou Docker Engine avec Compose v2. Port 8080 libre.

## Démarrage
```powershell
Copy-Item .env.example .env
docker compose up -d --build
```

| Page | Contenu |
|---|---|
| http://localhost:8080/ | Accueil, version de l'application |
| http://localhost:8080/info.php | Informations non sensibles |
| http://localhost:8080/health.php | État de santé en JSON |

Vérification complète : `powershell -ExecutionPolicy Bypass -File .\scripts\verifier.ps1`

Arrêt : `docker compose down`

## Configuration (`.env`)
| Variable | Rôle | Défaut |
|---|---|---|
| `APP_VERSION` | Tag de l'image à construire ou à déployer | `1.0.0` |
| `APP_PORT` | Port sur le poste hôte | `8080` |
| `IMAGE_REPO` | Image locale ou image du registre | `mon-app-php` |

Aucun secret n'est nécessaire. `.env` n'est pas versionné.

## Images publiées
`ghcr.io/donaldamah/mon-app-php:1.0.0` et `ghcr.io/donaldamah/mon-app-php:1.1.0`

Le workflow `.github/workflows/livraison.yml` les construit, les teste, puis les publie à chaque tag Git `v*`.

## Choix technique
La version est gravée dans l'image au build (`ARG` puis `ENV`), au lieu d'être passée par `environment` dans Compose. La page affiche ainsi la version de l'image réellement exécutée, ce qui rend le rollback vérifiable.

Mise à jour, rollback, diagnostic et nettoyage : [docs/procedure-deploiement.md](docs/procedure-deploiement.md).
