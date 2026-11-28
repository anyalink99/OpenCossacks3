unit GB00855DACA;
interface
type
TF = class(TObject)
  destructor Destroy; override;
end;
TX = class(TObject)
  Pad0: array[0..$4C-5] of Byte;
  F4C: TF;
  procedure sub_00855DAC;
end;
implementation
destructor TF.Destroy; begin end;
procedure TX.sub_00855DAC;
begin
  if F4C <> nil then F4C.Destroy;
  F4C := nil;
end;
end.
