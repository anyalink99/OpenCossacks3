# GB00537844 routine declarations (source revision, no byte credit)

`GB00537844.pas` holds round 190's routine 0x537844 as `TDSManager.ParseRoutine` with the classes of the accepted
round 345 (`GB00534F30_CODEB`: TDSManager with its compiler 38 and tokenizer 3C, TDSPasTokenizer's current and last
token 24/28, TDSToken's text 08, TDSPasToken's type 20, TDSList (TPersistentObjectList count 0C), TDSVariableInfo,
TDSFunction.AddParam as virtual slot 11) instead of the round's field views (`Pad0` arrays), and the parameter list's
empty end-token set as the set literal `[]` (the routine's literal pool 0x537BAC, an 8-byte set) instead of the
`dep_00537BAC` variable. The body's statements are the round's. Eliminated dependencies: the field views T24/T28/T3C/
TC00517114/TItem/TX and the data stand-in `dep_00537BAC`. Remaining boundaries (owner decision V1): the tokenizer's
0x517DB4/0x519134, the compiler's 0x52F550/0x5303D8/0x530440, the unit's 0x519484/0x51A1E0, the statement compiler
0x535B90 and the list's 0x5172C4/0x89DF30/0x89E1B4. Behavior and source-edit tests: pending.
