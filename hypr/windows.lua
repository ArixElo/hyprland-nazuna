-- Window rules
-- kitty transparency is set in kitty.conf (background_opacity), so text stays fully opaque.

-- Ignore maximize requests from apps so new windows always tile
-- (kitty was asking to be maximized and covered the other windows).
hl.window_rule({
  name = "suppress-maximize-events",
  match = { class = ".*" },
  suppress_event = "maximize",
})
