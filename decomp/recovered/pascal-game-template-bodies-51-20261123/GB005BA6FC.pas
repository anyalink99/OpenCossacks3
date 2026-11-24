unit GB005BA6FC;
interface
type TMP005BA6FC_58 = procedure(P0: TObject) of object;
type
TV005BA6FC = class;
TV005BA6FC = class(TObject)
  Pad0: array[0..83] of Byte;
  F58: TMP005BA6FC_58;
  procedure sub_005BA6FC;
end;
implementation
procedure TV005BA6FC.sub_005BA6FC;
begin
  if not Assigned(F58) then Exit;
  F58(Self);
end;
end.
