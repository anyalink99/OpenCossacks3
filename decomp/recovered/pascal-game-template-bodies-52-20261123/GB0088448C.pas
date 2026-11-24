unit GB0088448C;
interface
type TR16 = record D0: Integer; D1: Integer; D2: Integer; D3: Integer; end;
type
TW0088448C_0 = class;
TV0088448C = class;
TW0088448C_0 = class(TObject)
  F4: TR16;
  F14: Integer;
  F18: Integer;
  F1C: Integer;
  F20: Integer;
  F24: Integer;
  F28: Integer;
  F2C: Integer;
end;
TV0088448C = class(TObject)
  F4: TR16;
  F14: Integer;
  F18: Integer;
  F1C: Integer;
  F20: Integer;
  F24: Integer;
  F28: Integer;
  F2C: Integer;
  procedure sub_0088448C(A: TW0088448C_0);
end;
implementation
procedure TV0088448C.sub_0088448C(A: TW0088448C_0);
begin
  if A = nil then Exit;
  F4 := A.F4;
  F14 := A.F14;
  F18 := A.F18;
  F1C := A.F1C;
  F20 := A.F20;
  F24 := A.F24;
  F28 := A.F28;
  F2C := A.F2C;
end;
end.
