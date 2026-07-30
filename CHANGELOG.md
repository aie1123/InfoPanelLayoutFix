# Changelog

## 1.0.1 - 2026-07-30

- Remove the remaining left-edge gap when framerate is disabled without hiding the latency icon.
- Keep the panel in place when framerate or latency settings change and after zone transitions.
- Measure rendered rich text, including inline icons and number separators, to prevent right-edge clipping.
- Resize the optional experience, alliance point, and Tel Var rate display for changing values.
- Restore widths and anchors when InfoPanel's periodic refresh overwrites the corrected layout.
- Preserve normal horizontal dragging when the panel is positioned away from the left edge.
- Add `/iplfdebug` diagnostics for layout issue reports.

## 1.0.0 - 2026-07-26

- Force InfoPanel information onto one line.
- Measure rendered text instead of estimating width by character count.
- Remove spacing reserved for hidden performance meters.
- Preserve the layout when framerate or latency settings change.
- Reapply the layout after InfoPanel updates and zone changes.
