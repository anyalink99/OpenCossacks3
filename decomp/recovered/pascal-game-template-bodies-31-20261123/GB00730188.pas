unit GB00730188;
interface
type
TW00730188_0 = class;
TV00730188 = class;
TW00730188_0 = class(TObject)
  function dep_00896BAC(const P0: AnsiString; P1: Integer): AnsiString;
  function dep_00896B1C(const P0: AnsiString; P1: Single): Single;
end;
TV00730188 = class(TObject)
  F4: AnsiString;
  Pad0: array[0..3] of Byte;
  FC: Single;
  procedure sub_00730188(A: TW00730188_0; B: Integer);
end;
implementation
function TW00730188_0.dep_00896BAC(const P0: AnsiString; P1: Integer): AnsiString;
begin Result := ''; end;
function TW00730188_0.dep_00896B1C(const P0: AnsiString; P1: Single): Single;
begin Result := 0; end;
procedure TV00730188.sub_00730188(A: TW00730188_0; B: Integer);
begin
  if A = nil then Exit;
  F4 := A.dep_00896BAC('LocalItemName', 0);
  FC := A.dep_00896B1C('Frequency', 0.0);
end;
end.
