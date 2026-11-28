unit GB0060F6DCA;
interface
type
  Int64Rec = packed record
    Lo, Hi: Cardinal;
  end;
var
  dep_009048D4: Integer;
  dep_009048D8: Integer;
  G: Int64 absolute dep_009048D4;
function dep_008484AC(A, B: Integer): Int64;
procedure sub_0060F6DC(X: Int64);
implementation
function dep_008484AC(A, B: Integer): Int64; begin Result := 0; end;
procedure sub_0060F6DC(X: Int64);
begin
  G := dep_008484AC(Int64Rec(X).Lo, Int64Rec(X).Hi);
end;
initialization
  dep_009048D8 := 0;
end.
