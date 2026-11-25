unit GB00619B58;
//sym=TS.sub_00619B58
interface
type
TV = class(TObject)
  Pad0: array[0..$1C-5] of Byte;
  F1C: Single;
  F20: Single;
  F24: Single;
end;
TA = class(TObject)
  Pad0: array[0..$14-5] of Byte;
  F14: TV;
  F18: TV;
end;
TS = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: TA;
  F10: TA;
  procedure sub_00619B58(const Name: AnsiString; V: Single);
end;
function dep_0040BE30(const S1, S2: AnsiString): Boolean;
implementation
function dep_0040BE30(const S1, S2: AnsiString): Boolean; begin Result := False; end;
procedure TS.sub_00619B58(const Name: AnsiString; V: Single);
begin
  if dep_0040BE30(Name, 'Axis1WheelLeftMin') then FC.F14.F1C := V
  else if dep_0040BE30(Name, 'Axis1WheelLeftMax') then FC.F14.F20 := V
  else if dep_0040BE30(Name, 'Axis1WheelLeftStiffness') then FC.F14.F24 := V
  else if dep_0040BE30(Name, 'Axis1WheelRightMin') then FC.F18.F1C := V
  else if dep_0040BE30(Name, 'Axis1WheelRightMax') then FC.F18.F20 := V
  else if dep_0040BE30(Name, 'Axis1WheelRightStiffness') then FC.F18.F24 := V
  else if dep_0040BE30(Name, 'Axis2WheelLeftMin') then F10.F14.F1C := V
  else if dep_0040BE30(Name, 'Axis2WheelLeftMax') then F10.F14.F20 := V
  else if dep_0040BE30(Name, 'Axis2WheelLeftStiffness') then F10.F14.F24 := V
  else if dep_0040BE30(Name, 'Axis2WheelRightMin') then F10.F18.F1C := V
  else if dep_0040BE30(Name, 'Axis2WheelRightMax') then F10.F18.F20 := V
  else if dep_0040BE30(Name, 'Axis2WheelRightStiffness') then F10.F18.F24 := V;
end;
end.
