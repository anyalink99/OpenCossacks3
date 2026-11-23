unit GB0085B2F0;
interface
type
TW0085B2F0_0 = class;
TV0085B2F0 = class;
TW0085B2F0_0 = class(TObject)

end;
TV0085B2F0 = class(TObject)
  Pad0: array[0..131] of Byte;
  F88: AnsiString;
  procedure dep_0085B350(P0: TObject);
  procedure sub_0085B2F0(const A: AnsiString; B: Integer);
end;
function dep_004C32FC(const P0: AnsiString; P1: Integer; P2: Integer): TW0085B2F0_0;
implementation
procedure TV0085B2F0.dep_0085B350(P0: TObject);
begin end;
function dep_004C32FC(const P0: AnsiString; P1: Integer; P2: Integer): TW0085B2F0_0;
begin Result := nil; end;
procedure TV0085B2F0.sub_0085B2F0(const A: AnsiString; B: Integer);
var L4: TW0085B2F0_0;
begin
  L4 := dep_004C32FC(A, 0, 0);
  try
F88 := A;
dep_0085B350(L4);
finally
L4.Free;
end;
end;
end.
