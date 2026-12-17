"""Design the measured sweeps and reject invalid layouts before launch."""
from typing import NamedTuple
import sys

MIB = 1 << 20
KIB = 1024
MODES = ("read", "copy", "write")
CORES = (1, 2, 4, 8, 16, 32, 64)
TILES = (4, 8, 10, 16, 32, 64)
LOADS = (2, 8, 16, 32, 56, 64, 110, 112, 114, 128, 142, 144, 146,
         160, 222, 224, 226, 256, 446, 448, 450, 512)
BLOCK_LOADS = (8, 40, 112, 128, 144, 160, 224, 256, 448, 512, 640)
DIPS = (112, 144, 224, 448)
CONTROLS = (128, 256, 512)
PHASES = ("layout", "scale", "repeat")


class Point(NamedTuple):
    name: str
    mib: int
    cores: int
    tile_kib: int
    stripe: int
    src_pad: int
    dst_pad: int
    src_off: int
    dst_off: int
    slot_mib: int
    sets: int

    def validate(self):
        n = self.mib * MIB
        tile = self.tile_kib * KIB
        assert self.cores in CORES and self.tile_kib in TILES
        assert n % (32 * self.cores) == 0 and self.cores % self.stripe == 0
        if self.stripe > 1:
            assert n % (tile * self.cores) == 0 and not self.src_pad and not self.dst_pad
        for pad, offset in [(self.src_pad, self.src_off), (self.dst_pad, self.dst_off)]:
            assert pad >= 0 and offset >= 0 and pad % 32 == offset % 32 == 0
            assert n + (self.cores - 1)*pad + offset <= self.slot_mib*MIB
        assert self.sets * self.mib >= 512 and self.sets >= 2
        assert self.sets * self.slot_mib <= 1536
        return self


def grid(mode, phase):
    assert mode in MODES and phase in PHASES
    use_in, use_out = mode != "write", mode != "read"
    cases = []
    if phase == "scale":
        for d in sorted(set(LOADS + BLOCK_LOADS)):
            pairs = {(c,32) for c in CORES} if d in LOADS else set()
            if d in BLOCK_LOADS:
                pairs.update((64,b) for b in TILES)
            for c, b in sorted(pairs):
                cases.append(Point(f"s{d}_c{c}_t{b}", d, c, b, 1, 0, 0, 0, 0,
                                   d, max(2,(512+d-1)//d)))
    else:
        for d in DIPS + CONTROLS:
            # Hold ring-slot spacing and iteration count constant across the entire matched set.
            sets = max(2,(512+d-3)//(d-2))
            def add(tag, size=d, stripe=1, pad=0, shift=0, side="both"):
                x = use_in and side != "dst"
                y = use_out and side != "src"
                cases.append(Point(f"p{d}_{tag}", size, 64, 32, stripe, pad*x, pad*y,
                                   shift*x, shift*y, d+8, sets))
            add("base")
            add("pad32k", pad=32768)
            add("stripe64", stripe=64)
            add("shift4k", shift=4096)
            if mode == "copy":
                add("src32k", pad=32768, side="src")
                add("dst32k", pad=32768, side="dst")
            if d in DIPS:
                add("minus", d-2)
                add("force", d-2, pad=32768)
                add("escape", d-2, pad=65536)
                add("plus", d+2)
                add("pad4k", pad=4096)
                if phase == "layout":
                    for tag, pad in (("pad32",32), ("pad256",256), ("pad64k",65536)):
                        add(tag, pad=pad)
                    for tag, shift in (("shift32",32), ("shift32k",32768), ("shift1m",MIB)):
                        add(tag, shift=shift)
                    if mode == "copy":
                        for side in ("src","dst"):
                            add(side+"shift4k", shift=4096, side=side)
                            add(side+"shift32k", shift=32768, side=side)
                    for stripe in (2,4,8,16,32):
                        add(f"stripe{stripe}", stripe=stripe)
    assert len({p.name for p in cases}) == len(cases)
    return [p.validate() for p in cases]


if __name__ == "__main__":
    for p in grid(sys.argv[1], sys.argv[2]):
        print(*p)
