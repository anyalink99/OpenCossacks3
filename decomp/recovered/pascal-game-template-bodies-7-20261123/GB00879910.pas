unit GB00879910;
interface
type
TV00879910 = class;
TW00879910 = class;
TV00879910 = class(TObject)  function dep_004CC430: TW00879910; procedure sub_00879910(P: Pointer); end;
TW00879910 = class(TObject)  procedure dep_00879884(P: Pointer); end;
implementation
function TV00879910.dep_004CC430: TW00879910;
begin Result := nil; end;
procedure TW00879910.dep_00879884(P: Pointer);
begin end;
procedure TV00879910.sub_00879910(P: Pointer);
begin dep_004CC430.dep_00879884(P); end;
end.
