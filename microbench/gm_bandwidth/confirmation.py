"""Stage an independent confirmation run from the measured source, changing only sizes and capacity."""
import argparse
import shutil
import tempfile
from pathlib import Path

FILES = ("build.sh", "checked_run.sh", "device.cpp", "env.sh", "guard.py",
         "idle.py", "run.sh", "run_checks.py", "setup.sh", "stream.asc")
SIZES = [2, 4, 6, 8, 16, 22, 24, 32, 36, 40, 48, 50, 52, 54, 56, 58, 60, 62, 64,
         72, 76, 78, 80, 82, 88, 96, 110, 112, 114, 126, 128, 130, 144, 160, 176,
         192, 222, 224, 226, 256, 320, 384, 446, 448, 450, 512, 640, 768, 800, 832,
         864, 894, 896, 898, 928, 960, 992, 1024]


def prepare(dest):
    source = Path(__file__).resolve().parent
    assert SIZES == sorted(set(SIZES)) and all(d > 0 and d % 2 == 0 for d in SIZES)
    for file in FILES:
        if file != "stream.asc":
            shutil.copy2(source / file, dest / file)
    # Preserve the initial build byte for byte. The two runs share kernels and host timing.
    text = (source / "stream.asc").read_text()
    assert text.count("CAPACITY = 1536 * MiB") == 1
    start = text.index("    for (int d = 2; d <= 32;")
    stop = text.index("    OK(aclInit(nullptr));", start)
    sizes = ",".join(map(str, SIZES))
    code = text[:start] + "    for (int d : {" + sizes + "}) points.emplace_back(d);\n" + text[stop:]
    (dest / "stream.asc").write_text(code.replace("CAPACITY = 1536 * MiB", "CAPACITY = 2048 * MiB"))


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--parent", default=".", type=Path)
    args = parser.parse_args()
    folder = Path(tempfile.mkdtemp(prefix="confirmation-", dir=args.parent)).resolve()
    prepare(folder)
    print(folder)
