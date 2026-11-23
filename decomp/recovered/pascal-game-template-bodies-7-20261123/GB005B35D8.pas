unit GB005B35D8;
interface
type
TV005B35D8 = class(TObject)  function dep_005B354C(B: TObject): TObject; procedure dep_005B35F4(B: TObject); procedure sub_005B35D8(B: TObject); end;
implementation
function TV005B35D8.dep_005B354C(B: TObject): TObject;
begin Result := nil; end;
procedure TV005B35D8.dep_005B35F4(B: TObject);
begin end;
procedure TV005B35D8.sub_005B35D8(B: TObject);
begin dep_005B35F4(dep_005B354C(B)); end;
end.
