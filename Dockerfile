FROM node:22-alpine AS build
WORKDIR /src
COPY frontend/package.json .
RUN npm install
COPY frontend/ .
RUN npm run build
FROM node:22-alpine
WORKDIR /app
COPY backend/package.json .
RUN npm install --omit=dev
COPY backend/server.mjs .
COPY --from=build /src/dist ./public
RUN mkdir uploads && chown -R node:node /app
USER node
EXPOSE 8080
CMD ["node","server.mjs"]
