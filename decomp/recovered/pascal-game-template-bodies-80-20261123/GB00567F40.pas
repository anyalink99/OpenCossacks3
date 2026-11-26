unit GB00567F40;
interface
type
TD0055B760 = class(TObject)
  constructor dep_0055B760;
end;
TD0055B760C = class of TD0055B760;
TL = class(TObject)
  Pad0: array[0..$1D-4-1] of Byte;
  F1D: Byte;
  procedure dep_00427C4C(A: Integer);
  procedure dep_00427B9C(A: Boolean);
end;
TLC = class of TL;
TP00567F40 = class(TObject)
  constructor Create(B: Pointer);
end;
TV00567F40 = class(TP00567F40)
  Pad0: array[0..$18-4-1] of Byte;
  F18: Integer;
  F1C: Integer;
  F20: TD0055B760;
  F24: TL;
  F28: Boolean;
  Pad1: array[0..2] of Byte;
  F2C: TL;
  constructor Create;
end;
var dep_0056767C: Pointer;
  dep_0055B568: TD0055B760C;
  dep_004229D8: TLC;
implementation
constructor TD0055B760.dep_0055B760; begin end;
procedure TL.dep_00427C4C(A: Integer); begin end;
procedure TL.dep_00427B9C(A: Boolean); begin end;
constructor TP00567F40.Create(B: Pointer); begin end;
constructor TV00567F40.Create;
begin
  inherited Create(dep_0056767C);
  F18 := 0;
  F1C := 0;
  F20 := dep_0055B568.dep_0055B760;
  F24 := dep_004229D8.Create;
  F24.dep_00427C4C(0);
  F24.dep_00427B9C(True);
  F24.F1D := 1;
  F28 := True;
  F2C := dep_004229D8.Create;
end;
end.
