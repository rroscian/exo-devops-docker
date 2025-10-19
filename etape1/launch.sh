# Note importante: ma machine utilise MSYS2, et cela cause un conflit avec la gestion du Working Directory avec Bash sous Windows
# Quoi que je fasse, MSYS2 redirige la lecture de chemins pour accéder aux bons fichiers depuis les volumes
# Avec chemin absolu, mon bash fonctionne proprement
# Avec chemin relatif, docker se bat avec MSYS2 et le chemin ne sort jamais proprement, sauf en trichant avec un chemin absolu
# MSYS procède à une redirection des chemins, et la solution est vraiment faisable en local au cas par cas
# C'est une erreur que l'on retrouve dans de vieux posts Reddit Docker et qui n'a jamais été corrigée depuis 9 ans car WSL a gagné en popularité et la solution au problème est devenue "utilisez WSL"
# Ainsi sur ma machine, PWD ne renverra pas le Working Directory actuel, mais cela devrait fonctionner autrement sur d'autres machines (?)

#!/bin/bash

echo "=== Nettoyage des containers existants ==="
# Supprimer les containers s'ils existent pour éviter les conflits
docker container stop http script 2>/dev/null || true
docker container rm http script 2>/dev/null || true

# Supprimer le réseau s'il existe
docker network rm tp3-network 2>/dev/null || true

echo "=== Téléchargement des images Docker ==="
docker pull nginx:latest
docker pull php:fpm

echo "=== Création du réseau personnalisé ==="
docker network create tp3-network

echo "=== Lancement du container SCRIPT (PHP-FPM) ==="
# Container PHP-FPM avec bind mount du répertoire courant vers /app
docker container run -d \
  --name script \
  --network tp3-network \
  -v "${PWD}":/app \
  php:fpm

echo "=== Lancement du container HTTP (nginx) ==="
# Container nginx avec bind mount pour les fichiers et la config
docker container run -d \
  --name http \
  --network tp3-network \
  -p 8080:80 \
  -v "${PWD}":/app \
  -v "${PWD}/config/default.conf":/etc/nginx/conf.d/default.conf \
  nginx:latest

echo "=== Vérification du statut des containers ==="
docker container ls

echo "=== Test de connectivité ==="
echo "Attente de 3 secondes pour que les containers démarrent..."
sleep 3

echo "=== Copie index.php dans nginx ==="
docker exec http rm -f /usr/share/nginx/html/index.html
docker cp index.php http:/usr/share/nginx/html/index.php

echo "phpinfo() visible ici: http://localhost:8080"