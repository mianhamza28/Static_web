# ---------- Stage 1: Build (minify) ----------
FROM node:20-alpine AS build
WORKDIR /app

RUN npm install -g html-minifier-terser clean-css-cli

COPY index.html style.css ./

RUN mkdir dist \
 && html-minifier-terser \
      --collapse-whitespace --remove-comments \
      --minify-css true --minify-js true \
      -o dist/index.html index.html \
 && cleancss -o dist/style.css style.css

# ---------- Stage 2: Production ----------
FROM nginx:alpine
COPY --from=build /app/dist /usr/share/nginx/html

EXPOSE 80
HEALTHCHECK --interval=30s --timeout=3s \
  CMD wget -q --spider http://localhost/ || exit 1
