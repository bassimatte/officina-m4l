"""Build the self-contained Anello Max for Live instrument."""

import json
from pathlib import Path
import struct
import sys

source = Path(__file__).resolve().parent
destination = Path(sys.argv[1]) if len(sys.argv) > 1 else source
version = {"major": 9, "minor": 1, "revision": 5, "architecture": "arm64", "modernui": 1}
patch = {
    "fileversion": 1, "appversion": version, "classnamespace": "box",
    "rect": [100, 100, 910, 610], "openinpresentation": 1,
    "devicewidth": 576, "title": "Anello", "latency": 0, "autosave": 0,
    "digest": "A stereo Shepard–Risset instrument for MIDI and drones",
    "tags": "shepard risset glissando drone synthesizer",
    "boxes": [], "lines": [], "parameters": {}, "dependency_cache": [],
}

background = [0.09, 0.073, 0.102, 1.0]
display = [0.048, 0.038, 0.062, 1.0]
border = [0.24, 0.21, 0.28, 1.0]
white = [0.96, 0.938, 0.895, 1.0]
muted = [0.72, 0.67, 0.75, 1.0]
amber = [0.98, 0.69, 0.41, 1.0]
lilac = [0.78, 0.65, 0.96, 1.0]
patch["bgcolor"] = background


def box(kind, rect, *, ins=1, outs=(), view=None, **attributes):
    identifier = f"obj-{len(patch['boxes']) + 1}"
    item = {
        "id": identifier, "maxclass": kind, "patching_rect": rect,
        "numinlets": ins, "numoutlets": len(outs), **attributes,
    }
    if outs:
        item["outlettype"] = outs
    if view is not None:
        item.update(presentation=1, presentation_rect=view)
    patch["boxes"].append({"box": item})
    return identifier


def connect(source_id, destination_id, outlet=0, inlet=0):
    patch["lines"].append({"patchline": {
        "source": [source_id, outlet], "destination": [destination_id, inlet],
    }})


def obj(text, x, y, width, *, ins=1, outs=("",), **attributes):
    return box("newobj", [x, y, width, 22], ins=ins, outs=outs, text=text, **attributes)


def label(text, rect, size, color, bold=False):
    box("comment", rect, text=text, view=rect, fontname="Helvetica Neue",
        fontsize=size, fontface=int(bold), textcolor=color, ignoreclick=1)


box("panel", [0, 0, 576, 153], view=[0, 0, 576, 153],
    bgcolor=background, border=0, rounded=0, background=1, ignoreclick=1)
label("Anello", [13, 9, 110, 31], 23, white, True)
label("Shepard–Risset oscillator", [14, 53, 182, 15], 10, muted)
label("Spectrum", [14, 69, 75, 15], 9, amber, True)

spectrum = box("spectroscope~", [20, 516, 180, 62], ins=2, outs=("",),
               view=[15, 85, 195, 53], bgcolor=display, fgcolor=amber, markercolor=border,
               logfreq=1, logamp=1, interval=42, domain=[20.0, 20000.0], ignoreclick=1)
label("Output waveform", [329, 83, 106, 16], 9, lilac, True)
scope = box("scope~", [216, 516, 175, 62], ins=2, view=[330, 102, 223, 35],
            bgcolor=display, fgcolor=lilac, gridcolor=border, calccount=8,
            bufsize=32, range=[-1.0, 1.0], ignoreclick=1)

gen = {
    "fileversion": 1, "appversion": version, "classnamespace": "dsp.gen",
    "rect": [160, 120, 690, 620],
    "boxes": [{"box": {"id": "obj-1", "maxclass": "codebox",
                        "numinlets": 1, "numoutlets": 2, "outlettype": ["", ""],
                        "patching_rect": [20, 20, 620, 480],
                        "code": (source / "anello.genexpr").read_text()}}],
    "lines": [],
}
for channel in range(2):
    child_id = f"obj-{channel + 2}"
    gen["boxes"].append({"box": {
        "id": child_id, "maxclass": "newobj", "text": f"out {channel+1}",
        "numinlets": 1, "numoutlets": 0, "patching_rect": [20 + 70 * channel, 525, 46, 22],
    }})
    gen["lines"].append({"patchline": {"source": ["obj-1", channel], "destination": [child_id, 0]}})
engine = obj("gen~", 405, 412, 100, outs=("signal", "signal"), patcher=gen, varname="anello")
plugout = obj("plugout~", 405, 478, 78, ins=2, outs=("signal", "signal"))
mix = obj("+~", 220, 416, 40, ins=2, outs=("signal",))
view_gain = obj("*~ 2.", 220, 463, 53, ins=2, outs=("signal",))
connect(engine, plugout)
connect(engine, plugout, 1, 1)
connect(engine, mix)
connect(engine, mix, 1, 1)
connect(mix, view_gain)
connect(view_gain, scope)
connect(view_gain, spectrum)


def register_control(kind, name, key, index, spec, attributes, hint, view):
    values = {"parameter_longname": name, "parameter_shortname": name,
              "parameter_initial_enable": 1, "parameter_order": index, **spec}
    x = 20 + 120 * index
    control = box(kind, [x, 178, 98, 44], outs=attributes["outlets"], view=view,
                  fontname="Helvetica Neue", fontsize=9.5, annotation=hint, hint=hint,
                  varname=key, parameter_enable=1,
                  saved_attribute_attributes={"valueof": values}, **attributes["style"])
    patch["parameters"][control] = [name, name, 0]
    relay = obj(f"prepend {key}", x, 240, 104)
    connect(control, relay)
    connect(relay, engine)


dial_style = {
    "outlets": ("", "float"),
    "style": {"textcolor": white, "activedialcolor": border,
              "activefgdialcolor": lilac, "activeneedlecolor": lilac},
}
dials = [
    ("Register", "pitchShift", -36, 36, 0, 1, 7, None,
     "Transposes MIDI notes or shifts the Drone center from A3 (220 Hz)."),
    ("Rate", "rate", -8, 8, 1.2, 0, 9, "%0.2f st/s",
     "Signed speed in semitones per second. Left descends, right rises, and zero holds pitch."),
    ("Span", "span", 2.5, 10, 6, 0, 9, "%0.1f oct",
     "Width of the amplitude window in octaves. Widen it for a denser spectrum."),
    ("Color", "color", -100, 100, 0, 0, 5, None,
     "Left adds odd harmonics. Right adds even harmonics. Center is a sine."),
    ("Spread", "spread", 0, 100, 70, 0, 5, None,
     "Spreads low and high partials across stereo. Zero centers them."),
    ("Level", "outputDb", -54, 0, -12, 0, 4, None,
     "Stereo output level in decibels."),
]
for index, (name, key, low, high, initial, kind, unit, custom, hint) in enumerate(dials):
    spec = {"parameter_type": kind, "parameter_mmin": low, "parameter_mmax": high,
            "parameter_initial": [initial], "parameter_unitstyle": unit}
    if custom:
        spec["parameter_units"] = custom
    register_control("live.dial", name, key, index, spec, dial_style, hint,
                     [224 + 55 * index, 26, 51, 49])

label("Play mode", [229, 83, 86, 16], 9, muted, True)
register_control("live.menu", "Mode", "drone", 6,
                 {"parameter_type": 2, "parameter_mmin": 0, "parameter_mmax": 1,
                  "parameter_initial": [0], "parameter_enum": ["MIDI", "Drone"]},
                 {"outlets": ("", "", "float"), "style": {"appearance": 1, "lcdcolor": white,
                                                         "lcdbgcolor": display}},
                 "MIDI follows the last held note. Drone plays without MIDI.",
                 [230, 102, 80, 20])
patch["parameters"]["parameterbanks"] = {
    "0": {"index": 0, "name": "", "parameters": [entry[0] for entry in dials] + ["Mode", "-"]},
}
patch["parameters"]["inherited_shortname"] = 1

notes = obj("notein", 24, 293, 56, outs=("int", "int", "int"))
collect = obj("pack i i i", 24, 327, 76, ins=3)
tracker = box("v8.codebox", [24, 363, 174, 76], outs=("int", "int"), filename="none",
              varname="midiTracker", code=(source / "midi.js").read_text(),
              saved_object_attributes={"parameter_enable": 0})
for outlet in range(3):
    connect(notes, collect, outlet, outlet)
connect(collect, tracker)
for outlet, name in enumerate(("midiPitch", "midiVelocity")):
    relay = obj(f"prepend {name}", 24 + 103 * outlet, 461, 101)
    connect(tracker, relay, outlet)
    connect(relay, engine)
clear = box("message", [145, 327, 42, 22], ins=2, outs=("",), text="clear")
for index, controller in enumerate((120, 123)):
    channel_mode = obj(f"ctlin {controller}", 115 + index * 64, 293, 60, outs=("int", "int"))
    connect(channel_mode, clear)
connect(clear, tracker)

# Append the credit so Live parameter boxes retain their existing IDs.
label("by bassimat", [14, 39, 110, 15], 9, muted)

data = (json.dumps({"patcher": patch}, indent=2, ensure_ascii=False) + "\n").encode() + b"\0"
container = b"ampf" + struct.pack("<I", 4) + b"iiii"
container += b"meta" + struct.pack("<II", 4, 0) + b"ptch" + struct.pack("<I", len(data))
destination.mkdir(parents=True, exist_ok=True)
(destination / "Anello.amxd").write_bytes(container + data)
