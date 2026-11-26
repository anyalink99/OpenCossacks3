unit GB0062A69C;
interface
type
TE = class(TObject) public
  F4: Integer; F8: TObject;
end;
TL = class(TObject)
  procedure dep_0089E1B4;
end;
TP0062A69C = class(TObject) public
  destructor Destroy; override;
end;
TXDelayDestroyListBehaviour = class(TP0062A69C) public
  F4, F8: Integer; FC: TL; F10: Boolean;
  function dep_0062B77C: Integer;
  function dep_0062B754(I: Integer): TE;
  destructor Destroy; override;
end;
implementation
procedure TL.dep_0089E1B4; begin end;
destructor TP0062A69C.Destroy; begin end;
function TXDelayDestroyListBehaviour.dep_0062B77C: Integer; begin Result := 0; end;
function TXDelayDestroyListBehaviour.dep_0062B754(I: Integer): TE; begin Result := nil; end;
destructor TXDelayDestroyListBehaviour.Destroy;
var I: Integer;
begin
  if F10 then
    for I := 0 to dep_0062B77C - 1 do
      if dep_0062B754(I).F8 <> nil then dep_0062B754(I).F8.Free;
  FC.dep_0089E1B4;
  inherited Destroy;
end;
end.
