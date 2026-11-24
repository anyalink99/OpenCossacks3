unit GB007E6B8C;
interface
type TR16 = record D0: Integer; D1: Integer; D2: Integer; D3: Integer; end;
type
TW007E6B8C_0 = class;
TV007E6B8C = class;
TW007E6B8C_2 = class;
TW007E6B8C_3 = class;
TW007E6B8C_4 = class;
TW007E6B8C_5 = class;
TW007E6B8C_6 = class;
TW007E6B8C_0 = class(TObject)
  Pad0: array[0..63] of Byte;
  F44: TW007E6B8C_2;
  Pad1: array[0..91] of Byte;
  FA4: TW007E6B8C_3;
  FA8: Integer;
  FAC: Integer;
  FB0: Integer;
  FB4: Integer;
  FB8: Integer;
  FBC: Byte;
  Pad2: array[0..2] of Byte;
  FC0: TW007E6B8C_4;
  FC4: TW007E6B8C_5;
  FC8: TW007E6B8C_6;
  FCC: Byte;
end;
TV007E6B8C = class(TObject)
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
  procedure sub_007E6B8C(A: TW007E6B8C_0);
end;
TW007E6B8C_2 = class(TObject)
  Pad0: array[0..23] of Byte;
  F1C: TR16;
end;
TW007E6B8C_3 = class(TObject)
  Pad0: array[0..23] of Byte;
  F1C: TR16;
end;
TW007E6B8C_4 = class(TObject)
  Pad0: array[0..19] of Byte;
  F18: TR16;
end;
TW007E6B8C_5 = class(TObject)
  Pad0: array[0..19] of Byte;
  F18: TR16;
end;
TW007E6B8C_6 = class(TObject)
  Pad0: array[0..19] of Byte;
  F18: TR16;
end;
implementation
procedure TV007E6B8C.sub_007E6B8C(A: TW007E6B8C_0);
begin
  if A = nil then Exit;
  F4 := A.F44.F1C;
  F14 := A.FA4.F1C;
  F24 := A.FA8;
  F28 := A.FAC;
  F2C := A.FB0;
  F30 := A.FB4;
  F34 := A.FB8;
  F38 := A.FBC;
  F3C := A.FC0.F18;
  F4C := A.FC4.F18;
  F5C := A.FC8.F18;
  F6C := A.FCC;
end;
end.
