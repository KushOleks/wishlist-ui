FROM node:24.21.0-alpine AS build
WORKDIR /app
COPY package.json package-lock.json ./
RUN npm ci --no-audit --no-fund
COPY . .
ARG APP_REVISION=development
ARG VITE_API_BASE=/api
ENV VITE_API_BASE=${VITE_API_BASE}
RUN test -n "$VITE_API_BASE" && npm run build \
    && printf '{"revision":"%s"}\n' "$APP_REVISION" > dist/version.json

FROM build AS development
EXPOSE 5173
CMD ["sh", "-c", "npm ci --no-audit --no-fund && exec npm run dev -- --host 0.0.0.0 --port 5173"]

FROM nginx:1.28.0-alpine AS production
COPY nginx.conf /etc/nginx/templates/default.conf.template
COPY docker/runtime-config.js.template /etc/runtime-config.js.template
COPY --chmod=755 docker/15-runtime-config.sh /docker-entrypoint.d/15-runtime-config.sh
ENV PORT=80 VITE_API_BASE=http://localhost:8000
COPY --from=build /app/dist/ /usr/share/nginx/html/
EXPOSE 80
HEALTHCHECK --interval=10s --timeout=3s --start-period=5s --retries=5 \
  CMD wget -q -O /dev/null "http://127.0.0.1:${PORT}/health"
CMD ["nginx", "-g", "daemon off;"]
