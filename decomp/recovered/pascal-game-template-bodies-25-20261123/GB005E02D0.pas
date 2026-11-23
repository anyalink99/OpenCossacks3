unit GB005E02D0;
interface
type
TW005E02D0_0 = class;
TV005E02D0 = class;
TW005E02D0_2 = class;
TW005E02D0_0 = class(TObject)
  function dep_00896BAC(const P0: AnsiString; const P1: AnsiString): AnsiString;
  function dep_008959F8(const P0: AnsiString): Integer;
end;
TV005E02D0 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: AnsiString;
  F10: TW005E02D0_2;
  procedure sub_005E02D0(A: TW005E02D0_0; B: Integer);
end;
TW005E02D0_2 = class(TObject)
  procedure dep_005E0204(P0: Integer);
end;
implementation
function TW005E02D0_0.dep_00896BAC(const P0: AnsiString; const P1: AnsiString): AnsiString;
begin Result := ''; end;
function TW005E02D0_0.dep_008959F8(const P0: AnsiString): Integer;
begin Result := 0; end;
procedure TW005E02D0_2.dep_005E0204(P0: Integer);
begin end;
procedure TV005E02D0.sub_005E02D0(A: TW005E02D0_0; B: Integer);
begin
  if A = nil then Exit;
  FC := A.dep_00896BAC('Name', FC);
  F10.dep_005E0204(A.dep_008959F8('Schemes'));
end;
end.
