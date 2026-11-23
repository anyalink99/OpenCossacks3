unit GB007A276C;
interface
type
TW007A276C_0 = class;
TV007A276C = class;
TW007A276C_0 = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3(var P0; P1: Integer); virtual;
  function dep_00846A44: AnsiString;
end;
TV007A276C = class(TObject)
  F4: Integer;
  F8: Integer;
  Pad0: array[0..7] of Byte;
  F14: AnsiString;
  procedure sub_007A276C(A: TW007A276C_0; B: Integer);
end;
implementation
procedure TW007A276C_0.V0;
begin end;
procedure TW007A276C_0.V1;
begin end;
procedure TW007A276C_0.V2;
begin end;
procedure TW007A276C_0.V3(var P0; P1: Integer);
begin end;
function TW007A276C_0.dep_00846A44: AnsiString;
begin Result := ''; end;
procedure TV007A276C.sub_007A276C(A: TW007A276C_0; B: Integer);
begin
  if A = nil then Exit;
  A.V3(F8, 8);
  F14 := A.dep_00846A44;
  A.V3(F4, 1);
end;
end.
