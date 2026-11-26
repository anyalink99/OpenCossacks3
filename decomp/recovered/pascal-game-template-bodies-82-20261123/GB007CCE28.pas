unit GB007CCE28;
{$G+}
interface
uses GC007CCE28;
type
TR = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: Integer;
end;
TM = class(TObject)
  function dep_00862030(A: Integer): TR;
end;
TN = class(TObject)
  Pad0: array[0..$78-5] of Byte;
  F78: TM;
end;
TG = class(TObject)
  Pad0: array[0..$50-5] of Byte;
  F50: TN;
end;
TQ = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: Integer;
end;
TA = class(TObject)
  Pad0: array[0..$34-5] of Byte;
  F34: TQ;
  function dep_00846754(Q: TQ): Boolean;
end;
TX = class(TObject)
  Pad0: array[0..$C8-5] of Byte;
  FC8: TA;
  function sub_007CCE28: Integer;
end;
implementation
function TM.dep_00862030(A: Integer): TR; begin Result := nil; end;
function TA.dep_00846754(Q: TQ): Boolean; begin Result := False; end;
function TX.sub_007CCE28: Integer;
var T: TR;
begin
  Result := 0;
  if FC8.dep_00846754(FC8.F34) then begin
    T := TG(dep_008FA508).F50.F78.dep_00862030(FC8.F34.FC);
    if T <> nil then Result := T.FC;
  end;
end;
end.
