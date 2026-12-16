#include "../d3d9/anticheat/guard_policy.h"

using anticheat::Roster;
using anticheat::Verdict;

#define CHECK(condition) do { if (!(condition)) return __LINE__; } while (0)

int main() {
    Roster roster;
    constexpr uintptr_t lan = 0x12340000;
    CHECK(!roster.unknown(lan, 9, true));
    roster.begin(lan, 2);
    CHECK(roster.add(lan, 3));
    CHECK(roster.add(lan, 5));
    CHECK(roster.finish(lan));
    CHECK(!roster.unknown(lan, 3, true));
    CHECK(!roster.unknown(lan, 3, false));
    CHECK(!roster.unknown(lan + 4, 9, true));
    CHECK(!roster.unknown(lan, 0, true));
    CHECK(roster.packet(lan, 9, 0x3E8, true) == Verdict::AllowService);
    CHECK(roster.packet(lan, 9, 0x3E9, true) == Verdict::Kill);
    CHECK(roster.packet(lan, 9, 0x66, true) == Verdict::Kill);
    CHECK(roster.packet(lan, 3, 0x66, true) == Verdict::Pass);
    CHECK(roster.packet(lan, 9, 0x3E9, false) == Verdict::Pass);

    roster.begin(lan, 3);
    CHECK(roster.add(lan, 3));
    CHECK(!roster.finish(lan));
    CHECK(!roster.unknown(lan, 9, true));
    roster.begin(lan, 2);
    CHECK(roster.add(lan, 3));
    CHECK(!roster.add(lan, 3));
    CHECK(!roster.finish(lan));
    roster.begin(lan, 2);
    CHECK(roster.add(lan, 3));
    CHECK(!roster.add(lan, -1));
    CHECK(!roster.finish(lan));
    roster.begin(lan, 33);
    CHECK(!roster.finish(lan));

    roster.begin(lan + 4, 1);
    CHECK(roster.add(lan + 4, 7));
    CHECK(roster.finish(lan + 4));
    CHECK(!roster.unknown(lan, 9, true));
    CHECK(roster.unknown(lan + 4, 9, true));
    return 0;
}
