from pathlib import Path

from PIL import Image, ImageChops, ImageFilter

ROOT = Path(__file__).resolve().parents[1] / "assets"
SIZE = 256
GLOW = (255, 255, 255)
GLOW_ALPHA = 0.4
SHADOW_ALPHA = 1.6


def layer(alpha: Image.Image, color: tuple[int, int, int], blur: float, strength: float) -> Image.Image:
    a = alpha.filter(ImageFilter.GaussianBlur(blur)).point(lambda v: round(min(255, v * strength)))
    out = Image.new("RGBA", alpha.size, color + (0,))
    out.putalpha(a)
    return out


def with_glow(mark: Image.Image, pad: int) -> Image.Image:
    canvas = Image.new("RGBA", (mark.width + 2 * pad, mark.height + 2 * pad), (0, 0, 0, 0))
    canvas.alpha_composite(mark, (pad, pad))
    alpha = canvas.getchannel("A")
    out = Image.new("RGBA", canvas.size, (0, 0, 0, 0))
    out.alpha_composite(layer(alpha, (0, 0, 0), pad * 0.1, SHADOW_ALPHA))
    out.alpha_composite(layer(alpha, GLOW, pad * 0.55, GLOW_ALPHA))
    out.alpha_composite(canvas)
    return out


def fit(img: Image.Image, side: int) -> Image.Image:
    box = img.getbbox()
    img = img.crop(box)
    scale = side / max(img.size)
    img = img.resize((max(1, round(img.width * scale)), max(1, round(img.height * scale))), Image.LANCZOS)
    out = Image.new("RGBA", (side, side), (0, 0, 0, 0))
    out.alpha_composite(img, ((side - img.width) // 2, (side - img.height) // 2))
    return out


mark = Image.open(ROOT / "mark.png").convert("RGBA")
pad = round(max(mark.size) * 0.12)
glowing = with_glow(mark, pad)
bbox = ImageChops.difference(glowing.getchannel("A"), Image.new("L", glowing.size, 0)).point(lambda v: 255 if v > 1 else 0).getbbox()
glowing = glowing.crop(bbox)
icon = fit(glowing, SIZE)
icon.save(ROOT / "icon.png")
icon.save(ROOT / "icon.ico", sizes=[(s, s) for s in (16, 20, 24, 32, 40, 48, 64, 128, 256)])
glowing.save(ROOT / "logo.png")
print("ok", glowing.size)
