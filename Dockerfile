# ─── Stage 1: Base ────────────────────────────────────────────
FROM node:20-alpine AS base

WORKDIR /app

# Chỉ copy package files trước để tận dụng Docker layer cache
# (nếu code thay đổi nhưng package.json không đổi → không cài lại npm)
COPY package*.json ./

# ─── Stage 2: Development ─────────────────────────────────────
FROM base AS development

RUN npm install

COPY . .

EXPOSE 5000

CMD ["npm", "run", "dev"]

# ─── Stage 3: Production ──────────────────────────────────────
FROM base AS production

# Chỉ cài production dependencies (không cài nodemon)
RUN npm install --omit=dev

COPY . .

EXPOSE 5000

CMD ["node", "app.js"]
