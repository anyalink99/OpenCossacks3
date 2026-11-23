unit GB004CA410;
interface
type
TV004CA410 = class;
TW004CA410 = class;
TV004CA410 = class(TObject)  function dep_004CA154: TW004CA410; procedure sub_004CA410(P: Pointer); end;
TW004CA410 = class(TObject)  procedure dep_004A34A0(P: Pointer); end;
implementation
function TV004CA410.dep_004CA154: TW004CA410;
begin Result := nil; end;
procedure TW004CA410.dep_004A34A0(P: Pointer);
begin end;
procedure TV004CA410.sub_004CA410(P: Pointer);
begin dep_004CA154.dep_004A34A0(P); end;
end.
