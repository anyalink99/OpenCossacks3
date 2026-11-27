unit GB008038D0;
interface
type
TC00801968 = class(TObject)
  constructor dep_008021F8(P: Pointer);
  procedure dep_00803094(P: Pointer);
end;
TP = class(TObject)
  constructor Create(AOwner: TObject);
end;
TX = class(TP)
  Pad: array[4..$F] of Byte;
  F10: Integer;
  F14: TC00801968;
  function dep_004CC5C8: Pointer;
  constructor Create(AOwner: TObject);
end;
implementation
constructor TC00801968.dep_008021F8(P: Pointer); begin end;
procedure TC00801968.dep_00803094(P: Pointer); begin end;
constructor TP.Create(AOwner: TObject); begin end;
function TX.dep_004CC5C8: Pointer; begin Result := nil; end;
constructor TX.Create(AOwner: TObject);
var Q: TC00801968;
begin
  inherited Create(AOwner);
  F10 := 0;
  Q := TC00801968.dep_008021F8(nil);
  F14 := Q;
  Q.dep_00803094(dep_004CC5C8);
end;
end.
