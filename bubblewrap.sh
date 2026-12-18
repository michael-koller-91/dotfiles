#!/usr/bin/env bash

# Open the API‑key file descriptor (read‑only)
# exec 3<$HOME/.ai‑keys.json

set -euo pipefail

if (($# == 0)); then
    echo "Usage: $0 COMMAND [ARG ...]" >&2
    exit 2
fi
workdir=$PWD

exec bwrap \
    --die-with-parent \
    --new-session \
    --unshare-user \
    --unshare-pid \
    --unshare-ipc \
    --unshare-uts \
    --uid 1000 \
    --gid 1000 \
    --cap-drop ALL \
    --tmpfs /tmp \
    --dev /dev \
    --proc /proc \
    --ro-bind /bin /bin \
    --ro-bind /lib /lib \
    --ro-bind /lib64 /lib64 \
    --ro-bind /usr/bin /usr/bin \
    --ro-bind /usr/lib /usr/lib \
    --ro-bind /etc/resolv.conf /etc/resolv.conf \
    --ro-bind /etc/ssl/certs /etc/ssl/certs \
    --ro-bind /home/miko/.opencode/bin/opencode /home/miko/.opencode/bin/opencode \
    --bind "$workdir" "$workdir" \
    "$@"
#    --ro-bind "$HOME/.config" "$HOME/.config" \
#    --file 3 $HOME/.ai‑keys.json \
