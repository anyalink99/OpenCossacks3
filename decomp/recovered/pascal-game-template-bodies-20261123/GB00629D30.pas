unit GB00629D30;
interface
type
TV00629D30 = class(TObject)  function dep_00629DB8(B: TObject): TObject; procedure dep_00629D4C(B: TObject); procedure sub_00629D30(B: TObject); end;
implementation
function TV00629D30.dep_00629DB8(B: TObject): TObject;
begin Result := nil; end;
procedure TV00629D30.dep_00629D4C(B: TObject);
begin end;
procedure TV00629D30.sub_00629D30(B: TObject);
begin dep_00629D4C(dep_00629DB8(B)); end;
end.
