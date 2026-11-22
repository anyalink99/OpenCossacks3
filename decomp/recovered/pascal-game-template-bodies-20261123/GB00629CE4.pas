unit GB00629CE4;
interface
type
TV00629CE4 = class(TObject)  function dep_00629DB8(B: TObject): TObject; procedure dep_00629D00(B: TObject); procedure sub_00629CE4(B: TObject); end;
implementation
function TV00629CE4.dep_00629DB8(B: TObject): TObject;
begin Result := nil; end;
procedure TV00629CE4.dep_00629D00(B: TObject);
begin end;
procedure TV00629CE4.sub_00629CE4(B: TObject);
begin dep_00629D00(dep_00629DB8(B)); end;
end.
