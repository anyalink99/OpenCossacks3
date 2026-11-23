unit GB006C7FDC;
interface
type
TW006C7FDC_0 = class;
TW006C7FDC_1 = class;
TW006C7FDC_2 = class;
TW006C7FDC_0 = class(TObject)
  Pad0: array[0..395] of Byte;
  F190: TW006C7FDC_1;
end;
TW006C7FDC_1 = class(TObject)
  procedure dep_00738908(P0: Integer; var P1);
end;
TW006C7FDC_2 = class(TObject)
  Pad0: array[0..71] of Byte;
  F4C: TW006C7FDC_0;
end;
TV006C7FDC = class(TObject) procedure sub_006C7FDC(A: Integer; B: Integer; S0: Integer); end;
function dep_00705944: TW006C7FDC_2;
procedure dep_0040CFE0(const P0: AnsiString);
implementation
procedure TW006C7FDC_1.dep_00738908(P0: Integer; var P1);
begin end;
function dep_00705944: TW006C7FDC_2;
begin Result := nil; end;
procedure dep_0040CFE0(const P0: AnsiString);
begin end;
procedure TV006C7FDC.sub_006C7FDC(A: Integer; B: Integer; S0: Integer);
var L4: AnsiString;
begin
  try
dep_00705944.F4C.F190.dep_00738908(S0, L4);
dep_0040CFE0(L4);
except

end;
end;
end.
