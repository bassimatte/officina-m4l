#!/usr/bin/env python3
# SPDX-License-Identifier: GPL-3.0-or-later
"""Build the editable Max patch and its Max for Live .amxd container."""
import json
import struct
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
boxes = []
lines = []
seq = 0


def box(maxclass, x, y, w, h, **attrs):
    global seq
    seq += 1
    name = f"obj-{seq}"
    item = {"id": name, "maxclass": maxclass, "patching_rect": [x, y, w, h]}
    item.update(attrs)
    boxes.append({"box": item})
    return name


def connect(src, sout, dst, din):
    lines.append({"patchline": {"source": [src, sout], "destination": [dst, din]}})


ink = [0.075, 0.102, 0.118, 1]
surface = [0.12, 0.16, 0.18, 1]
white = [0.90, 0.94, 0.93, 1]
muted = [0.59, 0.69, 0.69, 1]
accent = [0.48, 0.82, 0.74, 1]
border = [0.21, 0.29, 0.31, 1]
orange = [0.36, 0.67, 0.59, 1]


def label(text, x, y, w, h=17, size=10, color=white, align=1):
    return box("comment", x, y, w, h, presentation=1,
               presentation_rect=[x, y, w, h], text=text,
               fontsize=size, fontface=1, fontname="Helvetica Neue",
               textcolor=color,
               textjustification=align)


def rule(x, y, w, h=1, color=border):
    return box("panel", x, y, w, h, presentation=1,
               presentation_rect=[x, y, w, h], bgcolor=color,
               border=0, rounded=0, ignoreclick=1)


def dial(name, selector, x, maximum, initial, unitstyle=0, minimum=0.0, y=64):
    d = box("live.dial", x, y, 46, 52, presentation=1,
            presentation_rect=[x, y, 46, 52], parameter_enable=1,
            saved_attribute_attributes={"valueof": {
                "parameter_longname": name, "parameter_shortname": name[:12],
                "parameter_type": 0, "parameter_mmin": minimum,
                "parameter_mmax": maximum, "parameter_initial": [initial],
                "parameter_initial_enable": 1,
                "parameter_unitstyle": unitstyle}},
            varname=selector, appearance=1,
            activedialcolor=border,
            activefgdialcolor=accent, activeneedlecolor=accent,
            textcolor=white, fontname="Helvetica Neue", fontsize=9)
    init = box("newobj", x, 350, 95, 22, text=f"loadmess {initial}")
    connect(init, 0, d, 0)
    m = box("newobj", x, 205, 110, 22, text=f"prepend {selector}")
    if selector == "predelay":
        scale = box("newobj", x, 185, 70, 22, text="* 0.001")
        connect(d, 0, scale, 0)
        connect(scale, 0, m, 0)
    else:
        connect(d, 0, m, 0)
    connect(m, 0, dsp, 0)
    return d


def toggle(name, selector, x, y, initial=0):
    t = box("live.toggle", x, y, 16, 16, presentation=1,
            presentation_rect=[x, y, 16, 16], parameter_enable=1,
            saved_attribute_attributes={"valueof": {
                "parameter_longname": name, "parameter_shortname": name[:12],
                "parameter_type": 2, "parameter_initial": [initial],
                "parameter_initial_enable": 1}},
            varname=selector, bgcolor=surface,
            activebgcolor=surface,
            activebgoncolor=accent, bordercolor=border)
    init = box("newobj", x, 375, 95, 22, text=f"loadmess {initial}")
    connect(init, 0, t, 0)
    m = box("newobj", x, 235, 130, 22, text=f"prepend {selector}")
    connect(t, 0, m, 0)
    connect(m, 0, dsp, 0)
    label(name.upper(), x + 20, y - 1, 118, 18, 8, muted, 0)
    return t


audio_in = box("newobj", 25, 300, 64, 22, text="plugin~", numinlets=2, numoutlets=2,
               outlettype=["signal", "signal"])
dsp = box("newobj", 190, 300, 75, 22, text="plateau~", numinlets=2,
          numoutlets=2, outlettype=["signal", "signal"])
audio_out = box("newobj", 370, 300, 70, 22, text="plugout~", numinlets=2,
                numoutlets=0)
connect(audio_in, 0, dsp, 0)
connect(audio_in, 1, dsp, 1)
connect(dsp, 0, audio_out, 0)
connect(dsp, 1, audio_out, 1)

# Compact faceplate: header, aligned control cards, and a single action strip.
box("panel", 0, 0, 796, 141, presentation=1,
    presentation_rect=[0, 0, 796, 141], bgcolor=ink,
    border=0, rounded=0, background=1, ignoreclick=1)
box("panel", 0, 0, 796, 28, presentation=1,
    presentation_rect=[0, 0, 796, 28], bgcolor=surface,
    border=0, rounded=0, background=1, ignoreclick=1)
rule(0, 0, 3, 28, accent)
label("PLATEAU", 12, 4, 117, 22, 16, accent, 0)
label("by bassimat", 128, 8, 92, 15, 8, white, 0)
rule(0, 27, 796)

cards = [("MIX", 12, 104), ("INPUT", 121, 150),
         ("REVERB TANK", 276, 250), ("MODULATION", 531, 150),
         ("OUTPUT", 686, 98)]
for title, x, width in cards:
    box("panel", x, 34, width, 73, presentation=1,
        presentation_rect=[x, 34, width, 73],
        bgcolor=[0.088, 0.125, 0.142, 1],
        border=1, bordercolor=border, rounded=0,
        background=1, ignoreclick=1)
    rule(x, 34, 3, 73, accent)
    label(title, x + 8, 37, width - 12, 15, 8, muted, 0)

for name, selector, x, maximum, initial, unit in [
    ("Dry", "dry", 15, 1, 1, 1), ("Wet", "wet", 65, 1, .5, 1),
    ("PreD", "predelay", 124, 500, 0, 2),
    ("Low", "inputlow", 174, 10, 10, 0),
    ("High", "inputhigh", 224, 10, 10, 0),
    ("Size", "size", 279, 1, .5, 1),
    ("Diffusion", "diffusion", 328, 10, 10, 0),
    ("Decay", "decay", 377, .9999, .54995, 1),
    ("Low", "tanklow", 426, 10, 10, 0),
    ("High", "tankhigh", 475, 10, 10, 0),
    ("Rate", "modrate", 534, 1, 0, 1),
    ("Shape", "modshape", 584, 1, .5, 1),
    ("Depth", "moddepth", 634, 16, .5, 1),
]:
    dial(name, selector, x, maximum, initial, unit,
         .1 if selector == "decay" else 0.0, y=52)

# Live permits floating point audio above 0 dBFS.
dial("Output", "outputtrim", 711, 0, -12, 4, -24, 52)

box("panel", 0, 111, 796, 30, presentation=1,
    presentation_rect=[0, 111, 796, 30], bgcolor=surface,
    border=0, rounded=0, background=1, ignoreclick=1)
rule(0, 111, 796)
label("PERFORMANCE", 12, 118, 100, 17, 8, accent, 0)
toggle("Tuned", "tuned", 116, 117)
toggle("Diffuse input", "diffuseinput", 199, 117, 1)
toggle("Input -18 dB", "inputsensitivity", 329, 117)
toggle("Soft drive", "softdrive", 452, 117)
toggle("Hold toggle", "holdtoggle", 554, 117)

for name, selector, x in [("HOLD", "hold", 676), ("CLEAR", "clear", 735)]:
    box("panel", x - 3, 114, 55, 23, presentation=1,
        presentation_rect=[x - 3, 114, 55, 23],
        bgcolor=[0.16, 0.22, 0.24, 1],
        border=1, bordercolor=border, rounded=0,
        background=1, ignoreclick=1)
    b = box("live.button", x, 116, 16, 19, presentation=1,
            presentation_rect=[x, 116, 16, 19], parameter_enable=1,
            saved_attribute_attributes={"valueof": {
                "parameter_longname": name.title(), "parameter_shortname": name,
                "parameter_type": 2, "parameter_initial": [0]}},
            varname=selector, bgcolor=surface,
            activebgcolor=[0.35, 0.55, 0.53, 1],
            activebgoncolor=accent, bordercolor=accent)
    m = box("newobj", x, 265, 100, 22, text=f"prepend {selector}")
    connect(b, 0, m, 0)
    connect(m, 0, dsp, 0)
    label(name, x + 17, 118, 36, 16, 8, white, 0)

patcher = {
    "fileversion": 1,
    "appversion": {"major": 9, "minor": 1, "revision": 5, "architecture": "arm64",
                   "modernui": 1},
    "rect": [100, 100, 1050, 390], "openrect": [100, 100, 1050, 390],
    "bglocked": 0, "openinpresentation": 1,
    "default_fontsize": 10.0, "default_fontface": 0, "default_fontname": "Arial",
    "gridonopen": 0, "gridsize": [15, 15], "gridsnaponopen": 0,
    "statusbarvisible": 1, "toolbarvisible": 1,
    "enablehscroll": 1, "enablevscroll": 1,
    "devicewidth": 796.0, "description": "Valley Plateau reverb for Max for Live",
    "digest": "Horizontal port of Valley Audio Plateau with original DSP",
    "tags": "reverb plateau dattoro valley", "title": "Plateau",
    "bgcolor": ink,
    "boxes": boxes, "lines": lines,
    "dependency_cache": [{"name": "plateau~.mxo", "type": "mxo", "implicit": 1}],
    "autosave": 0
}
document = {"patcher": patcher}
payload = (json.dumps(document, indent=2) + "\n").encode("utf-8")
(ROOT / "Plateau.maxpat").write_bytes(payload)
header = b"ampf" + struct.pack("<I", 4) + b"aaaa" + b"meta" + struct.pack("<I", 4) + struct.pack("<I", 0)
(ROOT / "Plateau.amxd").write_bytes(header + b"ptch" + struct.pack("<I", len(payload) + 1) + payload + b"\x00")
print(f"Wrote {ROOT / 'Plateau.amxd'} with {len(boxes)} boxes and {len(lines)} patch cords")
