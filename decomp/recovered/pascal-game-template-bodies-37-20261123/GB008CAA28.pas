unit GB008CAA28;
interface
type
TV008CAA28 = class;
TV008CAA28 = class(TObject)
  Pad0: array[0..947] of Byte;
  F3B8: Byte;
  F3B9: Byte;
  function dep_008CB514: Boolean;
  procedure sub_008CAA28;
end;
implementation
function TV008CAA28.dep_008CB514: Boolean;
begin Result := False; end;
procedure TV008CAA28.sub_008CAA28;
begin
  if dep_008CB514 then Exit;
  F3B9 := 1;
  F3B8 := 1;
end;
end.
