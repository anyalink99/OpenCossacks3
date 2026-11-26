unit GB0078DD40;
//SYM TX.sub_0078DD40
interface
type
TX = class(TObject)
  function dep_0078DE6C(P: Pointer): Cardinal;
  procedure dep_0078DED4(P: Pointer);
  procedure sub_0078DD40(P: Pointer);
end;
implementation
function TX.dep_0078DE6C(P: Pointer): Cardinal; begin Result := 0; end;
procedure TX.dep_0078DED4(P: Pointer); begin end;
procedure TX.sub_0078DD40(P: Pointer);
begin
  if dep_0078DE6C(P) = $FFFFFFFF then dep_0078DED4(P);
end;
end.
