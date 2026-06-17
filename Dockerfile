FROM n8nio/n8n:latest

USER root

RUN mkdir -p /extra-modules && \
    cd /extra-modules && \
    npm init -y && \
    npm install sharp

ENV NODE_PATH=/extra-modules/node_modules

USER node
