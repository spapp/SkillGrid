#!/usr/bin/env python3
"""Draws the SkillGrid logo: a 3x3 grid of rounded tiles on an indigo-violet gradient. The lit tiles
climb like stairs from bottom-left to top-right (skills growing); the top-right tile is amber (the goal);
the other tiles stay faint so the whole grid still reads.

Needs Pillow. Run with any Python that has it, e.g. a throwaway venv:
    python3 -m venv /tmp/v && /tmp/v/bin/pip install pillow && /tmp/v/bin/python tool/make_logo.py
Writes into assets/images/:
    app_icon.png          1024 full icon (iOS, web, legacy Android)
    icon_background.png   1024 gradient only (Android adaptive background)
    icon_foreground.png   1024 mark on transparent, inside the adaptive safe zone
    splash_logo.png       768 mark on transparent (native and in-app splash)
Then: dart run flutter_launcher_icons && dart run flutter_native_splash:create
"""
import os
from PIL import Image, ImageDraw

HERE = os.path.dirname(os.path.abspath(__file__))
OUT = os.path.join(os.path.dirname(HERE), 'assets', 'images')

START = (0x3B, 0x4C, 0xCA)   # indigo, same as the app hero
END = (0x7C, 0x3A, 0xED)     # violet
WHITE = (255, 255, 255, 255)
FAINT = (255, 255, 255, 64)
AMBER = (0xFF, 0xC8, 0x57, 255)
SS = 4                        # supersampling factor

# (row, column) from the top-left; row 0 is the top row.
LIT = {(2, 0), (2, 1), (2, 2), (1, 1), (1, 2)}
GOAL = (0, 2)


def gradient(size):
    img = Image.new('RGB', (size, size))
    px = img.load()
    for y in range(size):
        for x in range(size):
            t = (x + y) / (2 * (size - 1))
            px[x, y] = tuple(round(a + (b - a) * t) for a, b in zip(START, END))
    return img


def mark(size, scale):
    """The grid drawn in a 1024 design box, shrunk by `scale` around the centre."""
    big = size * SS
    img = Image.new('RGBA', (big, big), (0, 0, 0, 0))
    k = big / 1024 * scale
    off = big * (1 - scale) / 2
    tile, gap, radius = 176, 40, 44
    span = 3 * tile + 2 * gap
    left = top = (1024 - span) / 2
    for r in range(3):
        for c in range(3):
            colour = AMBER if (r, c) == GOAL else WHITE if (r, c) in LIT else FAINT
            x0 = off + (left + c * (tile + gap)) * k
            y0 = off + (top + r * (tile + gap)) * k
            layer = Image.new('RGBA', (big, big), (0, 0, 0, 0))
            ImageDraw.Draw(layer).rounded_rectangle(
                (x0, y0, x0 + tile * k, y0 + tile * k), radius=radius * k, fill=colour)
            img.alpha_composite(layer)
    return img.resize((size, size), Image.LANCZOS)


def main():
    os.makedirs(OUT, exist_ok=True)
    bg = gradient(1024)
    bg.save(os.path.join(OUT, 'icon_background.png'))
    icon = bg.convert('RGBA')
    icon.alpha_composite(mark(1024, 0.92))
    icon.convert('RGB').save(os.path.join(OUT, 'app_icon.png'))
    mark(1024, 0.62).save(os.path.join(OUT, 'icon_foreground.png'))
    mark(768, 1.0).save(os.path.join(OUT, 'splash_logo.png'))
    print('wrote app_icon, icon_background, icon_foreground, splash_logo in', OUT)


if __name__ == '__main__':
    main()
