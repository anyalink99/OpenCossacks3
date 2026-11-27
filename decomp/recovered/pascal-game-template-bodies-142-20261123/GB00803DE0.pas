unit GB00803DE0;
// sym: TL00803DE0.sub_00803DE0
interface
type
TA0 = class(TObject)
  procedure dep_004EF2C0(const S: string);
end;
T14 = class(TObject)
  Pad0: array[0..$A0-5] of Byte;
  FA0: TA0;
  Pad1: array[0..$DBF4-$A4-1] of Byte;
  FDBF4: Byte;
  Pad2: array[0..$DC18-$DBF5-1] of Byte;
  FDC18: string;
  procedure dep_0080309C(K: Integer);
end;
TL00803DE0 = class(TObject)
  Pad0: array[0..$14-5] of Byte;
  F14: T14;
  procedure sub_00803DE0(const Name: string; Value: string);
end;
var
  dep_008FA678: array[0..2] of string;
function dep_0040BE30(const S1, S2: string): Boolean;
function dep_00895358(const A: array of string; const S: string; D: Integer): Integer;
implementation
procedure TA0.dep_004EF2C0(const S: string); begin end;
procedure T14.dep_0080309C(K: Integer); begin end;
function dep_0040BE30(const S1, S2: string): Boolean; begin Result := False; end;
function dep_00895358(const A: array of string; const S: string; D: Integer): Integer; begin Result := 0; end;
procedure TL00803DE0.sub_00803DE0(const Name: string; Value: string);
begin
  if dep_0040BE30(Name, 'MarkStyle') then
    F14.dep_0080309C(dep_00895358(dep_008FA678, Value, F14.FDBF4))
  else if dep_0040BE30(Name, 'LibMaterialName') then
    F14.FA0.dep_004EF2C0(Value)
  else if dep_0040BE30(Name, 'AnimNameOnly') then
    F14.FDC18 := Value;
end;
end.
