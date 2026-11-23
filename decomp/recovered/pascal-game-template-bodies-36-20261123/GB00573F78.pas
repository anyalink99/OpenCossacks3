unit GB00573F78;
interface
type
TW00573F78_0 = class;
TV00573F78 = class;
TW00573F78_0 = class(TObject)

end;
TV00573F78 = class(TObject)
  Pad0: array[0..27] of Byte;
  F20: AnsiString;
  procedure dep_00573FE4(P0: TObject);
  procedure sub_00573F78(const A: AnsiString; B: Integer);
end;
function dep_004C3618(const P0: AnsiString): Boolean;
function dep_004C32FC(const P0: AnsiString; P1: Word; P2: Integer): TW00573F78_0;
implementation
procedure TV00573F78.dep_00573FE4(P0: TObject);
begin end;
function dep_004C3618(const P0: AnsiString): Boolean;
begin Result := False; end;
function dep_004C32FC(const P0: AnsiString; P1: Word; P2: Integer): TW00573F78_0;
begin Result := nil; end;
procedure TV00573F78.sub_00573F78(const A: AnsiString; B: Integer);
var L4: TW00573F78_0;
begin
  if not dep_004C3618(A) then Exit;
  L4 := dep_004C32FC(A, 32, 0);
  try
F20 := A;
dep_00573FE4(L4);
finally
L4.Free;
end;
end;
end.
