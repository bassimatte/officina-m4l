inlets = 1;
outlets = 2;

let held = [];

function list(note, velocity, channel) {
    const index = held.findIndex(entry => entry.note === note && entry.channel === channel);
    if (index >= 0) {
        held.splice(index, 1);
    } else if (velocity === 0) {
        return;
    }
    if (velocity > 0) {
        held.push({ note, velocity, channel });
    }

    const current = held[held.length - 1];
    if (current) {
        outlet(0, current.note);
        outlet(1, current.velocity);
    } else {
        outlet(1, 0);
    }
}

function clear() {
    held = [];
    outlet(1, 0);
}
