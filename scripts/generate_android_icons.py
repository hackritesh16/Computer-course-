import os
import re
from PIL import Image, ImageDraw, ImageFilter

SOURCE = "assets/icon/app_icon.jpg"
RES = "android/app/src/main/res"
BG_HEX = "#050507"
BG_RGB = (5, 5, 7)

def ensure_dir(p):
    os.makedirs(p, exist_ok=True)

def fit_square_rgb(img, size, inner_ratio=0.90):
    canvas = Image.new("RGB", (size, size), BG_RGB)
    inner = int(round(size * inner_ratio))
    resized = img.resize((inner, inner), Image.Resampling.LANCZOS)
    # Feather edges gently into obsidian background to avoid visible seam
    mask = Image.new("L", (inner, inner), 0)
    draw = ImageDraw.Draw(mask)
    pad = max(2, inner // 12)
    draw.ellipse((pad, pad, inner - pad, inner - pad), fill=255)
    mask = mask.filter(ImageFilter.GaussianBlur(radius=max(2, inner // 16)))
    offset = (size - inner) // 2
    canvas.paste(resized, (offset, offset), mask)
    return canvas

def make_round(rgb_img):
    size = rgb_img.size[0]
    scale = 4
    big = Image.new("L", (size * scale, size * scale), 0)
    ImageDraw.Draw(big).ellipse((0, 0, size * scale - 1, size * scale - 1), fill=255)
    mask = big.resize((size, size), Image.Resampling.LANCZOS)
    out = rgb_img.convert("RGBA")
    out.putalpha(mask)
    return out

def make_adaptive_foreground(img, size=432, inner_ratio=0.68):
    # Scale emblem comfortably inside Android 108dp safe zone (central 66dp)
    canvas = Image.new("RGBA", (size, size), (0, 0, 0, 0))
    inner = int(round(size * inner_ratio))
    resized = img.convert("RGB").resize((inner, inner), Image.Resampling.LANCZOS)
    pixels = resized.load()
    fg = Image.new("RGBA", (inner, inner), (0, 0, 0, 0))
    fg_px = fg.load()
    cx = cy = inner / 2.0
    max_r = inner * 0.49
    for y in range(inner):
        for x in range(inner):
            r, g, b = pixels[x, y]
            lum = 0.299 * r + 0.587 * g + 0.114 * b
            # Keep glowing gold emblem crisp, fade dark outer background to transparent
            dist = ((x - cx) ** 2 + (y - cy) ** 2) ** 0.5
            radial = max(0.0, min(1.0, (max_r - dist) / (inner * 0.10)))
            lum_alpha = max(0.0, min(1.0, (lum - 14.0) / 38.0))
            alpha = int(round(255 * radial * (0.18 if lum > 10 else 0.0) + 255 * radial * lum_alpha * 0.82))
            if lum > 46:
                alpha = int(round(255 * radial))
            alpha = max(0, min(255, alpha))
            fg_px[x, y] = (r, g, b, alpha)
    offset = (size - inner) // 2
    canvas.paste(fg, (offset, offset), fg)
    return canvas

def make_monochrome(fg_rgba):
    w, h = fg_rgba.size
    src = fg_rgba.load()
    mono = Image.new("RGBA", (w, h), (0, 0, 0, 0))
    dst = mono.load()
    for y in range(h):
        for x in range(w):
            r, g, b, a = src[x, y]
            lum = 0.299 * r + 0.587 * g + 0.114 * b
            if a > 30 and lum > 68:
                strength = max(0, min(255, int((lum - 55) * 1.9)))
                dst[x, y] = (255, 255, 255, strength)
    return mono

def main():
    img = Image.open(SOURCE).convert("RGB")
    # Crop centered square defensively in case aspect ratio ever shifts
    w, h = img.size
    side = min(w, h)
    img = img.crop(((w - side) // 2, (h - side) // 2, (w + side) // 2, (h + side) // 2))

    # 1. Play Store 512x512 master PNG
    play = fit_square_rgb(img, 512, inner_ratio=0.92)
    play.save("playstore-icon-512.png", format="PNG", optimize=True)

    # 2. Legacy + Round launcher icons across all Android densities
    densities = {
        "mdpi": 48,
        "hdpi": 72,
        "xhdpi": 96,
        "xxhdpi": 144,
        "xxxhdpi": 192,
    }
    for density, px in densities.items():
        d = os.path.join(RES, f"mipmap-{density}")
        ensure_dir(d)
        sq = fit_square_rgb(img, px, inner_ratio=0.94)
        sq.save(os.path.join(d, "ic_launcher.png"), format="PNG", optimize=True)
        rd = make_round(sq)
        rd.save(os.path.join(d, "ic_launcher_round.png"), format="PNG", optimize=True)

    # 3. Adaptive Icon foreground + Android 13+ monochrome layers
    drawable_dir = os.path.join(RES, "drawable-xxxhdpi")
    ensure_dir(drawable_dir)
    fg = make_adaptive_foreground(img, size=432, inner_ratio=0.70)
    fg.save(os.path.join(drawable_dir, "ic_launcher_foreground.png"), format="PNG", optimize=True)
    mono = make_monochrome(fg)
    mono.save(os.path.join(drawable_dir, "ic_launcher_monochrome.png"), format="PNG", optimize=True)

    # 4. Adaptive background color resource
    values_dir = os.path.join(RES, "values")
    ensure_dir(values_dir)
    colors_path = os.path.join(values_dir, "colors.xml")
    with open(colors_path, "w", encoding="utf-8") as f:
        f.write(
            '<?xml version="1.0" encoding="utf-8"?>\n'
            '<resources>\n'
            f'    <color name="ic_launcher_background">{BG_HEX}</color>\n'
            '</resources>\n'
        )

    # 5. Adaptive icon XML (v26+) including monochrome (v33+ themed icons)
    anydpi_dir = os.path.join(RES, "mipmap-anydpi-v26")
    ensure_dir(anydpi_dir)
    adaptive_xml = (
        '<?xml version="1.0" encoding="utf-8"?>\n'
        '<adaptive-icon xmlns:android="http://schemas.android.com/apk/res/android">\n'
        '    <background android:drawable="@color/ic_launcher_background" />\n'
        '    <foreground android:drawable="@drawable/ic_launcher_foreground" />\n'
        '    <monochrome android:drawable="@drawable/ic_launcher_monochrome" />\n'
        '</adaptive-icon>\n'
    )
    for name in ("ic_launcher.xml", "ic_launcher_round.xml"):
        with open(os.path.join(anydpi_dir, name), "w", encoding="utf-8") as f:
            f.write(adaptive_xml)

    # 6. Wire roundIcon in AndroidManifest.xml
    manifest = "android/app/src/main/AndroidManifest.xml"
    if os.path.exists(manifest):
        txt = open(manifest, encoding="utf-8").read()
        if "android:roundIcon=" not in txt:
            txt = re.sub(
                r'(android:icon="@mipmap/ic_launcher")',
                r'\1\n        android:roundIcon="@mipmap/ic_launcher_round"',
                txt,
                count=1,
            )
            with open(manifest, "w", encoding="utf-8") as f:
                f.write(txt)

    print("Generated all Android legacy, round, adaptive, monochrome & Play Store icons.")

if __name__ == "__main__":
    main()
