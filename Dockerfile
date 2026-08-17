FROM node:22-bookworm-slim

# OpenSCAD para gerar STL no servidor
RUN apt-get update \
  && apt-get install -y --no-install-recommends openscad ca-certificates fontconfig \
  && rm -rf /var/lib/apt/lists/*

WORKDIR /app

COPY package.json package-lock.json ./
RUN npm ci --omit=dev

COPY . .

ENV NODE_ENV=production
ENV PORT=8080

EXPOSE 8080

CMD ["node", "server.js"]

