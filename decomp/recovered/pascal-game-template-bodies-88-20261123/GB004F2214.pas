unit GB004F2214;
interface
type
TV = class(TObject)
  procedure V00; virtual;
  procedure V01; virtual;
  procedure V02; virtual;
  procedure V03; virtual;
  procedure V04; virtual;
  procedure V05; virtual;
  procedure V06; virtual;
  procedure V07; virtual;
  procedure V08; virtual;
  procedure V09; virtual;
  procedure V0A; virtual;
  procedure V0B; virtual;
  procedure V0C; virtual;
  procedure Changed; virtual;
end;
TOSWFloatDataImage = class(TV)
  Pad0: array[0..$30-5] of Byte;
  F30: Integer;
  procedure SetHeight(V: Integer);
end;
implementation
procedure TV.V00; begin end;
procedure TV.V01; begin end;
procedure TV.V02; begin end;
procedure TV.V03; begin end;
procedure TV.V04; begin end;
procedure TV.V05; begin end;
procedure TV.V06; begin end;
procedure TV.V07; begin end;
procedure TV.V08; begin end;
procedure TV.V09; begin end;
procedure TV.V0A; begin end;
procedure TV.V0B; begin end;
procedure TV.V0C; begin end;
procedure TV.Changed; begin end;
procedure TOSWFloatDataImage.SetHeight(V: Integer);
begin
  if F30 <> V then begin
    F30 := V;
    if F30 < 1 then F30 := 1;
    Changed;
  end;
end;
end.
