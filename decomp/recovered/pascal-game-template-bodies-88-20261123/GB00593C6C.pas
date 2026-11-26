unit GB00593C6C;
interface
type
TD004C2214 = class(TObject)
  constructor dep_004C2214;
  procedure dep_004C26F8(A: Integer);
  procedure dep_004C272C(A: Integer);
end;
TD004C2214C = class of TD004C2214;
TX = class(TObject)
  Pad0: array[0..$28-5] of Byte;
  F28: TD004C2214;
  F2C: Integer;
  F30: Integer;
  procedure dep_00593A10;
  function sub_00593C6C: TD004C2214;
end;
var dep_004C1FAC: TD004C2214C;
implementation
constructor TD004C2214.dep_004C2214; begin end;
procedure TD004C2214.dep_004C26F8(A: Integer); begin end;
procedure TD004C2214.dep_004C272C(A: Integer); begin end;
procedure TX.dep_00593A10; begin end;
function TX.sub_00593C6C: TD004C2214;
begin
  if F28 = nil then begin
    F28 := dep_004C1FAC.dep_004C2214;
    F28.dep_004C26F8(F2C);
    F28.dep_004C272C(F30);
    dep_00593A10;
  end;
  Result := F28;
end;
end.
