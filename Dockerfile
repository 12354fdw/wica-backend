# Build time

FROM node:22 AS builder

WORKDIR /build
COPY . . 

RUN npm ci
RUN npm run build


# Runtime

FROM node:22

WORKDIR /app

COPY --from=builder /build/dist/index.js ./

EXPOSE 3000

CMD ["node", "index.js"]