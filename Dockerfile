FROM node:22-alpine AS build
WORKDIR /src
COPY frontend/package.json .
RUN npm install
COPY frontend/ .
RUN mkdir -p public/assets
COPY *.webp ./public/assets/
RUN npm run build
FROM node:22-alpine
WORKDIR /app
COPY backend/package.json backend/package-lock.json ./
RUN npm ci --omit=dev
COPY backend/server.mjs .
COPY database/demo-menu.sql .
COPY --from=build /src/dist ./public
RUN mkdir uploads && chown -R node:node /app
USER node
EXPOSE 8080
CMD ["node","server.mjs"]
