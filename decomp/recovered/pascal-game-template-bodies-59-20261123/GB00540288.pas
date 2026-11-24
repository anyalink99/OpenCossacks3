unit GB00540288;
interface
type
TV00540288 = class;
TV00540288 = class(TObject)
  Pad0: array[0..175] of Byte;
  FB4: Single;
  procedure dep_00540344(P0: Integer);
  procedure sub_00540288(A: Integer; B: Integer; S0: Single);
end;
implementation
procedure TV00540288.dep_00540344(P0: Integer);
begin end;
procedure TV00540288.sub_00540288(A: Integer; B: Integer; S0: Single);
begin
  if FB4 = S0 then Exit;
  FB4 := S0;
  dep_00540344(0);
end;
end.
