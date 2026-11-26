unit GB005D8930;
interface
type
TQ = class(TObject)
  Pad: array[0..$F8-5] of Byte;
  FF8: TObject;
end;
TX = class(TObject)
  F4: TObject;
  F8: Integer;
  FC: TQ;
  destructor Destroy; override;
end;
implementation
destructor TX.Destroy;
begin
  F4.Free;
  if FC.FF8 = Self then FC.FF8 := nil;
  inherited Destroy;
end;
end.
