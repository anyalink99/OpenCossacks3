unit GB0084A028;
interface
var dep_008498FC: Pointer;
procedure dep_00406E7C(var A; T: Pointer);
type
TX = class(TObject)
  F4: Pointer;
  destructor Destroy; override;
end;
implementation
procedure dep_00406E7C(var A; T: Pointer); begin end;
destructor TX.Destroy;
begin
  dep_00406E7C(F4, dep_008498FC);
  inherited Destroy;
end;
end.
