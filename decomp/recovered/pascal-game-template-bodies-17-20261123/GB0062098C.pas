unit GB0062098C;
interface
type
TW0062098C_0 = class;
TV0062098C = class;
TW0062098C_0 = class(TObject)
  function dep_0040BE30(const P0: AnsiString): Boolean;
end;
TV0062098C = class(TObject)
  Pad0: array[0..35] of Byte;
  F28: Integer;
  F2C: Integer;
  F30: Integer;
  procedure sub_0062098C(A: TW0062098C_0; B: Integer; S0: Integer; S1: Integer; S2: Integer);
end;
procedure dep_004A328C(var P0);
implementation
function TW0062098C_0.dep_0040BE30(const P0: AnsiString): Boolean;
begin Result := False; end;
procedure dep_004A328C(var P0);
begin end;
procedure TV0062098C.sub_0062098C(A: TW0062098C_0; B: Integer; S0: Integer; S1: Integer; S2: Integer);
begin
  if not A.dep_0040BE30('Direction') then Exit;
  F28 := S0;
  F2C := S1;
  F30 := S2;
  dep_004A328C(F28);
end;
end.
