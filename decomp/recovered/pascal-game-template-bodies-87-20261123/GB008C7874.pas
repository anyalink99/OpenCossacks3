unit GB008C7874;
interface
type
TQ4 = class(TObject)
  Pad0: array[0..$28-5] of Byte;
  F28: array of Integer;
end;
TQ = class(TObject)
  F4: TQ4;
end;
TX = class(TObject)
  function dep_008C70D8: TQ;
  procedure M(Sender: TObject; Line: Integer; var Special: Boolean; var FG, BG: Integer);
end;
implementation
function TX.dep_008C70D8: TQ; begin Result := nil; end;
procedure TX.M(Sender: TObject; Line: Integer; var Special: Boolean; var FG, BG: Integer);
var Q: TQ; I: Integer;
begin
  Dec(Line);
  Q := dep_008C70D8;
  for I := High(Q.F4.F28) downto 0 do
    if Q.F4.F28[I] = Line then begin
      Special := True;
      BG := $FF;
      FG := $FFFFFF;
    end;
end;
end.
