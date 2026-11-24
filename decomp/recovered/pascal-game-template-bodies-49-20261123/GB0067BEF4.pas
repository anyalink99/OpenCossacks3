unit GB0067BEF4;
interface
type
TW0067BEF4_0 = class;
TW0067BEF4_1 = class;
TW0067BEF4_2 = class;
TW0067BEF4_0 = class(TObject)
  Pad0: array[0..783] of Byte;
  F314: AnsiString;
end;
TW0067BEF4_1 = class(TObject)
  Pad0: array[0..71] of Byte;
  F4C: TW0067BEF4_2;
end;
TW0067BEF4_2 = class(TObject)
  function dep_00710248: TW0067BEF4_0;
end;
TV0067BEF4 = class(TObject) procedure sub_0067BEF4(A: Integer; B: Integer; var S0: AnsiString); end;
function dep_00705944: TW0067BEF4_1;
implementation
function TW0067BEF4_2.dep_00710248: TW0067BEF4_0;
begin Result := nil; end;
function dep_00705944: TW0067BEF4_1;
begin Result := nil; end;
procedure TV0067BEF4.sub_0067BEF4(A: Integer; B: Integer; var S0: AnsiString);
begin
  S0 := dep_00705944.F4C.dep_00710248.F314;
end;
end.
