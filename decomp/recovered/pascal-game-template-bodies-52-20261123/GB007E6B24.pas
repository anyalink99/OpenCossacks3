unit GB007E6B24;
interface
type TR16 = record D0: Integer; D1: Integer; D2: Integer; D3: Integer; end;
type
TW007E6B24_0 = class;
TV007E6B24 = class;
TW007E6B24_0 = class(TObject)
  F4: TR16;
  F14: TR16;
  F24: Integer;
  F28: Integer;
  F2C: Integer;
  F30: Integer;
  F34: Integer;
  F38: Byte;
  Pad0: array[0..2] of Byte;
  F3C: TR16;
  F4C: TR16;
  F5C: TR16;
  F6C: Byte;
end;
TV007E6B24 = class(TObject)
  F4: TR16;
  F14: TR16;
  F24: Integer;
  F28: Integer;
  F2C: Integer;
  F30: Integer;
  F34: Integer;
  F38: Byte;
  Pad0: array[0..2] of Byte;
  F3C: TR16;
  F4C: TR16;
  F5C: TR16;
  F6C: Byte;
  procedure sub_007E6B24(A: TW007E6B24_0);
end;
implementation
procedure TV007E6B24.sub_007E6B24(A: TW007E6B24_0);
begin
  if A = nil then Exit;
  F4 := A.F4;
  F14 := A.F14;
  F24 := A.F24;
  F28 := A.F28;
  F2C := A.F2C;
  F30 := A.F30;
  F34 := A.F34;
  F38 := A.F38;
  F3C := A.F3C;
  F4C := A.F4C;
  F5C := A.F5C;
  F6C := A.F6C;
end;
end.
