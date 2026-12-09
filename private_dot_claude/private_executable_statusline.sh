#!/usr/bin/env bash
# Claude Code status line: user@host ~/s/path (branch) [nix N] [yazi]
# Claude Code passes the session as JSON on stdin; only the directory is used,
# picked out with sed so that it needs no jq.
input=$(cat)
cwd=$(sed -n 's/.*"current_dir": *"\([^"]*\)".*/\1/p' <<<"$input")
[[ -n $cwd ]] || cwd=$(sed -n 's/.*"cwd": *"\([^"]*\)".*/\1/p' <<<"$input")
[[ -n $cwd ]] || cwd=$PWD

# ~/.local/share/chezmoi -> ~/.l/s/chezmoi
short=$(sed -E "s#^$HOME#~#; s#(\.?[^/])[^/]*/#\1/#g" <<<"$cwd")
branch=$(git --no-optional-locks -C "$cwd" rev-parse --abbrev-ref HEAD 2>/dev/null)

printf '\033[92m%s\033[0m@%s \033[32m%s\033[0m%s\033[33m%s%s\033[0m' \
    "$USER" "$(hostname -s)" "$short" "${branch:+ ($branch)}" \
    "${NIX_SHELL_DEPTH:+ [nix $NIX_SHELL_DEPTH]}" "${YAZI_LEVEL:+ [yazi]}"
