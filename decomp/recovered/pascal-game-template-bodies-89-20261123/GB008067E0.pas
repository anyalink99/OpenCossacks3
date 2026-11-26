unit GB008067E0;
//SYM TX.sub_008067E0
interface
type
TX = class(TObject)
  F4: Integer;
  F8: Integer;
  FC: Single;
  F10: Single;
  function sub_008067E0(B: Boolean): Single;
end;
implementation
function TX.sub_008067E0(B: Boolean): Single;
begin
  if not B then Result := FC else Result := -F10;
end;
end.
