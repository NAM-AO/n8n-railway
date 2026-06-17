FROM n8nio/n8n:latest

USER root

# Install build deps needed for sharp on Debian-based n8n image
RUN apt-get update && apt-get install -y --no-install-recommends \
    python3 \
    make \
    g++ \
    libvips-dev \
    && rm -rf /var/lib/apt/lists/*

# Install sharp into n8n's own node_modules so it's resolvable
RUN cd /usr/local/lib/node_modules/n8n && \
    npm install sharp --unsafe-perm

USER node
