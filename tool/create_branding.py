from PIL import Image, ImageDraw
from pathlib import Path
import math

folder = Path("assets/branding")
folder.mkdir(parents=True, exist_ok=True)

FOREST = "#294B38"
IVORY = "#F8F4E8"
OCEAN = "#438F89"
SUN = "#E5B76B"
OLIVE = "#A7B99A"
SAND = "#DCC7A2"

def create_logo(filename, background, foreground, scale=1):
    size = 2048

    image = Image.new("RGBA", (size, size), background)
    draw = ImageDraw.Draw(image)

    def point(x, y):
        return (
            round((100 + (x - 100) * scale) * size / 200),
            round((100 + (y - 100) * scale) * size / 200),
        )

    def polygon(points, color):
        draw.polygon(
            [point(x, y) for x, y in points],
            fill=color,
        )

    def ellipse(x1, y1, x2, y2, fill=None, outline=None, width=1):
        draw.ellipse(
            [point(x1, y1), point(x2, y2)],
            fill=fill,
            outline=outline,
            width=max(1, round(width * size / 200 * scale)),
        )

    def wave(start, end, y, amplitude, color, width):
        points = []

        for x in range(start, end + 1):
            offset = amplitude * math.sin(
                (x - start) * math.pi / 21
            )
            points.append(point(x, y + offset))

        draw.line(
            points,
            fill=color,
            width=max(1, round(width * size / 200 * scale)),
            joint="curve",
        )

    ellipse(
        32, 32, 168, 168,
        outline=foreground,
        width=1.5,
    )

    ellipse(106, 50, 142, 86, fill=SUN)

    polygon(
        [(40, 117), (79, 66), (117, 117)],
        OLIVE,
    )

    polygon(
        [(83, 117), (118, 83), (159, 117)],
        foreground,
    )

    wave(38, 162, 126, 5, OCEAN, 6)
    wave(52, 148, 143, 4, foreground, 3)

    image = image.resize(
        (1024, 1024),
        Image.Resampling.LANCZOS,
    )

    if background != (0, 0, 0, 0):
        image = image.convert("RGB")

    image.save(folder / filename)

create_logo(
    "app_icon.png",
    FOREST,
    IVORY,
)

create_logo(
    "adaptive_foreground.png",
    (0, 0, 0, 0),
    IVORY,
    scale=0.75,
)

create_logo(
    "splash_logo.png",
    (0, 0, 0, 0),
    FOREST,
    scale=0.75,
)

create_logo(
    "splash_dark.png",
    (0, 0, 0, 0),
    IVORY,
    scale=0.75,
)

print("Wonderwall branding created successfully")

for path in folder.glob("*.png"):
    print(path)
