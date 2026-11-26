unit GB005503E4;
//va=5503E4
//size=52
//sym=TX.Destroy
//keep=@TX.Destroy
interface
type

TX = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  F18: TObject;
  procedure dep_00550418;
  destructor Destroy; override;
end;

implementation
procedure TX.dep_00550418; begin end;
destructor TX.Destroy;
begin
  dep_00550418;
  F18.Free;
  inherited Destroy;
end;
end.
