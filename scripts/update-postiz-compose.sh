#!/usr/bin/env sh
set -eu

POSTIZ_COMPOSE_REF="${POSTIZ_COMPOSE_REF:-main}"
BASE_URL="https://raw.githubusercontent.com/gitroomhq/postiz-docker-compose/${POSTIZ_COMPOSE_REF}"

download() {
  url="$1"
  target="$2"

  if command -v curl >/dev/null 2>&1; then
    curl -fsSL "$url" -o "$target"
    return
  fi

  if command -v wget >/dev/null 2>&1; then
    wget -qO "$target" "$url"
    return
  fi

  printf '%s\n' "Fehler: curl oder wget wird benoetigt." >&2
  exit 1
}

tmp_compose="$(mktemp)"
tmp_dynamic="$(mktemp)"
trap 'rm -f "$tmp_compose" "$tmp_dynamic"' EXIT

download "${BASE_URL}/docker-compose.yaml" "$tmp_compose"
download "${BASE_URL}/dynamicconfig/development-sql.yaml" "$tmp_dynamic"

mkdir -p dynamicconfig
cp "$tmp_compose" docker-compose.yml
cp "$tmp_dynamic" dynamicconfig/development-sql.yaml

printf '%s\n' "Postiz-Upstream-Dateien aktualisiert von Ref: ${POSTIZ_COMPOSE_REF}"
printf '%s\n' "Naechster Schritt: docker compose config -q"
