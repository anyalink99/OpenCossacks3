unit GB00745220;
//va=745220
//size=70
//sym=TX.Destroy
//keep=@TX.Destroy
interface
type
TX = class(TObject)
  F4: Integer;
  Pad0: array[0..$2C-9] of Byte;
  F2C: TObject;
  F30: TObject;
  Pad1: array[0..$7C-$34-1] of Byte;
  F7C: Pointer;
  destructor Destroy; override;
end;
procedure dep_0089E1B4(P: Pointer);
implementation
procedure dep_0089E1B4(P: Pointer); begin end;
destructor TX.Destroy;
begin
  dep_0089E1B4(F7C);
  F2C.Destroy;
  F30.Destroy;
  F4 := 0;
  inherited Destroy;
end;
end.
