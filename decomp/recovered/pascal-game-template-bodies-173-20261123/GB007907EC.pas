//7907EC 153 XPlayer.sub_007907EC TX.sub_007907EC
unit GB007907EC;
interface
type
TI = class(TObject)
  Pad0: array[0..$1C-$4-1] of Byte;
  F1C: Byte;
end;
TX = class(TObject)
  function dep_0078F90C(const S: AnsiString): TI;
  function dep_0078FFF4: Integer;
  function dep_0078F8E4(I: Integer): TI;
  function sub_007907EC(S: AnsiString): TI;
end;
implementation
function TX.dep_0078F90C(const S: AnsiString): TI; begin Result := nil; end;
function TX.dep_0078FFF4: Integer; begin Result := 0; end;
function TX.dep_0078F8E4(I: Integer): TI; begin Result := nil; end;
function TX.sub_007907EC(S: AnsiString): TI;
var I, N: Integer;
begin
  Result := dep_0078F90C(S);
  if (Result <> nil) and (Result.F1C = 2) then Exit;
  N := dep_0078FFF4;
  for I := 0 to N - 1 do
    if dep_0078F8E4(I).F1C = 2 then
    begin
      Result := dep_0078F8E4(I);
      Exit;
    end;
end;
end.
