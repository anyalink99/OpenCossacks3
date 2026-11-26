unit GB005F0D28;
interface
type
TI = class(TObject)
  Pad0: array[0..$14-5] of Byte;
  F14: AnsiString;
end;
TL = class(TObject)
  F4: Integer;
  F8: Integer;
  function dep_00424D50(I: Integer): TI;
end;
TX = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  F18: TL;
  function sub_005F0D28(S: AnsiString): TI;
end;
function dep_0040BE30(const A, B: AnsiString): Boolean;
implementation
function TL.dep_00424D50(I: Integer): TI; begin Result := nil; end;
function dep_0040BE30(const A, B: AnsiString): Boolean; begin Result := False; end;
function TX.sub_005F0D28(S: AnsiString): TI;
var I: Integer;
begin
  for I := F18.F8 - 1 downto 0 do begin
    Result := F18.dep_00424D50(I);
    if dep_0040BE30(Result.F14, S) then Exit;
  end;
  Result := nil;
end;
end.
