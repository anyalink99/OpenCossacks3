unit GB00568C48;
interface
type
TW00568C48_0 = class;
TV00568C48 = class;
TW00568C48_0 = class(TObject)
  function dep_0056566C(P0: Integer): Boolean;
end;
TV00568C48 = class(TObject)
  Pad0: array[0..155] of Byte;
  FA0: TW00568C48_0;
  FA4: Integer;
  FA8: Integer;
  procedure sub_00568C48(A: Integer);
end;
implementation
function TW00568C48_0.dep_0056566C(P0: Integer): Boolean;
begin Result := False; end;
procedure TV00568C48.sub_00568C48(A: Integer);
begin
  if not FA0.dep_0056566C(A) then Exit;
  FA4 := A;
  FA8 := 0;
end;
end.
