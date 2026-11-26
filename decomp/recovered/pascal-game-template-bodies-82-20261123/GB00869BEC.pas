unit GB00869BEC;
interface
type
TP = class(TObject)
  destructor Destroy; override;
end;
TX = class(TP)
  destructor Destroy; override;
end;
var
  dep_0090527C: TObject;
  dep_00905280: TObject;
  dep_00905284: TObject;
implementation
destructor TP.Destroy; begin end;
destructor TX.Destroy;
begin
  if dep_0090527C = Self then dep_0090527C := nil;
  if dep_00905280 = Self then dep_00905280 := nil;
  if dep_00905284 = Self then dep_00905284 := nil;
  inherited Destroy;
end;
end.
