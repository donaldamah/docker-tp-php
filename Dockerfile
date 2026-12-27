# syntax=docker/dockerfile:1

# Image de base officielle : PHP 8.2 avec Apache déjà configuré
FROM php:8.2-apache

LABEL org.opencontainers.image.title="tp-docker-php" \
      org.opencontainers.image.description="Application pédagogique PHP Apache"

WORKDIR /var/www/html

# Seuls les fichiers utiles à l'application entrent dans l'image
COPY index.php info.php health.php ./
RUN chown -R www-data:www-data /var/www/html

# Version gravée dans l'image au moment du build (--build-arg APP_VERSION=x.y.z).
# La page affiche donc la version de l'image réellement exécutée.
ARG APP_VERSION=dev
ENV APP_VERSION=${APP_VERSION}

# Documente le port (la publication se fait avec -p ou dans compose.yaml)
EXPOSE 80

# curl est présent dans php:8.2-apache
HEALTHCHECK --interval=20s --timeout=3s --start-period=10s --retries=3 \
  CMD curl -fsS http://localhost/health.php || exit 1
