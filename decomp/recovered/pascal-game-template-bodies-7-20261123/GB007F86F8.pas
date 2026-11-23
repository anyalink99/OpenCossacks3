unit GB007F86F8;
interface
type
TV007F86F8 = class;
TW007F86F8 = class;
TV007F86F8 = class(TObject)  function dep_004CC430: TW007F86F8; procedure sub_007F86F8(P: Pointer); end;
TW007F86F8 = class(TObject)  procedure dep_007F866C(P: Pointer); end;
implementation
function TV007F86F8.dep_004CC430: TW007F86F8;
begin Result := nil; end;
procedure TW007F86F8.dep_007F866C(P: Pointer);
begin end;
procedure TV007F86F8.sub_007F86F8(P: Pointer);
begin dep_004CC430.dep_007F866C(P); end;
end.
