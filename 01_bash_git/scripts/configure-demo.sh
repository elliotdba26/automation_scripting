#!/usr/bin/env bash

config="${1:-config/database.conf}"
value="${2:-WARNING}"

if [[ $value != INFO && $value != WARNING && $value != ERROR ]]; then
    echo "Invalid value: $value" >&2
    exit 1
fi

if [[ ! -f "$config" || ! -r "$config" || ! -w "$config" ]]; then
    echo "Cannot read/write config: $config" >&2
    exit 1
fi

count=$(grep -c '^log_level=' "$config") || exit 1

if [[ "$count" != 1 ]]; then
    echo "Expected exactly one log level entry" >&2
    exit 1
fi

if grep -Fxq "log_level=$value" "$config"; then
    echo "Already configured"
    exit 0
fi

tmp=$(mktemp "${config}.XXXXXX") || exit 1
trap 'rm -f -- "$tmp"' EXIT

sed "s/^log_level=.*/log_level=$value/" "$config" > "$tmp" || exit 1

chmod --reference="$config" "$tmp" || exit 1

mv -- "$tmp" "$config" || exit 1

echo "Updated log_level=$value"
