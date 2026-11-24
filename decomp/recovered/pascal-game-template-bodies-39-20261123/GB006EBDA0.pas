unit GB006EBDA0;
interface
type TD006EBBE0 = class(TObject) constructor dep_006EBBE0(P0: Integer); end; TD006EBBE0C = class of TD006EBBE0;
type TD00404544 = class(TObject) constructor dep_00404544; end; TD00404544C = class of TD00404544;
type
TW006EBDA0_0 = class;
TW006EBDA0_1 = class;
TW006EBDA0_2 = class;
TW006EBDA0_3 = class;
TW006EBDA0_4 = class;
TW006EBDA0_5 = class;
TW006EBDA0_6 = class;
TW006EBDA0_7 = class;
TW006EBDA0_0 = class(TObject)
  Pad0: array[0..243] of Byte;
  FF8: TW006EBDA0_6;
end;
TW006EBDA0_1 = class(TObject)
  Pad0: array[0..35] of Byte;
  F28: Integer;
end;
TW006EBDA0_2 = class(TObject)
  Pad0: array[0..131] of Byte;
  F88: TW006EBDA0_1;
end;
TW006EBDA0_3 = class(TObject)
  Pad0: array[0..75] of Byte;
  F50: TW006EBDA0_2;
end;
TW006EBDA0_4 = class(TObject)
  Pad0: array[0..71] of Byte;
  F4C: TW006EBDA0_3;
end;
TW006EBDA0_5 = class(TObject)
  F4: Integer;
  F8: Integer;
  FC: Integer;
  F10: Integer;
  F14: Integer;
  F18: Integer;
  F1C: Integer;
  F20: Integer;
  F24: Integer;
  F28: Integer;
  F2C: AnsiString;
end;
TW006EBDA0_6 = class(TObject)
  Pad0: array[0..67] of Byte;
  F48: TW006EBDA0_7;
end;
TW006EBDA0_7 = class(TObject)
  procedure dep_0089DD90(P0: TObject);
end;
TV006EBDA0 = class(TObject) procedure sub_006EBDA0(A: Integer; B: Integer; S0: Integer; S1: Integer; S2: Integer; S3: Integer; S4: Integer; S5: Integer; S6: Integer; S7: Integer; S8: Integer; const S9: AnsiString); end;
var dep_006EB558: TD006EBBE0C;
var dep_006EB488: TD00404544C;
var dep_008FA4DC: TW006EBDA0_0;
function dep_00705944: TW006EBDA0_4;
procedure dep_00883154(P0: TObject; P1: Integer);
implementation
constructor TD00404544.dep_00404544;
begin end;
constructor TD006EBBE0.dep_006EBBE0(P0: Integer);
begin end;
procedure TW006EBDA0_7.dep_0089DD90(P0: TObject);
begin end;
function dep_00705944: TW006EBDA0_4;
begin Result := nil; end;
procedure dep_00883154(P0: TObject; P1: Integer);
begin end;
procedure TV006EBDA0.sub_006EBDA0(A: Integer; B: Integer; S0: Integer; S1: Integer; S2: Integer; S3: Integer; S4: Integer; S5: Integer; S6: Integer; S7: Integer; S8: Integer; const S9: AnsiString);
var L0: TW006EBDA0_5;
begin
  if Pointer(dep_008FA4DC) = nil then begin
dep_008FA4DC := TW006EBDA0_0(dep_006EB558.dep_006EBBE0(0));
dep_00883154(dep_008FA4DC, dep_00705944.F4C.F50.F88.F28);
end;
  L0 := TW006EBDA0_5(dep_006EB488.dep_00404544);
  L0.F2C := S9;
  L0.F4 := S8;
  L0.F8 := S7;
  L0.FC := S6;
  L0.F10 := S5;
  L0.F14 := S4;
  L0.F18 := S3;
  L0.F1C := S2;
  L0.F20 := S1;
  L0.F24 := S0;
  L0.F28 := 1065353216;
  dep_008FA4DC.FF8.F48.dep_0089DD90(L0);
end;
end.
