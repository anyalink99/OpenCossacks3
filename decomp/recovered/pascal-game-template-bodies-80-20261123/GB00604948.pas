unit GB00604948;
//M TX.sub_00604948
interface
type
TVec4 = record X, Y, Z, W: Single; end;
PVec4 = ^TVec4;
TS = class(TObject)
  procedure dep_0042A020;
  function dep_0042955C: Boolean;
  procedure dep_004294D4(var Buf; Count: Integer);
  function dep_00429E04: Single;
end;
TX = class(TObject)
  Pad0: array[0..$C-$4-1] of Byte;
  FC: TVec4;
  F1C: TVec4;
  F2C: TVec4;
  F3C: Single;
  procedure sub_00604948(S: TS);
end;
var dep_008FC98C: PVec4;
function dep_004A21E8(X, Y, Z, W: Single): TVec4;
implementation
procedure TS.dep_0042A020; begin end;
function TS.dep_0042955C: Boolean; begin Result := False; end;
procedure TS.dep_004294D4(var Buf; Count: Integer); begin end;
function TS.dep_00429E04: Single; begin Result := 0; end;
function dep_004A21E8(X, Y, Z, W: Single): TVec4; begin end;
procedure TX.sub_00604948(S: TS);
begin
  S.dep_0042A020;
  if S.dep_0042955C then begin
    S.dep_004294D4(FC, 16);
    S.dep_004294D4(F2C, 16);
    S.dep_004294D4(F1C, 16);
    F3C := S.dep_00429E04;
  end else begin
    FC := dep_008FC98C^;
    F2C := dep_008FC98C^;
    F1C := dep_004A21E8(1, 1, 1, 1);
    F3C := 0;
  end;
end;
end.
