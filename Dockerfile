FROM node:24-bookworm-slim AS build
WORKDIR /extension
COPY package.json package-lock.json ./
RUN npm ci
COPY . .
RUN npm run lint && npm run test:unit && npm run package

FROM scratch AS artifact
COPY --from=build /extension/dist/*.zip /
