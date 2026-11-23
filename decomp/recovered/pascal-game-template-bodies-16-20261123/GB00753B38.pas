unit GB00753B38;
interface
type
TV00753B38 = class;
TW00753B38_1 = class;
TV00753B38 = class(TObject)
  Pad0: array[0..15] of Byte;
  F14: TW00753B38_1;
  Pad1: array[0..275] of Byte;
  F12C: AnsiString;
  procedure sub_00753B38(const A: AnsiString);
end;
TW00753B38_1 = class(TObject)
  function dep_00710280: Integer;
end;
procedure dep_007AEA0C(P0: Integer; const P1: AnsiString);
implementation
function TW00753B38_1.dep_00710280: Integer;
begin Result := 0; end;
procedure dep_007AEA0C(P0: Integer; const P1: AnsiString);
begin end;
procedure TV00753B38.sub_00753B38(const A: AnsiString);
begin
  F12C := A;
  if F14.dep_00710280 = 0 then Exit;
  dep_007AEA0C(F14.dep_00710280, A);
end;
end.
