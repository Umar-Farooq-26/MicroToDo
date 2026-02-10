FROM node:16.19.1-alpine3.16 AS builder

WORKDIR /app

COPY package*.json /app/

RUN npm install

COPY . .

RUN npm run build

FROM nginx:1.24.0-alpine

COPY --from=builder /app/build /usr/share/nginx/html

EXPOSE 80