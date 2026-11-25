unit GB006163C0;
interface
type
TW = class(TObject)
  procedure dep_00617628(const Name, Value: AnsiString);
end;
TV006163C0 = class(TObject)
  F4: Byte;
  F5: Byte;
  F6: Byte;
  F7: Byte;
  F8: Byte;
  F9: Byte;
  Pad0: array[0..21] of Byte;
  F20: AnsiString;
  Pad1: array[0..3] of Byte;
  F28: TW;
  procedure dep_006160D8(const S: AnsiString);
  procedure sub_006163C0(const Name, Value: AnsiString);
end;
var dep_008FA324: array[0..2] of AnsiString; dep_008FA330: array[0..3] of AnsiString; dep_008FA340: array[0..5] of AnsiString;
  dep_008FA358: array[0..1] of AnsiString; dep_008FA360: array[0..1] of AnsiString;
function dep_0040BE30(const S1, S2: AnsiString): Boolean;
function dep_00895358(const A: array of AnsiString; const S: AnsiString; Default: Integer): Integer;
implementation
procedure TW.dep_00617628(const Name, Value: AnsiString); begin end;
procedure TV006163C0.dep_006160D8(const S: AnsiString); begin end;
function dep_0040BE30(const S1, S2: AnsiString): Boolean; begin Result := False; end;
function dep_00895358(const A: array of AnsiString; const S: AnsiString; Default: Integer): Integer; begin Result := 0; end;
procedure TV006163C0.sub_006163C0(const Name, Value: AnsiString);
begin
  if dep_0040BE30(Name, 'CondEval') then F4 := dep_00895358(dep_008FA324, Value, F4)
  else if dep_0040BE30(Name, 'CondTyp') then F5 := dep_00895358(dep_008FA330, Value, F5)
  else if dep_0040BE30(Name, 'CondComp') then F6 := dep_00895358(dep_008FA340, Value, F6)
  else if dep_0040BE30(Name, 'CondNeg') then F7 := dep_00895358(dep_008FA358, Value, F7)
  else if dep_0040BE30(Name, 'CondLogNext') then F8 := dep_00895358(dep_008FA360, Value, F8)
  else if dep_0040BE30(Name, 'CondLogChildren') then F9 := dep_00895358(dep_008FA360, Value, F9)
  else if dep_0040BE30(Name, 'StackKey') then dep_006160D8(Value)
  else if dep_0040BE30(Name, 'ValStr') then F20 := Value
  else F28.dep_00617628(Name, Value);
end;
end.
