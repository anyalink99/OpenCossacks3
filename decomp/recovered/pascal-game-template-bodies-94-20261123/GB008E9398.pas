unit GB008E9398;
interface
type
TB = class(TObject)
  function dep_00453FA0: Integer;
  procedure dep_00454188(V: Integer);
end;
TX = class(TObject)
  Pad: array[0..$2F8-5] of Byte;
  F2F8: TB;
  procedure sub_008E9398(A: Single);
end;
implementation
function TB.dep_00453FA0: Integer; begin Result := 0; end;
procedure TB.dep_00454188(V: Integer); begin end;
procedure TX.sub_008E9398(A: Single);
begin
  F2F8.dep_00454188(Round(F2F8.dep_00453FA0 * A));
end;
end.
