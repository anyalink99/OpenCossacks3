unit GB005F3A94;
interface
type
TV005F3A94 = class;
TV005F3A94 = class(TObject)  function dep_005F3B58(P: Pointer): TObject; procedure sub_005F3A94(P: Pointer); end;
implementation
function TV005F3A94.dep_005F3B58(P: Pointer): TObject;
begin Result := nil; end;
procedure TV005F3A94.sub_005F3A94(P: Pointer);
begin dep_005F3B58(P).Free; end;
end.
