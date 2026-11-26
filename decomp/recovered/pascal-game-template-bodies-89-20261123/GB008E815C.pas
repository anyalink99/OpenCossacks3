unit GB008E815C;
interface
type
TN = class(TObject)
  function dep_008959F8(const S: AnsiString): TN;
  function dep_008959B0: Integer;
end;
TL = class(TObject)
  function dep_0089909C: Integer;
  function dep_008990A4(I: Integer): TN;
end;
TX = class(TObject)
  F4: TL;
  function sub_008E815C: Integer;
end;
implementation
function TN.dep_008959F8(const S: AnsiString): TN; begin Result := nil; end;
function TN.dep_008959B0: Integer; begin Result := 0; end;
function TL.dep_0089909C: Integer; begin Result := 0; end;
function TL.dep_008990A4(I: Integer): TN; begin Result := nil; end;
function TX.sub_008E815C: Integer;
var N: TN;
begin
  Result := 0;
  if F4.dep_0089909C <> 0 then begin
    N := F4.dep_008990A4(0).dep_008959F8('resource.form.visible');
    if N <> nil then Result := N.dep_008959B0;
  end;
end;
end.
