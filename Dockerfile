## Use a Node LTS image
FROM node:18-bullseye-slim

WORKDIR /usr/src/app

# Install dependencies
COPY package.json package-lock.json* ./
RUN npm ci --no-audit --no-fund || npm install --no-audit --no-fund

# Copy source
COPY . .

# Build Next.js
RUN npm run build

EXPOSE 3000

# Default to production start
CMD ["npm", "start"]
