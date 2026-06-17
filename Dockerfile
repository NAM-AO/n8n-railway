FROM n8nio/n8n:latest

USER root

# Install build deps needed for sharp on Alpine Linux
RUN apk add --no-cache \
    python3 \
    make \
    g++ \
    vips-dev

# Install sharp into n8n's own node_modules so it's resolvable
RUN cd /usr/local/lib/node_modules/n8n && \
    npm install sharp --unsafe-perm

USER node
