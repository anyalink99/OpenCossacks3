unit GB007E8994;
//va=7E8994
//size=54
//sym=TX.Destroy
//keep=@TX.Destroy
interface
type

TX = class(TObject)
  F4: TObject;
  procedure dep_007E89F0;
  destructor Destroy; override;
end;

implementation
procedure TX.dep_007E89F0; begin end;
destructor TX.Destroy;
begin
  dep_007E89F0;
  F4.Destroy;
  inherited Destroy;
end;
end.
