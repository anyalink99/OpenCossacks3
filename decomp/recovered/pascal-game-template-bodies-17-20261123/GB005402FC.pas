unit GB005402FC;
interface
type
TV005402FC = class;
TV005402FC = class(TObject)
  Pad0: array[0..183] of Byte;
  FBC: Byte;
  procedure dep_00540344(P0: Integer);
  procedure sub_005402FC(A: Byte);
end;
implementation
procedure TV005402FC.dep_00540344(P0: Integer);
begin end;
procedure TV005402FC.sub_005402FC(A: Byte);
begin
  if A = FBC then Exit;
  FBC := A;
  dep_00540344(0);
end;
end.
