FROM oven/bun:1.4.5-alpine
RUN apk upgrade --no-cache

WORKDIR /app

ENV NODE_ENV=production

# Mise en cache des dépendances Bun
COPY package.json bun.lock* ./
RUN bun install --production --frozen-lockfile

# Copie du code source (reste propriété de root, en lecture seule pour l'app)
COPY . .

# Le cache SQLite (cache.db + fichier -journal) est créé dans /app :
# seul le dossier doit être accessible en écriture à l'utilisateur bun
RUN chown bun:bun /app

USER bun

EXPOSE 21000

CMD ["bun", "run", "index.ts"]
