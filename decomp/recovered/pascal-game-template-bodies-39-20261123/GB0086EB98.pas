unit GB0086EB98;
interface
type TD008986C0 = class(TObject) constructor dep_008986C0; end; TD008986C0C = class of TD008986C0;
type
TW0086EB98_0 = class;
TV0086EB98 = class;
TW0086EB98_0 = class(TObject)

end;
TV0086EB98 = class(TObject)
  Pad0: array[0..11] of Byte;
  F10: AnsiString;
  procedure dep_0086ECD4(P0: Integer);
  procedure sub_0086EB98(const A: AnsiString; B: Integer);
end;
var dep_00894E68: TD008986C0C;
procedure dep_008990CC(P0: TObject; const P1: AnsiString);
function dep_008990A4(P0: TObject; P1: Integer): Integer;
implementation
constructor TD008986C0.dep_008986C0;
begin end;
procedure TV0086EB98.dep_0086ECD4(P0: Integer);
begin end;
procedure dep_008990CC(P0: TObject; const P1: AnsiString);
begin end;
function dep_008990A4(P0: TObject; P1: Integer): Integer;
begin Result := 0; end;
procedure TV0086EB98.sub_0086EB98(const A: AnsiString; B: Integer);
var L4: TW0086EB98_0;
begin
  L4 := TW0086EB98_0(dep_00894E68.dep_008986C0);
  try
F10 := A;
dep_008990CC(L4, A);
dep_0086ECD4(dep_008990A4(L4, 0));
finally
L4.Free;
end;
end;
end.
