#!/usr/bin/env python3
"""Build synthetic scanned-style AUST exam-routine fixtures (AU2-16/17/25, AU2-22).

Two variants, both from the same page image:
  noisy     image + a deliberately corrupted OCR text layer  (models AU2-25:
            scanner-produced PDF whose text layer exists but date digits are unreliable)
  image-only  image with no text layer at all                 (models AU2-22 / E7:
            0 extractable characters)

The noise is HAND-AUTHORED (fixed digit/letter confusions, seeded), not sampled from
real scans — the real noise distribution is unknown. Requires Pillow + numpy.

Usage:  python3 make_synthetic_exam_scan.py [outdir]
Verify: pdftotext out/exam-scan-noisy-textlayer.pdf -     # corrupted text appears
        pdftotext out/exam-scan-image-only.pdf - | wc -c # must be 0
"""
import sys, io, pathlib, random, datetime

import numpy as np
from PIL import Image, ImageDraw, ImageFont, ImageFilter

TITLE = "Semester Final Examination Routine, Fall 2025 (synthetic fixture)"
ROOM_TIME = "Room No: X-501    Time: 2.00 pm - 5.00 pm"   # synthetic room; 3-hour slot models AU2-16
COLS = ["Date", "Day", "Course No", "Course Name"]
ROWS = [("13/12/2025", "CSX 4101", "Compiler Design (synthetic)"),
        ("14/12/2025", "CSX 4103", "Distributed Systems (synthetic)"),
        ("15/12/2025", "CSX 4105", "Machine Learning (synthetic)"),
        ("16/12/2025", "CSX 4107", "Digital Image Processing (synthetic)"),
        ("18/12/2025", "CSX 4109", "Software Engineering (synthetic)"),
        ("20/12/2025", "CSX 4111", "Computer Networks (synthetic)"),
        ("21/12/2025", "CSX 4201", "Project / Thesis (synthetic)")]
W_PX, H_PX, DPI_SCALE = 1240, 1754, 2.0   # A4 at ~150 dpi


def day_name(d):
    dd, mm, yyyy = (int(x) for x in d.split("/"))
    return datetime.date(yyyy, mm, dd).strftime("%a").upper()


def font(size):
    for p in ("/usr/share/fonts/truetype/dejavu/DejaVuSans.ttf",
              "/usr/share/fonts/truetype/dejavu/DejaVuSansMono.ttf"):
        try:
            return ImageFont.truetype(p, size)
        except OSError:
            pass
    return ImageFont.load_default()


def render_page():
    """Clean page image of the exam table, before scan degradation."""
    img = Image.new("L", (W_PX, H_PX), 245)
    d = ImageDraw.Draw(img)
    d.text((90, 90), TITLE, font=font(30), fill=20)
    d.text((90, 140), ROOM_TIME, font=font(26), fill=20)
    x0, y0, col_x = 90, 220, [90, 300, 460, 700]
    for x, name in zip(col_x, COLS):
        d.text((x, y0), name, font=font(24), fill=10)
    d.line([(90, y0 + 40), (1150, y0 + 40)], fill=40, width=2)
    y = y0 + 60
    for date, code, name in ROWS:
        for x, val in zip(col_x, [date, day_name(date), code, name]):
            d.text((x, y), val, font=font(22), fill=25)
        y += 60
    return img


def degrade(img, seed=7):
    """Make it look scanned: skew, uneven brightness, noise, soft blur."""
    rng = np.random.default_rng(seed)
    img = img.rotate(-0.9, resample=Image.BICUBIC, fillcolor=245)
    a = np.asarray(img).astype(np.float32)
    yy = np.linspace(0, 1, a.shape[0])[:, None]
    a *= (0.93 + 0.07 * np.cos(yy * np.pi))          # uneven lamp brightness
    a += rng.normal(0, 7.0, a.shape)                  # sensor noise
    img = Image.fromarray(np.clip(a, 0, 255).astype(np.uint8), "L")
    return img.filter(ImageFilter.GaussianBlur(0.6))


def ocr_noise(text, seed=11, rate=0.14):
    """Hand-authored OCR-style corruption; deterministic."""
    rnd = random.Random(seed)
    conf = {"0": "O", "1": "l", "5": "S", "8": "B", "6": "G", "2": "Z", "O": "0", "I": "1"}
    out = []
    for ch in text:
        if ch in conf and rnd.random() < rate:
            out.append(conf[ch])
        elif ch == " " and rnd.random() < rate * 0.5:
            continue                                  # dropped space
        else:
            out.append(ch)
    return "".join(out)


def build_pdf(jpeg, text_layer):
    """Minimal PDF: page image (DCTDecode) plus an optional invisible text layer."""
    pw, ph = 595, 842
    objs = {}
    objs[1] = b"<< /Type /Catalog /Pages 2 0 R >>"
    objs[2] = b"<< /Type /Pages /Kids [5 0 R] /Count 1 >>"
    objs[3] = b"<< /Type /Font /Subtype /Type1 /BaseFont /Courier >>"
    objs[4] = (b"<< /Type /XObject /Subtype /Image /Width %d /Height %d "
               b"/ColorSpace /DeviceGray /BitsPerComponent 8 /Filter /DCTDecode /Length %d >>\nstream\n"
               % (W_PX, H_PX, len(jpeg))) + jpeg + b"\nendstream"
    ops = [f"q {pw} 0 0 {ph} 0 0 cm /Im0 Do Q"]
    if text_layer:
        ops.append("BT /F1 8 Tf 3 Tr")               # 3 Tr = invisible (OCR layer)
        for x_px, y_px, s in text_layer:
            x = pw * x_px / W_PX
            y = ph * (1 - y_px / H_PX)
            esc = s.replace("\\", r"\\").replace("(", r"\(").replace(")", r"\)")
            ops.append(f"1 0 0 1 {x:.1f} {y:.1f} Tm ({esc}) Tj")
        ops.append("ET")
    stream = "\n".join(ops).encode("latin-1", "replace")
    objs[6] = b"<< /Length %d >>\nstream\n%s\nendstream" % (len(stream), stream)
    objs[5] = (f"<< /Type /Page /Parent 2 0 R /MediaBox [0 0 {pw} {ph}] "
               f"/Resources << /Font << /F1 3 0 R >> /XObject << /Im0 4 0 R >> >> "
               f"/Contents 6 0 R >>").encode()
    buf = bytearray(b"%PDF-1.4\n")
    off = {}
    for num in sorted(objs):
        off[num] = len(buf)
        buf += b"%d 0 obj\n" % num + objs[num] + b"\nendobj\n"
    xref = len(buf)
    count = max(objs) + 1
    buf += b"xref\n0 %d\n0000000000 65535 f \n" % count
    for num in range(1, count):
        buf += b"%010d 00000 n \n" % off[num]
    buf += b"trailer\n<< /Size %d /Root 1 0 R >>\nstartxref\n%d\n%%%%EOF\n" % (count, xref)
    return bytes(buf)


def text_layer_rows():
    rows = [(90, 90, ocr_noise(TITLE, 3)), (90, 140, ocr_noise(ROOM_TIME, 5))]
    y = 220 + 60
    for i, (date, code, name) in enumerate(ROWS):
        rows.append((90, y, ocr_noise(f"{date} {day_name(date)} {code} {name}", 20 + i)))
        y += 60
    return rows


if __name__ == "__main__":
    outdir = pathlib.Path(sys.argv[1] if len(sys.argv) > 1 else "out")
    outdir.mkdir(parents=True, exist_ok=True)
    buf = io.BytesIO()
    degrade(render_page()).save(buf, "JPEG", quality=55)
    jpeg = buf.getvalue()
    for variant, layer in (("noisy-textlayer", text_layer_rows()), ("image-only", None)):
        p = outdir / f"exam-scan-{variant}.pdf"
        p.write_bytes(build_pdf(jpeg, layer))
        print(f"wrote {p} ({p.stat().st_size} bytes)")
