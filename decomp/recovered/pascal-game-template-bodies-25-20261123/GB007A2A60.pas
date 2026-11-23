unit GB007A2A60;
interface
type
TW007A2A60_0 = class;
TV007A2A60 = class;
TW007A2A60_0 = class(TObject)
  function dep_00846A44: AnsiString;
end;
TV007A2A60 = class(TObject)
  Pad0: array[0..19] of Byte;
  F18: AnsiString;
  procedure dep_007A276C(P0: TObject);
  procedure sub_007A2A60(A: TW007A2A60_0; B: Integer);
end;
implementation
function TW007A2A60_0.dep_00846A44: AnsiString;
begin Result := ''; end;
procedure TV007A2A60.dep_007A276C(P0: TObject);
begin end;
procedure TV007A2A60.sub_007A2A60(A: TW007A2A60_0; B: Integer);
begin
  if A = nil then Exit;
  dep_007A276C(A);
  F18 := A.dep_00846A44;
end;
end.
