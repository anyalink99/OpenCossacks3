unit GB007E8A94;
interface
type
TI = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: AnsiString;
end;
TIArr = array[0..0] of TI;
PIArr = ^TIArr;
TL = class(TObject)
  F4: Integer;
  F8: PIArr;
end;
TX = class(TObject)
  F4: TL;
  function dep_007E89FC(const S: AnsiString): Integer;
  function dep_007E89CC: TI;
  function sub_007E8A94(const S: AnsiString): TI;
end;
implementation
function TX.dep_007E89FC(const S: AnsiString): Integer; begin Result := 0; end;
function TX.dep_007E89CC: TI; begin Result := nil; end;
function TX.sub_007E8A94(const S: AnsiString): TI;
var I: Integer;
begin
  I := dep_007E89FC(S);
  if I = -1 then begin
    Result := dep_007E89CC;
    Result.FC := S;
  end else
    Result := F4.F8^[I];
end;
end.
