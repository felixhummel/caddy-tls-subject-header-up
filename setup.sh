#!/bin/bash
# shellcheck disable=SC2086
set -euo pipefail

# temporary CA
step certificate create "0-tmp-ca" 0-tmp-ca.crt 0-tmp-ca.key \
  --profile root-ca \
  --not-after 999999h \
  --no-password --insecure

# server cert
step certificate create "example.localhost" example.localhost.crt example.localhost.key \
  --ca ./0-tmp-ca.crt \
  --ca-key ./0-tmp-ca.key \
  --not-after 999999h \
  --no-password --insecure

# client cert
step certificate create "me" me.crt me.key \
  --ca 0-tmp-ca.crt \
  --ca-key 0-tmp-ca.key \
  --not-after 999999h \
  --profile leaf \
  --no-password --insecure
