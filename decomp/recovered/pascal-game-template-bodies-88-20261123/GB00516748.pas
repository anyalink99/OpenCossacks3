unit GB00516748;
interface
type
TT = record D0, D8: Double; end;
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
  procedure V0D; virtual;
  procedure V0E; virtual;
  procedure V0F; virtual;
  procedure V10; virtual;
  procedure V11; virtual;
  procedure V12; virtual;
  procedure Changed; virtual;
end;
TX = class(TV)
  F4: Boolean;
  Pad0: array[0..$30-9] of Byte;
  F30: Single;
  Pad1: array[0..$44-$34-1] of Byte;
  F44: Single;
  F48: Single;
  F4C: Single;
  procedure sub_00516748(const T: TT);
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
procedure TV.V0D; begin end;
procedure TV.V0E; begin end;
procedure TV.V0F; begin end;
procedure TV.V10; begin end;
procedure TV.V11; begin end;
procedure TV.V12; begin end;
procedure TV.Changed; begin end;
procedure TX.sub_00516748(const T: TT);
begin
  if F4 then begin
    F4C := F4C - T.D0;
    if F4C < 0 then begin
      F4C := 1 / F30;
      F48 := T.D8 - F44;
      F44 := T.D8;
      Changed;
    end;
  end;
end;
end.
