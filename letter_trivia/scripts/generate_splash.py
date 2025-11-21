from pathlib import Path
from PIL import Image, ImageDraw, ImageFont
import os

OUTPUT_PATH = Path(__file__).resolve().parent.parent / "assets/images/splash.png"

WIDTH, HEIGHT = 1024, 1024
GRADIENT_TOP = (255, 245, 248)
GRADIENT_BOTTOM = (255, 253, 231)
PRIMARY_PINK = (255, 61, 113)
PRIMARY_ORANGE = (255, 196, 0)
TEXT_COLOR = (255, 255, 255)
TAGLINE_COLOR = (255, 208, 0)

FONT_CANDIDATES = [
    "/System/Library/Fonts/Supplemental/Arial Bold.ttf",
    "/Library/Fonts/Arial Bold.ttf",
    "/System/Library/Fonts/Supplemental/Futura.ttc",
    "/System/Library/Fonts/Supplemental/Helvetica Neue.ttc",
]

def create_gradient_background():
    image = Image.new("RGB", (WIDTH, HEIGHT), GRADIENT_TOP)
    draw = ImageDraw.Draw(image)
    for y in range(HEIGHT):
        ratio = y / HEIGHT
        r = int(GRADIENT_TOP[0] * (1 - ratio) + GRADIENT_BOTTOM[0] * ratio)
        g = int(GRADIENT_TOP[1] * (1 - ratio) + GRADIENT_BOTTOM[1] * ratio)
        b = int(GRADIENT_TOP[2] * (1 - ratio) + GRADIENT_BOTTOM[2] * ratio)
        draw.line([(0, y), (WIDTH, y)], fill=(r, g, b))
    return image


def draw_artwork(image: Image.Image) -> Image.Image:
    draw = ImageDraw.Draw(image)

    circle_radius = 280
    circle_center = (WIDTH // 2, HEIGHT // 2)
    circle_bbox = [
        circle_center[0] - circle_radius,
        circle_center[1] - circle_radius,
        circle_center[0] + circle_radius,
        circle_center[1] + circle_radius,
    ]
    draw.ellipse(circle_bbox, fill=PRIMARY_PINK)

    spinner_radius = 220
    for i in range(6):
        angle = i * 60
        start_angle = angle - 15
        end_angle = angle + 15
        draw.pieslice(
            [
                circle_center[0] - spinner_radius,
                circle_center[1] - spinner_radius,
                circle_center[0] + spinner_radius,
                circle_center[1] + spinner_radius,
            ],
            start=start_angle,
            end=end_angle,
            fill=PRIMARY_ORANGE if i % 2 == 0 else TEXT_COLOR,
        )

    knob_radius = 50
    knob_bbox = [
        circle_center[0] - knob_radius,
        circle_center[1] - knob_radius,
        circle_center[0] + knob_radius,
        circle_center[1] + knob_radius,
    ]
    draw.ellipse(knob_bbox, fill=TEXT_COLOR)

    font_path = next((path for path in FONT_CANDIDATES if Path(path).exists()), None)
    title_font_size = 170
    subtitle_font_size = 64
    title_font = (
        ImageFont.truetype(font_path, title_font_size) if font_path else ImageFont.load_default()
    )
    subtitle_font = (
        ImageFont.truetype(font_path, subtitle_font_size) if font_path else ImageFont.load_default()
    )

    title = "LETTER TRIVIA"
    text_bbox = draw.textbbox((0, 0), title, font=title_font)
    text_width = text_bbox[2] - text_bbox[0]
    text_height = text_bbox[3] - text_bbox[1]
    text_position = (WIDTH // 2 - text_width // 2, HEIGHT - 240)
    draw.rounded_rectangle(
        [
            text_position[0] - 80,
            text_position[1] - 40,
            text_position[0] + text_width + 80,
            text_position[1] + text_height + 40,
        ],
        radius=90,
        fill=PRIMARY_PINK,
    )
    draw_text_with_spacing(
        draw,
        title,
        (text_position[0], text_position[1]),
        title_font,
        TEXT_COLOR,
        spacing=4,
    )

    subtitle = "Spin • Think • Score"
    subtitle_bbox = draw.textbbox((0, 0), subtitle, font=subtitle_font)
    subtitle_width = subtitle_bbox[2] - subtitle_bbox[0]
    subtitle_position = (
        WIDTH // 2 - subtitle_width // 2,
        text_position[1] + text_height + 15,
    )
    draw.text(subtitle_position, subtitle, fill=TAGLINE_COLOR, font=subtitle_font)

    return image


def draw_text_with_spacing(draw: ImageDraw.ImageDraw, text: str, position, font, fill, spacing=0):
    x, y = position
    for char in text:
        draw.text((x, y), char, font=font, fill=fill)
        char_width = draw.textlength(char, font=font)
        x += char_width + spacing


def main():
    OUTPUT_PATH.parent.mkdir(parents=True, exist_ok=True)
    image = create_gradient_background()
    image = draw_artwork(image)
    image.save(OUTPUT_PATH)
    print(f"Splash artwork generated at {OUTPUT_PATH}")


if __name__ == "__main__":
    main()

