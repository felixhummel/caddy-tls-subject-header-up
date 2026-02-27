# Caddy Pass `tls_client_subject` Upstream

## Prerequisites
- https://mise.jdx.dev/ to install tools defined in `mise.toml` or manually install those
- curl

## install tools
```sh
mise trust
mise install
```

## generate CA, server cert and client cert (optional)
```sh
./setup.sh
```

## run caddy and echo server
If you have tmux:
```sh
./run.sh
```

This just wraps running the following two processes:
```sh
go run ./echo/main.go :44001
caddy run --config Caddyfile --watch
```

## verify
Firing a request with a valid client certificate:
```sh
curl --cacert 0-tmp-ca.crt --cert me.crt --key me.key https://example.localhost:44443
```

returns headers exactly as they should be:
```
X-Subject: CN=me
X-Subject-Long-Placeholder: CN=me
```

## weird
But without presenting a client cert:
```sh
curl --cacert 0-tmp-ca.crt https://example.localhost:44443
```

Actual:
```
X-Subject: {http.request.tls.client.subject}
X-Subject-Long-Placeholder: {http.request.tls.client.subject}
```

I would expect empty header values.


## cleanup
Stop processes. For tmux:
```sh
./kill.sh
```
