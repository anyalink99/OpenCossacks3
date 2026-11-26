unit GB005475E0;
//va=5475E0
//size=45
//sym=TX.Destroy
//keep=@TX.Destroy
interface
type

TX = class(TObject)
  Pad0: array[0..8-5] of Byte;
  F8: Pointer;
  destructor Destroy; override;
end;
procedure dep_0089E1B4(P: Pointer);
implementation
procedure dep_0089E1B4(P: Pointer); begin end;
destructor TX.Destroy;
begin
  dep_0089E1B4(F8);
  inherited Destroy;
end;
end.
