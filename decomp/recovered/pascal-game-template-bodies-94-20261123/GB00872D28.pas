unit GB00872D28;
interface
var dep_009052C4: TObject;
type
TX = class(TObject)
  destructor Destroy; override;
end;
implementation
destructor TX.Destroy;
begin
  if dep_009052C4 = Self then dep_009052C4 := nil;
  inherited Destroy;
end;
end.
