unit GB0086A18C;
interface
type TMP0086A18C_168 = procedure(P0: TObject) of object;
type
TV0086A18C = class;
TV0086A18C = class(TObject)
  Pad0: array[0..355] of Byte;
  F168: TMP0086A18C_168;
  procedure sub_0086A18C;
end;
implementation
procedure TV0086A18C.sub_0086A18C;
begin
  if not Assigned(F168) then Exit;
  F168(Self);
end;
end.
