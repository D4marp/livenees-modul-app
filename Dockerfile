# Stage 1: Build stage with Flutter SDK
FROM ubuntu:22.04 AS builder

# Prevent prompt blockers
ENV DEBIAN_FRONTEND=noninteractive

# Install builder dependencies
RUN apt-get update && apt-get install -y \
    curl \
    git \
    unzip \
    xz-utils \
    zip \
    libglu1-mesa \
    ca-certificates \
    && rm -rf /var/lib/apt/lists/*

# Clone the official stable Flutter repository
RUN git clone https://github.com/flutter/flutter.git -b stable /usr/local/flutter
ENV PATH="/usr/local/flutter/bin:/usr/local/flutter/bin/cache/dart-sdk/bin:${PATH}"

# Run initial setup checks
RUN flutter doctor -v

# Set application directory
WORKDIR /app

# Pre-fetch package dependencies
COPY pubspec.yaml ./
RUN flutter pub get

# Copy source code and build for Web platform
COPY . .
RUN flutter build web --release

# Stage 2: Serve compiled files using Nginx
FROM nginx:alpine

# Copy built bundle from builder
COPY --from=builder /app/build/web /usr/share/nginx/html

# Expose web ports
EXPOSE 80

CMD ["nginx", "-g", "daemon off;"]
