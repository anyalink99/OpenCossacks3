unit GB0061A068;
interface
type
TWh = class(TObject)
  Pad0: array[0..$1C-5] of Byte;
  F1C, F20, F24: Single;
end;
TAx = class(TObject)
  Pad0: array[0..$14-5] of Byte;
  F14: TWh;
  F18: TWh;
end;
TV0061A068 = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: TAx;
  F10: TAx;
  function GetFloat(const Name: AnsiString): Single;
end;
function dep_0040BE30(const S1, S2: AnsiString): Boolean;
implementation
function dep_0040BE30(const S1, S2: AnsiString): Boolean; begin Result := False; end;
function TV0061A068.GetFloat(const Name: AnsiString): Single;
begin
  if dep_0040BE30(Name, 'Axis1WheelLeftMin') then Result := FC.F14.F1C
  else if dep_0040BE30(Name, 'Axis1WheelLeftMax') then Result := FC.F14.F20
  else if dep_0040BE30(Name, 'Axis1WheelLeftStiffness') then Result := FC.F14.F24
  else if dep_0040BE30(Name, 'Axis1WheelRightMin') then Result := FC.F18.F1C
  else if dep_0040BE30(Name, 'Axis1WheelRightMax') then Result := FC.F18.F20
  else if dep_0040BE30(Name, 'Axis1WheelRightStiffness') then Result := FC.F18.F24
  else if dep_0040BE30(Name, 'Axis2WheelLeftMin') then Result := F10.F14.F1C
  else if dep_0040BE30(Name, 'Axis2WheelLeftMax') then Result := F10.F14.F20
  else if dep_0040BE30(Name, 'Axis2WheelLeftStiffness') then Result := F10.F14.F24
  else if dep_0040BE30(Name, 'Axis2WheelRightMin') then Result := F10.F18.F1C
  else if dep_0040BE30(Name, 'Axis2WheelRightMax') then Result := F10.F18.F20
  else if dep_0040BE30(Name, 'Axis2WheelRightStiffness') then Result := F10.F18.F24
  else Result := 0;
end;
end.
