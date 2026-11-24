unit GB0086A1AC;
interface
type TMP0086A1AC_160 = procedure(P0: TObject) of object;
type
TV0086A1AC = class;
TV0086A1AC = class(TObject)
  Pad0: array[0..347] of Byte;
  F160: TMP0086A1AC_160;
  procedure sub_0086A1AC;
end;
implementation
procedure TV0086A1AC.sub_0086A1AC;
begin
  if not Assigned(F160) then Exit;
  F160(Self);
end;
end.
