unit GB008354CC;
//va=8354CC
//size=58
//sym=TX.Destroy
//keep=@TX.Destroy
interface
type

TX = class(TObject)

  destructor Destroy; override;
end;
function dep_00514920: TObject;
implementation
function dep_00514920: TObject; begin Result := nil; end;
destructor TX.Destroy;
begin
  if dep_00514920 <> nil then dep_00514920.Destroy;
  inherited Destroy;
end;
end.
