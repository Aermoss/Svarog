# Copyright 2026-2027 Yusuf Rençber
#
# Licensed under the Apache License, Version 2.0 (the "License");
# you may not use this file except in compliance with the License.
# You may obtain a copy of the License at
#
#     http://www.apache.org/licenses/LICENSE-2.0
#
# Unless required by applicable law or agreed to in writing, software
# distributed under the License is distributed on an "AS IS" BASIS,
# WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
# See the License for the specific language governing permissions and
# limitations under the License.

import sys

WIDTH = 800
HEIGHT = 600


def pattern(x, y):
    return ((x >> 5) << 11) | ((y >> 3) << 5) | ((x + y) & 31)


def expand(pixel):
    red = pixel >> 11 & 31
    green = pixel >> 5 & 63
    blue = pixel & 31
    return (red << 3 | red >> 2, green << 2 | green >> 4, blue << 3 | blue >> 2)


def main():
    data = open(sys.argv[1], 'rb').read()
    header, size, depth, pixels = data.split(b'\n', 3)

    if header != b'P6' or size != b'%d %d' % (WIDTH, HEIGHT) or depth != b'255' or len(pixels) != WIDTH * HEIGHT * 3:
        print('CheckGraphics: not a %dx%d frame' % (WIDTH, HEIGHT))
        return 1

    font = [int(line, 16) for line in open(sys.argv[2]).read().split()]
    cells = {(0, 0): 0x42, (0, 2): 0x41, (99, 36): 0x43}
    wrong = 0

    for y in range(HEIGHT):
        for x in range(WIDTH):
            character = cells.get((x // 8, y // 16))

            if character is not None and font[character * 16 + y % 16] >> (7 - x % 8) & 1:
                expected = (255, 255, 255)
            else:
                expected = expand(pattern(x, y) & 0xFFFF)

            offset = (y * WIDTH + x) * 3
            actual = tuple(pixels[offset:offset + 3])

            if actual != expected:
                if wrong < 5:
                    print('CheckGraphics: pixel %d,%d is %02x%02x%02x, expected %02x%02x%02x' % ((x, y) + actual + expected))
                wrong += 1

    print('CheckGraphics: %d of %d pixels differ' % (wrong, WIDTH * HEIGHT))
    return 1 if wrong else 0


sys.exit(main())
