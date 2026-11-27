unit GB0075CF18;
interface
type
TR24 = record A: array[0..5] of Integer; end;
TR16 = record A: array[0..3] of Integer; end;
TR13 = packed record A: array[0..12] of Byte; end;
TX = class(TObject)
  Pad0: array[0..$24-5] of Byte;
  F24: array of array of Boolean;
  F28: array of array of Single;
  F2C: array of array of TR24;
  F30: array of array of TR16;
  F34: array of array of TR13;
  Pad1: array[$38..$88] of Byte;
  F89: Boolean;
  procedure sub_0075CF18;
end;
implementation
procedure TX.sub_0075CF18;
begin
  F24 := nil;
  F28 := nil;
  F2C := nil;
  F30 := nil;
  F34 := nil;
  F89 := False;
end;
end.
