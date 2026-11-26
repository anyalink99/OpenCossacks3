unit GB00596C94;
//va=596C94
//size=55
//sym=TX.Destroy
//keep=@TX.Destroy
interface
type

TX = class(TObject)
  Pad0: array[0..$14-5] of Byte;
  F14: Pointer;
  F18: TObject;
  destructor Destroy; override;
end;
procedure dep_0089E1B4(P: Pointer);
implementation
procedure dep_0089E1B4(P: Pointer); begin end;
destructor TX.Destroy;
begin
  dep_0089E1B4(F14);
  F18.Destroy;
  inherited Destroy;
end;
end.
