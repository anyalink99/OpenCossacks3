unit GB0080C09C;
interface
type
TW0080C09C_0 = class;
TV0080C09C = class;
TW0080C09C_0 = class(TObject)

end;
TV0080C09C = class(TObject)
  Pad0: array[0..19] of Byte;
  F18: AnsiString;
  procedure dep_0080C0FC(P0: TObject);
  procedure sub_0080C09C(const A: AnsiString; B: Integer);
end;
function dep_004C32FC(const P0: AnsiString; P1: Word; P2: Integer): TW0080C09C_0;
implementation
procedure TV0080C09C.dep_0080C0FC(P0: TObject);
begin end;
function dep_004C32FC(const P0: AnsiString; P1: Word; P2: Integer): TW0080C09C_0;
begin Result := nil; end;
procedure TV0080C09C.sub_0080C09C(const A: AnsiString; B: Integer);
var L4: TW0080C09C_0;
begin
  L4 := dep_004C32FC(A, 32, 0);
  try
dep_0080C0FC(L4);
F18 := A;
finally
L4.Free;
end;
end;
end.
