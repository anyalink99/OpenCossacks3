unit GB00543A24;
interface
type
TW00543A24_0 = class;
TV00543A24 = class;
TW00543A24_0 = class(TObject)

end;
TV00543A24 = class(TObject)
  procedure dep_00543620(P0: TObject);
  procedure sub_00543A24(A: AnsiString);
end;
function dep_004C32FC(const P0: AnsiString; P1: Word; P2: Integer): TW00543A24_0;
implementation
procedure TV00543A24.dep_00543620(P0: TObject);
begin end;
function dep_004C32FC(const P0: AnsiString; P1: Word; P2: Integer): TW00543A24_0;
begin Result := nil; end;
procedure TV00543A24.sub_00543A24(A: AnsiString);
var L8: TW00543A24_0;
begin
  try
L8 := dep_004C32FC(A, 32, 0);
dep_00543620(L8);
finally
L8.Free;
end;
end;
end.
