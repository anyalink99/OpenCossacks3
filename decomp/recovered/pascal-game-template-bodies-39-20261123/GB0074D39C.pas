unit GB0074D39C;
interface
type
TV0074D39C = class;
TW0074D39C_1 = class;
TW0074D39C_2 = class;
TV0074D39C = class(TObject)
  Pad0: array[0..123] of Byte;
  F80: AnsiString;
  function dep_0075380C: TW0074D39C_1;
  function dep_0074D364: Integer;
  procedure sub_0074D39C(const A: AnsiString);
end;
TW0074D39C_1 = class(TObject)
  Pad0: array[0..59] of Byte;
  F40: TW0074D39C_2;
end;
TW0074D39C_2 = class(TObject)
  procedure dep_00836364(P0: Integer);
end;
implementation
function TV0074D39C.dep_0075380C: TW0074D39C_1;
begin Result := nil; end;
function TV0074D39C.dep_0074D364: Integer;
begin Result := 0; end;
procedure TW0074D39C_2.dep_00836364(P0: Integer);
begin end;
procedure TV0074D39C.sub_0074D39C(const A: AnsiString);
begin
  F80 := A;
  if Pointer(dep_0075380C) = nil then Exit;
  dep_0075380C.F40.dep_00836364(dep_0074D364);
end;
end.
