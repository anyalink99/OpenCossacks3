unit GB00884538;
{$G+}
interface
uses GC00884538;
type
TX = class(TObject)
  F4: TVec4;
  F14, F18, F1C, F20, F24, F28, F2C: Single;
  procedure sub_00884538;
end;
implementation
procedure TX.sub_00884538;
begin
  F4 := dep_008F4B04;
  F14 := 0; F18 := 0; F1C := 0; F20 := 0; F24 := 0; F28 := 0; F2C := 0;
end;
end.
