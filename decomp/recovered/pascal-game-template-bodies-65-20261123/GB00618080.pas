unit GB00618080;
interface
type TD00617344 = class(TObject) constructor dep_00617344(P0: TObject); end; TD00617344C = class of TD00617344;
type
TV00618080 = class;
TP00618080 = class(TObject) constructor Create; end;
TV00618080 = class(TP00618080)
  Pad0: array[0..7] of Byte;
  FC: Integer;
  F10: Integer;
  F14: Integer;
  F18: Integer;
  F1C: Byte;
  Pad1: array[0..2] of Byte;
  F20: TD00617344;
  Pad2: array[0..3] of Byte;
  F28: Double;
  constructor Create;
end;
var dep_0061204C: TD00617344C;
implementation
constructor TD00617344.dep_00617344(P0: TObject);
begin end;
constructor TP00618080.Create;
begin end;
constructor TV00618080.Create;
begin
  inherited Create;
  FC := 0;
  F10 := -1;
  F14 := 500;
  F18 := 0;
  F1C := 1;
  F20 := dep_0061204C.dep_00617344(Self);
  F28 := 0;
end;
end.
