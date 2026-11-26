unit GB0085A7D4;
//va=85A7D4
//size=52
//sym=TX.Destroy
//keep=@TX.Destroy
interface
type

TX = class(TObject)
  F4: TObject;
  procedure dep_0085A858;
  destructor Destroy; override;
end;

implementation
procedure TX.dep_0085A858; begin end;
destructor TX.Destroy;
begin
  dep_0085A858;
  F4.Free;
  inherited Destroy;
end;
end.
