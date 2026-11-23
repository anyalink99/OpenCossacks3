unit GB008627F4;
interface
type
TV008627F4 = class;
TW008627F4_1 = class;
TV008627F4 = class(TObject)
  Pad0: array[0..27] of Byte;
  F20: AnsiString;
  procedure dep_0086333C(P0: TObject);
  procedure sub_008627F4(const A: AnsiString; B: Integer);
end;
TW008627F4_1 = class(TObject)

end;
function dep_004C32FC(const P0: AnsiString; P1: Word; P2: Integer): TW008627F4_1;
implementation
procedure TV008627F4.dep_0086333C(P0: TObject);
begin end;
function dep_004C32FC(const P0: AnsiString; P1: Word; P2: Integer): TW008627F4_1;
begin Result := nil; end;
procedure TV008627F4.sub_008627F4(const A: AnsiString; B: Integer);
var L4: TW008627F4_1;
begin
  F20 := A;
  L4 := dep_004C32FC(A, 65535, 0);
  try
dep_0086333C(L4);
finally
L4.Free;
end;
end;
end.
