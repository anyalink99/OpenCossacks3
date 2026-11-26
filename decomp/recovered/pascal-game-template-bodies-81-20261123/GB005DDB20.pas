unit GB005DDB20;
interface
type
TA = class(TObject)
  function dep_004C32FC(W: Word; C: Integer): TObject;
end;
TF4 = class(TObject)
  procedure dep_00865CD8(O: TObject; B: Boolean);
end;
TX = class(TObject)
  F4: TF4;
  procedure dep_005DDA50;
  procedure sub_005DDB20(A: TA; B: Boolean);
end;
implementation
function TA.dep_004C32FC(W: Word; C: Integer): TObject; begin Result := nil; end;
procedure TF4.dep_00865CD8(O: TObject; B: Boolean); begin end;
procedure TX.dep_005DDA50; begin end;
procedure TX.sub_005DDB20(A: TA; B: Boolean);
var O: TObject;
begin
  O := nil;
  if not B then
    dep_005DDA50;
  try
    O := A.dep_004C32FC(32, 0);
    F4.dep_00865CD8(O, B);
  finally
    O.Free;
  end;
end;
end.
