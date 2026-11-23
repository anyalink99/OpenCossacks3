unit GB00753EA8;
interface
type
TV00753EA8 = class;
TW00753EA8_1 = class;
TW00753EA8_2 = class;
TW00753EA8_3 = class;
TW00753EA8_4 = class;
TV00753EA8 = class(TObject)
  Pad0: array[0..15] of Byte;
  F14: TW00753EA8_1;
  Pad1: array[0..307] of Byte;
  F14C: AnsiString;
  procedure sub_00753EA8(const A: AnsiString);
end;
TW00753EA8_1 = class(TObject)
  function dep_007101F0: TW00753EA8_4;
end;
TW00753EA8_2 = class(TObject)
  procedure dep_0085B2F0(const P0: AnsiString);
end;
TW00753EA8_3 = class(TObject)
  Pad0: array[0..395] of Byte;
  F190: TW00753EA8_2;
end;
TW00753EA8_4 = class(TObject)
  Pad0: array[0..191] of Byte;
  FC4: TW00753EA8_3;
end;
implementation
function TW00753EA8_1.dep_007101F0: TW00753EA8_4;
begin Result := nil; end;
procedure TW00753EA8_2.dep_0085B2F0(const P0: AnsiString);
begin end;
procedure TV00753EA8.sub_00753EA8(const A: AnsiString);
begin
  if F14 = nil then Exit;
  F14C := A;
  F14.dep_007101F0.FC4.F190.dep_0085B2F0(F14C);
end;
end.
