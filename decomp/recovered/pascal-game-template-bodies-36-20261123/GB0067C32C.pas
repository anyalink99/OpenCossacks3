unit GB0067C32C;
interface
type
TW0067C32C_0 = class;
TW0067C32C_1 = class;
TW0067C32C_2 = class;
TW0067C32C_0 = class(TObject)
  Pad0: array[0..779] of Byte;
  F310: AnsiString;
end;
TW0067C32C_1 = class(TObject)
  Pad0: array[0..71] of Byte;
  F4C: TW0067C32C_2;
end;
TW0067C32C_2 = class(TObject)
  function dep_00710248: TW0067C32C_0;
end;
TV0067C32C = class(TObject) procedure sub_0067C32C(A: Integer; B: Integer; const S0: AnsiString); end;
function dep_00705944: TW0067C32C_1;
implementation
function TW0067C32C_2.dep_00710248: TW0067C32C_0;
begin Result := nil; end;
function dep_00705944: TW0067C32C_1;
begin Result := nil; end;
procedure TV0067C32C.sub_0067C32C(A: Integer; B: Integer; const S0: AnsiString);
begin
  dep_00705944.F4C.dep_00710248.F310 := S0;
end;
end.
