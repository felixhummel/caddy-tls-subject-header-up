# Caddy Pass `tls_client_subject` Upstream

## Prerequisites
https://mise.jdx.dev/ to install tools defined in `mise.toml` or manually install those

## generate CA, server cert and client cert (optional)
```sh
./setup.sh
```

## run caddy and echo server
```sh
caddy run --config Caddyfile
go run ./echo/main.go :44001
```

## verify tls_client_subject
```sh
curl --cacert 0-tmp-ca.crt --cert me.crt --key me.key https://example.localhost:44443
```
