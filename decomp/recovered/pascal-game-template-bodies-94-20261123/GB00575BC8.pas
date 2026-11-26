unit GB00575BC8;
//va=575BC8
//size=54
//sym=TX.Destroy
//keep=@TX.Destroy
interface
type

TX = class(TObject)
  F4: TObject;
  procedure dep_00575C2C;
  destructor Destroy; override;
end;

implementation
procedure TX.dep_00575C2C; begin end;
destructor TX.Destroy;
begin
  dep_00575C2C;
  F4.Destroy;
  inherited Destroy;
end;
end.
