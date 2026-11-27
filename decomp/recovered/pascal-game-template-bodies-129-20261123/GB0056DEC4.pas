unit GB0056DEC4;
interface
type
TVec3 = array[0..2] of Single;
TVec4 = array[0..3] of Single;
PVec4 = ^TVec4;
PSingle = ^Single;
TFIsEn = function(B: Pointer): Boolean; stdcall;
TFSet = procedure(B: Pointer; const A, C: TVec3); stdcall;
TFSet2 = procedure(B: Pointer; I: Integer); stdcall;
TOP = class(TObject)
  function dep_004CA428: TVec4;
end;
TP = class(TObject)
  Pad0: array[0..$1C-5] of Byte;
  F1C: Pointer;
  function dep_004CC5C8: TOP;
end;
TV0056DEC4 = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: TOP;
  Pad1: array[0..$78-$10-1] of Byte;
  F78: Single;
  F7C: Single;
  procedure dep_00515C48(P: TP);
  procedure sub_0056DEC4(P: TP);
end;
var dep_008FBD34: ^Integer;
var dep_008FBE20: ^Integer;
var dep_008FBA04: ^Integer;
var dep_008FC430: PSingle;
var dep_008FBD00: PVec4;
var dep_008FC98C: PVec4;
function dep_004A257C(const V1, V2: TVec4): TVec4;
function dep_004A3224(const V: TVec4): Single;
procedure dep_004A35F4(var V: TVec4; S: Single);
function dep_0056D890(const V: TVec4): TVec3;
procedure dep_00516D1C(P: TP; const V: TVec4; var I: Integer);
implementation
function TOP.dep_004CA428: TVec4; begin end;
function TP.dep_004CC5C8: TOP; begin Result := nil; end;
procedure TV0056DEC4.dep_00515C48(P: TP); begin end;
function dep_004A257C(const V1, V2: TVec4): TVec4; begin end;
function dep_004A3224(const V: TVec4): Single; begin Result := 0; end;
procedure dep_004A35F4(var V: TVec4; S: Single); begin end;
function dep_0056D890(const V: TVec4): TVec3; begin end;
procedure dep_00516D1C(P: TP; const V: TVec4; var I: Integer); begin end;
procedure TV0056DEC4.sub_0056DEC4(P: TP);
var Len: Single; I: Integer; Pos, Q, Dir: TVec4; R1, R2: TVec3;
begin
  if TFIsEn(dep_008FBD34^ + 0)(P.F1C) then
  begin
    if P.dep_004CC5C8 <> nil then
    begin
      Dir := dep_004A257C(P.dep_004CC5C8.dep_004CA428, FC.dep_004CA428);
      Dir[1] := Dir[1] * F7C;
      Len := dep_004A3224(Dir);
      if Len > dep_008FC430^ then
      begin
        dep_004A35F4(Dir, 1 / Len);
        Pos[0] := FC.dep_004CA428[0] + Dir[0] * Len * F78;
        Pos[1] := FC.dep_004CA428[1] + Dir[1] * Len * F78;
        Pos[2] := FC.dep_004CA428[2] + Dir[2] * Len * F78;
      end
      else
        Pos := P.dep_004CC5C8.dep_004CA428;
      Q := dep_008FBD00^;
    end
    else
    begin
      Pos := dep_008FC98C^;
      Q := dep_008FBD00^;
    end;
    R1 := dep_0056D890(Pos);
    R2 := dep_0056D890(Q);
    dep_00516D1C(P, FC.dep_004CA428, I);
    TFSet(dep_008FBE20^ + 0)(P.F1C, R1, R2);
    TFSet2(dep_008FBA04^ + 0)(P.F1C, I);
  end
  else
    dep_00515C48(P);
end;
end.
