unit GB005E2430;
// sym: TX.sub_005E2430
interface
type
TQ = class(TObject)
  Pad: array[4..$F] of Byte; F10: Byte;
  function dep_005DE22C(A, B: Integer; C: Byte): string;
end;
TP = class(TObject) Pad: array[4..$4F] of Byte; F50: TQ; end;
TX = class(TObject)
  F4, F8, FC, F10, F14, F18, F1C, F20, F24: Integer;
  function dep_005E23E0: TP;
  function sub_005E2430: string;
end;
implementation
function TQ.dep_005DE22C(A, B: Integer; C: Byte): string; begin end;
function TX.dep_005E23E0: TP; begin Result := nil; end;
function TX.sub_005E2430: string;
var O: TP;
begin
  O := dep_005E23E0;
  if (O <> nil) and (O.F50 <> nil) then
    Result := O.F50.dep_005DE22C(F10, F24, O.F50.F10)
  else Result := '';
end;
end.
