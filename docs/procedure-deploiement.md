# Procédure de déploiement

Commandes PowerShell, à lancer à la racine du projet.

## 1. Lancer
```powershell
Copy-Item .env.example .env
docker compose config
docker compose up -d --build
docker compose ps
```
Attendu : le service `web` passe à `healthy` après une vingtaine de secondes.

## 2. Mettre à jour vers 1.1.0
Depuis le registre :
```powershell
$env:IMAGE_REPO = "ghcr.io/donaldamah/mon-app-php"
$env:APP_VERSION = "1.1.0"
docker compose pull
docker compose up -d --no-build
powershell -ExecutionPolicy Bypass -File .\scripts\verifier.ps1
```

## 3. Revenir à 1.0.0 (rollback)
```powershell
$env:APP_VERSION = "1.0.0"
docker compose up -d --no-build
powershell -ExecutionPolicy Bypass -File .\scripts\verifier.ps1
```
Ne pas utiliser `--build` ici : le code actuel (1.1.0) serait reconstruit sous le tag `1.0.0`, et la version stable serait écrasée sur le poste.

Une variable `$env:` est prioritaire sur `.env` et reste active dans la fenêtre PowerShell. Pour l'effacer :
```powershell
Remove-Item Env:APP_VERSION, Env:IMAGE_REPO -ErrorAction SilentlyContinue
```

## 4. Diagnostiquer
| Symptôme | Commande | Piste |
|---|---|---|
| La page ne répond pas | `docker compose ps` | Conteneur arrêté ou port non publié |
| Conteneur qui redémarre | `docker compose logs --tail 50 web` | Lire la dernière erreur |
| État `unhealthy` | `docker inspect $(docker compose ps -q web) --format "{{json .State.Health}}"` | Sortie du healthcheck |
| `port is already allocated` | `$env:APP_PORT = "8081"` puis `docker compose up -d` | Port 8080 déjà pris |
| Mauvaise version affichée | `docker compose config` | `$env:APP_VERSION` encore défini |
| `denied` à la publication (GitHub Actions) | Journal du job, étape « Publier l'image » | Relancer le job, puis vérifier les droits du package |
| `Cannot connect to the Docker daemon` | `docker context ls` | Démarrer Docker Desktop |

## 5. Nettoyer
```powershell
docker compose down
docker image ls
docker image rm mon-app-php:1.0.0 mon-app-php:1.1.0
docker image prune -f
```
`docker system prune -a` est à éviter sur un poste partagé : il supprime aussi les images des autres projets.
