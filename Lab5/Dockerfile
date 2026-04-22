# Zad 1
FROM alpine AS builder

ARG VERSION=1.0
ENV VERSION=$VERSION

WORKDIR /app

RUN apk add --no-cache busybox-extras

COPY app/ .

RUN chmod +x start.sh

RUN cp index.html index_template.html


# Zad 2
FROM nginx:alpine

RUN apk add --no-cache curl

RUN rm -rf /usr/share/nginx/html/*

COPY --from=builder /app/index_template.html /usr/share/nginx/html/index.html

COPY app/start-nginx.sh /start-nginx.sh

RUN chmod +x /start-nginx.sh

ARG VERSION=1.0
ENV VERSION=$VERSION

EXPOSE 80

HEALTHCHECK --interval=10s --timeout=3s --retries=3 \
  CMD curl -f http://localhost || exit 1

CMD ["/start-nginx.sh"]