unit GB0080C824;
interface
type
TV0080C824 = class;
TW0080C824 = class;
TV0080C824 = class(TObject) FL: TW0080C824; procedure dep_0080C840(I: Integer); procedure sub_0080C824(P: Pointer); end;
TW0080C824 = class(TObject)  function dep_0089DF38(P: Pointer): Integer; end;
implementation
procedure TV0080C824.dep_0080C840(I: Integer);
begin end;
function TW0080C824.dep_0089DF38(P: Pointer): Integer;
begin Result := 0; end;
procedure TV0080C824.sub_0080C824(P: Pointer);
begin dep_0080C840(FL.dep_0089DF38(P)); end;
end.
