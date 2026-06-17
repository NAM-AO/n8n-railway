# Stage 1: Build sharp in a full Node.js image with build tools
FROM node:20-bookworm-slim AS sharp-builder

RUN apt-get update && apt-get install -y --no-install-recommends \
    python3 \
    make \
    g++ \
    libvips-dev \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /build
RUN npm install sharp

# Stage 2: Copy compiled sharp into the n8n image
FROM n8nio/n8n:latest

USER root

# Copy the sharp module (including prebuilt native bindings) into n8n's node_modules
COPY --from=sharp-builder /build/node_modules/sharp /usr/local/lib/node_modules/n8n/node_modules/sharp
COPY --from=sharp-builder /build/node_modules/@img /usr/local/lib/node_modules/n8n/node_modules/@img

USER node
