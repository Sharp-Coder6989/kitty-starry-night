# kitty-starry-night

[日本語はこちら](README.ja.md)

![kitty-starry-night demo](assets/demo.gif)

A night-sky screensaver that lives *behind* your text in the [kitty](https://sw.kovidgoyal.net/kitty/) terminal.
Stars twinkle on, a skyline grows window by window, a shooting star crosses the sky, and after a while
everything fades out and starts over. Serves no purpose but to entertain.

It is one file, written in Slang, and uses only kitty's custom shader feature. No browser, no extra program.
Your text is never touched: the shader only draws on pixels that still show the plain background.

> Inspired by the "Starry Night" module of After Dark. This is a from-scratch work: it contains no code or
> artwork from the original or from any other implementation. It is not affiliated with or endorsed by the
> makers of After Dark.

## Requirements

- kitty **0.49** or newer (custom shaders written in Slang)
- Shell integration, only if you want the "command finished" shooting star (it works without it)

## Install

1. Copy `starry-night.slang` to `shaders/starry-night.slang` in your kitty config directory
   (usually `~/.config/kitty/shaders/`).
2. Add this line to `kitty.conf`:

   ```
   custom_shaders starry-night
   ```
3. Reload the config (`ctrl+shift+f5` by default) or restart kitty.

A translucent window (`background_opacity` below 1) works, but dim dots are harder to see against a busy
wallpaper. The shader makes lit pixels opaque to help.

## Settings

Everything you will want to change is in the **SETTINGS** block at the top of `starry-night.slang`.
Edit the numbers, save, and kitty picks the change up on reload.

| Setting | What it does |
|---|---|
| `BRIGHTNESS` | Overall brightness. Lower it if it distracts you. |
| `PIXEL_SCALE` | Size of one scene "pixel". `0` picks one from the window height. |
| `PALETTE` | `0` Original, `1` Windows, `2` Amber, `3` Green, `4` Neon |
| `SEASON` | See below. |
| `SHOW_MOON`, `SHOW_SHOOTING_STAR`, `SHOW_PLANE`, `SHOW_AURORA`, `SHOW_RAIN`, `SHOW_FIREWORKS`, `SHOW_FLASHER` | `true` / `false` for each thing in the sky |
| `COMMAND_STAR` | A shooting star when a command finishes (needs shell integration; every command counts) |
| `CLICK_STAR` | A star where you last clicked the left mouse button |
| `MOON_PHASE` | `0` new moon, `1` full moon, `-1` a different phase every round |

Timing, sizes and colors live in the "Tunables" section right below.

### Seasons

`SEASON` adds one more layer on top of the night sky:

| Value | Season | What you get |
|---|---|---|
| 0 | none | |
| 1 | Christmas | A sleigh with two reindeer (the front one has a red nose) crosses the sky |
| 2 | New Year | Fireworks go up all the time, a few at once |
| 3 | Valentine | Something comes in from the sky and draws a glowing heart |
| 4 | Tanabata | The Milky Way, two stars on either side, and now and then a bridge of light between them |
| 5 | Tsukimi | A big harvest moon with a rabbit on it, and swaying pampas grass at the edges |
| 6 | Sakura | Cherry petals drift down |
| 7 | Halloween | Bats, a witch on her broom, and a vampire |

The shader cannot see the date, so the season is chosen by hand.

## How it works

The picture is a pure function of the pixel position and the time. It keeps no state between frames:
every star, window and shooting star is derived from an integer hash of its cell and of the "cycle" it is
currently in. That is why it can run forever without drifting, and why a round can fade out and restart
cleanly.

kitty does not tell a shader when a click happened, so the click star flashes every 5 seconds instead.

## Contributing

I am sharing this as it is. **Issues are not monitored and pull requests may go unanswered.**
Please fork it and make it yours.

## See also

Other takes on the same screensaver, all independent of this one:
[evangreen/starryn](https://github.com/evangreen/starryn) (Windows),
[lropero/starry-night](https://github.com/lropero/starry-night) (browser),
[rusq/ncscr](https://github.com/rusq/ncscr) (terminal, Go).

## License

GPL-3.0-or-later. See [LICENSE](LICENSE).

Made together with Claude.
