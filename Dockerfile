# Etapa 1: construir Angular
FROM node:20 AS build
WORKDIR /app
COPY package*.json ./
RUN npm install -g @angular/cli && npm install
COPY . .
#RUN npm run build -- --output-path=dist

# Etapa 2: servir con Nginx
#FROM nginx:1.27
#COPY --from=build /app/dist/ /usr/share/nginx/html
EXPOSE 4200
CMD ["ng", "serve", "--host", "0.0.0.0", "--port", "4200"]
