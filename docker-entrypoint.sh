#!/bin/sh
# Replaces the placeholders Dockerfile.prebuilt was built with. A second start finds none and changes nothing.
set -eu

if [ "${1:-}" = node ]; then
  : "${NEXT_PUBLIC_SUPABASE_URL:?}" "${NEXT_PUBLIC_SUPABASE_ANON_KEY:?}" "${NEXT_PUBLIC_SITE_URL:?}"
  grep -rlE 'wacrm-supabase-url\.invalid|wacrm-supabase-anon-key|wacrm-site-url\.invalid' /app/.next /app/server.js | while read -r file; do
    sed -i \
      -e "s|https://wacrm-supabase-url\.invalid|$NEXT_PUBLIC_SUPABASE_URL|g" \
      -e "s|wacrm-supabase-anon-key|$NEXT_PUBLIC_SUPABASE_ANON_KEY|g" \
      -e "s|https://wacrm-site-url\.invalid|$NEXT_PUBLIC_SITE_URL|g" "$file"
  done
fi

exec "$@"
