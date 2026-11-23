unit GB00753AE0;
interface
type
TV00753AE0 = class;
TW00753AE0_1 = class;
TW00753AE0_2 = class;
TV00753AE0 = class(TObject)
  Pad0: array[0..291] of Byte;
  F128: AnsiString;
  function dep_00753820: TW00753AE0_2;
  procedure sub_00753AE0(const A: AnsiString);
end;
TW00753AE0_1 = class(TObject)
  procedure dep_0059B23C(const P0: AnsiString);
end;
TW00753AE0_2 = class(TObject)
  Pad0: array[0..235] of Byte;
  FF0: TW00753AE0_1;
end;
implementation
function TV00753AE0.dep_00753820: TW00753AE0_2;
begin Result := nil; end;
procedure TW00753AE0_1.dep_0059B23C(const P0: AnsiString);
begin end;
procedure TV00753AE0.sub_00753AE0(const A: AnsiString);
begin
  F128 := A;
  dep_00753820.FF0.dep_0059B23C(A);
end;
end.
