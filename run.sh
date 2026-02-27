#!/bin/bash
# shellcheck disable=SC2086
set -euo pipefail

tmux new-session -d -s repro-tls-subject -n echo
tmux send-keys -t repro-tls-subject:echo 'go run ./echo/main.go :44001' Enter
tmux new-window -t repro-tls-subject -n caddy
tmux send-keys -t repro-tls-subject:caddy 'caddy run --config Caddyfile --watch' Enter
echo tmux attach -t repro-tls-subject >&2
