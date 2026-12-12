source "/Users/jwinter/.rover/env"
. "$HOME/.cargo/env"

# BEGIN Travel Hacking Toolkit: load the existing Seats.aero key at runtime
if [[ -z "${SEATS_AERO_API_KEY:-}" && -r "$HOME/.seats_aero_key" ]]; then
  export SEATS_AERO_API_KEY="$(< "$HOME/.seats_aero_key")"
fi
# END Travel Hacking Toolkit

# Vite+ bin (https://viteplus.dev)
. "/Users/jwinter/.config/vite-plus/env"
