unit GB007CA870;
interface
type
TB = class(TObject)
  Pad0: array[0..$1B-5] of Byte;
  F1B: Boolean;
end;
TA = class(TObject)
  Pad0: array[0..$4C-5] of Byte;
  F4C: TB;
  function dep_00846754(B: TB): Boolean;
end;
TX = class(TObject)
  Pad0: array[0..$A0-5] of Byte;
  FA0: Boolean;
  Pad1: array[0..$C8-$A1-1] of Byte;
  FC8: TA;
  function sub_007CA870: Boolean;
end;
implementation
function TA.dep_00846754(B: TB): Boolean; begin Result := False; end;
function TX.sub_007CA870: Boolean;
begin
  Result := FA0 and FC8.dep_00846754(FC8.F4C) and FC8.F4C.F1B;
end;
end.
