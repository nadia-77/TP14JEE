#!/bin/bash
echo "Vérification de la disponibilité du service..."
curl -s http://localhost:8085/actuator/health

echo ""
echo "Archivage des logs..."
tar -czf logs/logs_$(date +%Y%m%d).tar.gz logs/app.log 2>/dev/null
echo "Logs archivés."