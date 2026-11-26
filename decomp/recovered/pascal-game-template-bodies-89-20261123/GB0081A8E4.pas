unit GB0081A8E4;
interface
type
TD004C05A4 = class(TObject)
  F4: Integer;
  F8: Pointer;
  constructor dep_004C05A4;
  procedure dep_004C06C0;
end;
TD004C05A4C = class of TD004C05A4;
TX = class(TObject)
  F4: Integer;
  F8: TD004C05A4;
  function sub_0081A8E4: Pointer;
end;
var dep_004BF33C: TD004C05A4C;
implementation
constructor TD004C05A4.dep_004C05A4; begin end;
procedure TD004C05A4.dep_004C06C0; begin end;
function TX.sub_0081A8E4: Pointer;
begin
  if F8 = nil then F8 := dep_004BF33C.dep_004C05A4;
  Result := F8.F8;
  if Result = nil then begin
    F8.dep_004C06C0;
    Result := F8.F8;
  end;
end;
end.
