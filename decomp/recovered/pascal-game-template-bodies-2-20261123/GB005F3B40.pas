unit GB005F3B40;
interface
type
TV005F3B40 = class;
TV005F3B40 = class(TObject)  function dep_005F3BA8(P: Pointer): TObject; procedure sub_005F3B40(P: Pointer); end;
implementation
function TV005F3B40.dep_005F3BA8(P: Pointer): TObject;
begin Result := nil; end;
procedure TV005F3B40.sub_005F3B40(P: Pointer);
begin dep_005F3BA8(P).Free; end;
end.
