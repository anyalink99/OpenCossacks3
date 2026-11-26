unit GB00515E98;
interface
type
TVec4 = record X, Y, Z, W: Single; end;
PVec4 = ^TVec4;
T4C = class(TObject)
  Pad0: array[0..$1C-$4-1] of Byte;
  F1C: TVec4;
end;
TFC = class(TObject)
  Pad0: array[0..$4C-$4-1] of Byte;
  F4C: T4C;
  function dep_004CA428: TVec4;
  function dep_004CA4B4: TVec4;
  function dep_004CA490: TVec4;
end;
TC004C8384 = class(TFC)
  Pad1: array[0..$B4-$50-1] of Byte;
  FB4: Pointer;
  function dep_004CD2F4: TVec4;
end;
TX = class(TObject)
  Pad0: array[0..$C-$4-1] of Byte;
  FC: TFC;
  F10: TVec4;
  procedure sub_00515E98(var A, B: TVec4; C: PVec4; var D: TVec4);
end;
var dep_008FBD00: PVec4;
var dep_008FBD74: PVec4;
var dep_008FC1B8: PVec4;
var dep_008FC98C: PVec4;
var dep_008FC030: PVec4;
function dep_004A2A94(var A, B: TVec4): TVec4;
function dep_004A3224(const A: TVec4): Single;
procedure dep_004A3418(var V: TVec4);
implementation
function TFC.dep_004CA428: TVec4; begin end;
function TFC.dep_004CA4B4: TVec4; begin end;
function TFC.dep_004CA490: TVec4; begin end;
function TC004C8384.dep_004CD2F4: TVec4; begin end;
function dep_004A2A94(var A, B: TVec4): TVec4; begin end;
function dep_004A3224(const A: TVec4): Single; begin end;
procedure dep_004A3418(var V: TVec4); begin end;
procedure TX.sub_00515E98(var A, B: TVec4; C: PVec4; var D: TVec4);
var
  L: TVec4;
  O: TFC;
begin
  C := C;
  if FC <> nil then
  begin
    A := FC.dep_004CA428;
    B := dep_008FBD00^;
    F10 := A;
    O := FC;
    if (O is TC004C8384) and (TC004C8384(O).FB4 <> nil) then
    begin
      C^ := TC004C8384(O).dep_004CD2F4;
      L := dep_004A2A94(TVec4(Pointer(C)^), FC.F4C.F1C);
      if dep_004A3224(L) < 1E-5 then
      begin
        L := dep_004A2A94(dep_008FBD74^, FC.F4C.F1C);
        if dep_004A3224(L) < 1E-5 then
          L := dep_004A2A94(dep_008FC1B8^, FC.F4C.F1C);
      end;
      D := dep_004A2A94(L, C^);
      dep_004A3418(D);
    end
    else
    begin
      C^ := O.dep_004CA4B4;
      D := FC.dep_004CA490;
    end;
  end
  else
  begin
    A := dep_008FC98C^;
    B := dep_008FBD00^;
    C^ := dep_008FBD74^;
    D := dep_008FC030^;
  end;
end;
end.
