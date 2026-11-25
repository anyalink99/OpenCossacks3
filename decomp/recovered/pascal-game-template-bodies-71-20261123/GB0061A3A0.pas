unit GB0061A3A0;
interface
type
TP = class(TObject)
  X: Single;
  Y: Single;
  Z: Single;
end;
TA = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: Single;
  FC: Single;
  F10: Single;
  F14: TP;
  F18: TP;
end;
TV0061A3A0 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: TA;
  F10: TA;
  procedure sub_0061A3A0(const Name: AnsiString; var X, Y, Z: Single);
end;
function dep_0040BE30(const S1, S2: AnsiString): Boolean;
implementation
function dep_0040BE30(const S1, S2: AnsiString): Boolean; begin Result := False; end;
procedure TV0061A3A0.sub_0061A3A0(const Name: AnsiString; var X, Y, Z: Single);
begin
  if dep_0040BE30(Name, 'Axis1Dir') then begin
    X := FC.F8; Y := FC.FC; Z := FC.F10;
  end else if dep_0040BE30(Name, 'Axis1WheelLeftPosition') then begin
    X := FC.F14.X; Y := FC.F14.Y; Z := FC.F14.Z;
  end else if dep_0040BE30(Name, 'Axis1WheelRightPosition') then begin
    X := FC.F18.X; Y := FC.F18.Y; Z := FC.F18.Z;
  end else if dep_0040BE30(Name, 'Axis2Dir') then begin
    X := F10.F8; Y := F10.FC; Z := F10.F10;
  end else if dep_0040BE30(Name, 'Axis2WheelLeftPosition') then begin
    X := F10.F14.X; Y := F10.F14.Y; Z := F10.F14.Z;
  end else if dep_0040BE30(Name, 'Axis2WheelRightPosition') then begin
    X := F10.F18.X; Y := F10.F18.Y; Z := F10.F18.Z;
  end else begin
    X := 0; Y := 0; Z := 0;
  end;
end;
end.
