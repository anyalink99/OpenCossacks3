unit GB005DCA04;
interface
type
TW005DCA04_0 = class;
TV005DCA04 = class;
TW005DCA04_0 = class(TObject)
  function dep_00896BAC(const P0: AnsiString; P1: Integer): AnsiString;
end;
TV005DCA04 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: AnsiString;
  F10: AnsiString;
  procedure sub_005DCA04(A: TW005DCA04_0; B: Integer);
end;
implementation
function TW005DCA04_0.dep_00896BAC(const P0: AnsiString; P1: Integer): AnsiString;
begin Result := ''; end;
procedure TV005DCA04.sub_005DCA04(A: TW005DCA04_0; B: Integer);
begin
  if A = nil then Exit;
  FC := A.dep_00896BAC('name', 0);
  F10 := A.dep_00896BAC('filename', 0);
end;
end.
