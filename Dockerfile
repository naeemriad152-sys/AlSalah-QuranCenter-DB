# syntax=docker/dockerfile:1

# ---------- Stage 1: validate & optimize static files ----------
FROM alpine:3.20 AS build
WORKDIR /build
COPY src/ ./
RUN test -s index.html \
 && gzip -9 -c index.html > index.html.gz \
 && ls -lh

# ---------- Stage 2: lightweight runtime ----------
FROM nginx:1.27-alpine
LABEL org.opencontainers.image.title="AlSalah-QuranCenter-DB" \
      org.opencontainers.image.description="Al-Salah Quran Center database web app served by Nginx" \
      org.opencontainers.image.source="https://github.com/naeemriad152-sys/AlSalah-QuranCenter-DB"

WORKDIR /usr/share/nginx/html
RUN rm -rf ./*

COPY nginx/default.conf /etc/nginx/conf.d/default.conf
COPY --from=build /build/ ./

EXPOSE 80

HEALTHCHECK --interval=30s --timeout=3s --start-period=5s --retries=3 \
  CMD wget -qO- http://127.0.0.1/health || exit 1

CMD ["nginx", "-g", "daemon off;"]
