unit GB008C726C;
interface
type
TXBreakpoints = array of Integer;
TBP = class(TObject)
  Pad: array[0..$28-4-1] of Byte;
  FBP: TXBreakpoints;
end;
TNode = class(TObject)
  F4: TBP;
end;
TX = class(TObject)
  function dep_008C70D8: TNode;
  procedure dep_008C68B4(B: Boolean);
  procedure sub_008C726C(Sender: TObject);
end;
implementation
function TX.dep_008C70D8: TNode; begin Result := nil; end;
procedure TX.dep_008C68B4(B: Boolean); begin end;
procedure TX.sub_008C726C(Sender: TObject);
begin
  if dep_008C70D8 <> nil then
  begin
    dep_008C70D8.F4.FBP := nil;
    dep_008C68B4(False);
  end;
end;
end.
