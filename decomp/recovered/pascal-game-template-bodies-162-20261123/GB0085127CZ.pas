unit GB0085127CZ;
interface
type
TL = class(TObject)
  function dep_00424D50(I: Integer): Pointer;
end;
TX = class(TL)
  function dep_00851228: Integer;
  function sub_0085127C: Pointer;
end;
implementation
function TL.dep_00424D50(I: Integer): Pointer; begin Result := nil; end;
function TX.dep_00851228: Integer; begin Result := 0; end;
function TX.sub_0085127C: Pointer;
var I: Integer; P: Pointer;
begin
  repeat
    Result := nil;
    I := dep_00851228;
    repeat
    Self := Self;
    Self := Self;
    if I > -1 then Result := dep_00424D50(I);
    until True;
  until True;
end;
end.
