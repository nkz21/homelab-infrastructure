#!/bin/bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$SCRIPT_DIR"

echo "🚀 Déploiement Monitoring Stack"

# Vérifications
if [ ! -f .env ]; then
    echo "❌ Fichier .env manquant. Copier .env.example"
    exit 1
fi

# Création des dossiers data
mkdir -p data/{grafana,prometheus,logs/grafana}

# Permissions
chmod 755 data
chmod 755 data/grafana data/prometheus data/logs

# Pull des images
echo "📦 Téléchargement des images..."
docker-compose pull

# Arrêt propre si déjà running
if docker-compose ps -q 2>/dev/null; then
    echo "🛑 Arrêt des conteneurs existants..."
    docker-compose down
fi

# Démarrage
echo "▶️  Démarrage des services..."
docker-compose up -d

# Vérification
echo "✅ Vérification de l'état..."
sleep 5
docker-compose ps

echo "✅ Déploiement terminé!"
echo "📊 Grafana: http://localhost:9030"
echo "📈 Prometheus: http://localhost:9090"
