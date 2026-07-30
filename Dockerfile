# Etapa 1: Dependencias de Producción
FROM node:22-alpine AS dependencies
WORKDIR /app
COPY package*.json ./
RUN npm install --production

# Etapa 2: Imagen Final Limpia y Segura
FROM node:18-alpine AS runner
WORKDIR /app

ENV NODE_ENV=production
ENV PORT=3000

COPY package*.json ./
COPY --from=dependencies /app/node_modules ./node_modules
COPY src ./src

# Ejecución segura con usuario sin privilegios root
USER node

EXPOSE 3000

CMD ["node", "src/index.js"]