FROM node:22-alpine
ENV NODE_ENV=production PORT=3030
WORKDIR /app
COPY --chown=node:node package.json server.mjs ./
COPY --chown=node:node public ./public
COPY --chown=node:node data ./data
RUN mkdir -p /app/data && chown -R node:node /app
USER node
EXPOSE 3030
CMD ["node","server.mjs"]
