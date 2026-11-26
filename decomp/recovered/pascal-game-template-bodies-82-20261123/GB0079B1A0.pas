unit GB0079B1A0;
interface
type
TS = class(TObject)
  Pad0: array[0..$1C-5] of Byte;
  F1C: Byte;
end;
TI = class(TObject)
  Pad0: array[0..$14-5] of Byte;
  F14: TS;
end;
TX = class(TObject)
  function dep_0079AF6C: Integer;
  function dep_0079AF38(I: Integer): TI;
  function sub_0079B1A0(B: Byte): Boolean;
end;
implementation
function TX.dep_0079AF6C: Integer; begin Result := 0; end;
function TX.dep_0079AF38(I: Integer): TI; begin Result := nil; end;
function TX.sub_0079B1A0(B: Byte): Boolean;
var I: Integer;
begin
  Result := False;
  for I := dep_0079AF6C - 1 downto 0 do
    if dep_0079AF38(I).F14.F1C = B then begin
      Result := True;
      Break;
    end;
end;
end.
