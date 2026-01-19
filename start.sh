#!/bin/sh
set -e

# Render define PORT (default 10000)
export SERVER_PORT="${PORT:-8080}"

# (Opcional) Ajuda a Evolution a formar URLs corretas em respostas/webhooks
# Se você souber a URL final do serviço, você pode setar SERVER_URL via env no Render.

# Start: tente os caminhos mais comuns (varia por versão/imagem)
if [ -f /app/dist/main.js ]; then
  exec node /app/dist/main.js
elif [ -f /app/dist/src/main.js ]; then
  exec node /app/dist/src/main.js
elif [ -f /evolution/dist/main.js ]; then
  exec node /evolution/dist/main.js
elif [ -f /evolution/dist/src/main.js ]; then
  exec node /evolution/dist/src/main.js
else
  echo "Não encontrei o entrypoint da Evolution (dist/main.js ou dist/src/main.js)."
  echo "Listei diretórios para debug:"
  ls -la /app || true
  ls -la /evolution || true
  exit 1
fi
