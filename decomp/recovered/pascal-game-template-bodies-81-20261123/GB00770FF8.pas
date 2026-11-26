unit GB00770FF8;
//sym TX.sub_00770FF8
interface
type
TO1 = class(TObject)
  F4: Integer;
  F8: AnsiString;
end;
TD00404544 = class(TO1) constructor dep_00404544; end;
TD00404544C = class of TD00404544;
TL = class(TObject)
  function dep_0089DD90(O: TObject): Integer;
end;
TX = class(TObject)
  Pad0: array[0..$39C-5] of Byte;
  F39C: TL;
  function dep_007710C0(const S: AnsiString): Integer;
  function dep_007712F0(I: Integer): TO1;
  function sub_00770FF8(const S: AnsiString; B: Boolean; N: Integer): Integer;
end;
var dep_0076B07C: TD00404544C;
implementation
constructor TD00404544.dep_00404544; begin end;
function TL.dep_0089DD90(O: TObject): Integer; begin Result := 0; end;
function TX.dep_007710C0(const S: AnsiString): Integer; begin Result := 0; end;
function TX.dep_007712F0(I: Integer): TO1; begin Result := nil; end;
function TX.sub_00770FF8(const S: AnsiString; B: Boolean; N: Integer): Integer;
var O: TO1;
begin
  Result := Result; O := O; O := O;
  if B then begin
    Result := dep_007710C0(S);
    O := dep_007712F0(Result);
  end else begin
    Result := -1;
    O := nil;
  end;
  if O = nil then begin
    O := dep_0076B07C.dep_00404544;
    Result := F39C.dep_0089DD90(O);
  end;
  O.F8 := S;
  O.F4 := N;
end;
end.
