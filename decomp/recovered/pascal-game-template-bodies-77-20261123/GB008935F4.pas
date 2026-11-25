unit GB008935F4;
interface
type
TIt = class(TObject)
  F4: AnsiString;
  F8: Int64;
  function dep_00892900: AnsiString;
end;
TArr = array[0..1000] of TIt;
PArr = ^TArr;
TL = class(TObject)
  F4: Integer;
  F8: PArr;
  FC: Integer;
end;
TV008935F4 = class(TObject)
  Pad0: array[0..$24-$4-1] of Byte;
  F24: TL;
  function sub_008935F4(A: AnsiString; Flag: Boolean; N: Integer): TIt;
end;
function dep_0040BE30(const S1, S2: AnsiString): Boolean;
function dep_00892598(const S: AnsiString): AnsiString;
implementation
function dep_0040BE30(const S1, S2: AnsiString): Boolean; begin Result := False; end;
function dep_00892598(const S: AnsiString): AnsiString; begin end;
function TIt.dep_00892900: AnsiString; begin end;
function TV008935F4.sub_008935F4(A: AnsiString; Flag: Boolean; N: Integer): TIt;
var S1, S2: AnsiString;
  I: Integer;
  T: TIt;
begin
  Result := nil;
  if Flag then
    S1 := dep_00892598(A)
  else
    S1 := A;
  for I := 0 to F24.FC - 1 do
  begin
    T := F24.F8^[I];
    if Flag then
      S2 := T.dep_00892900
    else
      S2 := T.F4;
    if dep_0040BE30(S1, S2) and (N = T.F8) then
    begin
      Result := T;
      Break;
    end;
  end;
end;
end.
