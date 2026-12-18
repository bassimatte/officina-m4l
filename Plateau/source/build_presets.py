#!/usr/bin/env python3
"""Build native Ableton Live Plateau presets from a Live-saved template."""

from __future__ import annotations

import copy
import gzip
from pathlib import Path
import xml.etree.ElementTree as ET


ROOT = Path(__file__).resolve().parents[1]
TEMPLATE = Path(__file__).with_name("preset_template.adv.gz")
DEST = ROOT / "Presets"

# These names are the parameter names in the Live-saved Plateau preset.
# Low/High address the input filters; Low[1]/High[1] address the tank filters.
BASE = {
    "Clear": 0,
    "Diffuse input": 1,
    "Dry": 1,
    "Hold": 0,
    "Hold toggle": 0,
    "Input -18 dB": 0,
    "Shape": 0.5,
    "Soft drive": 0,
    "Tuned": 0,
}

PRESETS = {
    "01 Small Room": {
        "Wet": 0.22, "PreD": 8, "Low": 7.5, "High": 8.5,
        "Size": 0.2, "Diffusion": 7.5, "Decay": 0.36,
        "Low[1]": 8, "High[1]": 8.5, "Rate": 0.02,
        "Depth": 0.2, "Output": -12,
    },
    "02 Bright Plate": {
        "Wet": 0.36, "PreD": 18, "Low": 8, "High": 10,
        "Size": 0.43, "Diffusion": 9.5, "Decay": 0.61,
        "Low[1]": 8.5, "High[1]": 10, "Rate": 0.04,
        "Depth": 0.55, "Output": -13,
    },
    "03 Dark Hall": {
        "Wet": 0.42, "PreD": 28, "Low": 7, "High": 7,
        "Size": 0.75, "Diffusion": 9, "Decay": 0.78,
        "Low[1]": 8, "High[1]": 5, "Rate": 0.08,
        "Depth": 0.8, "Output": -15,
    },
    "04 Drum Bloom": {
        "Wet": 0.3, "PreD": 46, "Low": 9, "High": 9,
        "Size": 0.54, "Diffusion": 8, "Decay": 0.57,
        "Low[1]": 9, "High[1]": 7.5, "Rate": 0.02,
        "Depth": 0.3, "Output": -13,
    },
    "05 Ambient Wash": {
        "Dry": 0.85, "Wet": 0.55, "PreD": 62, "Low": 8, "High": 7,
        "Size": 0.87, "Diffusion": 10, "Decay": 0.88,
        "Low[1]": 8, "High[1]": 6, "Rate": 0.12,
        "Depth": 1.8, "Output": -18,
    },
    "06 Tuned Resonance": {
        "Dry": 0.75, "Wet": 0.4, "PreD": 0, "Low": 9, "High": 8,
        "Size": 0.58, "Diffusion": 8, "Decay": 0.8,
        "Low[1]": 9, "High[1]": 7, "Rate": 0.04,
        "Depth": 0.2, "Tuned": 1, "Output": -17,
    },
}


def build() -> None:
    template = ET.fromstring(gzip.decompress(TEMPLATE.read_bytes()))
    nodes = template.findall(".//ParameterList/ParameterList/*")
    names = {node.find("Name").get("Value"): node for node in nodes}
    for title, changes in PRESETS.items():
        root = copy.deepcopy(template)
        parameters = root.findall(".//ParameterList/ParameterList/*")
        values = {**BASE, **changes}
        for node in parameters:
            name = node.find("Name").get("Value")
            value = values.get(name, float(node.find("Default").get("Value")))
            minimum = float(node.find("MinValue").get("Value"))
            maximum = float(node.find("MaxValue").get("Value"))
            assert minimum <= value <= maximum, (title, name, value)
            node.find("Timeable/Manual").set("Value", str(value))
        assert set(values) <= set(names), (title, set(values) - set(names))
        xml = ET.tostring(root, encoding="utf-8", xml_declaration=True)
        path = DEST / f"{title}.adv"
        path.parent.mkdir(parents=True, exist_ok=True)
        path.write_bytes(gzip.compress(xml, mtime=0))
        print(path.relative_to(ROOT))


if __name__ == "__main__":
    build()
