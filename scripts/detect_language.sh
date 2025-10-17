#!/bin/sh

set -e # Arrête le script si une commande échoue

if [ -f "Makefile" ]; then
  echo "c"
elif [ -f "app/pom.xml" ]; then
  echo "java"
elif [ -f "package.json" ]; then
  echo "javascript"
elif [ -f "requirements.txt" ]; then
  echo "python"
elif [ -f "app/main.bf" ]; then
  echo "befunge"
else
  echo "unknown" >&2 # Écrit sur la sortie d'erreur
  exit 1
fi