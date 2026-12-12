FROM node:20-alpine AS build
WORKDIR /app
COPY package*.json tsconfig.json ./
RUN npm install
COPY src ./src
RUN npm run build

FROM node:20-alpine
WORKDIR /app
COPY package*.json ./
RUN npm install --omit=dev
COPY --from=build /app/dist ./dist
COPY public ./public
# @aivis/ui-tokens dist + self-hosted Pretendard -> public/vendor/ui-tokens (gitignored, generated)
COPY scripts/sync-tokens.sh ./scripts/
RUN sh scripts/sync-tokens.sh
EXPOSE 4500
CMD ["node", "dist/server.js"]
