## Chrome theme

`chrome-theme/` — a local theme extension (frame, toolbar, tabs, new-tab-page
colors) matching the Tokyo Compact palette. Chrome has no scripted way to
install this — no policy sets a local file as the New Tab background, and
unpacked extensions can't be force-loaded without an enterprise-managed
profile — so this is a one-time manual step per machine, not something
`install.sh` can do:

1. `chrome://extensions`
2. Enable **Developer mode** (top right)
3. **Load unpacked** → select `browser/chrome-theme/`

After editing `manifest.json`, bump `version` and hit **Reload** on the
extension card — Chrome keeps a `Cached Theme.pak` and won't repaint until the
version changes.

### Accent

Chrome has no theme key for a tab underline or stroke, so the active tab is
marked two ways instead: `toolbar` (which is also the active tab's fill) sits
one step lighter than `frame`, and `tab_text` uses `#7aa2f7` while inactive
tabs stay muted. The same blue carries the new-tab links and headers.

That blue is the accent omarchy's tokyo-night declares in its `colors.toml`,
and matches `Ansi 4 Color` in `terminal/tokyo-compact-profile.json`. The green
on omarchy's focused windows is not part of the palette — it comes from
Hyprland's `$activeBorderColor` gradient, which is theme-independent.

| Key | Color | |
|---|---|---|
| `frame` | `#16161e` | window frame, inactive tab strip |
| `toolbar` | `#24283b` | toolbar + active tab fill |
| `omnibox_background` | `#1a1b26` | address bar |
| `tab_text` | `#7aa2f7` | active tab — accent |
| `tab_background_text` | `#565f89` | inactive tabs |

The new-tab background image can't be bundled in the theme: Chrome's classic
`theme_ntp_background` image key doesn't scale to fit the viewport (it draws
the file at native resolution, positioned by `ntp_background_alignment`), so
a full-size wallpaper just shows a zoomed-in crop. Set it by hand instead,
where Chrome does scale it properly — Customize Chrome (bottom right of a
new tab) → Background → Upload from device →
`terminal/wallpaper/tokyo-compact-browser.png`. The theme's `ntp_background`
color only shows where no image is set.
