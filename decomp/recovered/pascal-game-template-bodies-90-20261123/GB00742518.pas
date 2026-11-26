unit GB00742518;
interface
type
TPair = packed record A, B: Integer; end;
TVec3 = record X, Y, Z: Integer; end;
TF = class(TObject)
  Pad0: array[0..$16D-5] of Byte;
  F16D: TPair;
  function dep_00716420(A, B: Integer): TVec3;
end;
TX = class(TObject)
  F4: TF;
  Pad1: array[0..$C-9] of Byte;
  FC, F10, F14, F18: Integer;
  F1C: TVec3;
  F28: TVec3;
  Pad2: array[0..$119-$34-1] of Byte;
  F119: Boolean;
  F11A: Boolean;
  F11B: Boolean;
  function dep_007415A0(K: Byte): Boolean;
  procedure dep_00742890(K: Byte);
  procedure dep_00740770(K: Byte);
  procedure dep_007425E0;
  procedure dep_007413D4(K: Byte);
  procedure dep_007413E8;
  procedure sub_00742518(P: Boolean);
end;
implementation
function TF.dep_00716420(A, B: Integer): TVec3; begin end;
function TX.dep_007415A0(K: Byte): Boolean; begin Result := False; end;
procedure TX.dep_00742890(K: Byte); begin end;
procedure TX.dep_00740770(K: Byte); begin end;
procedure TX.dep_007425E0; begin end;
procedure TX.dep_007413D4(K: Byte); begin end;
procedure TX.dep_007413E8; begin end;
procedure TX.sub_00742518(P: Boolean);
var V: TVec3;
begin
  if dep_007415A0(3) then Exit;
  dep_00742890(1);
  if not P then Exit;
  dep_00740770(0);
  dep_007425E0;
  F119 := P;
  dep_007413D4(1);
  dep_007413E8;
  with F4.F16D do begin
    FC := A;
    F10 := B;
    F14 := A;
    F18 := B;
    if F11B then Exit;
    V := F4.dep_00716420(A, B);
    F1C := V;
    V := F4.dep_00716420(A, B);
    F28 := V;
  end;
end;
end.
