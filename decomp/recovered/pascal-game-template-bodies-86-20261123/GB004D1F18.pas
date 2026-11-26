unit GB004D1F18;
interface
type
TVec4 = record X, Y, Z, W: Single; end;
PVec4 = ^TVec4;
TX = class(TObject)
  Pad0: array[0..$F0-5] of Byte;
  FF0: TVec4;
  Pad1: array[0..$13C-$100-1] of Byte;
  F13C: Pointer;
  function dep_004D1ED8(P: Pointer): TVec4;
  function sub_004D1F18(P1: Pointer; const P2: TVec4; A1: Integer; A2: PVec4): Integer;
end;
procedure dep_004A229C(var R: TVec4; const V: TVec4);
function dep_004A74DC(const A, B: TVec4; const P: TVec4; A1: Integer; A2: PVec4): Integer;
implementation
function TX.dep_004D1ED8(P: Pointer): TVec4; begin end;
procedure dep_004A229C(var R: TVec4; const V: TVec4); begin end;
function dep_004A74DC(const A, B: TVec4; const P: TVec4; A1: Integer; A2: PVec4): Integer; begin Result := 0; end;
function TX.sub_004D1F18(P1: Pointer; const P2: TVec4; A1: Integer; A2: PVec4): Integer;
var T2, T1: TVec4;
begin
  if F13C <> nil then begin
    T1 := dep_004D1ED8(P1);
    dep_004A229C(T2, T1);
    Result := dep_004A74DC(FF0, T2, P2, A1, A2);
    A2.W := 1;
  end else
    Result := 0;
end;
end.
