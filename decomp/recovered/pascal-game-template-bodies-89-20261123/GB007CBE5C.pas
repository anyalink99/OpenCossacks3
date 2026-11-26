//@TS.sub_007CBE5C
unit GB007CBE5C;
interface
type
TP = class(TObject)
  Pad: array[0..$3C-5] of Byte;
  F3C: Integer;
  function dep_00846754(K: Integer): Boolean;
end;
TQ = class(TObject)
  F4: Integer;
  F8: Integer;
  FC: Integer;
end;
TS = class(TObject)
  Pad: array[0..$C8-5] of Byte;
  FC8: TP;
  FCC: Integer;
  FD0: Integer;
  FD4: TQ;
  function sub_007CBE5C: Integer;
end;
implementation
function TP.dep_00846754(K: Integer): Boolean; begin Result := False; end;
function TS.sub_007CBE5C: Integer;
var P: TP;
begin
  Self := Self;
  Self := Self;
  P := FC8;
  if P.dep_00846754(P.F3C) then Result := FD4.FC else Result := 0;
end;
end.
