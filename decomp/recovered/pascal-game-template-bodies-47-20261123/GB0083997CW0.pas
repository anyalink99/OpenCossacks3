unit GB0083997CW0;
interface
type
TV0083997C = class;
TW0083997C_1 = class;
TV0083997C = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: AnsiString;
  F10: AnsiString;
  F14: AnsiString;
  F18: Integer;
  F1C: AnsiString;
  F20: Integer;
  F24: Byte;
  F25: Byte;
  F26: Byte;
  procedure dep_00839454(P0: TObject);
  procedure sub_0083997C(A: TW0083997C_1);
end;
TW0083997C_1 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: AnsiString;
  F10: AnsiString;
  F14: AnsiString;
  F18: Integer;
  F1C: AnsiString;
  F20: Integer;
  F24: Byte;
  F25: Byte;
  F26: Byte;
end;
TC00836C14 = class(TW0083997C_1) end;
implementation
procedure TV0083997C.dep_00839454(P0: TObject);
begin end;
procedure TV0083997C.sub_0083997C(A: TW0083997C_1);
begin
  dep_00839454(A);
  if A = nil then Exit;
  if not (A is TC00836C14) then Exit;
with TW0083997C_1(A) do begin
  Self.FC := FC;
  Self.F10 := F10;
  Self.F14 := F14;
  Self.F18 := F18;
  Self.F1C := F1C;
  Self.F20 := F20;
  Self.F24 := F24;
  Self.F25 := F25;
  Self.F26 := F26;
end;
end;
end.
