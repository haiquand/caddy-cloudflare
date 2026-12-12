# caddy-cloudflare

[![Docker build & Release](https://github.com/haiquand/caddy-cloudflare/actions/workflows/build.yml/badge.svg)](https://github.com/haiquand/caddy-cloudflare/actions/workflows/build.yml)

[Caddy](https://github.com/caddyserver/caddy) Docker image with [caddy-dns/cloudflare](https://github.com/caddy-dns/cloudflare) module for DNS-01 ACME validation support.

## Quick Start

Use this image:

```bash
docker pull ghcr.io/haiquand/caddy-cloudflare:latest
```

Caddyfile example:

```code
*.example.com {
    tls {
        dns cloudflare {env.CLOUDFLARE_API_TOKEN}
    }
    
    respond "Hello from Caddy with Cloudflare DNS!"
}
```

## Release

Check the Github [Release](https://github.com/haiquand/caddy-cloudflare/releases) for all versions.

## Verification

- cloudflare module

```bash
docker run --rm ghcr.io/haiquand/caddy-cloudflare:latest caddy list-modules | grep cloudflare
```

- attestation

```bash
gh attestation verify oci://ghcr.io/haiquand/caddy-cloudflare:latest --owner haiquand 
```

## License

See [LICENSE](LICENSE)
