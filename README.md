# InfoPanel Layout Fix

An independent compatibility patch for the Elder Scrolls Online add-on
[InfoPanel](https://www.esoui.com/). It fixes:

- information wrapping onto a second line;
- clipped values caused by estimated text widths;
- the empty space left by a hidden framerate meter;
- the residual left-edge gap from the native performance-meter safe area;
- layout resets when the framerate or latency setting changes.

The patch does not include or modify InfoPanel source code.

## Requirements

- The Elder Scrolls Online PC/Mac client
- InfoPanel 1.63

## Installation

1. Install and enable InfoPanel.
2. Extract `InfoPanelLayoutFix` into the ESO `live/AddOns` directory.
3. Enable **InfoPanel Layout Fix** in the in-game add-on list.
4. Run `/reloadui` once.

The final path must be:

```text
live/AddOns/InfoPanelLayoutFix/InfoPanelLayoutFix.txt
```

## Compatibility

The layout is recalculated for every combination of the built-in framerate and
latency switches. It is also restored after InfoPanel refreshes, UI reloads,
zone changes, and performance-setting changes.

## Reporting Issues

Include the following information with a report:

- InfoPanel and InfoPanel Layout Fix versions;
- whether framerate and latency are enabled;
- the full output from `/iplfdebug`;
- the full BugCatcher stack trace;
- a screenshot showing the whole information panel.

## License

MIT. InfoPanel and The Elder Scrolls Online remain the property of their
respective authors and owners. This project is not affiliated with or endorsed
by the InfoPanel authors or ZeniMax Online Studios.
