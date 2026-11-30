#!/usr/bin/env python3
"""Pixel level measuring helper for the Termux To Go screenshots.

Decodes a PNG without any third party dependency (zlib + the PNG filters) and
can report the centroid of a coloured blob, the bounding box of a colour, or
the pixel colour at a coordinate.  Used to verify that a tap that was sent to
the device really shows up at the same coordinates on screen.
"""
import struct
import sys
import zlib


def load(path):
    with open(path, 'rb') as fh:
        data = fh.read()
    assert data[:8] == b'\x89PNG\r\n\x1a\n', 'not a png'
    pos = 8
    idat = b''
    width = height = bitdepth = colortype = None
    palette = None
    trns = None
    while pos < len(data):
        (length,) = struct.unpack('>I', data[pos:pos + 4])
        ctype = data[pos + 4:pos + 8]
        body = data[pos + 8:pos + 8 + length]
        pos += 12 + length
        if ctype == b'IHDR':
            width, height, bitdepth, colortype = struct.unpack('>IIBB', body[:10])
        elif ctype == b'PLTE':
            palette = body
        elif ctype == b'tRNS':
            trns = body
        elif ctype == b'IDAT':
            idat += body
        elif ctype == b'IEND':
            break
    assert bitdepth == 8, 'only 8 bit png supported, got %s' % bitdepth
    channels = {0: 1, 2: 3, 3: 1, 4: 2, 6: 4}[colortype]
    raw = zlib.decompress(idat)
    stride = width * channels
    out = bytearray(height * stride)
    prev = bytearray(stride)
    src = 0
    for y in range(height):
        ftype = raw[src]
        src += 1
        line = bytearray(raw[src:src + stride])
        src += stride
        if ftype == 1:
            for i in range(channels, stride):
                line[i] = (line[i] + line[i - channels]) & 0xFF
        elif ftype == 2:
            for i in range(stride):
                line[i] = (line[i] + prev[i]) & 0xFF
        elif ftype == 3:
            for i in range(stride):
                left = line[i - channels] if i >= channels else 0
                line[i] = (line[i] + ((left + prev[i]) >> 1)) & 0xFF
        elif ftype == 4:
            for i in range(stride):
                a = line[i - channels] if i >= channels else 0
                b = prev[i]
                c = prev[i - channels] if i >= channels else 0
                p = a + b - c
                pa, pb, pc = abs(p - a), abs(p - b), abs(p - c)
                pr = a if (pa <= pb and pa <= pc) else (b if pb <= pc else c)
                line[i] = (line[i] + pr) & 0xFF
        out[y * stride:(y + 1) * stride] = line
        prev = line

    def px(x, y):
        i = y * stride + x * channels
        if colortype == 3:
            idx = out[i]
            r, g, b = palette[idx * 3:idx * 3 + 3]
            return (r, g, b)
        if channels == 1:
            v = out[i]
            return (v, v, v)
        if channels == 2:
            v = out[i]
            return (v, v, v)
        return (out[i], out[i + 1], out[i + 2])

    return width, height, px


def parse_colour(spec):
    if spec.startswith('#'):
        spec = spec[1:]
    if len(spec) == 6:
        return (int(spec[0:2], 16), int(spec[2:4], 16), int(spec[4:6], 16))
    raise ValueError('bad colour ' + spec)


def close(a, b, tol):
    return abs(a[0] - b[0]) <= tol and abs(a[1] - b[1]) <= tol and abs(a[2] - b[2]) <= tol


def main():
    path = sys.argv[1]
    mode = sys.argv[2]
    width, height, px = load(path)
    if mode == 'size':
        print('%dx%d' % (width, height))
        return
    if mode == 'at':
        x, y = int(sys.argv[3]), int(sys.argv[4])
        print(px(x, y))
        return
    if mode in ('centroid', 'bbox'):
        target = parse_colour(sys.argv[3])
        tol = int(sys.argv[4]) if len(sys.argv) > 4 else 30
        x0 = int(sys.argv[5]) if len(sys.argv) > 5 else 0
        y0 = int(sys.argv[6]) if len(sys.argv) > 6 else 0
        x1 = int(sys.argv[7]) if len(sys.argv) > 7 else width
        y1 = int(sys.argv[8]) if len(sys.argv) > 8 else height
        sx = sy = n = 0
        minx, miny, maxx, maxy = width, height, -1, -1
        for y in range(y0, min(y1, height)):
            for x in range(x0, min(x1, width)):
                c = px(x, y)
                if close(c, target, tol):
                    n += 1
                    sx += x
                    sy += y
                    if x < minx: minx = x
                    if y < miny: miny = y
                    if x > maxx: maxx = x
                    if y > maxy: maxy = y
        if n == 0:
            print('not found')
            return
        print('count=%d centroid=(%.2f,%.2f) bbox=[%d,%d][%d,%d]'
              % (n, sx / n, sy / n, minx, miny, maxx, maxy))
        return
    if mode == 'ring':
        # Report the centre of a ring: scan a horizontal line for the extreme
        # pixels of the target colour and average them.
        target = parse_colour(sys.argv[3])
        tol = int(sys.argv[4]) if len(sys.argv) > 4 else 30
        y = int(sys.argv[5])
        xs = [x for x in range(width) if close(px(x, y), target, tol)]
        if not xs:
            print('no pixel on row %d' % y)
            return
        print('row %d: first=%d last=%d centre=%.1f' % (y, xs[0], xs[-1], (xs[0] + xs[-1]) / 2.0))
        return
    if mode == 'crop':
        # Re-encode a region into a fresh PNG. Used to defeat the image cache of the
        # Read tool: identical screenshots would otherwise show a stale picture.
        x0, y0, cw, ch = (int(sys.argv[3]), int(sys.argv[4]),
                          int(sys.argv[5]), int(sys.argv[6]))
        scale = int(sys.argv[7]) if len(sys.argv) > 7 else 1
        dst = sys.argv[8] if len(sys.argv) > 8 else 'crop.png'
        x0 = max(0, min(x0, width - 1))
        y0 = max(0, min(y0, height - 1))
        cw = min(cw, width - x0)
        ch = min(ch, height - y0)
        rows = []
        for y in range(y0, y0 + ch):
            row = bytearray()
            for x in range(x0, x0 + cw):
                row += bytes(px(x, y))
            rows.append(bytes(row))
        if scale > 1:
            big = []
            for row in rows:
                nr = bytearray()
                for x in range(cw):
                    nr += row[x * 3:x * 3 + 3] * scale
                for _ in range(scale):
                    big.append(bytes(nr))
            rows = big
            cw *= scale
            ch *= scale
        raw = b''.join(b'\x00' + r for r in rows)

        def chunk(tag, data):
            return (struct.pack('>I', len(data)) + tag + data
                    + struct.pack('>I', zlib.crc32(tag + data) & 0xFFFFFFFF))

        hdr = struct.pack('>IIBBBBB', cw, ch, 8, 2, 0, 0, 0)
        with open(dst, 'wb') as fh:
            fh.write(b'\x89PNG\r\n\x1a\n' + chunk(b'IHDR', hdr)
                     + chunk(b'IDAT', zlib.compress(raw, 6)) + chunk(b'IEND', b''))
        print('%s %dx%d from %dx%d src(%d,%d)' % (dst, cw, ch, width, height, x0, y0))
        return
    raise SystemExit('unknown mode ' + mode)


if __name__ == '__main__':
    main()
