FROM node:20-alpine AS builder
WORKDIR /app
FROM gcr.io/distroless/nodejs20
WORKDIR /app
COPY --from=builder /app .

CMD ["app.js"]
