unit GB008720D8;
interface
type
TX = class(TObject)
  F4: TObject;
  procedure dep_00872124;
  destructor Destroy; override;
end;
implementation
procedure TX.dep_00872124; begin end;
destructor TX.Destroy;
begin
  dep_00872124;
  F4.Free;
end;
end.
