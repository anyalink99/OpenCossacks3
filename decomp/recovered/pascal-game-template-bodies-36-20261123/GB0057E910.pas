unit GB0057E910;
interface
type
TW0057E910_0 = class;
TV0057E910 = class;
TW0057E910_0 = class(TObject)

end;
TV0057E910 = class(TObject)
  Pad0: array[0..19] of Byte;
  F18: AnsiString;
  procedure dep_0057E970(P0: TObject);
  procedure sub_0057E910(const A: AnsiString; B: Integer);
end;
function dep_004C32FC(const P0: AnsiString; P1: Word; P2: Integer): TW0057E910_0;
implementation
procedure TV0057E910.dep_0057E970(P0: TObject);
begin end;
function dep_004C32FC(const P0: AnsiString; P1: Word; P2: Integer): TW0057E910_0;
begin Result := nil; end;
procedure TV0057E910.sub_0057E910(const A: AnsiString; B: Integer);
var L4: TW0057E910_0;
begin
  L4 := dep_004C32FC(A, 32, 0);
  try
dep_0057E970(L4);
F18 := A;
finally
L4.Free;
end;
end;
end.
