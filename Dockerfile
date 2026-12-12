# The simulator's image. Build context is the repo root:   docker build -t plant-sim-historian .
# (docker compose up --build does this; the release workflow builds it for amd64 and arm64.)

FROM node:22-alpine
# the release this image belongs to (the release workflow passes it); the page header shows it
ARG SIM_VERSION=
ENV SIM_VERSION=${SIM_VERSION}
ENV NODE_ENV=production STATUS_PORT=8080
WORKDIR /app
# no runtime npm dependencies; the tag catalog is pre-built from the simulators' presets (tools/make-catalog.mjs)
COPY package.json ./
COPY src ./src
COPY catalog ./catalog
COPY NOTICE ./NOTICE
USER node
EXPOSE 8080
HEALTHCHECK --interval=15s --timeout=3s --start-period=20s --retries=40 CMD wget -qO- http://127.0.0.1:8080/health >/dev/null || exit 1
CMD ["node", "src/feeder.mjs"]
