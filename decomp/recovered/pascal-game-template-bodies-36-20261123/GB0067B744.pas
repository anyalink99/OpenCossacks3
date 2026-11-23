unit GB0067B744;
interface
type
TW0067B744_0 = class;
TW0067B744_1 = class;
TW0067B744_2 = class;
TW0067B744_0 = class(TObject)
  Pad0: array[0..779] of Byte;
  F310: AnsiString;
end;
TW0067B744_1 = class(TObject)
  Pad0: array[0..71] of Byte;
  F4C: TW0067B744_2;
end;
TW0067B744_2 = class(TObject)
  function dep_00710248: TW0067B744_0;
end;
TV0067B744 = class(TObject) procedure sub_0067B744(A: Integer; B: Integer; const S0: AnsiString); end;
function dep_00705944: TW0067B744_1;
implementation
function TW0067B744_2.dep_00710248: TW0067B744_0;
begin Result := nil; end;
function dep_00705944: TW0067B744_1;
begin Result := nil; end;
procedure TV0067B744.sub_0067B744(A: Integer; B: Integer; const S0: AnsiString);
begin
  dep_00705944.F4C.dep_00710248.F310 := S0;
end;
end.
