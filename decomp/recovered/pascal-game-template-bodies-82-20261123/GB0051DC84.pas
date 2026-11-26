unit GB0051DC84;
interface
type
TX = class;
TD0051D888 = class(TObject)
  constructor dep_0051D888(P: Pointer; Q: Pointer; X: TX; A1: Boolean; A2: Integer);
end;
TD0051D888C = class of TD0051D888;
TX = class(TObject)
  function dep_0051FC68(P: Pointer): Pointer;
  procedure dep_005203DC(D: TD0051D888);
  function sub_0051DC84(P: Pointer; Q: Pointer; A1: Boolean; A2: Integer): TD0051D888;
end;
var dep_0051D758: TD0051D888C;
implementation
constructor TD0051D888.dep_0051D888(P: Pointer; Q: Pointer; X: TX; A1: Boolean; A2: Integer); begin end;
function TX.dep_0051FC68(P: Pointer): Pointer; begin Result := nil; end;
procedure TX.dep_005203DC(D: TD0051D888); begin end;
function TX.sub_0051DC84(P: Pointer; Q: Pointer; A1: Boolean; A2: Integer): TD0051D888;
begin
  Result := nil;
  Result := Result;
  Self := Self; Self := Self; Self := Self; Self := Self;
  if (P = nil) or (dep_0051FC68(P) = nil) then begin
    Result := dep_0051D758.dep_0051D888(P, Q, Self, A1, A2);
    if Result <> nil then dep_005203DC(Result);
  end;
end;
end.
