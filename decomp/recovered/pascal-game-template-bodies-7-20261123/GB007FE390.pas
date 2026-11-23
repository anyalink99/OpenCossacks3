unit GB007FE390;
interface
type
TV007FE390 = class;
TW007FE390 = class;
TV007FE390 = class(TObject)  function dep_004CC430: TW007FE390; procedure sub_007FE390(P: Pointer); end;
TW007FE390 = class(TObject)  procedure dep_007FE304(P: Pointer); end;
implementation
function TV007FE390.dep_004CC430: TW007FE390;
begin Result := nil; end;
procedure TW007FE390.dep_007FE304(P: Pointer);
begin end;
procedure TV007FE390.sub_007FE390(P: Pointer);
begin dep_004CC430.dep_007FE304(P); end;
end.
