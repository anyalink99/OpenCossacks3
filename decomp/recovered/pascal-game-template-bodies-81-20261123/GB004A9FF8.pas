unit GB004A9FF8;
{$G+}
interface
uses GC004A9FF8;
type
TVArr = array[0..0] of TVec3;
PVArr = ^TVArr;
TX = class(TObject)
  F4: Integer;
  F8: Integer;
  Pad0: array[0..$24-$C-1] of Byte;
  F24: PVArr;
  procedure sub_004A9FF8;
end;
function dep_004A3858(const A, B: TVec3): Boolean;
procedure dep_004A328C(var R: TVec3);
implementation
function dep_004A3858(const A, B: TVec3): Boolean; begin Result := False; end;
procedure dep_004A328C(var R: TVec3); begin end;
procedure TX.sub_004A9FF8;
var I: Integer;
begin
  for I := 0 to F8 - 1 do
    if not dep_004A3858(F24^[I], dep_008F4A98) then
      dep_004A328C(F24^[I])
    else
      F24^[I] := dep_008F4A68;
end;
end.
