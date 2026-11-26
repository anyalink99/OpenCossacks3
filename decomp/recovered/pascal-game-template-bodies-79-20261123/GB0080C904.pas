unit GB0080C904;
interface
type
TA0 = class(TObject)
  Pad0: array[0..55] of Byte;
  F3C: AnsiString;
end;
TIt = class(TObject)
  Pad0: array[0..155] of Byte;
  FA0: TA0;
  FA4: Integer;
  FA8: AnsiString;
end;
PArr = ^TArr;
TArr = array[0..1000] of TIt;
TL = class(TObject)
  F4: Integer;
  F8: PArr;
end;
TV0080C904 = class(TObject)
  F4: TL;
  function dep_0080CA14: Integer;
  function M(A, B: AnsiString): TIt;
end;
function dep_0040BE30(const A, B: AnsiString): Boolean;
implementation
function TV0080C904.dep_0080CA14: Integer; begin Result := 0; end;
function dep_0040BE30(const A, B: AnsiString): Boolean; begin Result := False; end;
function TV0080C904.M(A, B: AnsiString): TIt;
var I: Integer;
begin
  Result := nil;
  for I := 0 to dep_0080CA14 - 1 do
    if ((A = '') or dep_0040BE30(F4.F8^[I].FA8, A)) and
       ((B = '') or dep_0040BE30(F4.F8^[I].FA0.F3C, B)) then
    begin
      Result := F4.F8^[I];
      Break;
    end;
end;
end.
