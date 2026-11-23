unit GB005516BC;
interface
type
TW005516BC_0 = class;
TV005516BC = class;
TW005516BC_0 = class(TObject)

end;
TV005516BC = class(TObject)
  Pad0: array[0..19] of Byte;
  F18: AnsiString;
  procedure dep_00551610(P0: TObject);
  procedure sub_005516BC(const A: AnsiString; B: Integer);
end;
function dep_004C32FC(const P0: AnsiString; P1: Word; P2: Integer): TW005516BC_0;
implementation
procedure TV005516BC.dep_00551610(P0: TObject);
begin end;
function dep_004C32FC(const P0: AnsiString; P1: Word; P2: Integer): TW005516BC_0;
begin Result := nil; end;
procedure TV005516BC.sub_005516BC(const A: AnsiString; B: Integer);
var L4: TW005516BC_0;
begin
  L4 := dep_004C32FC(A, 32, 0);
  try
dep_00551610(L4);
F18 := A;
finally
L4.Free;
end;
end;
end.
