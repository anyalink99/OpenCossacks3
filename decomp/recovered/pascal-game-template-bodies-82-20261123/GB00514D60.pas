unit GB00514D60;
interface
type
TI = class(TObject)
  Pad0: array[0..$45-5] of Byte;
  F45: Boolean;
  procedure dep_00514BE8(B: Boolean);
end;
TX = class(TObject)
  function dep_00425DDC: Integer;
  function dep_00514CE0(I: Integer): TI;
  procedure sub_00514D60;
end;
implementation
procedure TI.dep_00514BE8(B: Boolean); begin end;
function TX.dep_00425DDC: Integer; begin Result := 0; end;
function TX.dep_00514CE0(I: Integer): TI; begin Result := nil; end;
procedure TX.sub_00514D60;
var I: Integer;
begin
  for I := dep_00425DDC - 1 downto 0 do begin
    dep_00514CE0(I).dep_00514BE8(False);
    dep_00514CE0(I).F45 := False;
  end;
end;
end.
