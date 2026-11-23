unit GB0080C7D0;
interface
type
TV0080C7D0 = class;
TW0080C7D0 = class;
TV0080C7D0 = class(TObject) FL: TW0080C7D0; procedure dep_0080C7EC(I: Integer); procedure sub_0080C7D0(P: Pointer); end;
TW0080C7D0 = class(TObject)  function dep_0089DF38(P: Pointer): Integer; end;
implementation
procedure TV0080C7D0.dep_0080C7EC(I: Integer);
begin end;
function TW0080C7D0.dep_0089DF38(P: Pointer): Integer;
begin Result := 0; end;
procedure TV0080C7D0.sub_0080C7D0(P: Pointer);
begin dep_0080C7EC(FL.dep_0089DF38(P)); end;
end.
