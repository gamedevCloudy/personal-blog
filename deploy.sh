#!/bin/sh
# Build and deploy to the VPS.
set -e
cd "$(dirname "$0")"

WEB_ROOT=/var/www/aayushdev.xyz

usage() {
  echo "Usage: $0 [--server]"
  echo "  (default) Build locally, then rsync to the VPS."
  echo "  --server  Build directly into $WEB_ROOT; run this on the VPS."
}

if [ "$#" -gt 1 ]; then
  usage >&2
  exit 2
fi

case "${1:-}" in
  "")
    mode=rsync
    ;;
  --server)
    mode=server
    ;;
  --help|-h)
    usage
    exit 0
    ;;
  *)
    usage >&2
    exit 2
    ;;
esac

if [ "$mode" = server ]; then
  if [ ! -d "$WEB_ROOT" ]; then
    echo "Web root not found: $WEB_ROOT (run this mode on the VPS)" >&2
    exit 1
  fi
  hugo --minify --cleanDestinationDir --destination "$WEB_ROOT"
  echo "deployed directly to $WEB_ROOT"
else
  hugo --minify --cleanDestinationDir
  rsync -az --delete -e "ssh -i $HOME/.ssh/camphalfblood" public/ baadal@demonkingswarn.live:"$WEB_ROOT"/
  echo "deployed via rsync"
fi
