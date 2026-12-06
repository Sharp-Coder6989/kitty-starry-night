#!/usr/bin/env python3
# SPDX-License-Identifier: GPL-3.0-or-later
# Experiment 2b: pick the season from today's date.
# kitty runs this script through "geninclude gen-season.py" in kitty.conf and
# reads what it prints as part of the configuration. It writes a pipeline file
# for the season and prints the line that selects it.
#
# To test without waiting for the right date, set the environment variable
# STARRY_SEASON to a number from 0 to 7 before starting kitty.
import datetime
import os
import sys

SHADER = "exp-season"   # change to "starry-night" once the experiment works


def season_for(day):
    md = (day.month, day.day)
    if (12, 1) <= md <= (12, 25):
        return 1   # Christmas
    if md >= (12, 26) or md <= (1, 7):
        return 2   # New Year
    if (2, 1) <= md <= (2, 14):
        return 3   # Valentine
    if (7, 1) <= md <= (7, 7):
        return 4   # Tanabata
    if (9, 10) <= md <= (10, 10):
        return 5   # Tsukimi
    if (3, 20) <= md <= (4, 15):
        return 6   # Sakura
    if (10, 20) <= md <= (10, 31):
        return 7   # Halloween
    return 0


def main():
    forced = os.environ.get("STARRY_SEASON", "")
    season = int(forced) if forced.isdigit() else season_for(datetime.date.today())
    config_dir = os.environ.get("KITTY_CONFIG_DIRECTORY") or os.path.expanduser("~/.config/kitty")
    path = os.path.join(config_dir, "shaders", "auto-season.pipeline")
    with open(path, "w") as f:
        f.write("# Written by gen-season.py. Do not edit.\n")
        f.write("var int SEASON = %d\n" % season)
        f.write("startgroup\n    shaders %s\nendgroup\n" % SHADER)
    sys.stdout.write("custom_shaders auto-season.pipeline\n")


main()
