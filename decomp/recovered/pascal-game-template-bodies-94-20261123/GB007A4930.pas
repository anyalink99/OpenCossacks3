unit GB007A4930;
interface
type
TX = class(TObject)
  F4: TObject;
  procedure dep_007A4B14;
  destructor Destroy; override;
end;
implementation
procedure TX.dep_007A4B14; begin end;
destructor TX.Destroy;
begin
  dep_007A4B14;
  F4.Free;
  inherited Destroy;
end;
end.
