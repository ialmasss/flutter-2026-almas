"""Draws the app icon and splash images (Practice 14, Level 4).

Run from the project root:  python tool/make_assets.py
Then:  dart run flutter_launcher_icons
       dart run flutter_native_splash:create
"""

from pathlib import Path

from PIL import Image, ImageDraw

BLUE = (30, 136, 229)  # #1E88E5, same colour as in pubspec.yaml
WHITE = (255, 255, 255)
LIGHT = (187, 222, 251)  # #BBDEFB, the second person
SS = 4  # supersampling for smooth edges

ROOT = Path(__file__).resolve().parent.parent


def draw_people(draw: ImageDraw.ImageDraw, cx: float, cy: float, size: float) -> None:
    """Two people (a 'users' glyph) centred at (cx, cy), fitting in `size`."""

    def person(px: float, py: float, s: float, color) -> None:
        head_r = s * 0.20
        draw.ellipse(
            [px - head_r, py - s * 0.48, px + head_r, py - s * 0.48 + 2 * head_r],
            fill=color,
        )
        body_w = s * 0.62
        body_top = py - s * 0.02
        draw.rounded_rectangle(
            [px - body_w / 2, body_top, px + body_w / 2, body_top + s * 0.50],
            radius=s * 0.24,
            fill=color,
        )

    # back person (smaller, lighter), then front person
    person(cx + size * 0.20, cy - size * 0.04, size * 0.72, LIGHT)
    person(cx - size * 0.12, cy + size * 0.04, size * 0.88, WHITE)


def render(size: int, bg, glyph: float, circle: float | None = None) -> Image.Image:
    big = size * SS
    mode = "RGB" if bg is not None else "RGBA"
    img = Image.new(mode, (big, big), bg if bg is not None else (0, 0, 0, 0))
    d = ImageDraw.Draw(img)
    c = big / 2
    if circle is not None:
        r = big * circle / 2
        d.ellipse([c - r, c - r, c + r, c + r], fill=BLUE)
    draw_people(d, c, c, big * glyph)
    return img.resize((size, size), Image.LANCZOS)


def main() -> None:
    icon_dir = ROOT / "assets" / "icon"
    splash_dir = ROOT / "assets" / "splash"
    icon_dir.mkdir(parents=True, exist_ok=True)
    splash_dir.mkdir(parents=True, exist_ok=True)

    # Full icon: opaque square, no alpha (iOS rule), 1024x1024.
    render(1024, BLUE, 0.62).save(icon_dir / "icon.png")
    # Adaptive foreground: transparent, glyph inside the 66% safe zone.
    render(1024, None, 0.42).save(icon_dir / "icon_foreground.png")
    # Splash image on the blue splash background.
    render(768, None, 0.62).save(splash_dir / "splash.png")
    # Android 12: 1152x1152, icon inside a 768 circle.
    render(1152, None, 0.36, circle=768 / 1152).save(
        splash_dir / "splash_android12.png"
    )
    print("assets written")


if __name__ == "__main__":
    main()
