"""Single-device EP8 histograms. Keep 48 weights and M fixed within each comparison."""
import random

OPS = {"gate_up": (5120, 4608), "down": (2304, 5120)}
ROWS = (16, 64, 128)
SEED = 9501217


def histograms(r):
    profiles = {
        "uniform": [r] * 48,
        "plus_minus": [r - 1, r + 1] * 24,
        "hot_first": [9*r//2] * 6 + [r//2] * 42,
        "hot_last": [r//2] * 42 + [9*r//2] * 6,
        "front24": [2*r] * 24 + [0] * 24,
        "spread24": [0, 2*r] * 24,
        "hot24": [5*r] * 6 + [r] * 18 + [0] * 24,
        "only6": [0] * 21 + [8*r] * 6 + [0] * 21,
    }
    for h in profiles.values():
        assert len(h) == 48 and min(h) >= 0 and max(h) <= 8*r and sum(h) == 48*r
    return profiles


def schedule(r):
    rng = random.Random(SEED + r)
    for _ in range(7):
        ids = list(histograms(r))
        rng.shuffle(ids)
        yield ids


def sample_indices(h):
    rows, experts = [], []
    start = 0
    for i, length in enumerate(h):
        if length:
            offsets = {0, 1, length//2, length-1, length-2, 15, 16, 31, 32, 63, 64, 127, 128}
            for j in sorted(offsets):
                if 0 <= j < length:
                    rows.append(start+j)
                    experts.append(i)
        start += length
    assert rows[0] == 0 and rows[-1] == start-1 and len(rows) == len(set(rows))
    return rows, experts
