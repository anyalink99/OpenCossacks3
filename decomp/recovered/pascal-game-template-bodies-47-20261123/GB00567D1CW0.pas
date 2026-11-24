unit GB00567D1CW0;
interface
type
TW00567D1C_0 = class;
TV00567D1C = class;
TW00567D1C_2 = class;
TW00567D1C_0 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Integer;
  F10: AnsiString;
  F14: Byte;
  Pad1: array[0..2] of Byte;
  F18: AnsiString;
  F1C: Integer;
  function dep_00567B8C: AnsiString;
end;
TV00567D1C = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: TW00567D1C_2;
  F10: AnsiString;
  F14: Byte;
  Pad1: array[0..2] of Byte;
  F18: AnsiString;
  F1C: Integer;
  procedure dep_00567BA8(const P0: AnsiString);
  procedure sub_00567D1C(A: TW00567D1C_0; B: Integer);
end;
TW00567D1C_2 = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2(P0: Integer); virtual;
end;
TC0056767C = class(TW00567D1C_0) end;
implementation
function TW00567D1C_0.dep_00567B8C: AnsiString;
begin Result := ''; end;
procedure TV00567D1C.dep_00567BA8(const P0: AnsiString);
begin end;
procedure TW00567D1C_2.V0;
begin end;
procedure TW00567D1C_2.V1;
begin end;
procedure TW00567D1C_2.V2(P0: Integer);
begin end;
procedure TV00567D1C.sub_00567D1C(A: TW00567D1C_0; B: Integer);
begin
  if not (A is TC0056767C) then Exit;
with TW00567D1C_0(A) do begin
  dep_00567BA8(dep_00567B8C);
  Self.F10 := F10;
  Self.F18 := F18;
  Self.F1C := F1C;
  Self.FC.V2(FC);
  Self.F14 := F14;
end;
end;
end.
