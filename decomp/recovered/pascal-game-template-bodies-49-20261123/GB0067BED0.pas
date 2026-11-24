unit GB0067BED0;
interface
type
TW0067BED0_0 = class;
TW0067BED0_1 = class;
TW0067BED0_2 = class;
TW0067BED0_0 = class(TObject)
  Pad0: array[0..779] of Byte;
  F310: AnsiString;
end;
TW0067BED0_1 = class(TObject)
  Pad0: array[0..71] of Byte;
  F4C: TW0067BED0_2;
end;
TW0067BED0_2 = class(TObject)
  function dep_00710248: TW0067BED0_0;
end;
TV0067BED0 = class(TObject) procedure sub_0067BED0(A: Integer; B: Integer; var S0: AnsiString); end;
function dep_00705944: TW0067BED0_1;
implementation
function TW0067BED0_2.dep_00710248: TW0067BED0_0;
begin Result := nil; end;
function dep_00705944: TW0067BED0_1;
begin Result := nil; end;
procedure TV0067BED0.sub_0067BED0(A: Integer; B: Integer; var S0: AnsiString);
begin
  S0 := dep_00705944.F4C.dep_00710248.F310;
end;
end.
