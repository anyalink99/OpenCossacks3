unit GB0085340C;
interface
type
TX = class(TObject)
  F4: TObject;
  F8: TObject;
  procedure dep_008534CC;
  destructor Destroy; override;
end;
implementation
procedure TX.dep_008534CC; begin end;
destructor TX.Destroy;
begin
  dep_008534CC;
  F4.Free;
  F8.Free;
  inherited;
end;
end.
