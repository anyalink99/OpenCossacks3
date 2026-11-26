unit GB00864210;
interface
type
TL = class(TObject)
  function dep_008653AC(A: Integer): AnsiString;
end;
TX = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  F18: TL;
  function sub_00864210(A: Integer): AnsiString;
end;
implementation
function TL.dep_008653AC(A: Integer): AnsiString; begin Result := ''; end;
function TX.sub_00864210(A: Integer): AnsiString;
begin
  Result := F18.dep_008653AC(A);
end;
end.
