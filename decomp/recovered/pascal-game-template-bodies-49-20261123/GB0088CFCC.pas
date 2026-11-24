unit GB0088CFCC;
interface
type
TV0088CFCC = class;
TW0088CFCC_1 = class;
TV0088CFCC = class(TObject)
  Pad0: array[0..239] of Byte;
  FF4: TW0088CFCC_1;
  FF8: AnsiString;
  FFC: Integer;
  procedure sub_0088CFCC(const A: AnsiString);
end;
TW0088CFCC_1 = class(TObject)
  function dep_004F20B4(const P0: AnsiString): Integer;
end;
implementation
function TW0088CFCC_1.dep_004F20B4(const P0: AnsiString): Integer;
begin Result := 0; end;
procedure TV0088CFCC.sub_0088CFCC(const A: AnsiString);
var L0: Integer;
begin
  if FF4 <> nil then begin
L0 := FF4.dep_004F20B4(A);
end else begin
L0 := 0;
end;
  FF8 := A;
  if L0 = FFC then Exit;
  FFC := L0;
end;
end.
