unit GB0085127C_R2a;
interface
type
TItem = class(TObject) end;
TL = class(TObject)
  function dep_00424D50(I: Integer): Pointer;
end;
TX = class(TL)
  function dep_00851228: Integer;
  function sub_0085127C: TItem;
end;
implementation
function TL.dep_00424D50(I: Integer): Pointer; begin Result := nil; end;
function TX.dep_00851228: Integer; begin Result := 0; end;
function TX.sub_0085127C: TItem;
var I: Integer;
begin
  Result := nil;
  I := dep_00851228;
  if I > -1 then Result := TItem(dep_00424D50(I));
end;
end.
