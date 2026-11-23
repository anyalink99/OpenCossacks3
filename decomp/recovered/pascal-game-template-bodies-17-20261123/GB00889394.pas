unit GB00889394;
interface
type
TV00889394 = class;
TV00889394 = class(TObject)
  Pad0: array[0..11] of Byte;
  F10: Integer;
  procedure dep_0088935C(P0: Integer);
  procedure sub_00889394(A: Integer; B: Byte);
end;
implementation
procedure TV00889394.dep_0088935C(P0: Integer);
begin end;
procedure TV00889394.sub_00889394(A: Integer; B: Byte);
begin
  if B <> 1 then Exit;
  if A <> F10 then Exit;
  dep_0088935C(0);
end;
end.
