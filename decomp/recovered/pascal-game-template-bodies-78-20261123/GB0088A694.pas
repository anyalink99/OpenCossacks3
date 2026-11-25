unit GB0088A694;
interface
type
TVec3 = record X, Y, Z: Single; end;
TVec4 = record X, Y, Z, W: Single; end;
TOb = class(TObject)
  Pad0: array[0..$14-$4-1] of Byte;
  F14: TVec3;
  F20: TVec3;
  Pad1: array[0..$30-$2C-1] of Byte;
  F30: Single;
  F34: Single;
end;
T10 = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3; virtual;
  procedure V4; virtual;
  procedure V5; virtual;
  procedure V6; virtual;
  procedure V7; virtual;
  procedure V8; virtual;
  procedure V9; virtual;
  procedure V10; virtual;
  procedure V11; virtual;
  procedure V12; virtual;
  procedure V13; virtual;
  procedure V14; virtual;
  procedure V15; virtual;
  procedure V16; virtual;
  procedure V17; virtual;
  procedure V18; virtual;
  function V19: TOb; virtual;
end;
T18 = class(TObject)
  Pad0: array[0..$1C-$4-1] of Byte;
  F1C: TVec3;
end;
TP = class(TObject)
  function dep_004CA538(const V: TVec3): TVec3;
  function dep_004CA3B8: TVec4;
  function dep_004CA360: TVec4;
end;
{$A1}
TX = class(TObject)
  Pad0: array[0..$10-$4-1] of Byte;
  F10: T10;
  Pad1: array[0..$18-$14-1] of Byte;
  F18: T18;
  Pad2: array[0..$20-$1C-1] of Byte;
  F20: Integer;
  F24: Single;
  F28: Single;
  Pad3: array[0..$30-$2C-1] of Byte;
  F30: Byte;
  Pad4: Byte;
  F32: Byte;
  function dep_0088A394: TVec3;
  function dep_004CC5C8: TP;
  procedure sub_0088A694(N: Integer; S1, S2: Single; C, D: Single);
end;
{$A8}
function dep_004A6970(X, Y: Single): Single;
function dep_004A27D0(const A, B: TVec3; X, Y: Single): TVec3;
procedure dep_004A35D4(var V: TVec3; S: Single);
procedure dep_004A2414(var V: TVec3; const B: TVec3);
procedure dep_00888BDC(B: Byte; var R: TVec3; var C: Single; D: Integer);
procedure dep_004A2370(const A, B: TVec3; var R: TVec3);
procedure dep_004A21A0(var V: TVec3; const S: TVec4);
function dep_004A2A60(const A, B: TVec3): TVec3;
implementation
procedure T10.V0; begin end;
procedure T10.V1; begin end;
procedure T10.V2; begin end;
procedure T10.V3; begin end;
procedure T10.V4; begin end;
procedure T10.V5; begin end;
procedure T10.V6; begin end;
procedure T10.V7; begin end;
procedure T10.V8; begin end;
procedure T10.V9; begin end;
procedure T10.V10; begin end;
procedure T10.V11; begin end;
procedure T10.V12; begin end;
procedure T10.V13; begin end;
procedure T10.V14; begin end;
procedure T10.V15; begin end;
procedure T10.V16; begin end;
procedure T10.V17; begin end;
procedure T10.V18; begin end;
function T10.V19: TOb; begin end;
function TP.dep_004CA538(const V: TVec3): TVec3; begin end;
function TP.dep_004CA3B8: TVec4; begin end;
function TP.dep_004CA360: TVec4; begin end;
procedure dep_004A21A0(var V: TVec3; const S: TVec4); begin end;
function dep_004A2A60(const A, B: TVec3): TVec3; begin end;
function TX.dep_0088A394: TVec3; begin end;
function TX.dep_004CC5C8: TP; begin end;
function dep_004A6970(X, Y: Single): Single; begin end;
function dep_004A27D0(const A, B: TVec3; X, Y: Single): TVec3; begin end;
procedure dep_004A35D4(var V: TVec3; S: Single); begin end;
procedure dep_004A2414(var V: TVec3; const B: TVec3); begin end;
procedure dep_00888BDC(B: Byte; var R: TVec3; var C: Single; D: Integer); begin end;
procedure dep_004A2370(const A, B: TVec3; var R: TVec3); begin end;
procedure TX.sub_0088A694(N: Integer; S1, S2: Single; C, D: Single);
var
  X, Y, L: Single;
  W, V0, V1, A, B: TVec3;
  O: TOb;
begin
  if (F10 = nil) and (N <= 0) then
    Exit;
  V0 := dep_0088A394;
  dep_004A21A0(B, dep_004CC5C8.dep_004CA3B8);
  dep_004A21A0(A, dep_004CC5C8.dep_004CA360);
  B := dep_004A2A60(A, B);
  while N > 0 do
  begin
    X := Random - 0.5;
    Y := Random - 0.5;
    L := dep_004A6970(X, Y);
    V1 := dep_004A27D0(A, B, X * L, Y * L);
    dep_004A35D4(V1, Random * (D - C) + C);
    dep_004A2414(V1, F18.F1C);
    O := F10.V19;
    dep_00888BDC(F32, W, F28, F20);
    dep_004A2370(V0, W, O.F14);
    dep_00888BDC(F32, W, F24, 0);
    dep_004A2370(V1, W, O.F20);
    if F30 = 1 then
      O.F20 := dep_004CC5C8.dep_004CA538(O.F20);
    O.F30 := S2;
    O.F34 := S1;
    Dec(N);
  end;
end;
end.
