unit GB00762D50;
interface
type
TX = class(TObject)
  procedure dep_00762D10;
  procedure dep_00762D30(P: Integer);
  destructor Destroy; override;
end;
implementation
procedure TX.dep_00762D10; begin end;
procedure TX.dep_00762D30(P: Integer); begin end;
destructor TX.Destroy;
begin
  dep_00762D10;
  dep_00762D30(0);
  inherited Destroy;
end;
end.
