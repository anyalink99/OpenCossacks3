unit GB007C6368;
interface
type
T154 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Pointer;
  function dep_00870094(A: Integer): Pointer;
end;
T50 = class(TObject)
  Pad0: array[0..$154-4-1] of Byte;
  F154: T154;
end;
TG = class(TObject)
  Pad0: array[0..$50-4-1] of Byte;
  F50: T50;
end;
TD4 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Pointer;
  procedure dep_0086FB08(const S: AnsiString; A, B: Byte);
end;
T3C = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Integer;
  F10: Byte;
  Pad1: array[0..2] of Byte;
  F14: AnsiString;
  F18: Integer;
  F1C: Byte;
  F1D: Byte;
end;
TX = class(TObject)
  Pad0: array[0..$D4-4-1] of Byte;
  FD4: TD4;
  procedure dep_007C7794(A: Byte);
  procedure dep_007C804C(A: Integer; B: Boolean; C: Integer);
  procedure sub_007C6368(P: T3C);
end;
var dep_008FC414: ^TG;
implementation
function T154.dep_00870094(A: Integer): Pointer; begin end;
procedure TD4.dep_0086FB08(const S: AnsiString; A, B: Byte); begin end;
procedure TX.dep_007C7794(A: Byte); begin end;
procedure TX.dep_007C804C(A: Integer; B: Boolean; C: Integer); begin end;
procedure TX.sub_007C6368(P: T3C);
begin
  dep_007C7794(P.F10);
  dep_007C804C(P.FC, P.F1D = 2, 1);
  FD4.FC := dep_008FC414^.F50.F154.dep_00870094(P.F18);
  if FD4.FC = nil then
    FD4.FC := dep_008FC414^.F50.F154.FC;
  if Length(P.F14) > 0 then
    FD4.dep_0086FB08(P.F14, P.F1C, P.F1D);
end;
end.
