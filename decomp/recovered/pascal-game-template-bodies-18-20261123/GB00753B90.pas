unit GB00753B90;
interface
type
TV00753B90 = class;
TW00753B90_1 = class;
TW00753B90_2 = class;
TW00753B90_3 = class;
TW00753B90_4 = class;
TV00753B90 = class(TObject)
  Pad0: array[0..15] of Byte;
  F14: TW00753B90_4;
  function dep_00753BF8: AnsiString;
  procedure sub_00753B90(A: TW00753B90_1; B: Integer);
end;
TW00753B90_1 = class(TObject)
  function dep_0040BE30(const P0: AnsiString): Boolean;
end;
TW00753B90_2 = class(TObject)
  procedure dep_00862854(P0: TObject);
end;
TW00753B90_3 = class(TObject)
  Pad0: array[0..23] of Byte;
  F1C: TW00753B90_2;
end;
TW00753B90_4 = class(TObject)
  Pad0: array[0..395] of Byte;
  F190: TW00753B90_3;
end;
implementation
function TV00753B90.dep_00753BF8: AnsiString;
begin Result := ''; end;
function TW00753B90_1.dep_0040BE30(const P0: AnsiString): Boolean;
begin Result := False; end;
procedure TW00753B90_2.dep_00862854(P0: TObject);
begin end;
procedure TV00753B90.sub_00753B90(A: TW00753B90_1; B: Integer);
var L4: AnsiString;
begin
  L4 := dep_00753BF8;
  if A.dep_0040BE30(L4) then Exit;
  F14.F190.F1C.dep_00862854(A);
end;
end.
