FROM node:24.23.0-alpine@sha256:da569d43a16b0fb87cfd57abdbf55e8bf7175a19683ebca4328bbddb68061a4c

WORKDIR /app
COPY . .

RUN apk add --no-cache --virtual .build-deps git
RUN npm ci && \
    npm run build && \
    npm run generate:git-info && \
    npm prune --production
RUN apk del .build-deps

CMD ["node", "./dist/src/index.js"]
