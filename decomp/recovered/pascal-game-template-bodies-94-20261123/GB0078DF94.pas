unit GB0078DF94;
//va=78DF94
//size=64
//sym=TX.Destroy
//keep=@TX.Destroy
interface
type
TX = class(TObject)
  Pad0: array[0..$14-5] of Byte;
  F14: TObject;
  F18: TObject;
  procedure dep_0078DD60;
  destructor Destroy; override;
end;
implementation
procedure TX.dep_0078DD60; begin end;
destructor TX.Destroy;
begin
  dep_0078DD60;
  F18.Destroy;
  F14.Destroy;
  inherited Destroy;
end;
end.
