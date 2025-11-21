# Stage 1: Base with pnpm
FROM node:18-alpine AS base

# Install pnpm globally
RUN npm install -g pnpm

WORKDIR /app

# Copy package files and pnpm lockfile
COPY package.json ./
COPY pnpm-lock.yaml* ./

# Stage 2: Install all dependencies
FROM base AS deps

# Install all dependencies
RUN pnpm install --frozen-lockfile

# Stage 3: Production image
FROM node:18-alpine AS production

RUN apk add --no-cache curl

WORKDIR /app

# Create non-root user
RUN addgroup -g 1001 -S nodejs && \
    adduser -S nodeuser -u 1001

# Copy package files
COPY package.json ./

# Copy production node_modules from deps stage
COPY --from=deps --chown=nodeuser:nodejs /app/node_modules ./node_modules

# Copy application code
COPY --chown=nodeuser:nodejs . .

USER nodeuser

EXPOSE 3000

# Health check
HEALTHCHECK --interval=30s \
            --timeout=10s \
            --start-period=30s \
            --retries=3 \
            CMD curl -f http://localhost:3000/health || exit 1

CMD ["node", "src/app.js"]