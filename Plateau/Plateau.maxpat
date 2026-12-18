{
  "patcher": {
    "fileversion": 1,
    "appversion": {
      "major": 9,
      "minor": 1,
      "revision": 5,
      "architecture": "arm64",
      "modernui": 1
    },
    "rect": [
      100,
      100,
      1050,
      390
    ],
    "openrect": [
      100,
      100,
      1050,
      390
    ],
    "bglocked": 0,
    "openinpresentation": 1,
    "default_fontsize": 10.0,
    "default_fontface": 0,
    "default_fontname": "Arial",
    "gridonopen": 0,
    "gridsize": [
      15,
      15
    ],
    "gridsnaponopen": 0,
    "statusbarvisible": 1,
    "toolbarvisible": 1,
    "enablehscroll": 1,
    "enablevscroll": 1,
    "devicewidth": 796.0,
    "description": "Valley Plateau reverb for Max for Live",
    "digest": "Horizontal port of Valley Audio Plateau with original DSP",
    "tags": "reverb plateau dattoro valley",
    "title": "Plateau",
    "bgcolor": [
      0.075,
      0.102,
      0.118,
      1
    ],
    "boxes": [
      {
        "box": {
          "id": "obj-1",
          "maxclass": "newobj",
          "patching_rect": [
            25,
            300,
            64,
            22
          ],
          "text": "plugin~",
          "numinlets": 2,
          "numoutlets": 2,
          "outlettype": [
            "signal",
            "signal"
          ]
        }
      },
      {
        "box": {
          "id": "obj-2",
          "maxclass": "newobj",
          "patching_rect": [
            190,
            300,
            75,
            22
          ],
          "text": "plateau~",
          "numinlets": 2,
          "numoutlets": 2,
          "outlettype": [
            "signal",
            "signal"
          ]
        }
      },
      {
        "box": {
          "id": "obj-3",
          "maxclass": "newobj",
          "patching_rect": [
            370,
            300,
            70,
            22
          ],
          "text": "plugout~",
          "numinlets": 2,
          "numoutlets": 0
        }
      },
      {
        "box": {
          "id": "obj-4",
          "maxclass": "panel",
          "patching_rect": [
            0,
            0,
            796,
            141
          ],
          "presentation": 1,
          "presentation_rect": [
            0,
            0,
            796,
            141
          ],
          "bgcolor": [
            0.075,
            0.102,
            0.118,
            1
          ],
          "border": 0,
          "rounded": 0,
          "background": 1,
          "ignoreclick": 1
        }
      },
      {
        "box": {
          "id": "obj-5",
          "maxclass": "panel",
          "patching_rect": [
            0,
            0,
            796,
            28
          ],
          "presentation": 1,
          "presentation_rect": [
            0,
            0,
            796,
            28
          ],
          "bgcolor": [
            0.12,
            0.16,
            0.18,
            1
          ],
          "border": 0,
          "rounded": 0,
          "background": 1,
          "ignoreclick": 1
        }
      },
      {
        "box": {
          "id": "obj-6",
          "maxclass": "panel",
          "patching_rect": [
            0,
            0,
            3,
            28
          ],
          "presentation": 1,
          "presentation_rect": [
            0,
            0,
            3,
            28
          ],
          "bgcolor": [
            0.48,
            0.82,
            0.74,
            1
          ],
          "border": 0,
          "rounded": 0,
          "ignoreclick": 1
        }
      },
      {
        "box": {
          "id": "obj-7",
          "maxclass": "comment",
          "patching_rect": [
            12,
            4,
            117,
            22
          ],
          "presentation": 1,
          "presentation_rect": [
            12,
            4,
            117,
            22
          ],
          "text": "PLATEAU",
          "fontsize": 16,
          "fontface": 1,
          "fontname": "Helvetica Neue",
          "textcolor": [
            0.48,
            0.82,
            0.74,
            1
          ],
          "textjustification": 0
        }
      },
      {
        "box": {
          "id": "obj-8",
          "maxclass": "comment",
          "patching_rect": [
            128,
            8,
            92,
            15
          ],
          "presentation": 1,
          "presentation_rect": [
            128,
            8,
            92,
            15
          ],
          "text": "by bassimat",
          "fontsize": 8,
          "fontface": 1,
          "fontname": "Helvetica Neue",
          "textcolor": [
            0.9,
            0.94,
            0.93,
            1
          ],
          "textjustification": 0
        }
      },
      {
        "box": {
          "id": "obj-9",
          "maxclass": "panel",
          "patching_rect": [
            0,
            27,
            796,
            1
          ],
          "presentation": 1,
          "presentation_rect": [
            0,
            27,
            796,
            1
          ],
          "bgcolor": [
            0.21,
            0.29,
            0.31,
            1
          ],
          "border": 0,
          "rounded": 0,
          "ignoreclick": 1
        }
      },
      {
        "box": {
          "id": "obj-10",
          "maxclass": "panel",
          "patching_rect": [
            12,
            34,
            104,
            73
          ],
          "presentation": 1,
          "presentation_rect": [
            12,
            34,
            104,
            73
          ],
          "bgcolor": [
            0.088,
            0.125,
            0.142,
            1
          ],
          "border": 1,
          "bordercolor": [
            0.21,
            0.29,
            0.31,
            1
          ],
          "rounded": 0,
          "background": 1,
          "ignoreclick": 1
        }
      },
      {
        "box": {
          "id": "obj-11",
          "maxclass": "panel",
          "patching_rect": [
            12,
            34,
            3,
            73
          ],
          "presentation": 1,
          "presentation_rect": [
            12,
            34,
            3,
            73
          ],
          "bgcolor": [
            0.48,
            0.82,
            0.74,
            1
          ],
          "border": 0,
          "rounded": 0,
          "ignoreclick": 1
        }
      },
      {
        "box": {
          "id": "obj-12",
          "maxclass": "comment",
          "patching_rect": [
            20,
            37,
            92,
            15
          ],
          "presentation": 1,
          "presentation_rect": [
            20,
            37,
            92,
            15
          ],
          "text": "MIX",
          "fontsize": 8,
          "fontface": 1,
          "fontname": "Helvetica Neue",
          "textcolor": [
            0.59,
            0.69,
            0.69,
            1
          ],
          "textjustification": 0
        }
      },
      {
        "box": {
          "id": "obj-13",
          "maxclass": "panel",
          "patching_rect": [
            121,
            34,
            150,
            73
          ],
          "presentation": 1,
          "presentation_rect": [
            121,
            34,
            150,
            73
          ],
          "bgcolor": [
            0.088,
            0.125,
            0.142,
            1
          ],
          "border": 1,
          "bordercolor": [
            0.21,
            0.29,
            0.31,
            1
          ],
          "rounded": 0,
          "background": 1,
          "ignoreclick": 1
        }
      },
      {
        "box": {
          "id": "obj-14",
          "maxclass": "panel",
          "patching_rect": [
            121,
            34,
            3,
            73
          ],
          "presentation": 1,
          "presentation_rect": [
            121,
            34,
            3,
            73
          ],
          "bgcolor": [
            0.48,
            0.82,
            0.74,
            1
          ],
          "border": 0,
          "rounded": 0,
          "ignoreclick": 1
        }
      },
      {
        "box": {
          "id": "obj-15",
          "maxclass": "comment",
          "patching_rect": [
            129,
            37,
            138,
            15
          ],
          "presentation": 1,
          "presentation_rect": [
            129,
            37,
            138,
            15
          ],
          "text": "INPUT",
          "fontsize": 8,
          "fontface": 1,
          "fontname": "Helvetica Neue",
          "textcolor": [
            0.59,
            0.69,
            0.69,
            1
          ],
          "textjustification": 0
        }
      },
      {
        "box": {
          "id": "obj-16",
          "maxclass": "panel",
          "patching_rect": [
            276,
            34,
            250,
            73
          ],
          "presentation": 1,
          "presentation_rect": [
            276,
            34,
            250,
            73
          ],
          "bgcolor": [
            0.088,
            0.125,
            0.142,
            1
          ],
          "border": 1,
          "bordercolor": [
            0.21,
            0.29,
            0.31,
            1
          ],
          "rounded": 0,
          "background": 1,
          "ignoreclick": 1
        }
      },
      {
        "box": {
          "id": "obj-17",
          "maxclass": "panel",
          "patching_rect": [
            276,
            34,
            3,
            73
          ],
          "presentation": 1,
          "presentation_rect": [
            276,
            34,
            3,
            73
          ],
          "bgcolor": [
            0.48,
            0.82,
            0.74,
            1
          ],
          "border": 0,
          "rounded": 0,
          "ignoreclick": 1
        }
      },
      {
        "box": {
          "id": "obj-18",
          "maxclass": "comment",
          "patching_rect": [
            284,
            37,
            238,
            15
          ],
          "presentation": 1,
          "presentation_rect": [
            284,
            37,
            238,
            15
          ],
          "text": "REVERB TANK",
          "fontsize": 8,
          "fontface": 1,
          "fontname": "Helvetica Neue",
          "textcolor": [
            0.59,
            0.69,
            0.69,
            1
          ],
          "textjustification": 0
        }
      },
      {
        "box": {
          "id": "obj-19",
          "maxclass": "panel",
          "patching_rect": [
            531,
            34,
            150,
            73
          ],
          "presentation": 1,
          "presentation_rect": [
            531,
            34,
            150,
            73
          ],
          "bgcolor": [
            0.088,
            0.125,
            0.142,
            1
          ],
          "border": 1,
          "bordercolor": [
            0.21,
            0.29,
            0.31,
            1
          ],
          "rounded": 0,
          "background": 1,
          "ignoreclick": 1
        }
      },
      {
        "box": {
          "id": "obj-20",
          "maxclass": "panel",
          "patching_rect": [
            531,
            34,
            3,
            73
          ],
          "presentation": 1,
          "presentation_rect": [
            531,
            34,
            3,
            73
          ],
          "bgcolor": [
            0.48,
            0.82,
            0.74,
            1
          ],
          "border": 0,
          "rounded": 0,
          "ignoreclick": 1
        }
      },
      {
        "box": {
          "id": "obj-21",
          "maxclass": "comment",
          "patching_rect": [
            539,
            37,
            138,
            15
          ],
          "presentation": 1,
          "presentation_rect": [
            539,
            37,
            138,
            15
          ],
          "text": "MODULATION",
          "fontsize": 8,
          "fontface": 1,
          "fontname": "Helvetica Neue",
          "textcolor": [
            0.59,
            0.69,
            0.69,
            1
          ],
          "textjustification": 0
        }
      },
      {
        "box": {
          "id": "obj-22",
          "maxclass": "panel",
          "patching_rect": [
            686,
            34,
            98,
            73
          ],
          "presentation": 1,
          "presentation_rect": [
            686,
            34,
            98,
            73
          ],
          "bgcolor": [
            0.088,
            0.125,
            0.142,
            1
          ],
          "border": 1,
          "bordercolor": [
            0.21,
            0.29,
            0.31,
            1
          ],
          "rounded": 0,
          "background": 1,
          "ignoreclick": 1
        }
      },
      {
        "box": {
          "id": "obj-23",
          "maxclass": "panel",
          "patching_rect": [
            686,
            34,
            3,
            73
          ],
          "presentation": 1,
          "presentation_rect": [
            686,
            34,
            3,
            73
          ],
          "bgcolor": [
            0.48,
            0.82,
            0.74,
            1
          ],
          "border": 0,
          "rounded": 0,
          "ignoreclick": 1
        }
      },
      {
        "box": {
          "id": "obj-24",
          "maxclass": "comment",
          "patching_rect": [
            694,
            37,
            86,
            15
          ],
          "presentation": 1,
          "presentation_rect": [
            694,
            37,
            86,
            15
          ],
          "text": "OUTPUT",
          "fontsize": 8,
          "fontface": 1,
          "fontname": "Helvetica Neue",
          "textcolor": [
            0.59,
            0.69,
            0.69,
            1
          ],
          "textjustification": 0
        }
      },
      {
        "box": {
          "id": "obj-25",
          "maxclass": "live.dial",
          "patching_rect": [
            15,
            52,
            46,
            52
          ],
          "presentation": 1,
          "presentation_rect": [
            15,
            52,
            46,
            52
          ],
          "parameter_enable": 1,
          "saved_attribute_attributes": {
            "valueof": {
              "parameter_longname": "Dry",
              "parameter_shortname": "Dry",
              "parameter_type": 0,
              "parameter_mmin": 0.0,
              "parameter_mmax": 1,
              "parameter_initial": [
                1
              ],
              "parameter_initial_enable": 1,
              "parameter_unitstyle": 1
            }
          },
          "varname": "dry",
          "appearance": 1,
          "activedialcolor": [
            0.21,
            0.29,
            0.31,
            1
          ],
          "activefgdialcolor": [
            0.48,
            0.82,
            0.74,
            1
          ],
          "activeneedlecolor": [
            0.48,
            0.82,
            0.74,
            1
          ],
          "textcolor": [
            0.9,
            0.94,
            0.93,
            1
          ],
          "fontname": "Helvetica Neue",
          "fontsize": 9
        }
      },
      {
        "box": {
          "id": "obj-26",
          "maxclass": "newobj",
          "patching_rect": [
            15,
            350,
            95,
            22
          ],
          "text": "loadmess 1"
        }
      },
      {
        "box": {
          "id": "obj-27",
          "maxclass": "newobj",
          "patching_rect": [
            15,
            205,
            110,
            22
          ],
          "text": "prepend dry"
        }
      },
      {
        "box": {
          "id": "obj-28",
          "maxclass": "live.dial",
          "patching_rect": [
            65,
            52,
            46,
            52
          ],
          "presentation": 1,
          "presentation_rect": [
            65,
            52,
            46,
            52
          ],
          "parameter_enable": 1,
          "saved_attribute_attributes": {
            "valueof": {
              "parameter_longname": "Wet",
              "parameter_shortname": "Wet",
              "parameter_type": 0,
              "parameter_mmin": 0.0,
              "parameter_mmax": 1,
              "parameter_initial": [
                0.5
              ],
              "parameter_initial_enable": 1,
              "parameter_unitstyle": 1
            }
          },
          "varname": "wet",
          "appearance": 1,
          "activedialcolor": [
            0.21,
            0.29,
            0.31,
            1
          ],
          "activefgdialcolor": [
            0.48,
            0.82,
            0.74,
            1
          ],
          "activeneedlecolor": [
            0.48,
            0.82,
            0.74,
            1
          ],
          "textcolor": [
            0.9,
            0.94,
            0.93,
            1
          ],
          "fontname": "Helvetica Neue",
          "fontsize": 9
        }
      },
      {
        "box": {
          "id": "obj-29",
          "maxclass": "newobj",
          "patching_rect": [
            65,
            350,
            95,
            22
          ],
          "text": "loadmess 0.5"
        }
      },
      {
        "box": {
          "id": "obj-30",
          "maxclass": "newobj",
          "patching_rect": [
            65,
            205,
            110,
            22
          ],
          "text": "prepend wet"
        }
      },
      {
        "box": {
          "id": "obj-31",
          "maxclass": "live.dial",
          "patching_rect": [
            124,
            52,
            46,
            52
          ],
          "presentation": 1,
          "presentation_rect": [
            124,
            52,
            46,
            52
          ],
          "parameter_enable": 1,
          "saved_attribute_attributes": {
            "valueof": {
              "parameter_longname": "PreD",
              "parameter_shortname": "PreD",
              "parameter_type": 0,
              "parameter_mmin": 0.0,
              "parameter_mmax": 500,
              "parameter_initial": [
                0
              ],
              "parameter_initial_enable": 1,
              "parameter_unitstyle": 2
            }
          },
          "varname": "predelay",
          "appearance": 1,
          "activedialcolor": [
            0.21,
            0.29,
            0.31,
            1
          ],
          "activefgdialcolor": [
            0.48,
            0.82,
            0.74,
            1
          ],
          "activeneedlecolor": [
            0.48,
            0.82,
            0.74,
            1
          ],
          "textcolor": [
            0.9,
            0.94,
            0.93,
            1
          ],
          "fontname": "Helvetica Neue",
          "fontsize": 9
        }
      },
      {
        "box": {
          "id": "obj-32",
          "maxclass": "newobj",
          "patching_rect": [
            124,
            350,
            95,
            22
          ],
          "text": "loadmess 0"
        }
      },
      {
        "box": {
          "id": "obj-33",
          "maxclass": "newobj",
          "patching_rect": [
            124,
            205,
            110,
            22
          ],
          "text": "prepend predelay"
        }
      },
      {
        "box": {
          "id": "obj-34",
          "maxclass": "newobj",
          "patching_rect": [
            124,
            185,
            70,
            22
          ],
          "text": "* 0.001"
        }
      },
      {
        "box": {
          "id": "obj-35",
          "maxclass": "live.dial",
          "patching_rect": [
            174,
            52,
            46,
            52
          ],
          "presentation": 1,
          "presentation_rect": [
            174,
            52,
            46,
            52
          ],
          "parameter_enable": 1,
          "saved_attribute_attributes": {
            "valueof": {
              "parameter_longname": "Low",
              "parameter_shortname": "Low",
              "parameter_type": 0,
              "parameter_mmin": 0.0,
              "parameter_mmax": 10,
              "parameter_initial": [
                10
              ],
              "parameter_initial_enable": 1,
              "parameter_unitstyle": 0
            }
          },
          "varname": "inputlow",
          "appearance": 1,
          "activedialcolor": [
            0.21,
            0.29,
            0.31,
            1
          ],
          "activefgdialcolor": [
            0.48,
            0.82,
            0.74,
            1
          ],
          "activeneedlecolor": [
            0.48,
            0.82,
            0.74,
            1
          ],
          "textcolor": [
            0.9,
            0.94,
            0.93,
            1
          ],
          "fontname": "Helvetica Neue",
          "fontsize": 9
        }
      },
      {
        "box": {
          "id": "obj-36",
          "maxclass": "newobj",
          "patching_rect": [
            174,
            350,
            95,
            22
          ],
          "text": "loadmess 10"
        }
      },
      {
        "box": {
          "id": "obj-37",
          "maxclass": "newobj",
          "patching_rect": [
            174,
            205,
            110,
            22
          ],
          "text": "prepend inputlow"
        }
      },
      {
        "box": {
          "id": "obj-38",
          "maxclass": "live.dial",
          "patching_rect": [
            224,
            52,
            46,
            52
          ],
          "presentation": 1,
          "presentation_rect": [
            224,
            52,
            46,
            52
          ],
          "parameter_enable": 1,
          "saved_attribute_attributes": {
            "valueof": {
              "parameter_longname": "High",
              "parameter_shortname": "High",
              "parameter_type": 0,
              "parameter_mmin": 0.0,
              "parameter_mmax": 10,
              "parameter_initial": [
                10
              ],
              "parameter_initial_enable": 1,
              "parameter_unitstyle": 0
            }
          },
          "varname": "inputhigh",
          "appearance": 1,
          "activedialcolor": [
            0.21,
            0.29,
            0.31,
            1
          ],
          "activefgdialcolor": [
            0.48,
            0.82,
            0.74,
            1
          ],
          "activeneedlecolor": [
            0.48,
            0.82,
            0.74,
            1
          ],
          "textcolor": [
            0.9,
            0.94,
            0.93,
            1
          ],
          "fontname": "Helvetica Neue",
          "fontsize": 9
        }
      },
      {
        "box": {
          "id": "obj-39",
          "maxclass": "newobj",
          "patching_rect": [
            224,
            350,
            95,
            22
          ],
          "text": "loadmess 10"
        }
      },
      {
        "box": {
          "id": "obj-40",
          "maxclass": "newobj",
          "patching_rect": [
            224,
            205,
            110,
            22
          ],
          "text": "prepend inputhigh"
        }
      },
      {
        "box": {
          "id": "obj-41",
          "maxclass": "live.dial",
          "patching_rect": [
            279,
            52,
            46,
            52
          ],
          "presentation": 1,
          "presentation_rect": [
            279,
            52,
            46,
            52
          ],
          "parameter_enable": 1,
          "saved_attribute_attributes": {
            "valueof": {
              "parameter_longname": "Size",
              "parameter_shortname": "Size",
              "parameter_type": 0,
              "parameter_mmin": 0.0,
              "parameter_mmax": 1,
              "parameter_initial": [
                0.5
              ],
              "parameter_initial_enable": 1,
              "parameter_unitstyle": 1
            }
          },
          "varname": "size",
          "appearance": 1,
          "activedialcolor": [
            0.21,
            0.29,
            0.31,
            1
          ],
          "activefgdialcolor": [
            0.48,
            0.82,
            0.74,
            1
          ],
          "activeneedlecolor": [
            0.48,
            0.82,
            0.74,
            1
          ],
          "textcolor": [
            0.9,
            0.94,
            0.93,
            1
          ],
          "fontname": "Helvetica Neue",
          "fontsize": 9
        }
      },
      {
        "box": {
          "id": "obj-42",
          "maxclass": "newobj",
          "patching_rect": [
            279,
            350,
            95,
            22
          ],
          "text": "loadmess 0.5"
        }
      },
      {
        "box": {
          "id": "obj-43",
          "maxclass": "newobj",
          "patching_rect": [
            279,
            205,
            110,
            22
          ],
          "text": "prepend size"
        }
      },
      {
        "box": {
          "id": "obj-44",
          "maxclass": "live.dial",
          "patching_rect": [
            328,
            52,
            46,
            52
          ],
          "presentation": 1,
          "presentation_rect": [
            328,
            52,
            46,
            52
          ],
          "parameter_enable": 1,
          "saved_attribute_attributes": {
            "valueof": {
              "parameter_longname": "Diffusion",
              "parameter_shortname": "Diffusion",
              "parameter_type": 0,
              "parameter_mmin": 0.0,
              "parameter_mmax": 10,
              "parameter_initial": [
                10
              ],
              "parameter_initial_enable": 1,
              "parameter_unitstyle": 0
            }
          },
          "varname": "diffusion",
          "appearance": 1,
          "activedialcolor": [
            0.21,
            0.29,
            0.31,
            1
          ],
          "activefgdialcolor": [
            0.48,
            0.82,
            0.74,
            1
          ],
          "activeneedlecolor": [
            0.48,
            0.82,
            0.74,
            1
          ],
          "textcolor": [
            0.9,
            0.94,
            0.93,
            1
          ],
          "fontname": "Helvetica Neue",
          "fontsize": 9
        }
      },
      {
        "box": {
          "id": "obj-45",
          "maxclass": "newobj",
          "patching_rect": [
            328,
            350,
            95,
            22
          ],
          "text": "loadmess 10"
        }
      },
      {
        "box": {
          "id": "obj-46",
          "maxclass": "newobj",
          "patching_rect": [
            328,
            205,
            110,
            22
          ],
          "text": "prepend diffusion"
        }
      },
      {
        "box": {
          "id": "obj-47",
          "maxclass": "live.dial",
          "patching_rect": [
            377,
            52,
            46,
            52
          ],
          "presentation": 1,
          "presentation_rect": [
            377,
            52,
            46,
            52
          ],
          "parameter_enable": 1,
          "saved_attribute_attributes": {
            "valueof": {
              "parameter_longname": "Decay",
              "parameter_shortname": "Decay",
              "parameter_type": 0,
              "parameter_mmin": 0.1,
              "parameter_mmax": 0.9999,
              "parameter_initial": [
                0.54995
              ],
              "parameter_initial_enable": 1,
              "parameter_unitstyle": 1
            }
          },
          "varname": "decay",
          "appearance": 1,
          "activedialcolor": [
            0.21,
            0.29,
            0.31,
            1
          ],
          "activefgdialcolor": [
            0.48,
            0.82,
            0.74,
            1
          ],
          "activeneedlecolor": [
            0.48,
            0.82,
            0.74,
            1
          ],
          "textcolor": [
            0.9,
            0.94,
            0.93,
            1
          ],
          "fontname": "Helvetica Neue",
          "fontsize": 9
        }
      },
      {
        "box": {
          "id": "obj-48",
          "maxclass": "newobj",
          "patching_rect": [
            377,
            350,
            95,
            22
          ],
          "text": "loadmess 0.54995"
        }
      },
      {
        "box": {
          "id": "obj-49",
          "maxclass": "newobj",
          "patching_rect": [
            377,
            205,
            110,
            22
          ],
          "text": "prepend decay"
        }
      },
      {
        "box": {
          "id": "obj-50",
          "maxclass": "live.dial",
          "patching_rect": [
            426,
            52,
            46,
            52
          ],
          "presentation": 1,
          "presentation_rect": [
            426,
            52,
            46,
            52
          ],
          "parameter_enable": 1,
          "saved_attribute_attributes": {
            "valueof": {
              "parameter_longname": "Low",
              "parameter_shortname": "Low",
              "parameter_type": 0,
              "parameter_mmin": 0.0,
              "parameter_mmax": 10,
              "parameter_initial": [
                10
              ],
              "parameter_initial_enable": 1,
              "parameter_unitstyle": 0
            }
          },
          "varname": "tanklow",
          "appearance": 1,
          "activedialcolor": [
            0.21,
            0.29,
            0.31,
            1
          ],
          "activefgdialcolor": [
            0.48,
            0.82,
            0.74,
            1
          ],
          "activeneedlecolor": [
            0.48,
            0.82,
            0.74,
            1
          ],
          "textcolor": [
            0.9,
            0.94,
            0.93,
            1
          ],
          "fontname": "Helvetica Neue",
          "fontsize": 9
        }
      },
      {
        "box": {
          "id": "obj-51",
          "maxclass": "newobj",
          "patching_rect": [
            426,
            350,
            95,
            22
          ],
          "text": "loadmess 10"
        }
      },
      {
        "box": {
          "id": "obj-52",
          "maxclass": "newobj",
          "patching_rect": [
            426,
            205,
            110,
            22
          ],
          "text": "prepend tanklow"
        }
      },
      {
        "box": {
          "id": "obj-53",
          "maxclass": "live.dial",
          "patching_rect": [
            475,
            52,
            46,
            52
          ],
          "presentation": 1,
          "presentation_rect": [
            475,
            52,
            46,
            52
          ],
          "parameter_enable": 1,
          "saved_attribute_attributes": {
            "valueof": {
              "parameter_longname": "High",
              "parameter_shortname": "High",
              "parameter_type": 0,
              "parameter_mmin": 0.0,
              "parameter_mmax": 10,
              "parameter_initial": [
                10
              ],
              "parameter_initial_enable": 1,
              "parameter_unitstyle": 0
            }
          },
          "varname": "tankhigh",
          "appearance": 1,
          "activedialcolor": [
            0.21,
            0.29,
            0.31,
            1
          ],
          "activefgdialcolor": [
            0.48,
            0.82,
            0.74,
            1
          ],
          "activeneedlecolor": [
            0.48,
            0.82,
            0.74,
            1
          ],
          "textcolor": [
            0.9,
            0.94,
            0.93,
            1
          ],
          "fontname": "Helvetica Neue",
          "fontsize": 9
        }
      },
      {
        "box": {
          "id": "obj-54",
          "maxclass": "newobj",
          "patching_rect": [
            475,
            350,
            95,
            22
          ],
          "text": "loadmess 10"
        }
      },
      {
        "box": {
          "id": "obj-55",
          "maxclass": "newobj",
          "patching_rect": [
            475,
            205,
            110,
            22
          ],
          "text": "prepend tankhigh"
        }
      },
      {
        "box": {
          "id": "obj-56",
          "maxclass": "live.dial",
          "patching_rect": [
            534,
            52,
            46,
            52
          ],
          "presentation": 1,
          "presentation_rect": [
            534,
            52,
            46,
            52
          ],
          "parameter_enable": 1,
          "saved_attribute_attributes": {
            "valueof": {
              "parameter_longname": "Rate",
              "parameter_shortname": "Rate",
              "parameter_type": 0,
              "parameter_mmin": 0.0,
              "parameter_mmax": 1,
              "parameter_initial": [
                0
              ],
              "parameter_initial_enable": 1,
              "parameter_unitstyle": 1
            }
          },
          "varname": "modrate",
          "appearance": 1,
          "activedialcolor": [
            0.21,
            0.29,
            0.31,
            1
          ],
          "activefgdialcolor": [
            0.48,
            0.82,
            0.74,
            1
          ],
          "activeneedlecolor": [
            0.48,
            0.82,
            0.74,
            1
          ],
          "textcolor": [
            0.9,
            0.94,
            0.93,
            1
          ],
          "fontname": "Helvetica Neue",
          "fontsize": 9
        }
      },
      {
        "box": {
          "id": "obj-57",
          "maxclass": "newobj",
          "patching_rect": [
            534,
            350,
            95,
            22
          ],
          "text": "loadmess 0"
        }
      },
      {
        "box": {
          "id": "obj-58",
          "maxclass": "newobj",
          "patching_rect": [
            534,
            205,
            110,
            22
          ],
          "text": "prepend modrate"
        }
      },
      {
        "box": {
          "id": "obj-59",
          "maxclass": "live.dial",
          "patching_rect": [
            584,
            52,
            46,
            52
          ],
          "presentation": 1,
          "presentation_rect": [
            584,
            52,
            46,
            52
          ],
          "parameter_enable": 1,
          "saved_attribute_attributes": {
            "valueof": {
              "parameter_longname": "Shape",
              "parameter_shortname": "Shape",
              "parameter_type": 0,
              "parameter_mmin": 0.0,
              "parameter_mmax": 1,
              "parameter_initial": [
                0.5
              ],
              "parameter_initial_enable": 1,
              "parameter_unitstyle": 1
            }
          },
          "varname": "modshape",
          "appearance": 1,
          "activedialcolor": [
            0.21,
            0.29,
            0.31,
            1
          ],
          "activefgdialcolor": [
            0.48,
            0.82,
            0.74,
            1
          ],
          "activeneedlecolor": [
            0.48,
            0.82,
            0.74,
            1
          ],
          "textcolor": [
            0.9,
            0.94,
            0.93,
            1
          ],
          "fontname": "Helvetica Neue",
          "fontsize": 9
        }
      },
      {
        "box": {
          "id": "obj-60",
          "maxclass": "newobj",
          "patching_rect": [
            584,
            350,
            95,
            22
          ],
          "text": "loadmess 0.5"
        }
      },
      {
        "box": {
          "id": "obj-61",
          "maxclass": "newobj",
          "patching_rect": [
            584,
            205,
            110,
            22
          ],
          "text": "prepend modshape"
        }
      },
      {
        "box": {
          "id": "obj-62",
          "maxclass": "live.dial",
          "patching_rect": [
            634,
            52,
            46,
            52
          ],
          "presentation": 1,
          "presentation_rect": [
            634,
            52,
            46,
            52
          ],
          "parameter_enable": 1,
          "saved_attribute_attributes": {
            "valueof": {
              "parameter_longname": "Depth",
              "parameter_shortname": "Depth",
              "parameter_type": 0,
              "parameter_mmin": 0.0,
              "parameter_mmax": 16,
              "parameter_initial": [
                0.5
              ],
              "parameter_initial_enable": 1,
              "parameter_unitstyle": 1
            }
          },
          "varname": "moddepth",
          "appearance": 1,
          "activedialcolor": [
            0.21,
            0.29,
            0.31,
            1
          ],
          "activefgdialcolor": [
            0.48,
            0.82,
            0.74,
            1
          ],
          "activeneedlecolor": [
            0.48,
            0.82,
            0.74,
            1
          ],
          "textcolor": [
            0.9,
            0.94,
            0.93,
            1
          ],
          "fontname": "Helvetica Neue",
          "fontsize": 9
        }
      },
      {
        "box": {
          "id": "obj-63",
          "maxclass": "newobj",
          "patching_rect": [
            634,
            350,
            95,
            22
          ],
          "text": "loadmess 0.5"
        }
      },
      {
        "box": {
          "id": "obj-64",
          "maxclass": "newobj",
          "patching_rect": [
            634,
            205,
            110,
            22
          ],
          "text": "prepend moddepth"
        }
      },
      {
        "box": {
          "id": "obj-65",
          "maxclass": "live.dial",
          "patching_rect": [
            711,
            52,
            46,
            52
          ],
          "presentation": 1,
          "presentation_rect": [
            711,
            52,
            46,
            52
          ],
          "parameter_enable": 1,
          "saved_attribute_attributes": {
            "valueof": {
              "parameter_longname": "Output",
              "parameter_shortname": "Output",
              "parameter_type": 0,
              "parameter_mmin": -24,
              "parameter_mmax": 0,
              "parameter_initial": [
                -12
              ],
              "parameter_initial_enable": 1,
              "parameter_unitstyle": 4
            }
          },
          "varname": "outputtrim",
          "appearance": 1,
          "activedialcolor": [
            0.21,
            0.29,
            0.31,
            1
          ],
          "activefgdialcolor": [
            0.48,
            0.82,
            0.74,
            1
          ],
          "activeneedlecolor": [
            0.48,
            0.82,
            0.74,
            1
          ],
          "textcolor": [
            0.9,
            0.94,
            0.93,
            1
          ],
          "fontname": "Helvetica Neue",
          "fontsize": 9
        }
      },
      {
        "box": {
          "id": "obj-66",
          "maxclass": "newobj",
          "patching_rect": [
            711,
            350,
            95,
            22
          ],
          "text": "loadmess -12"
        }
      },
      {
        "box": {
          "id": "obj-67",
          "maxclass": "newobj",
          "patching_rect": [
            711,
            205,
            110,
            22
          ],
          "text": "prepend outputtrim"
        }
      },
      {
        "box": {
          "id": "obj-68",
          "maxclass": "panel",
          "patching_rect": [
            0,
            111,
            796,
            30
          ],
          "presentation": 1,
          "presentation_rect": [
            0,
            111,
            796,
            30
          ],
          "bgcolor": [
            0.12,
            0.16,
            0.18,
            1
          ],
          "border": 0,
          "rounded": 0,
          "background": 1,
          "ignoreclick": 1
        }
      },
      {
        "box": {
          "id": "obj-69",
          "maxclass": "panel",
          "patching_rect": [
            0,
            111,
            796,
            1
          ],
          "presentation": 1,
          "presentation_rect": [
            0,
            111,
            796,
            1
          ],
          "bgcolor": [
            0.21,
            0.29,
            0.31,
            1
          ],
          "border": 0,
          "rounded": 0,
          "ignoreclick": 1
        }
      },
      {
        "box": {
          "id": "obj-70",
          "maxclass": "comment",
          "patching_rect": [
            12,
            118,
            100,
            17
          ],
          "presentation": 1,
          "presentation_rect": [
            12,
            118,
            100,
            17
          ],
          "text": "PERFORMANCE",
          "fontsize": 8,
          "fontface": 1,
          "fontname": "Helvetica Neue",
          "textcolor": [
            0.48,
            0.82,
            0.74,
            1
          ],
          "textjustification": 0
        }
      },
      {
        "box": {
          "id": "obj-71",
          "maxclass": "live.toggle",
          "patching_rect": [
            116,
            117,
            16,
            16
          ],
          "presentation": 1,
          "presentation_rect": [
            116,
            117,
            16,
            16
          ],
          "parameter_enable": 1,
          "saved_attribute_attributes": {
            "valueof": {
              "parameter_longname": "Tuned",
              "parameter_shortname": "Tuned",
              "parameter_type": 2,
              "parameter_initial": [
                0
              ],
              "parameter_initial_enable": 1
            }
          },
          "varname": "tuned",
          "bgcolor": [
            0.12,
            0.16,
            0.18,
            1
          ],
          "activebgcolor": [
            0.12,
            0.16,
            0.18,
            1
          ],
          "activebgoncolor": [
            0.48,
            0.82,
            0.74,
            1
          ],
          "bordercolor": [
            0.21,
            0.29,
            0.31,
            1
          ]
        }
      },
      {
        "box": {
          "id": "obj-72",
          "maxclass": "newobj",
          "patching_rect": [
            116,
            375,
            95,
            22
          ],
          "text": "loadmess 0"
        }
      },
      {
        "box": {
          "id": "obj-73",
          "maxclass": "newobj",
          "patching_rect": [
            116,
            235,
            130,
            22
          ],
          "text": "prepend tuned"
        }
      },
      {
        "box": {
          "id": "obj-74",
          "maxclass": "comment",
          "patching_rect": [
            136,
            116,
            118,
            18
          ],
          "presentation": 1,
          "presentation_rect": [
            136,
            116,
            118,
            18
          ],
          "text": "TUNED",
          "fontsize": 8,
          "fontface": 1,
          "fontname": "Helvetica Neue",
          "textcolor": [
            0.59,
            0.69,
            0.69,
            1
          ],
          "textjustification": 0
        }
      },
      {
        "box": {
          "id": "obj-75",
          "maxclass": "live.toggle",
          "patching_rect": [
            199,
            117,
            16,
            16
          ],
          "presentation": 1,
          "presentation_rect": [
            199,
            117,
            16,
            16
          ],
          "parameter_enable": 1,
          "saved_attribute_attributes": {
            "valueof": {
              "parameter_longname": "Diffuse input",
              "parameter_shortname": "Diffuse inpu",
              "parameter_type": 2,
              "parameter_initial": [
                1
              ],
              "parameter_initial_enable": 1
            }
          },
          "varname": "diffuseinput",
          "bgcolor": [
            0.12,
            0.16,
            0.18,
            1
          ],
          "activebgcolor": [
            0.12,
            0.16,
            0.18,
            1
          ],
          "activebgoncolor": [
            0.48,
            0.82,
            0.74,
            1
          ],
          "bordercolor": [
            0.21,
            0.29,
            0.31,
            1
          ]
        }
      },
      {
        "box": {
          "id": "obj-76",
          "maxclass": "newobj",
          "patching_rect": [
            199,
            375,
            95,
            22
          ],
          "text": "loadmess 1"
        }
      },
      {
        "box": {
          "id": "obj-77",
          "maxclass": "newobj",
          "patching_rect": [
            199,
            235,
            130,
            22
          ],
          "text": "prepend diffuseinput"
        }
      },
      {
        "box": {
          "id": "obj-78",
          "maxclass": "comment",
          "patching_rect": [
            219,
            116,
            118,
            18
          ],
          "presentation": 1,
          "presentation_rect": [
            219,
            116,
            118,
            18
          ],
          "text": "DIFFUSE INPUT",
          "fontsize": 8,
          "fontface": 1,
          "fontname": "Helvetica Neue",
          "textcolor": [
            0.59,
            0.69,
            0.69,
            1
          ],
          "textjustification": 0
        }
      },
      {
        "box": {
          "id": "obj-79",
          "maxclass": "live.toggle",
          "patching_rect": [
            329,
            117,
            16,
            16
          ],
          "presentation": 1,
          "presentation_rect": [
            329,
            117,
            16,
            16
          ],
          "parameter_enable": 1,
          "saved_attribute_attributes": {
            "valueof": {
              "parameter_longname": "Input -18 dB",
              "parameter_shortname": "Input -18 dB",
              "parameter_type": 2,
              "parameter_initial": [
                0
              ],
              "parameter_initial_enable": 1
            }
          },
          "varname": "inputsensitivity",
          "bgcolor": [
            0.12,
            0.16,
            0.18,
            1
          ],
          "activebgcolor": [
            0.12,
            0.16,
            0.18,
            1
          ],
          "activebgoncolor": [
            0.48,
            0.82,
            0.74,
            1
          ],
          "bordercolor": [
            0.21,
            0.29,
            0.31,
            1
          ]
        }
      },
      {
        "box": {
          "id": "obj-80",
          "maxclass": "newobj",
          "patching_rect": [
            329,
            375,
            95,
            22
          ],
          "text": "loadmess 0"
        }
      },
      {
        "box": {
          "id": "obj-81",
          "maxclass": "newobj",
          "patching_rect": [
            329,
            235,
            130,
            22
          ],
          "text": "prepend inputsensitivity"
        }
      },
      {
        "box": {
          "id": "obj-82",
          "maxclass": "comment",
          "patching_rect": [
            349,
            116,
            118,
            18
          ],
          "presentation": 1,
          "presentation_rect": [
            349,
            116,
            118,
            18
          ],
          "text": "INPUT -18 DB",
          "fontsize": 8,
          "fontface": 1,
          "fontname": "Helvetica Neue",
          "textcolor": [
            0.59,
            0.69,
            0.69,
            1
          ],
          "textjustification": 0
        }
      },
      {
        "box": {
          "id": "obj-83",
          "maxclass": "live.toggle",
          "patching_rect": [
            452,
            117,
            16,
            16
          ],
          "presentation": 1,
          "presentation_rect": [
            452,
            117,
            16,
            16
          ],
          "parameter_enable": 1,
          "saved_attribute_attributes": {
            "valueof": {
              "parameter_longname": "Soft drive",
              "parameter_shortname": "Soft drive",
              "parameter_type": 2,
              "parameter_initial": [
                0
              ],
              "parameter_initial_enable": 1
            }
          },
          "varname": "softdrive",
          "bgcolor": [
            0.12,
            0.16,
            0.18,
            1
          ],
          "activebgcolor": [
            0.12,
            0.16,
            0.18,
            1
          ],
          "activebgoncolor": [
            0.48,
            0.82,
            0.74,
            1
          ],
          "bordercolor": [
            0.21,
            0.29,
            0.31,
            1
          ]
        }
      },
      {
        "box": {
          "id": "obj-84",
          "maxclass": "newobj",
          "patching_rect": [
            452,
            375,
            95,
            22
          ],
          "text": "loadmess 0"
        }
      },
      {
        "box": {
          "id": "obj-85",
          "maxclass": "newobj",
          "patching_rect": [
            452,
            235,
            130,
            22
          ],
          "text": "prepend softdrive"
        }
      },
      {
        "box": {
          "id": "obj-86",
          "maxclass": "comment",
          "patching_rect": [
            472,
            116,
            118,
            18
          ],
          "presentation": 1,
          "presentation_rect": [
            472,
            116,
            118,
            18
          ],
          "text": "SOFT DRIVE",
          "fontsize": 8,
          "fontface": 1,
          "fontname": "Helvetica Neue",
          "textcolor": [
            0.59,
            0.69,
            0.69,
            1
          ],
          "textjustification": 0
        }
      },
      {
        "box": {
          "id": "obj-87",
          "maxclass": "live.toggle",
          "patching_rect": [
            554,
            117,
            16,
            16
          ],
          "presentation": 1,
          "presentation_rect": [
            554,
            117,
            16,
            16
          ],
          "parameter_enable": 1,
          "saved_attribute_attributes": {
            "valueof": {
              "parameter_longname": "Hold toggle",
              "parameter_shortname": "Hold toggle",
              "parameter_type": 2,
              "parameter_initial": [
                0
              ],
              "parameter_initial_enable": 1
            }
          },
          "varname": "holdtoggle",
          "bgcolor": [
            0.12,
            0.16,
            0.18,
            1
          ],
          "activebgcolor": [
            0.12,
            0.16,
            0.18,
            1
          ],
          "activebgoncolor": [
            0.48,
            0.82,
            0.74,
            1
          ],
          "bordercolor": [
            0.21,
            0.29,
            0.31,
            1
          ]
        }
      },
      {
        "box": {
          "id": "obj-88",
          "maxclass": "newobj",
          "patching_rect": [
            554,
            375,
            95,
            22
          ],
          "text": "loadmess 0"
        }
      },
      {
        "box": {
          "id": "obj-89",
          "maxclass": "newobj",
          "patching_rect": [
            554,
            235,
            130,
            22
          ],
          "text": "prepend holdtoggle"
        }
      },
      {
        "box": {
          "id": "obj-90",
          "maxclass": "comment",
          "patching_rect": [
            574,
            116,
            118,
            18
          ],
          "presentation": 1,
          "presentation_rect": [
            574,
            116,
            118,
            18
          ],
          "text": "HOLD TOGGLE",
          "fontsize": 8,
          "fontface": 1,
          "fontname": "Helvetica Neue",
          "textcolor": [
            0.59,
            0.69,
            0.69,
            1
          ],
          "textjustification": 0
        }
      },
      {
        "box": {
          "id": "obj-91",
          "maxclass": "panel",
          "patching_rect": [
            673,
            114,
            55,
            23
          ],
          "presentation": 1,
          "presentation_rect": [
            673,
            114,
            55,
            23
          ],
          "bgcolor": [
            0.16,
            0.22,
            0.24,
            1
          ],
          "border": 1,
          "bordercolor": [
            0.21,
            0.29,
            0.31,
            1
          ],
          "rounded": 0,
          "background": 1,
          "ignoreclick": 1
        }
      },
      {
        "box": {
          "id": "obj-92",
          "maxclass": "live.button",
          "patching_rect": [
            676,
            116,
            16,
            19
          ],
          "presentation": 1,
          "presentation_rect": [
            676,
            116,
            16,
            19
          ],
          "parameter_enable": 1,
          "saved_attribute_attributes": {
            "valueof": {
              "parameter_longname": "Hold",
              "parameter_shortname": "HOLD",
              "parameter_type": 2,
              "parameter_initial": [
                0
              ]
            }
          },
          "varname": "hold",
          "bgcolor": [
            0.12,
            0.16,
            0.18,
            1
          ],
          "activebgcolor": [
            0.35,
            0.55,
            0.53,
            1
          ],
          "activebgoncolor": [
            0.48,
            0.82,
            0.74,
            1
          ],
          "bordercolor": [
            0.48,
            0.82,
            0.74,
            1
          ]
        }
      },
      {
        "box": {
          "id": "obj-93",
          "maxclass": "newobj",
          "patching_rect": [
            676,
            265,
            100,
            22
          ],
          "text": "prepend hold"
        }
      },
      {
        "box": {
          "id": "obj-94",
          "maxclass": "comment",
          "patching_rect": [
            693,
            118,
            36,
            16
          ],
          "presentation": 1,
          "presentation_rect": [
            693,
            118,
            36,
            16
          ],
          "text": "HOLD",
          "fontsize": 8,
          "fontface": 1,
          "fontname": "Helvetica Neue",
          "textcolor": [
            0.9,
            0.94,
            0.93,
            1
          ],
          "textjustification": 0
        }
      },
      {
        "box": {
          "id": "obj-95",
          "maxclass": "panel",
          "patching_rect": [
            732,
            114,
            55,
            23
          ],
          "presentation": 1,
          "presentation_rect": [
            732,
            114,
            55,
            23
          ],
          "bgcolor": [
            0.16,
            0.22,
            0.24,
            1
          ],
          "border": 1,
          "bordercolor": [
            0.21,
            0.29,
            0.31,
            1
          ],
          "rounded": 0,
          "background": 1,
          "ignoreclick": 1
        }
      },
      {
        "box": {
          "id": "obj-96",
          "maxclass": "live.button",
          "patching_rect": [
            735,
            116,
            16,
            19
          ],
          "presentation": 1,
          "presentation_rect": [
            735,
            116,
            16,
            19
          ],
          "parameter_enable": 1,
          "saved_attribute_attributes": {
            "valueof": {
              "parameter_longname": "Clear",
              "parameter_shortname": "CLEAR",
              "parameter_type": 2,
              "parameter_initial": [
                0
              ]
            }
          },
          "varname": "clear",
          "bgcolor": [
            0.12,
            0.16,
            0.18,
            1
          ],
          "activebgcolor": [
            0.35,
            0.55,
            0.53,
            1
          ],
          "activebgoncolor": [
            0.48,
            0.82,
            0.74,
            1
          ],
          "bordercolor": [
            0.48,
            0.82,
            0.74,
            1
          ]
        }
      },
      {
        "box": {
          "id": "obj-97",
          "maxclass": "newobj",
          "patching_rect": [
            735,
            265,
            100,
            22
          ],
          "text": "prepend clear"
        }
      },
      {
        "box": {
          "id": "obj-98",
          "maxclass": "comment",
          "patching_rect": [
            752,
            118,
            36,
            16
          ],
          "presentation": 1,
          "presentation_rect": [
            752,
            118,
            36,
            16
          ],
          "text": "CLEAR",
          "fontsize": 8,
          "fontface": 1,
          "fontname": "Helvetica Neue",
          "textcolor": [
            0.9,
            0.94,
            0.93,
            1
          ],
          "textjustification": 0
        }
      }
    ],
    "lines": [
      {
        "patchline": {
          "source": [
            "obj-1",
            0
          ],
          "destination": [
            "obj-2",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-1",
            1
          ],
          "destination": [
            "obj-2",
            1
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-2",
            0
          ],
          "destination": [
            "obj-3",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-2",
            1
          ],
          "destination": [
            "obj-3",
            1
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-26",
            0
          ],
          "destination": [
            "obj-25",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-25",
            0
          ],
          "destination": [
            "obj-27",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-27",
            0
          ],
          "destination": [
            "obj-2",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-29",
            0
          ],
          "destination": [
            "obj-28",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-28",
            0
          ],
          "destination": [
            "obj-30",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-30",
            0
          ],
          "destination": [
            "obj-2",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-32",
            0
          ],
          "destination": [
            "obj-31",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-31",
            0
          ],
          "destination": [
            "obj-34",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-34",
            0
          ],
          "destination": [
            "obj-33",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-33",
            0
          ],
          "destination": [
            "obj-2",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-36",
            0
          ],
          "destination": [
            "obj-35",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-35",
            0
          ],
          "destination": [
            "obj-37",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-37",
            0
          ],
          "destination": [
            "obj-2",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-39",
            0
          ],
          "destination": [
            "obj-38",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-38",
            0
          ],
          "destination": [
            "obj-40",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-40",
            0
          ],
          "destination": [
            "obj-2",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-42",
            0
          ],
          "destination": [
            "obj-41",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-41",
            0
          ],
          "destination": [
            "obj-43",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-43",
            0
          ],
          "destination": [
            "obj-2",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-45",
            0
          ],
          "destination": [
            "obj-44",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-44",
            0
          ],
          "destination": [
            "obj-46",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-46",
            0
          ],
          "destination": [
            "obj-2",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-48",
            0
          ],
          "destination": [
            "obj-47",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-47",
            0
          ],
          "destination": [
            "obj-49",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-49",
            0
          ],
          "destination": [
            "obj-2",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-51",
            0
          ],
          "destination": [
            "obj-50",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-50",
            0
          ],
          "destination": [
            "obj-52",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-52",
            0
          ],
          "destination": [
            "obj-2",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-54",
            0
          ],
          "destination": [
            "obj-53",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-53",
            0
          ],
          "destination": [
            "obj-55",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-55",
            0
          ],
          "destination": [
            "obj-2",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-57",
            0
          ],
          "destination": [
            "obj-56",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-56",
            0
          ],
          "destination": [
            "obj-58",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-58",
            0
          ],
          "destination": [
            "obj-2",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-60",
            0
          ],
          "destination": [
            "obj-59",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-59",
            0
          ],
          "destination": [
            "obj-61",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-61",
            0
          ],
          "destination": [
            "obj-2",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-63",
            0
          ],
          "destination": [
            "obj-62",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-62",
            0
          ],
          "destination": [
            "obj-64",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-64",
            0
          ],
          "destination": [
            "obj-2",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-66",
            0
          ],
          "destination": [
            "obj-65",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-65",
            0
          ],
          "destination": [
            "obj-67",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-67",
            0
          ],
          "destination": [
            "obj-2",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-72",
            0
          ],
          "destination": [
            "obj-71",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-71",
            0
          ],
          "destination": [
            "obj-73",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-73",
            0
          ],
          "destination": [
            "obj-2",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-76",
            0
          ],
          "destination": [
            "obj-75",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-75",
            0
          ],
          "destination": [
            "obj-77",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-77",
            0
          ],
          "destination": [
            "obj-2",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-80",
            0
          ],
          "destination": [
            "obj-79",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-79",
            0
          ],
          "destination": [
            "obj-81",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-81",
            0
          ],
          "destination": [
            "obj-2",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-84",
            0
          ],
          "destination": [
            "obj-83",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-83",
            0
          ],
          "destination": [
            "obj-85",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-85",
            0
          ],
          "destination": [
            "obj-2",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-88",
            0
          ],
          "destination": [
            "obj-87",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-87",
            0
          ],
          "destination": [
            "obj-89",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-89",
            0
          ],
          "destination": [
            "obj-2",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-92",
            0
          ],
          "destination": [
            "obj-93",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-93",
            0
          ],
          "destination": [
            "obj-2",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-96",
            0
          ],
          "destination": [
            "obj-97",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-97",
            0
          ],
          "destination": [
            "obj-2",
            0
          ]
        }
      }
    ],
    "dependency_cache": [
      {
        "name": "plateau~.mxo",
        "type": "mxo",
        "implicit": 1
      }
    ],
    "autosave": 0
  }
}
