FROM n8nio/n8n:latest

USER root

# Install sharp inside n8n's own package directory
# (required for the JS task runner in n8n v2.x to find it)
RUN cd /usr/local/lib/node_modules/n8n && npm install sharp --no-package-lock

USER node
