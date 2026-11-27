unit GC00764144;
interface
type
TLockProc = procedure(First, Count: Integer); stdcall;
TUnlockProc = procedure; stdcall;
var
  dep_00901B84: Boolean;
  dep_009029A0: TLockProc;
  dep_009029A4: TUnlockProc;
implementation
end.
