unit GB0071DE84;
interface
type
TW0071DE84_0 = class;
TV0071DE84 = class;
TW0071DE84_2 = class;
TW0071DE84_0 = class(TObject)
  Pad0: array[0..19] of Byte;
  F18: Integer;
  procedure dep_00731818;
end;
TV0071DE84 = class(TObject)
  Pad0: array[0..11] of Byte;
  F10: Integer;
  Pad1: array[0..51] of Byte;
  F48: TW0071DE84_0;
  F4C: TW0071DE84_2;
  procedure dep_0071DD24;
  procedure dep_0071DA24;
  procedure dep_0071DCC4;
  procedure sub_0071DE84;
end;
TW0071DE84_2 = class(TObject)
  Pad0: array[0..23] of Byte;
  F1C: Integer;
  procedure dep_00731C30;
end;
implementation
procedure TW0071DE84_0.dep_00731818;
begin end;
procedure TV0071DE84.dep_0071DD24;
begin end;
procedure TV0071DE84.dep_0071DA24;
begin end;
procedure TV0071DE84.dep_0071DCC4;
begin end;
procedure TW0071DE84_2.dep_00731C30;
begin end;
procedure TV0071DE84.sub_0071DE84;
begin
  F48.F18 := F10;
  F4C.F1C := F10;
  dep_0071DD24;
  F48.dep_00731818;
  F4C.dep_00731C30;
  dep_0071DA24;
  dep_0071DCC4;
end;
end.
