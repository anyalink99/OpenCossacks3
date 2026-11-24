unit GB005A61DCW1;
interface
type
TW005A61DC_0 = class;
TV005A61DC = class;
TW005A61DC_0 = class(TObject)
  Pad0: array[0..11] of Byte;
  F10: AnsiString;
  F14: AnsiString;
  F18: AnsiString;
  Pad1: array[0..3] of Byte;
  F20: Integer;
  F24: Integer;
  F28: Integer;
  F2C: Integer;
end;
TV005A61DC = class(TObject)
  Pad0: array[0..11] of Byte;
  F10: AnsiString;
  F14: AnsiString;
  F18: AnsiString;
  Pad1: array[0..3] of Byte;
  F20: Integer;
  F24: Integer;
  F28: Integer;
  F2C: Integer;
  procedure dep_005A62F0;
  procedure sub_005A61DC(A: TW005A61DC_0);
end;
TC005A5D94 = class(TW005A61DC_0) end;
implementation
procedure TV005A61DC.dep_005A62F0;
begin end;
procedure TV005A61DC.sub_005A61DC(A: TW005A61DC_0);
begin
  if not (A is TC005A5D94) then Exit;
with TW005A61DC_0(A) do begin
  Self.F10 := F10;
  Self.F14 := F14;
  Self.F18 := F18;
  Self.F28 := F28;
  Self.F2C := F2C;
  Self.F20 := F20;
  Self.F24 := F24;
end;
  dep_005A62F0;
end;
end.
