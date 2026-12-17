#!/usr/bin/env bash
set -e

echo "=== 🤖 ANALISI IA & GENERAZIONE TEST (OpenHands + Ollama) ==="

# Verifica se il modulo python di openhands è disponibile
if python3 -c "import openhands" &> /dev/null; then
  echo "🚀 Esecuzione OpenHands CLI tramite Python..."
  python3 -m openhands.core.main --task "Analizza le modifiche del codice nel repository, verifica la copertura dei test e applica fix di sicurezza se necessario." || true
else
  echo "⚠️ OpenHands (openhands-ai) non risulta installato o accessibile in questo ambiente."
fi