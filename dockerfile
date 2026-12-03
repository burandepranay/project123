
# ==============================
# Stage 1: Build Angular App
# ==============================

FROM node:26-alpine AS build

WORKDIR /app

# Copy package files
COPY package*.json ./

# Install dependencies
RUN npm ci

# Copy Angular project
COPY . .

# Build Angular production application
RUN npm run build


# ==============================
# Stage 2: Run using Nginx
# ==============================

FROM nginx:alpine

# Copy Angular production build to Nginx
COPY --from=build /app/dist/project123/browser /usr/share/nginx/html

# Expose Nginx port
EXPOSE 80

# Start Nginx
CMD ["nginx", "-g", "daemon off;"]
