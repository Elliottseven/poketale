FROM node:22-bookworm
WORKDIR /app
COPY app.tar.gz /tmp/app.tar.gz
RUN tar -xzf /tmp/app.tar.gz -C /app && rm -f /tmp/app.tar.gz
COPY seed.db /app/seed.db
RUN npm install --omit=dev --no-audit --no-fund
ENV NODE_ENV=production PORT=3000 DB_FILE=/data/data.db
EXPOSE 3000
CMD ["sh", "-c", "mkdir -p /data && if [ ! -f /data/data.db ]; then cp /app/seed.db /data/data.db; fi; exec node server/index.js"]
