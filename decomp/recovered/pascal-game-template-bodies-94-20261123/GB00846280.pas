unit GB00846280;
//va=846280
//size=44
//sym=TX.Destroy
//keep=@TX.Destroy
interface
type
TX = class(TObject)
  procedure dep_00846160;
  destructor Destroy; override;
end;
implementation
procedure TX.dep_00846160; begin end;
destructor TX.Destroy;
begin
  dep_00846160;
  inherited Destroy;
end;
end.
