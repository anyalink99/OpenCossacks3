unit GB004E9DFCW1;
interface
type TR16 = record D0: Integer; D1: Integer; D2: Integer; D3: Integer; end;
type
TW004E9DFC_0 = class;
TW004E9DFC_1 = class;
TV004E9DFC = class;
TW004E9DFC_3 = class;
TW004E9DFC_4 = class;
TW004E9DFC_5 = class;
TW004E9DFC_6 = class;
TW004E9DFC_7 = class;
TW004E9DFC_8 = class;
TW004E9DFC_9 = class;
TW004E9DFC_0 = class(TObject)
  Pad0: array[0..19] of Byte;
  F18: TW004E9DFC_3;
  F1C: TW004E9DFC_5;
  F20: TW004E9DFC_7;
  F24: TW004E9DFC_9;
  F28: Byte;
  F29: Byte;
end;
TW004E9DFC_1 = class(TObject)
  Pad0: array[0..19] of Byte;
  F18: TR16;
end;
TV004E9DFC = class(TObject)
  Pad0: array[0..19] of Byte;
  F18: TW004E9DFC_1;
  F1C: TW004E9DFC_4;
  F20: TW004E9DFC_6;
  F24: TW004E9DFC_8;
  F28: Byte;
  F29: Byte;
  procedure sub_004E9DFC(A: TW004E9DFC_0);
end;
TW004E9DFC_3 = class(TObject)
  Pad0: array[0..19] of Byte;
  F18: TR16;
end;
TW004E9DFC_4 = class(TObject)
  Pad0: array[0..19] of Byte;
  F18: TR16;
end;
TW004E9DFC_5 = class(TObject)
  Pad0: array[0..19] of Byte;
  F18: TR16;
end;
TW004E9DFC_6 = class(TObject)
  Pad0: array[0..19] of Byte;
  F18: TR16;
end;
TW004E9DFC_7 = class(TObject)
  Pad0: array[0..19] of Byte;
  F18: TR16;
end;
TW004E9DFC_8 = class(TObject)
  Pad0: array[0..19] of Byte;
  F18: TR16;
end;
TW004E9DFC_9 = class(TObject)
  Pad0: array[0..19] of Byte;
  F18: TR16;
end;
TC004E8650 = class(TW004E9DFC_0) end;
implementation
procedure TV004E9DFC.sub_004E9DFC(A: TW004E9DFC_0);
begin
  if A = nil then Exit;
  if not (A is TC004E8650) then Exit;
with TW004E9DFC_0(A) do begin
  Self.F18.F18 := F18.F18;
  Self.F1C.F18 := F1C.F18;
  Self.F20.F18 := F20.F18;
  Self.F29 := F29;
  Self.F28 := F28;
  Self.F24.F18 := F24.F18;
end;
end;
end.
