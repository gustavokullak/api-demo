# Etapa 1: Build / dependencias
FROM node:20-alpine AS builder
WORKDIR /app
COPY package.json package-lock.json* ./
RUN mkdir -p /app/node_modules && npm install --omit=dev

# Etapa 2: Runtime productivo
FROM node:20-alpine AS runner
WORKDIR /app
ENV NODE_ENV=production
COPY --from=builder /app/node_modules ./node_modules
COPY package.json index.js ./
USER node
EXPOSE 3000
CMD ["node", "index.js"]

