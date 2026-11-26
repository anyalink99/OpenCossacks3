unit GB00791EA4;
interface
type
TA = class(TObject) public
  FPad: array[0..$17] of Byte; F1C: Byte; FPad2: array[0..$16] of Byte; F34: Integer;
end;
TS = class(TObject) public
  FPad: array[0..$F] of Byte; F14: TA; FPad2: array[0..$CB] of Byte; FE4: Integer;
  function dep_007B1F4C: Integer;
  function sub_00791EA4: Boolean;
end;
implementation
function TS.dep_007B1F4C: Integer; begin Result := 0; end;
function TS.sub_00791EA4: Boolean;
begin
  if F14.F1C = 1 then begin
    Result := False;
    Exit;
  end else if F14.F1C = 3 then
    Result := (F14.F34 > FE4) and (FE4 < dep_007B1F4C * 2)
  else
    Result := (F14.F34 > FE4) and (FE4 < dep_007B1F4C);
end;
end.
