unit GB00617384;
//va=617384
//size=52
//sym=TX.Destroy
//keep=@TX.Destroy
interface
type

TX = class(TObject)
  F4: TObject;
  procedure dep_00617E74;
  destructor Destroy; override;
end;

implementation
procedure TX.dep_00617E74; begin end;
destructor TX.Destroy;
begin
  dep_00617E74;
  F4.Free;
  inherited Destroy;
end;
end.
