#!/usr/bin/env bash
set -e

CURRENT_BRANCH="${GIT_BRANCH:-$(git rev-parse --abbrev-ref HEAD)}"
TARGET_BRANCH="${PR_TARGET_BRANCH:-develop}"

echo "Checking GitFlow rules for Branch: $CURRENT_BRANCH -> Target: $TARGET_BRANCH"

if [[ "$TARGET_BRANCH" == "main" && ! "$CURRENT_BRANCH" =~ ^(release|hotfix)/ ]]; then
  echo "❌ ERRORE GITFLOW: Il merge su 'main' è consentito solo da 'release/*' o 'hotfix/'!"
  exit 1
fi

if [[ "$TARGET_BRANCH" == "develop" && ! "$CURRENT_BRANCH" =~ ^feature/ ]]; then
  echo "❌ ERRORE GITFLOW: Il merge su 'develop' deve provenire da un branch 'feature/'!"
  exit 1
fi

echo "✅ GitFlow check superato con successo!"