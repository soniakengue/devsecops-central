#!/usr/bin/env bash
set -e

echo "=== 🛡️ TRIVY CONTAINER & FILESYSTEM SECURITY SCAN ==="

if command -v trivy &> /dev/null; then
  echo "🔍 Avvio scansione Trivy su /workspace..."
  trivy fs --severity HIGH,CRITICAL --exit-code 1 /workspace
else
  echo "❌ Errore: Trivy security scanner non è installato in questo ambiente."
  exit 1
fi