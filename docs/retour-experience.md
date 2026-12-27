# Retour d'expérience

Ce TP m'a fait passer de l'installation de Docker Desktop à la livraison de deux versions d'une même application dans un registre public.

Ce qui m'a le plus impressionné, c'est le bind mount. En modifiant simplement `index.php` sur mon PC, j'ai vu le changement sur http://localhost:8080 en actualisant la page, sans reconstruire d'image. J'ai aussi compris sa limite : cette modification n'existe que sur mon poste. Pour la livrer, j'ai dû construire l'image 1.1.0, qui contient sa propre copie du code.

J'ai également apprécié de pouvoir revenir rapidement à une version précédente. Après avoir déployé la 1.1.0 depuis le registre, j'ai changé le tag et relancé Docker Compose : la page est revenue à la 1.0.0. Le script de vérification affichait bien l'image `1.0.0` et un état de santé `ok`.

J'ai rencontré deux difficultés. D'abord, un conteneur refusait de démarrer, car un autre portait déjà le même nom : je l'ai supprimé avec `docker rm -f`. Ensuite, la publication de la 1.0.0 par GitHub Actions a échoué avec le message `denied`, alors que celle de la 1.1.0 avait réussi. Les deux pipelines avaient été lancés presque en même temps, ce qui est la cause probable. Relancer le job en échec a suffi. J'en retiens qu'il faut lire le journal avant de modifier le code.

Je prévois d'utiliser désormais Docker pour mes tableaux de bord, mes pipelines de collecte, de traitement et de stockage de données, ainsi que pour mes applications métiers.
