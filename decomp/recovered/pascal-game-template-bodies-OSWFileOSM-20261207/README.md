# OSWFileOSM: TOSWOSMVectorFile.SaveToStream (source revision, no byte credit)

Round 357's routine 0x553F4C in its real unit OSWFileOSM (IDR unit name) with the frame record name as the unit's
typed constant `FrameName: array[0..15] of Char = 'FRAME 000.......'` (native DATA object 0x8F6214) instead of the
dep_008F6214 stand-in of the round (initialized-globals rule: a dep_ stand-in never names an object). Declarations and
body otherwise unchanged. Behavior and source-edit tests: pending.
