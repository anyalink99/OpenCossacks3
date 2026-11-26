unit GB0085135C;
interface
type
TA = class(TObject)
  function dep_00851CB8: Single;
end;
TX = class(TObject)
  function dep_00851348: TA;
  function sub_0085135C: Single;
end;
implementation
function TA.dep_00851CB8: Single; begin Result := 0; end;
function TX.dep_00851348: TA; begin Result := nil; end;
function TX.sub_0085135C: Single;
begin
  Result := dep_00851348.dep_00851CB8;
end;
end.
