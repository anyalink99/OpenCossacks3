unit GB007F9028;
//sym TX.sub_007F9028
//size 116
interface
type
TR = class(TObject)
  function dep_00896BAC(const N: AnsiString; X: Integer; Def: Integer): AnsiString;
end;
TX = class(TObject)
  Pad0: array[0..$50-5] of Byte;
  F50: Byte;
  function sub_007F9028(R: TR): Boolean;
end;
var dep_008FA61C: Pointer;
function dep_00895358(var T: Pointer; K: Integer; const S: AnsiString): Byte;
implementation
function TR.dep_00896BAC(const N: AnsiString; X: Integer; Def: Integer): AnsiString; begin end;
function dep_00895358(var T: Pointer; K: Integer; const S: AnsiString): Byte; begin Result := 0; end;
function TX.sub_007F9028(R: TR): Boolean;
begin
  Result := False;
  if R <> nil then begin
    F50 := dep_00895358(dep_008FA61C, 1, R.dep_00896BAC('Sorting', 0, F50));
    Result := True;
  end;
end;
end.
