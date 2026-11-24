unit GB00613E2C;
interface
type
TW00613E2C_0 = class;
TV00613E2C = class;
TW00613E2C_0 = class(TObject)
  function dep_0040BE30(const P0: AnsiString): Boolean;
end;
TV00613E2C = class(TObject)
  Pad0: array[0..11] of Byte;
  F10: AnsiString;
  F14: AnsiString;
  procedure sub_00613E2C(A: TW00613E2C_0; B: AnsiString);
end;
implementation
function TW00613E2C_0.dep_0040BE30(const P0: AnsiString): Boolean;
begin Result := False; end;
procedure TV00613E2C.sub_00613E2C(A: TW00613E2C_0; B: AnsiString);
begin
  if A.dep_0040BE30('PlayerRace') then begin
F10 := B;
end else begin
if not A.dep_0040BE30('PlayerName') then Exit;
F14 := B;
end;
end;
end.
