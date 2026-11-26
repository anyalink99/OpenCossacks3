unit GB005E23F0;
interface
type
TN = class(TObject)
  Pad0: array[0..$10-5] of Byte;
  F10: Byte;
  function dep_005DE22C(A, C: Integer; B: Byte): AnsiString;
end;
TO1 = class(TObject)
  Pad0: array[0..$50-5] of Byte;
  F50: TN;
end;
TX = class(TObject)
  Pad0: array[0..$10-5] of Byte;
  F10: Integer;
  F14: Integer;
  function dep_005E23E0: TO1;
  function sub_005E23F0: AnsiString;
end;
implementation
function TN.dep_005DE22C(A, C: Integer; B: Byte): AnsiString; begin end;
function TX.dep_005E23E0: TO1; begin Result := nil; end;
function TX.sub_005E23F0: AnsiString;
var O: TO1;
begin
  O := dep_005E23E0;
  if (O <> nil) and (O.F50 <> nil) then
    Result := O.F50.dep_005DE22C(F10, F14, O.F50.F10)
  else
    Result := '';
end;
end.
