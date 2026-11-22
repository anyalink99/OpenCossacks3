unit GB007E9F78;
interface
type
TV007E9F78 = class(TObject)  function dep_007E9DA8(B: TObject): TObject; procedure dep_007E9FB0(B: TObject); procedure sub_007E9F78(B: TObject); end;
implementation
function TV007E9F78.dep_007E9DA8(B: TObject): TObject;
begin Result := nil; end;
procedure TV007E9F78.dep_007E9FB0(B: TObject);
begin end;
procedure TV007E9F78.sub_007E9F78(B: TObject);
begin dep_007E9FB0(dep_007E9DA8(B)); end;
end.
