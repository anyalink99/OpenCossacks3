# View refresh 0x8520A8 (source revision, no byte credit)

`GB008520A8.pas` is round 188's unit with the 32-byte record the routine copies into its view (F138) declared as the
initialized variable FrameRecord = (0, 0, 0.0, 0.0, 1.0) (identifier not evidenced, owner decision Q-DATA9-1); the
record type TG32 now spells its last 16 bytes as the two Doubles they hold (F10 = 0.0, F18 = 1.0) instead of a byte
pad. Eliminated dependency: the `dep_008FAB90` data stand-in. Behavior and source-edit tests: pending.
