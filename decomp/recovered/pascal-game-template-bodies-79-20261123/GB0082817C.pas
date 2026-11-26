unit GB0082817C;
interface
type
TVec4 = record X, Y, Z, W: Single; end;
TB = class(TObject)
  Pad0: array[0..$1C-$4-1] of Byte;
  F1C: Single;
  F20: Single;
  F24: Single;
end;
TIt = class(TObject)
  Pad0: array[0..$44-$4-1] of Byte;
  F44: TB;
  procedure dep_004CA664(var R: TVec4);
end;
TV0082817C = class(TObject)
  Pad0: array[0..$1D4-$4-1] of Byte;
  F1D4: Single;
  function dep_004C9D90: Integer;
  function dep_004C9D70(I: Integer): TIt;
  procedure dep_00822220(var A, B, C, D: Single);
  procedure sub_0082817C;
end;
implementation
procedure TIt.dep_004CA664(var R: TVec4); begin end;
function TV0082817C.dep_004C9D90: Integer; begin Result := 0; end;
function TV0082817C.dep_004C9D70(I: Integer): TIt; begin Result := nil; end;
procedure TV0082817C.dep_00822220(var A, B, C, D: Single); begin end;
procedure TV0082817C.sub_0082817C;
var A, B, C, D: Single; R: TVec4; I: Integer;
begin
  F1D4 := 0;
  dep_00822220(A, B, C, D);
  for I := dep_004C9D90 - 1 downto 0 do
    if (dep_004C9D70(I).F44.F1C >= A) and (dep_004C9D70(I).F44.F1C <= C)
      and (dep_004C9D70(I).F44.F24 >= B) and (dep_004C9D70(I).F44.F24 <= D) then
    begin
      dep_004C9D70(I).dep_004CA664(R);
      if R.Y > F1D4 then F1D4 := R.Y;
    end;
end;
end.
