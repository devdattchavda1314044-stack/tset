"""Render splash_preview.html to udur_splash.gif.

    python render_splash.py

Needs Pillow, Playwright and an installed Google Chrome.
"""
import io
from pathlib import Path

from PIL import Image
from playwright.sync_api import sync_playwright

HERE = Path(__file__).resolve().parent
SOURCE = HERE / "splash_preview.html"
OUTPUT = HERE / "udur_splash.gif"

WIDTH, HEIGHT = 1100, 471          # matches the 1542 x 660 viewBox
SUPERSAMPLE = 2
FRAME_MS = 40                      # 25 fps

WHITE = (255, 255, 255)
INK = (0x1E, 0x1D, 0x2B)
ACCENT = (0xFC, 0x4D, 0x59)

# strip the preview chrome so the drawing fills the viewport exactly
CAPTURE_CSS = f"""
  .bar {{ display:none }}
  .stage {{ display:block; height:auto; min-height:0; padding:0 }}
  svg {{ width:{WIDTH}px !important; height:{HEIGHT}px !important }}
"""


def capture_frames():
    """Return every frame of the timeline as an RGB image."""
    with sync_playwright() as p:
        browser = p.chromium.launch(channel="chrome")
        page = browser.new_page(
            viewport={"width": WIDTH, "height": HEIGHT},
            device_scale_factor=SUPERSAMPLE,
        )
        page.goto(SOURCE.as_uri())
        page.add_style_tag(content=CAPTURE_CSS)
        page.evaluate("document.fonts.ready")
        total_ms = round(page.evaluate("T.END") * 1000)

        frames = []
        for ms in range(0, total_ms, FRAME_MS):
            page.evaluate("s => window.__setTime(s)", ms / 1000)
            shot = Image.open(io.BytesIO(page.screenshot()))
            frames.append(shot.convert("RGB").resize(
                (WIDTH, HEIGHT), Image.Resampling.LANCZOS))
        browser.close()
    return frames


def ramp(start, end, steps):
    return [tuple(round(a + (b - a) * i / steps) for a, b in zip(start, end))
            for i in range(1, steps + 1)]


def brand_palette():
    """Fixed palette, so the brand colours come out exact in every frame."""
    # Pillow matches fixed palettes at reduced precision: ramp steps closer
    # than about 4 levels would turn the white background grey.
    colours = [WHITE] + ramp(WHITE, INK, 32) + ramp(WHITE, ACCENT, 24)
    flat = [channel for colour in colours for channel in colour]
    flat += list(WHITE) * (256 - len(colours))
    palette = Image.new("P", (1, 1))
    palette.putpalette(flat)
    return palette


def merge_repeats(frames):
    """Collapse identical neighbouring frames into one longer frame."""
    kept, durations = [], []
    for frame in frames:
        if kept and frame.tobytes() == kept[-1].tobytes():
            durations[-1] += FRAME_MS
        else:
            kept.append(frame)
            durations.append(FRAME_MS)
    return kept, durations


def main():
    palette = brand_palette()
    indexed = [f.quantize(palette=palette, dither=Image.Dither.NONE)
               for f in capture_frames()]
    frames, durations = merge_repeats(indexed)
    frames[0].save(OUTPUT, save_all=True, append_images=frames[1:],
                   duration=durations, loop=0, optimize=False)
    print(f"{OUTPUT.name}: {len(frames)} frames, {sum(durations)} ms, "
          f"{OUTPUT.stat().st_size // 1024} KB")


if __name__ == "__main__":
    main()
