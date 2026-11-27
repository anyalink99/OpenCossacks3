unit GB00890EBC;
interface
type
TX = class(TObject)
  Pad0: array[0..7] of Byte;
  FA: array[0..15] of Single;
  function sub_00890EBC(I: Integer): Boolean;
end;
implementation
function TX.sub_00890EBC(I: Integer): Boolean;
begin
  Result := FA[I] <> 0;
end;
end.
