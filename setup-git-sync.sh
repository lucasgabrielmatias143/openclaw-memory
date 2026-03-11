#!/bin/bash
# setup-git-sync.sh — sincroniza seu workspace OpenClaw com um repositório Git privado
# Execute após criar um repositório vazio no GitHub/GitLab (ex: https://github.com/seu-usuario/openclaw-memory)

set -e

echo "🔧 Configurando sincronização Git para OpenClaw"
echo "1. Verificando .gitignore..."
[ -f .gitignore ] && echo "✅ .gitignore encontrado" || { echo "❌ .gitignore não encontrado!"; exit 1; }

echo "2. Inicializando repositório Git..."
git init
git add .
git commit -m "Initial commit: OpenClaw workspace (safe sync)" --allow-empty

echo "3. Configure o repositório remoto:"
echo "   → Crie um repositório privado no GitHub/GitLab"
echo "   → Copie o URL (ex: https://github.com/SEU_USUARIO/openclaw-memory.git)"
echo "   → Cole abaixo (ou edite setup-git-sync.sh e substitua REPO_URL):"

read -p "URL do repositório remoto: " REPO_URL

if [ -z "$REPO_URL" ]; then
  echo "⚠️ Nenhum URL fornecido. Use: git remote add origin <URL>"
  echo "   Depois: git push -u origin main"
  exit 1
fi

git remote add origin "$REPO_URL"
git branch -M main
git push -u origin main

echo ""
echo "✅ Sincronização configurada!"
echo "→ Agora, em qualquer outro PC (Windows/Linux):"
echo "   git clone $REPO_URL ~/.openclaw/workspace"
echo "→ Lembre-se: NUNCA comite config.yaml ou secrets.env"