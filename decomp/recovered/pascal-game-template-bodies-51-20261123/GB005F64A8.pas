unit GB005F64A8;
interface
type TMP005F64A8_270 = procedure(P0: TObject) of object;
type
TV005F64A8 = class;
TV005F64A8 = class(TObject)
  Pad0: array[0..619] of Byte;
  F270: TMP005F64A8_270;
  procedure sub_005F64A8;
end;
implementation
procedure TV005F64A8.sub_005F64A8;
begin
  if not Assigned(F270) then Exit;
  F270(Self);
end;
end.
