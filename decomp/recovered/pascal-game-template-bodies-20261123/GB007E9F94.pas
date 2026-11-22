unit GB007E9F94;
interface
type
TV007E9F94 = class(TObject)  function dep_007E9E34(B: TObject): TObject; procedure dep_007E9FB0(B: TObject); procedure sub_007E9F94(B: TObject); end;
implementation
function TV007E9F94.dep_007E9E34(B: TObject): TObject;
begin Result := nil; end;
procedure TV007E9F94.dep_007E9FB0(B: TObject);
begin end;
procedure TV007E9F94.sub_007E9F94(B: TObject);
begin dep_007E9FB0(dep_007E9E34(B)); end;
end.
