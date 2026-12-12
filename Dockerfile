FROM caddy:2.11.9-builder-alpine AS builder

RUN xcaddy build \
    --with github.com/caddy-dns/cloudflare

FROM caddy:2.11.9-alpine AS caddy

COPY --from=builder /usr/bin/caddy /usr/bin/caddy
