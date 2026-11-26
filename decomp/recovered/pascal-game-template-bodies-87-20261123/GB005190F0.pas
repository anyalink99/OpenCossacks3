unit GB005190F0;
//keep ["TC0051873C"]
interface
type
TC0051873C = class(TObject)
end;
TX = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  F18: TObject;
  F1C: TObject;
  F20: TObject;
  F24: TObject;
  F28: TObject;
  F2C: TObject;
  procedure sub_005190F0;
end;
implementation
procedure TX.sub_005190F0;
begin
  F24 := TC0051873C.Create;
  F28 := TC0051873C.Create;
  F2C := TC0051873C.Create;
  F18 := F24;
  F1C := F28;
  F20 := F2C;
end;
end.
