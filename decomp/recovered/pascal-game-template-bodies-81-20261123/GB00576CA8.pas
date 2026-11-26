unit GB00576CA8;
{$G+}
interface
uses GC00576CA8;
type
TMat = array[0..15] of Single;
TX = class(TObject)
  Pad0: array[0..$24-5] of Byte;
  F24: TVec4;
  F34: TVec4;
  F44: TMat;
  F84: Boolean;
  procedure sub_00576CA8;
end;
function dep_004A389C(const A, B: TVec4): Boolean;
function dep_004A3E30(const A, B: TVec4): TMat;
implementation
function dep_004A389C(const A, B: TVec4): Boolean; begin Result := False; end;
function dep_004A3E30(const A, B: TVec4): TMat; begin end;
procedure TX.sub_00576CA8;
begin
  if dep_004A389C(F34, dep_008F4B04) and dep_004A389C(F24, dep_008F4AE4) then
    F84 := True
  else begin
    F84 := False;
    F44 := dep_004A3E30(F24, F34);
  end;
end;
end.
