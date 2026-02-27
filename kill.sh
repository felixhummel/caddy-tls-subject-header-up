#!/bin/bash
# shellcheck disable=SC2086
set -euo pipefail

tmux kill-session -t repro-tls-subject
