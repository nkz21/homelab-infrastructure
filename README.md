# Monitoring Stack - Grafana + Prometheus

## Description
Stack de monitoring professionnel pour supervision serveur Ubuntu.

## Services
- **Grafana**: Visualisation (port 9030)
- **Prometheus**: Collecte métriques (port 9090)
- **Node Exporter**: Métriques système (port 9100)

## Installation
1. Copier `.env.example` vers `.env`
2. Modifier les variables dans `.env`
3. Lancer: `./deploy.sh`

## Accès
- Grafana: http://localhost:9030
- User par défaut: voir .env

## Backup
- Manuel: `./backup.sh`
- Automatique: voir cron dans /srv/tools/backup/

## Maintenance
- Logs: `docker-compose logs -f`
- Restart: `docker-compose restart`
- Update: `git pull && docker-compose pull && docker-compose up -d`
