# Multi-stage production build
FROM node:20-alpine AS builder

WORKDIR /app

# Install build dependencies
COPY package*.json ./
COPY prisma ./prisma/

RUN npm ci

# Generate Prisma Client
RUN npx prisma generate

# Production stage
FROM node:20-alpine

WORKDIR /app

# Set Node environment to production
ENV NODE_ENV=production

COPY package*.json ./
COPY prisma ./prisma/

# Install production dependencies
RUN npm ci --only=production

# Copy generated Prisma Client from builder
COPY --from=builder /app/node_modules/.prisma ./node_modules/.prisma
COPY --from=builder /app/node_modules/@prisma/client ./node_modules/@prisma/client

# Copy application source code
COPY src ./src
COPY docker-entrypoint.sh ./

# Ensure uploads directory exists and is owned by the node user
RUN mkdir -p uploads && chown -R node:node /app

# Make entrypoint script executable
RUN chmod +x /app/docker-entrypoint.sh

USER node

EXPOSE 8001

ENTRYPOINT ["/app/docker-entrypoint.sh"]
CMD ["node", "src/server.js"]
