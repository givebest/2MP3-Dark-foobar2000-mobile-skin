"""Package the mobile skin from its definition and referenced resources."""

import re
from io import BytesIO
from pathlib import Path
from zipfile import ZipFile, ZipInfo


ROOT = Path(__file__).resolve().parents[1]
SKIN = ROOT / "skin"


def main():
    # foobar2000 file names are case-sensitive, even on a case-insensitive Mac.
    files = {path.name: path for path in SKIN.iterdir() if path.is_file()}
    definition = files["skindef.txt"].read_text(encoding="utf-16")
    version = re.search(r"^version: (\d+(?:\.\d+)*)$", definition, re.MULTILINE)
    if version is None:
        raise ValueError("Missing or invalid version in skindef.txt")
    layouts = re.findall(r"^skin: (\d+)x(\d+) (.+)$", definition, re.MULTILINE)
    if not layouts or len({(w, h) for w, h, _ in layouts}) != len(layouts):
        raise ValueError("Missing or duplicate layout sizes in skindef.txt")

    images = set(re.findall(r": ([^\n]+\.png)$", definition, re.MULTILINE))
    for width, height, name in layouts:
        if name not in files:
            raise FileNotFoundError(f"Missing skin layout: {name}")
        layout = files[name].read_text(encoding="utf-16")
        if not layout.startswith(f"[rectangle]\nbackground\n0,0,{width},{height}\n"):
            raise ValueError(f"{name} does not match its declared size")
        images.update(line for line in layout.splitlines() if line.endswith(".png"))

    # Store PNGs directly. Fixed ZIP metadata makes repeated builds identical.
    contents = ["skindef.txt", *(name for _, _, name in layouts), *sorted(images)]
    buffer = BytesIO()
    with ZipFile(buffer, "w") as package:
        for name in contents:
            if name not in files:
                raise FileNotFoundError(f"Missing skin resource: {name}")
            package.writestr(ZipInfo(name), files[name].read_bytes())

    target = ROOT / "build" / f"2MP3.Dark.v{version[1]}.fbskin"
    target.parent.mkdir(exist_ok=True)
    target.write_bytes(buffer.getvalue())
    print(f"{target.name} ({len(layouts)} layouts, {len(images)} images)")


if __name__ == "__main__":
    main()
