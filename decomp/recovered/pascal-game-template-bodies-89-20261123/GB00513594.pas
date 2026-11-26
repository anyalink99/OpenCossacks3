unit GB00513594;
interface
type
TX = class(TObject)
  Pad0: array[0..$10-5] of Byte;
  F10: Pointer;
  function dep_004C3DA0: TX;
  function sub_00513594: TX;
end;
procedure dep_00406D5C(A: Pointer; T: Pointer; var R: Pointer);
var dep_00512DCC: Pointer;
implementation
procedure dep_00406D5C(A: Pointer; T: Pointer; var R: Pointer); begin end;
function TX.dep_004C3DA0: TX; begin Result := nil; end;
function TX.sub_00513594: TX;
begin
  Result := dep_004C3DA0;
  if Result <> nil then dep_00406D5C(F10, dep_00512DCC, Result.F10);
end;
end.
