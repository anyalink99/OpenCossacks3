unit GB00885AE4;
interface
type
TVec3 = record X, Y, Z: Single; end;
TVec4 = record case Integer of 0: (X, Y, Z, W: Single); 1: (V3: TVec3); end;
PVec4 = ^TVec4;
PVec3 = ^TVec3;
TElem = record
  P: TVec4;
  V: TVec4;
  F20: Integer;
  F24: Single;
  F28: Single;
end;
PElem = ^TElem;
TElemArr = array[0..0] of TElem;
PElemArr = ^TElemArr;
TOb = class(TObject)
  function dep_004CA428: TVec4;
end;
TX = class(TObject)
  Pad0: array[0..47] of Byte;
  F34: PElemArr;
  Pad1: array[0..11] of Byte;
  F44: Integer;
  F48: Integer;
  Pad2: array[0..3] of Byte;
  F50: Integer;
  Pad3: array[0..15] of Byte;
  F64: Integer;
  Pad4: array[0..11] of Byte;
  F74: Single;
  procedure sub_00885AE4(O: TOb; const A: TVec3; Lo, Hi, Scale: Single; const B: TVec3; N: Integer);
end;
var dep_008FC98C: PVec4;
function dep_004A6934(V: Single): Single;
function dep_004A27D0(const A, B: TVec3; X, Y: Single): TVec3;
procedure dep_004A35F4(var V: TVec4; S: Single);
function dep_004A21E8(X, Y, Z, W: Single): TVec4;
function dep_004A238C(const A, B: TVec4): TVec4;
implementation
function TOb.dep_004CA428: TVec4; begin end;
function dep_004A6934(V: Single): Single; begin Result := 0; end;
function dep_004A27D0(const A, B: TVec3; X, Y: Single): TVec3; begin end;
procedure dep_004A35F4(var V: TVec4; S: Single); begin end;
function dep_004A21E8(X, Y, Z, W: Single): TVec4; begin end;
function dep_004A238C(const A, B: TVec4): TVec4; begin end;
procedure TX.sub_00885AE4(O: TOb; const A: TVec3; Lo, Hi, Scale: Single; const B: TVec3; N: Integer);
var X, Y, K: Single; V, P: TVec4; Cnt: Integer; E: PElem;
begin
  if N < 0 then Cnt := MaxInt else Cnt := N;
  if O <> nil then
    P := O.dep_004CA428
  else
    P := dep_008FC98C^;
  while (F64 < F44) and (Cnt > 0) do begin
    X := Random - 0.5;
    Y := Random - 0.5;
    K := dep_004A6934(Sqr(X) + Sqr(Y));
    PVec3(@V)^ := dep_004A27D0(A, B, X * K, Y * K);
    V.W := 1;
    dep_004A35F4(V, Random * (Hi - Lo) + Lo);
    E := @F34^[F64];
    E.P := dep_004A238C(P, dep_004A21E8((Random * 2 - 1) * F74, (Random * 2 - 1) * F74, (Random * 2 - 1) * F74, 0));
    E.V := V;
    E.F24 := (Random * 0.5 + 0.5) * F48 * Scale;
    E.F28 := E.F24;
    E.F20 := F50;
    Inc(F64);
    Dec(Cnt);
  end;
end;
end.
