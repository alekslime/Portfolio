# Aleks Lime – Portfolio

My personal portfolio, built as a tribute to the PlayStation 2 startup and system browser. It opens on a black screen with a standby light and a power button. Press it (the light turns from red to green) and a recreation of the PS2 boot animation plays with sound, then it drops into a two-line menu with orbiting lights where you can browse my projects, resume, skills and contact details.

The orbs are also a clock: seven of them, one per day of the week, that merge and separate as the seconds pass and gather where the hour hand points.

## Controls

Arrow keys, mouse wheel or swipe to move. Enter or click to open, Escape or Backspace to go back. M toggles sound, T shows the version screen. Visitors with "reduce motion" turned on still get the intro, but the menu effects are calmer. Enter or Space also powers on.

## Built with

Plain HTML, CSS and JavaScript in a single `index.html`, with no build step and no dependencies. The Eurostile font is embedded in the page; `font/eurostile.ttf` is the source copy.

## Files

- `index.html` – the whole site
- `audio/` – startup, logo, menu ambience and select sounds (see `audio/README.txt`)
- `font/` – the original font file

## Run it locally

Open `index.html` in a browser, or serve the folder with any static server (for example `python -m http.server`) so the audio loads reliably.
