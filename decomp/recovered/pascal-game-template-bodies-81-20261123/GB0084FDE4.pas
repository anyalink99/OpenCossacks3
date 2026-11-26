unit GB0084FDE4;
interface
type
TK = class(TObject) public
  FPad: array[0..$13] of Byte; F18: Byte;
end;
TA = class(TObject) public
  FPad: array[0..$1B] of Byte; F20: TObject;
end;
TXCliffBlockSet = class(TObject) public
  FPad: array[0..$38F] of Byte; F394, F398, F39C, F3A0: AnsiString; F3A4: TA;
  function GetCurrentLibMatName: AnsiString;
end;
function dep_00576F90(O: TObject): TK;
implementation
function dep_00576F90(O: TObject): TK; begin Result := nil; end;
function TXCliffBlockSet.GetCurrentLibMatName: AnsiString;
begin
  case dep_00576F90(F3A4.F20).F18 of
    0: Result := F394;
    1: Result := F398;
    2: Result := F39C;
    3: Result := F3A0;
  end;
end;
end.
