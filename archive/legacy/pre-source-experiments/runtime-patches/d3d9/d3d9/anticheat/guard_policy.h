#pragma once
#include <stdint.h>

namespace anticheat {

enum class Verdict { Pass, AllowService, Kill };

// A roster belongs to one TXLan instance. No guessed roster on late attachment.
// The caller serializes access; no game calls or allocations occur here.
struct Roster {
    uintptr_t owner = 0;
    int32_t ids[32] = {};
    unsigned count = 0;
    unsigned received = 0;
    unsigned expected = 0;
    bool collecting = false;
    bool active = false;

    void reset() { *this = Roster(); }

    void begin(uintptr_t lan, int32_t members) {
        reset();
        owner = lan;
        if (lan && members > 0 && members <= 32) {
            expected = static_cast<unsigned>(members);
            collecting = true;
        }
    }

    bool contains(int32_t id) const {
        for (unsigned i = 0; i < count; ++i)
            if (ids[i] == id) return true;
        return false;
    }

    bool add(uintptr_t lan, int32_t id) {
        if (!collecting || owner != lan) return false;
        if (++received > expected) {
            collecting = false;
            return false;
        }
        if (id <= 0 || contains(id)) {
            collecting = false;
            return false;
        }
        ids[count++] = id;
        return true;
    }

    bool finish(uintptr_t lan) {
        if (owner != lan) return false;
        active = collecting && received == expected && count == expected;
        collecting = false;
        return active;
    }

    bool unknown(uintptr_t lan, int32_t id, bool enabled) const {
        return enabled && active && owner == lan && id > 0 && !contains(id);
    }

    Verdict packet(uintptr_t lan, int32_t id, uint32_t command, bool enabled) const {
        if (!unknown(lan, id, enabled)) return Verdict::Pass;
        return command != 0x66 && command < 0x3E9
            ? Verdict::AllowService : Verdict::Kill;
    }
};

} // namespace anticheat
