import math
import struct
import zlib
import os

def create_png(width, height, get_pixel_rgba, filename):
    raw_data = bytearray()
    for y in range(height):
        raw_data.append(0)  # filter type 0 (None)
        for x in range(width):
            r, g, b, a = get_pixel_rgba(x, y, width, height)
            raw_data.extend((r, g, b, a))
            
    def make_chunk(chunk_type, data):
        return (
            struct.pack(">I", len(data)) +
            chunk_type +
            data +
            struct.pack(">I", zlib.crc32(chunk_type + data) & 0xffffffff)
        )

    header = b"\x89PNG\r\n\x1a\n"
    ihdr = make_chunk(b"IHDR", struct.pack(">IIBBBBB", width, height, 8, 6, 0, 0, 0))
    idat = make_chunk(b"IDAT", zlib.compress(bytes(raw_data), 9))
    iend = make_chunk(b"IEND", b"")

    os.makedirs(os.path.dirname(os.path.abspath(filename)), exist_ok=True)
    with open(filename, "wb") as f:
        f.write(header + ihdr + idat + iend)
    print(f"Generated: {filename} ({width}x{height})")

def paylater_icon_pixel(x, y, width, height):
    # Normalized coords from -1 to 1
    nx = (x / width) * 2 - 1
    ny = (y / height) * 2 - 1
    
    # Distance to squircle boundary: |nx|^3.5 + |ny|^3.5 <= 0.82^3.5
    p = 3.8
    r_val = 0.84
    dist = (abs(nx)**p + abs(ny)**p)**(1/p)
    
    # Anti-aliasing margin
    aa_edge = 0.015
    if dist > r_val + aa_edge:
        return (0, 0, 0, 0) # Transparent outside
    
    alpha_bg = 1.0
    if dist > r_val - aa_edge:
        alpha_bg = max(0.0, min(1.0, (r_val + aa_edge - dist) / (2 * aa_edge)))

    # Gradient from top-left (7C3AED) to bottom-right (4C1D95)
    t = (nx + ny + 2) / 4.0
    r_bg = int(124 * (1 - t) + 76 * t)
    g_bg = int(58 * (1 - t) + 29 * t)
    b_bg = int(237 * (1 - t) + 149 * t)

    # Inner emblem: Stylized 'P'
    # Base spine: x in [-0.38, -0.24], y in [-0.46, 0.46]
    in_spine = (-0.38 <= nx <= -0.22) and (-0.46 <= ny <= 0.46)
    
    # Rounded caps for spine
    if -0.38 <= nx <= -0.22:
        if ny < -0.46:
            dy = ny - (-0.46)
            dx = nx - (-0.30)
            if dx*dx + dy*dy <= 0.08*0.08:
                in_spine = True
        elif ny > 0.46:
            dy = ny - 0.46
            dx = nx - (-0.30)
            if dx*dx + dy*dy <= 0.08*0.08:
                in_spine = True

    # Upper Loop of P: centered around (-0.22, -0.16) to (0.24, -0.16)
    # Outer circle: center (0.02, -0.16), radius 0.32
    # Inner circle: center (0.02, -0.16), radius 0.18
    # Only for x >= -0.22
    in_loop = False
    dx_loop = nx - 0.02
    dy_loop = ny - (-0.16)
    d_loop = math.sqrt(dx_loop*dx_loop + dy_loop*dy_loop)
    if nx >= -0.24 and 0.17 <= d_loop <= 0.33 and dy_loop <= 0.33 and dy_loop >= -0.33:
        in_loop = True

    # Curved growth ribbon (symbolizing BNPL split & flexible future)
    # A smooth curve from (0.02, 0.08) curving down to (0.26, 0.32)
    in_ribbon = False
    dx_rib = nx - 0.08
    dy_rib = ny - 0.22
    d_rib = math.sqrt(dx_rib*dx_rib + dy_rib*dy_rib)
    if nx >= -0.05 and 0.16 <= d_rib <= 0.27 and 0.0 <= ny <= 0.42:
        in_ribbon = True

    # Split milestone accent dots
    # Dot 1: Cyan (0.28, -0.28)
    d1 = math.sqrt((nx - 0.26)**2 + (ny - (-0.28))**2)
    in_dot1 = d1 <= 0.045

    # Dot 2: Mint Green (0.34, 0.05)
    d2 = math.sqrt((nx - 0.35)**2 + (ny - 0.06)**2)
    in_dot2 = d2 <= 0.045

    # Dot 3: Gold (0.16, 0.42)
    d3 = math.sqrt((nx - 0.18)**2 + (ny - 0.42)**2)
    in_dot3 = d3 <= 0.045

    if in_dot1:
        return (56, 189, 248, int(255 * alpha_bg))
    elif in_dot2:
        return (52, 211, 153, int(255 * alpha_bg))
    elif in_dot3:
        return (251, 191, 36, int(255 * alpha_bg))
    elif in_spine or in_loop:
        return (255, 255, 255, int(255 * alpha_bg))
    elif in_ribbon:
        return (233, 213, 255, int(255 * alpha_bg))
    else:
        # Background gradient with subtle vignette
        return (r_bg, g_bg, b_bg, int(255 * alpha_bg))

if __name__ == "__main__":
    print("Generating app icons...")
    create_png(512, 512, paylater_icon_pixel, "assets/icons/app_icon_512.png")
    create_png(192, 192, paylater_icon_pixel, "assets/icons/app_icon_192.png")
    create_png(64, 64, paylater_icon_pixel, "assets/icons/favicon.png")
    print("Icons generated successfully!")
