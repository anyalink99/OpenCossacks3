unit GB00540314;
interface
type
TV00540314 = class;
TV00540314 = class(TObject)
  Pad0: array[0..187] of Byte;
  FC0: Integer;
  procedure dep_00540344(P0: Integer);
  procedure sub_00540314(A: Integer);
end;
implementation
procedure TV00540314.dep_00540344(P0: Integer);
begin end;
procedure TV00540314.sub_00540314(A: Integer);
begin
  if A = FC0 then Exit;
  FC0 := A;
  dep_00540344(0);
end;
end.
