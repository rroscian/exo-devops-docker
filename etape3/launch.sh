#!/bin/bash

echo "=== Nettoyage des containers et réseaux existants ==="
# Arrêter et supprimer tous les containers de l'étape 3
docker compose down 2>/dev/null || true

# Supprimer également les containers des étapes précédentes pour éviter les conflits de ports
docker container stop http script data 2>/dev/null || true
docker container rm http script data 2>/dev/null || true
docker container stop http3 script3 data3 2>/dev/null || true
docker container rm http3 script3 data3 2>/dev/null || true

# Supprimer les réseaux des étapes précédentes
docker network rm tp3-network 2>/dev/null || true
docker network rm reseau3 2>/dev/null || true

echo "=== Build et lancement des services avec Docker Compose ==="
# Construire et lancer tous les services définis dans compose.yaml
docker compose up --build -d

echo "=== Vérification du statut des containers ==="
docker compose ps

echo "=== Attente du démarrage complet des services ==="
echo "Attente de 10 secondes pour que MariaDB s'initialise complètement..."
sleep 10

echo "=== Test de connectivité ==="
echo "Vérification des logs MariaDB pour s'assurer que l'initialisation est terminée:"
docker compose logs data3 | tail -5

echo ""
echo "=== Application prête ! ==="
echo "Page de test accessible ici: http://localhost:8080/test.php"
echo ""
echo "Pour arrêter les services: docker compose down"
