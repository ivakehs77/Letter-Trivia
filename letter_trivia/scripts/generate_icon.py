from pathlib import Path
from PIL import Image, ImageDraw

OUTPUT = Path(__file__).resolve().parent.parent / "assets/images/icon.png"


def main():
    OUTPUT.parent.mkdir(parents=True, exist_ok=True)

    size = 1024
    image = Image.new("RGBA", (size, size), (255, 245, 248, 255))
    draw = ImageDraw.Draw(image)

    center = size // 2
    base_radius = 420
    draw.ellipse(
        [
            center - base_radius,
            center - base_radius,
            center + base_radius,
            center + base_radius,
        ],
        fill=(255, 61, 113, 255),
    )

    slice_radius = 340
    for i in range(6):
        start = i * 60 - 15
        end = i * 60 + 15
        color = (255, 196, 0, 255) if i % 2 == 0 else (255, 255, 255, 255)
        draw.pieslice(
            [
                center - slice_radius,
                center - slice_radius,
                center + slice_radius,
                center + slice_radius,
            ],
            start=start,
            end=end,
            fill=color,
        )

    hub_radius = 130
    draw.ellipse(
        [
            center - hub_radius,
            center - hub_radius,
            center + hub_radius,
            center + hub_radius,
        ],
        fill=(255, 255, 255, 255),
    )

    image.save(OUTPUT)
    print(f"Icon generated at {OUTPUT}")


if __name__ == "__main__":
    main()






