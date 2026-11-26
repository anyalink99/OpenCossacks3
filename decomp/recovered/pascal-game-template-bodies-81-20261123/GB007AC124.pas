unit GB007AC124;
interface
type
TVec3 = record X, Y, Z: Single; end;
TC = class(TObject)
  function dep_00890D28: TVec3;
end;
TX = class(TObject)
  Pad0: array[0..$44-5] of Byte;
  F44: TC;
  Pad1: array[0..$26C-$48-1] of Byte;
  F26C: Boolean;
  Pad2: array[0..$29C-$26D-1] of Byte;
  F29C: set of 0..15;
  Pad3: array[0..$2F4-$29E-1] of Byte;
  F2F4: TVec3;
  Pad4: array[0..$31F-$300-1] of Byte;
  F31F: Byte;
  procedure dep_007AB6BC;
  procedure dep_007AC1F4(B: Byte);
  procedure sub_007AC124(B: Boolean);
end;
implementation
function TC.dep_00890D28: TVec3; begin end;
procedure TX.dep_007AB6BC; begin end;
procedure TX.dep_007AC1F4(B: Byte); begin end;
procedure TX.sub_007AC124(B: Boolean);
var V: TVec3;
begin
  if B <> F26C then begin
    V := F44.dep_00890D28;
    F2F4 := V;
    F26C := B;
    if F26C then begin
      dep_007AB6BC;
      F29C := F29C - [8];
      dep_007AC1F4(F31F);
    end;
  end;
end;
end.
