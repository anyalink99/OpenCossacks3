unit GB00544950;
interface
type
TX = class(TObject)
  procedure dep_00544548(O: TObject; B: Byte);
  procedure dep_00544924;
  function sub_00544950(P: Pointer; B: Boolean): Boolean;
end;
function dep_004C32FC(P: Pointer; A: Integer; C: Integer): TObject;
implementation
function dep_004C32FC(P: Pointer; A: Integer; C: Integer): TObject; begin Result := nil; end;
procedure TX.dep_00544548(O: TObject; B: Byte); begin end;
procedure TX.dep_00544924; begin end;
function TX.sub_00544950(P: Pointer; B: Boolean): Boolean;
var O: TObject;
begin
  O := dep_004C32FC(P, 0, 0);
  try
    dep_00544548(O, Byte(B));
  finally
    O.Free;
  end;
  if not B then dep_00544924;
end;
end.
