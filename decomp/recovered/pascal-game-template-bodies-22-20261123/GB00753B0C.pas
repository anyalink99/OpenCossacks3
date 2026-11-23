unit GB00753B0C;
interface
type
TV00753B0C = class;
TW00753B0C_1 = class;
TW00753B0C_2 = class;
TV00753B0C = class(TObject)
  Pad0: array[0..287] of Byte;
  F124: AnsiString;
  function dep_00753820: TW00753B0C_2;
  procedure sub_00753B0C(const A: AnsiString);
end;
TW00753B0C_1 = class(TObject)
  procedure dep_007994DC(const P0: AnsiString);
end;
TW00753B0C_2 = class(TObject)
  Pad0: array[0..307] of Byte;
  F138: TW00753B0C_1;
end;
implementation
function TV00753B0C.dep_00753820: TW00753B0C_2;
begin Result := nil; end;
procedure TW00753B0C_1.dep_007994DC(const P0: AnsiString);
begin end;
procedure TV00753B0C.sub_00753B0C(const A: AnsiString);
begin
  F124 := A;
  dep_00753820.F138.dep_007994DC(A);
end;
end.
