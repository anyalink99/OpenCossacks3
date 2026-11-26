unit GB007708E8;
interface
type
TP = class(TObject)
  Pad0: array[0..$180-5] of Byte;
  F180: Integer;
end;
TQ = class(TObject)
  function dep_00863E74(I: Integer): AnsiString;
end;
TX = class(TObject)
  Pad0: array[0..$2C0-5] of Byte;
  F2C0: TQ;
  function sub_007708E8(P: TP): AnsiString;
end;
implementation
function TQ.dep_00863E74(I: Integer): AnsiString; begin end;
function TX.sub_007708E8(P: TP): AnsiString;
begin
  if (P = nil) or (F2C0 = nil) then Result := ''
  else Result := F2C0.dep_00863E74(P.F180);
end;
end.
