unit GB004CB8DC;
interface
type TMP004CB8DC_80 = procedure(P0: TObject) of object;
type
TV004CB8DC = class;
TV004CB8DC = class(TObject)
  Pad0: array[0..79] of Byte;
  F54: Byte;
  Pad1: array[0..42] of Byte;
  F80: TMP004CB8DC_80;
  procedure dep_004CB890;
  procedure sub_004CB8DC;
end;
implementation
procedure TV004CB8DC.dep_004CB890;
begin end;
procedure TV004CB8DC.sub_004CB8DC;
begin
  if (F54 and 1) <> 0 then Exit;
  F54 := (F54 or 1);
  dep_004CB890;
  if not Assigned(F80) then Exit;
  F80(Self);
end;
end.
