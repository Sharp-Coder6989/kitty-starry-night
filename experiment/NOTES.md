# Experiments

Small tests to find out what kitty can do before changing the main shader.
Copy the files you need into `~/.config/kitty/shaders/` (and `gen-season.py` into `~/.config/kitty/`).

## 1. Click animation

kitty.conf (comment out any other `custom_shaders` line):

    custom_shaders exp-click.pipeline

Click anywhere with the left button. A star should flash there at once and fade out in 2.5 seconds.

## 2a. Setting SEASON from a pipeline

    custom_shaders exp-season.pipeline

A coloured strip appears at the top. Change `var int SEASON = 4` in `exp-season.pipeline`
(1 red, 2 gold, 3 pink, 4 blue, 5 yellow, 6 light pink, 7 orange), reload, and the colour should follow.

## 2b. Setting SEASON from the date

    geninclude gen-season.py

(no `custom_shaders` line of your own). Start kitty: the strip should have the colour of today's season,
or no strip in a month with no season. To force a season: `STARRY_SEASON=3 kitty`.
