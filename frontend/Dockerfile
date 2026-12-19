
# =================================
# Stage 1: Dependencies
# =================================
FROM node:20-alpine AS deps

WORKDIR /app

COPY package.json package-lock.json ./

RUN npm ci

COPY . .

RUN npm run build

# =================================
# Stage 2: Build
# =================================
FROM node:20-alpine AS builder

COPY --from=deps /app/package.json ./
COPY --from=deps /app/node_modules ./node_modules
COPY --from=deps /app/.next ./.next
COPY --from=deps /app/public ./public

EXPOSE 3000

CMD ["npm", "start"]




