unit GB00753AB4;
interface
type
TW00753AB4_0 = class;
TW00753AB4_1 = class;
TV00753AB4 = class;
TW00753AB4_0 = class(TObject)
  procedure dep_0051186C(const P0: AnsiString);
end;
TW00753AB4_1 = class(TObject)
  Pad0: array[0..195] of Byte;
  FC8: TW00753AB4_0;
end;
TV00753AB4 = class(TObject)
  Pad0: array[0..283] of Byte;
  F120: AnsiString;
  function dep_00753820: TW00753AB4_1;
  procedure sub_00753AB4(const A: AnsiString);
end;
implementation
procedure TW00753AB4_0.dep_0051186C(const P0: AnsiString);
begin end;
function TV00753AB4.dep_00753820: TW00753AB4_1;
begin Result := nil; end;
procedure TV00753AB4.sub_00753AB4(const A: AnsiString);
begin
  dep_00753820.FC8.dep_0051186C(A);
  F120 := A;
end;
end.
