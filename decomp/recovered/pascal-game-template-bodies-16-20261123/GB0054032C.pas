unit GB0054032C;
interface
type
TV0054032C = class;
TV0054032C = class(TObject)
  Pad0: array[0..191] of Byte;
  FC4: Integer;
  procedure dep_00540344(P0: Integer);
  procedure sub_0054032C(A: Integer);
end;
implementation
procedure TV0054032C.dep_00540344(P0: Integer);
begin end;
procedure TV0054032C.sub_0054032C(A: Integer);
begin
  if A = FC4 then Exit;
  FC4 := A;
  dep_00540344(0);
end;
end.
