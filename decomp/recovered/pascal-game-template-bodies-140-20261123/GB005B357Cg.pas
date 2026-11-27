unit GB005B357Cg;
interface
type
TI = class(TObject) F4: Integer; F8: AnsiString; end;
TL = class(TObject) Pad: array[4..$B] of Byte; FC: Integer; end;
TX = class(TObject)
  F4: TL;
  function dep_005B35F4(I: Integer): TI;
  function sub_005B357C(const S: AnsiString): Integer;
end;
function dep_0040BE30(const A, B: AnsiString): Boolean;
implementation
function dep_0040BE30(const A, B: AnsiString): Boolean; begin Result := False; end;
function TX.dep_005B35F4(I: Integer): TI; begin Result := nil; end;
function TX.sub_005B357C(const S: AnsiString): Integer;
label Found;
var I: Integer;
begin
  for I := F4.FC - 1 downto 0 do
    if dep_0040BE30(dep_005B35F4(I).F8, S) then begin
      goto Found;
    end;
  I := -1;
Found:
  Result := I;
end;
end.
