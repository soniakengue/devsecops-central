#!/usr/bin/env bash
set -e

MODE="${1:-level-2}"

if [ "$MODE" == "level-1" ]; then
  echo "=================================================="
  echo " 🚀 LIVELLO 1: INIZIALIZZAZIONE PROGETTO & GITFLOW"
  echo "=================================================="
  
  # Copia lo scheletro del template nella cartella di lavoro locale
  cp -rn /opt/company-template/. /workspace/
  
  # Inizializza Git se non presente
  if [ ! -d "/workspace/.git" ]; then
    git init /workspace
    git -C /workspace checkout -b main
    git -C /workspace branch develop
    echo "✅ GitFlow inizializzato: branch 'main' e 'develop' pronti."
  fi
  echo "✅ Progetto pronto per lo sviluppo locale!"

elif [ "$MODE" == "level-2" ]; then
  echo "=================================================="
  echo " 🛡️ LIVELLO 2: PIPELINE DEVSECOPS & AI QA (PR GATE)"
  echo "=================================================="
  
  # 1. Validazione regole GitFlow
  /opt/scripts/validate.sh
  
  # 2. Analisi IA
  /opt/scripts/run-ai-qa.sh
  
  # 3. Security Scan con Trivy
  /opt/scripts/run-trivy.sh
  
  echo "🟢 LIVELLO 2 COMPLETATO CON SUCCESSO!"

else
  echo "❌ Livello non valido. Utilizzare 'level-1' o 'level-2'."
  exit 1
fi
