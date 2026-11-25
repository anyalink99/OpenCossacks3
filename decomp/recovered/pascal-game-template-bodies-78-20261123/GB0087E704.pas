unit GB0087E704;
interface
type
TVec4 = record X, Y, Z, W: Single; end;
TPt = record V: TVec4; F10: Integer; end;
TPtArr = array[0..0] of TPt;
PPtArr = ^TPtArr;
TEv = procedure(Sender: TObject; I: Integer; var X, Y, Z: Single) of object;
T14 = class(TObject)
  Pad0: array[0..23] of Byte;
  F1C: Single;
  F20: Single;
  F24: Single;
end;
TM = class(TObject)
  function dep_004CA4D8(const V: TVec4): TVec4;
end;
T18 = class(TObject)
  function dep_004CA428: TVec4;
end;
TE = class(TObject)
  Pad0: array[0..15] of Byte;
  F14: T14;
  F18: T18;
  Pad1: array[0..35] of Byte;
  F40: TEv;
  function dep_004CC5C8: TM;
end;
TX = class(TObject)
  Pad0: array[0..47] of Byte;
  F34: PPtArr;
  Pad1: array[0..3] of Byte;
  F3C: Integer;
  F40: Integer;
  procedure dep_0087E8BC(E: TE; A, B, C, D, F: Integer);
  procedure sub_0087E704(E: TE);
end;
procedure dep_004A225C(var V: TVec4; X, Y, Z, W: Single);
function dep_004A3224(const V: TVec4): Single;
procedure dep_004A3418(var V: TVec4);
function dep_004A67B8(V: Single): Single;
function dep_004A6838(A, B: Single): Single;
procedure dep_004A3AC4(var V: TVec4; const Axis: TVec4; Angle: Single);
implementation
function TM.dep_004CA4D8(const V: TVec4): TVec4; begin end;
function T18.dep_004CA428: TVec4; begin end;
function TE.dep_004CC5C8: TM; begin Result := nil; end;
procedure TX.dep_0087E8BC(E: TE; A, B, C, D, F: Integer); begin end;
procedure dep_004A225C(var V: TVec4; X, Y, Z, W: Single); begin end;
function dep_004A3224(const V: TVec4): Single; begin Result := 0; end;
procedure dep_004A3418(var V: TVec4); begin end;
function dep_004A67B8(V: Single): Single; begin Result := 0; end;
function dep_004A6838(A, B: Single): Single; begin Result := 0; end;
procedure dep_004A3AC4(var V: TVec4; const Axis: TVec4; Angle: Single); begin end;
procedure TX.sub_0087E704(E: TE);
var S, A, B, L: Single; P, Q, D: TVec4; I: Integer;
begin
  for I := 0 to F3C - 1 do
    dep_004A225C(F34^[I].V, 0, 0, 0, 0);
  dep_0087E8BC(E, 0, F3C - 1, 0, 0, 0);
  dep_0087E8BC(E, 0, F3C - 1, 0, 0, 1);
  if (E.F18 <> nil) and (E.dep_004CC5C8 <> nil) then
    D := E.dep_004CC5C8.dep_004CA4D8(E.F18.dep_004CA428)
  else
    dep_004A225C(D, E.F14.F1C, E.F14.F20, E.F14.F24, 0);
  L := dep_004A3224(D);
  dep_004A3418(D);
  A := dep_004A67B8(D.Z);
  B := dep_004A6838(D.X, D.Y);
  I := 0;
  while I < F3C do begin
    S := I / F3C * L;
    P := F34^[I].V;
    P.Z := S;
    if Assigned(E.F40) then E.F40(E, I, P.X, P.Y, P.Z);
    dep_004A225C(Q, 1, 0, 0, 0);
    dep_004A3AC4(P, Q, A);
    dep_004A225C(Q, 0, 0, 1, 0);
    dep_004A3AC4(P, Q, B);
    F34^[I].V := P;
    Inc(I);
  end;
  F40 := F3C;
end;
end.
