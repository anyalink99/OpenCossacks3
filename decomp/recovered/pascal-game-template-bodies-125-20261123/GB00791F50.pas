unit GB00791F50;
interface
type
TVec3 = record X, Y, Z: Single; end;
TM = class(TObject)
  Pad0: array[4..$F] of Byte;
  F10: Integer;
  Pad1: array[$14..$17] of Byte;
  F18: Integer;
  function dep_007C126C(R, C: Integer): Pointer;
  function dep_007C2238(X: Integer): Integer;
end;
TW = class(TObject)
  function dep_00716634(A: Integer; const V: TVec3; var P1: TVec3; var P2: Integer; var P3: TVec3): Boolean;
end;
TQ2 = class(TObject)
  Pad0: array[4..$33] of Byte;
  F34: TW;
end;
TQ = class(TObject)
  F4: TQ2;
end;
TBr = class(TObject)
  Pad0: array[4..$13] of Byte;
  F14: TM;
  Pad1: array[$18..$47] of Byte;
  F48: TVec3;
  Pad2: array[$54..$E3] of Byte;
  FE4: Integer;
  FE8: TVec3;
  FF4: Integer;
  FF8: TVec3;
  F104: Byte;
  Pad3: array[$105..$107] of Byte;
  F108: Integer;
  Pad4: array[$10C..$19F] of Byte;
  F1A0: Boolean;
  function dep_00791F04(B: Integer): Single;
  function dep_00791F28: Single;
  function dep_007B049C: TQ;
end;
TX = class(TObject)
  F4: TBr;
  F8, FC, F10: Integer;
  F14, F20: TVec3;
  F2C: Byte;
  F2D: Boolean;
  Pad0: array[$2E..$2F] of Byte;
  F30, F34: Single;
  F38: Integer;
  F3C, F48: TVec3;
  F54: Integer;
  F58: TVec3;
  F64: Boolean;
  Pad1: array[$65..$67] of Byte;
  F68: Single;
  F6C: array of array of Boolean;
  procedure sub_00791F50;
end;
function dep_004A3C30(const V: TVec3; A: Single): TVec3;
function dep_004A2144(X, Y, Z: Single): TVec3;
implementation
function TM.dep_007C126C(R, C: Integer): Pointer; begin Result := nil; end;
function TM.dep_007C2238(X: Integer): Integer; begin Result := 0; end;
function TW.dep_00716634(A: Integer; const V: TVec3; var P1: TVec3; var P2: Integer; var P3: TVec3): Boolean; begin Result := False; end;
function TBr.dep_00791F04(B: Integer): Single; begin Result := 0; end;
function TBr.dep_00791F28: Single; begin Result := 0; end;
function TBr.dep_007B049C: TQ; begin Result := nil; end;
function dep_004A3C30(const V: TVec3; A: Single): TVec3; begin end;
function dep_004A2144(X, Y, Z: Single): TVec3; begin end;
procedure TX.sub_00791F50;
var I, J: Integer;
begin
  F8 := F4.FE4;
  FC := F4.FF4;
  F10 := F4.F108;
  F14 := F4.FE8;
  F20 := F4.FF8;
  F2C := F4.F104;
  F2D := F4.F1A0;
  F30 := F4.dep_00791F04(0);
  F34 := F4.dep_00791F28;
  F38 := F4.F14.dep_007C2238(F8);
  F3C := dep_004A3C30(F20, -Pi / 2);
  F48 := F4.F48;
  if F2D and F4.dep_007B049C.F4.F34.dep_00716634(0, dep_004A2144(F14.X, F14.Y + 100, F14.Z), F14, F54, F58) then
  begin
    F64 := True;
    F68 := F58.Y;
  end
  else
  begin
    F64 := False;
    F54 := 0;
  end;
  with F4.F14 do
    SetLength(F6C, F18, F10);
  with F4.F14 do
    for I := 0 to F18 - 1 do
      for J := 0 to F10 - 1 do
        F6C[I][J] := dep_007C126C(I, J) <> nil;
end;
end.
