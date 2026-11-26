unit GB005FAC34;
interface
type
TX = class(TObject)
  Pad0: array[0..$308-5] of Byte;
  F308: Integer;
  function dep_005FA828(P: Integer): Integer;
  function sub_005FAC34(P: Integer): Integer;
end;
implementation
function TX.dep_005FA828(P: Integer): Integer; begin Result := 0; end;
function TX.sub_005FAC34(P: Integer): Integer;
begin
  F308 := dep_005FA828(P);
end;
end.
