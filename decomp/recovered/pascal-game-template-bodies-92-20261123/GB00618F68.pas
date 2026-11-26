unit GB00618F68;
interface
type
TR = class(TObject)
  function dep_0056A838(X: TObject): TObject;
end;
TQ = class(TObject)
  function dep_004CC5C8: TObject;
end;
procedure Outer;
function dep_007C32EC(X: TObject): TObject;
function dep_007D0280(X: TObject): TR;
implementation
function TR.dep_0056A838(X: TObject): TObject; begin Result := nil; end;
function TQ.dep_004CC5C8: TObject; begin Result := nil; end;
function dep_007C32EC(X: TObject): TObject; begin Result := nil; end;
function dep_007D0280(X: TObject): TR; begin Result := nil; end;
procedure Outer;
var A: TObject; B: TQ;
  function sub_00618F68: TObject;
  begin
    if (A = nil) and (dep_007C32EC(B.dep_004CC5C8) <> nil) then
      Result := dep_007C32EC(B.dep_004CC5C8)
    else
      Result := dep_007D0280(B.dep_004CC5C8).dep_0056A838(A);
  end;
begin
  A := nil; B := nil;
  sub_00618F68;
end;
end.
