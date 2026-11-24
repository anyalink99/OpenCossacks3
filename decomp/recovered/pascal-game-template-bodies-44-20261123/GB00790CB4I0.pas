unit GB00790CB4I0;
interface
type TD00404544 = class(TObject) constructor dep_00404544; end; TD00404544C = class of TD00404544;
type
TW00790CB4_0 = class;
TV00790CB4 = class;
TW00790CB4_2 = class;
TW00790CB4_0 = class(TObject)
  F4: Integer;
  F8: Byte;
  Pad0: array[0..2] of Byte;
  FC: Integer;
  F10: Integer;
  F14: AnsiString;
  F18: AnsiString;
end;
TV00790CB4 = class(TObject)
  Pad0: array[0..131] of Byte;
  F88: TW00790CB4_2;
  procedure sub_00790CB4(A: Integer; B: Byte; S0: Integer; S1: Integer; const S2: AnsiString; const S3: AnsiString);
end;
TW00790CB4_2 = class(TObject)
  procedure dep_0089DD90(P0: TObject);
end;
var dep_0078985C: TD00404544C;
implementation
constructor TD00404544.dep_00404544;
begin end;
procedure TW00790CB4_2.dep_0089DD90(P0: TObject);
begin end;
procedure TV00790CB4.sub_00790CB4(A: Integer; B: Byte; S0: Integer; S1: Integer; const S2: AnsiString; const S3: AnsiString);
var L0: TW00790CB4_0;
begin
  L0 := TW00790CB4_0(dep_0078985C.dep_00404544);
  L0.F4 := A;
  L0.F8 := (B);
  L0.FC := S0;
  L0.F10 := S1;
  L0.F14 := S2;
  L0.F18 := S3;
  F88.dep_0089DD90(L0);
end;
end.
