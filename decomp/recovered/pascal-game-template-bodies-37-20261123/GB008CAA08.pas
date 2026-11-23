unit GB008CAA08;
interface
type
TV008CAA08 = class;
TV008CAA08 = class(TObject)
  Pad0: array[0..947] of Byte;
  F3B8: Byte;
  F3B9: Byte;
  function dep_008CB514: Boolean;
  procedure sub_008CAA08;
end;
implementation
function TV008CAA08.dep_008CB514: Boolean;
begin Result := False; end;
procedure TV008CAA08.sub_008CAA08;
begin
  if dep_008CB514 then Exit;
  F3B8 := 1;
  F3B9 := 0;
end;
end.
