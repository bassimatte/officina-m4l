// SPDX-License-Identifier: GPL-3.0-or-later
// Max wrapper for Valley Audio's Plateau DSP (Dale Johnson).
#include "ext.h"
#include "ext_obex.h"
#include "z_dsp.h"

#include "Valley/Plateau/Dattorro.hpp"
#include "Valley/dsp/modulation/LinearEnvelope.hpp"
#include "Valley/NonLinear.hpp"

#include <algorithm>
#include <atomic>
#include <cmath>
#include <cstring>

namespace {
enum Param {
    Dry, Wet, Predelay, InputLow, InputHigh, Size, Diffusion, Decay,
    TankLow, TankHigh, ModRate, ModShape, ModDepth, Tuned, DiffuseInput,
    HoldToggle, Hold, Clear, InputSensitivity, SoftDrive, OutputTrim, Count
};
const char* names[Count] = {
    "dry", "wet", "predelay", "inputlow", "inputhigh", "size", "diffusion",
    "decay", "tanklow", "tankhigh", "modrate", "modshape", "moddepth",
    "tuned", "diffuseinput", "holdtoggle", "hold", "clear", "inputsensitivity",
    "softdrive", "outputtrim"
};
const float defaults[Count] = {
    1.f, .5f, 0.f, 10.f, 10.f, .5f, 10.f, .54995f, 10.f, 10.f,
    0.f, .5f, .5f, 0.f, 1.f, 0.f, 0.f, 0.f, 0.f, 0.f, -6.f
};
inline float limit(float v, float lo, float hi) { return std::max(lo, std::min(v, hi)); }

struct Engine {
    std::atomic<float> p[Count];
    Dattorro reverb{192000.0, 16.0, 4.0};
    LinearEnvelope envelope;
    double sampleRate = 44100.0;
    bool holdWasDown = false;
    bool frozen = false;
    bool clearWasDown = false;
    bool clearFadingOut = false;
    bool clearFadingIn = false;
    float lastTrimDb = 999.f;
    double trimGain = 1.0;

    Engine() {
        for (int i = 0; i < Count; ++i) p[i].store(defaults[i]);
        setSampleRate(44100.0);
    }
    void setSampleRate(double sr) {
        sampleRate = std::max(1.0, sr);
        reverb.setSampleRate(sampleRate);
        envelope.setSampleRate(static_cast<float>(sampleRate));
        envelope.setTime(.004f);
        envelope._value = 1.f;
    }
    void process(double inL, double inR, double& outL, double& outR) {
        const auto get = [&](Param id) { return p[id].load(std::memory_order_relaxed); };
        const bool holdDown = get(Hold) > .5f;
        if (holdDown && !holdWasDown) {
            frozen = get(HoldToggle) > .5f ? !frozen : true;
            reverb.freeze(frozen);
        } else if (!holdDown && holdWasDown && get(HoldToggle) <= .5f) {
            frozen = false;
            reverb.freeze(false);
        }
        holdWasDown = holdDown;

        const bool clearDown = get(Clear) > .5f;
        if (clearDown && !clearWasDown && !clearFadingOut && !clearFadingIn) {
            clearFadingOut = true;
            envelope.setStartEndPoints(1.f, 0.f);
            envelope.trigger();
        }
        clearWasDown = clearDown;
        envelope.process();
        if (clearFadingOut && envelope._justFinished) {
            reverb.clear();
            clearFadingOut = false;
            clearFadingIn = true;
            envelope.setStartEndPoints(0.f, 1.f);
            envelope.trigger();
        } else if (clearFadingIn && envelope._justFinished) {
            clearFadingIn = false;
            envelope._value = 1.f;
        }

        // Live's floating point bus can carry peaks above 0 dBFS. Keep that
        // headroom instead of applying Rack's voltage clipping at the boundary.
        const float left = static_cast<float>(inL * 10.0);
        const float right = static_cast<float>(inR * 10.0);
        const float sizeKnob = limit(get(Size), 0.f, 1.f);
        const float size = get(Tuned) > .5f
            ? limit(.0025f * std::pow(2.f, sizeKnob * 5.f), .0025f, 2.5f)
            : limit(.01f + sizeKnob * sizeKnob * 3.99f, .01f, 4.f);
        reverb.setTimeScale(size);
        reverb.setPreDelay(limit(get(Predelay), 0.f, .5f));
        // These offsets follow Plateau.cpp's current parameter mapping.
        reverb.setInputFilterLowCutoffPitch(10.f - limit(get(InputLow) + 5.f, 0.f, 10.f));
        reverb.setInputFilterHighCutoffPitch(limit(get(InputHigh) + 5.f, 0.f, 10.f));
        reverb.enableInputDiffusion(get(DiffuseInput) > .5f);
        // Plateau adds the zero-CV baseline (0.1) before its decay curve.
        const float decayKnob = limit(get(Decay) + .1f, .1f, .9999f);
        const float decay = 1.f - (1.f - decayKnob) * (1.f - decayKnob);
        reverb.setDecay(decay);
        reverb.setTankDiffusion(limit(get(Diffusion), 0.f, 10.f));
        reverb.setTankFilterLowCutFrequency(10.f - limit(get(TankLow) + 5.f, 0.f, 10.f));
        reverb.setTankFilterHighCutFrequency(limit(get(TankHigh) + 5.f, 0.f, 10.f));
        const float rate = limit(get(ModRate), 0.f, 1.f);
        reverb.setTankModSpeed(rate * rate * 99.f + 1.f);
        reverb.setTankModShape(limit(.001f + limit(get(ModShape), 0.f, 1.f) * .998f, .001f, .999f));
        reverb.setTankModDepth(limit(get(ModDepth), 0.f, 16.f));
        const float sensitivity = get(InputSensitivity) > .5f ? .12589254f : 1.f;
        reverb.process(left * .1f * sensitivity * envelope._value,
                       right * .1f * sensitivity * envelope._value);
        const float wet = limit(get(Wet), 0.f, 1.f) * 10.f;
        const float dry = limit(get(Dry), 0.f, 1.f);
        float ol = left * dry + static_cast<float>(reverb.getLeftOutput()) * wet * envelope._value;
        float or_ = right * dry + static_cast<float>(reverb.getRightOutput()) * wet * envelope._value;
        if (get(SoftDrive) > .5f) {
            ol = tanhDriveSignal(ol * .111f, .95f) * 9.999f;
            or_ = tanhDriveSignal(or_ * .111f, .95f) * 9.999f;
        }
        const float trimDb = limit(get(OutputTrim), -24.f, 0.f);
        if (trimDb != lastTrimDb) {
            lastTrimDb = trimDb;
            trimGain = std::pow(10.0, static_cast<double>(trimDb) / 20.0);
        }
        outL = ol * .1 * trimGain;
        outR = or_ * .1 * trimGain;
    }
};

struct t_plateau {
    t_pxobject ob;
    Engine* engine;
};
t_class* plateauClass = nullptr;

void* create(t_symbol*, long, t_atom*) {
    auto* x = static_cast<t_plateau*>(object_alloc(plateauClass));
    if (!x) return nullptr;
    dsp_setup(reinterpret_cast<t_pxobject*>(x), 2);
    outlet_new(x, "signal");
    outlet_new(x, "signal");
    x->engine = new Engine();
    return x;
}
void destroy(t_plateau* x) {
    dsp_free(reinterpret_cast<t_pxobject*>(x));
    delete x->engine;
}
void anything(t_plateau* x, t_symbol* s, long argc, t_atom* argv) {
    if (!x->engine || argc < 1) return;
    const double value = atom_getfloat(argv);
    for (int i = 0; i < Count; ++i) {
        if (!std::strcmp(s->s_name, names[i])) {
            x->engine->p[i].store(static_cast<float>(value), std::memory_order_relaxed);
            return;
        }
    }
}
void perform(t_plateau* x, t_object*, double** ins, long numIns,
             double** outs, long numOuts, long frames, long, void*) {
    if (!x->engine || numIns < 2 || numOuts < 2) return;
    for (long i = 0; i < frames; ++i)
        x->engine->process(ins[0][i], ins[1][i], outs[0][i], outs[1][i]);
}
void dsp64(t_plateau* x, t_object* chain, short*, double sr, long, long) {
    x->engine->setSampleRate(sr);
    object_method(chain, gensym("dsp_add64"), x, perform, 0, nullptr);
}
void assist(t_plateau*, void*, long m, long a, char* s) {
    if (m == ASSIST_INLET)
        snprintf_zero(s, 256, a == 0 ? "Left audio and parameter messages" : "Right audio");
    else
        snprintf_zero(s, 256, a == 0 ? "Left audio" : "Right audio");
}
} // namespace

extern "C" void ext_main(void*) {
    t_class* c = class_new("plateau~", reinterpret_cast<method>(create),
                           reinterpret_cast<method>(destroy), sizeof(t_plateau), nullptr, A_GIMME, 0);
    class_addmethod(c, reinterpret_cast<method>(dsp64), "dsp64", A_CANT, 0);
    class_addmethod(c, reinterpret_cast<method>(anything), "anything", A_GIMME, 0);
    class_addmethod(c, reinterpret_cast<method>(assist), "assist", A_CANT, 0);
    class_dspinit(c);
    class_register(CLASS_BOX, c);
    plateauClass = c;
}
