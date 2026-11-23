unit GB005A6994;
interface
type
TW005A6994_0 = class;
TV005A6994 = class;
TW005A6994_0 = class(TObject)

end;
TV005A6994 = class(TObject)
  Pad0: array[0..19] of Byte;
  F18: AnsiString;
  procedure dep_005A6A00(P0: TObject);
  procedure sub_005A6994(const A: AnsiString; B: Integer);
end;
function dep_004C3618(const P0: AnsiString): Boolean;
function dep_004C32FC(const P0: AnsiString; P1: Word; P2: Integer): TW005A6994_0;
implementation
procedure TV005A6994.dep_005A6A00(P0: TObject);
begin end;
function dep_004C3618(const P0: AnsiString): Boolean;
begin Result := False; end;
function dep_004C32FC(const P0: AnsiString; P1: Word; P2: Integer): TW005A6994_0;
begin Result := nil; end;
procedure TV005A6994.sub_005A6994(const A: AnsiString; B: Integer);
var L4: TW005A6994_0;
begin
  if not dep_004C3618(A) then Exit;
  try
L4 := dep_004C32FC(A, 32, 0);
dep_005A6A00(L4);
F18 := A;
finally
L4.Free;
end;
end;
end.
