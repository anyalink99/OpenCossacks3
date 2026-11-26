unit GB008E8204;
interface
type
TN = class(TObject)
  function dep_008959F8(const S: AnsiString): TN;
  function dep_008959B0: TObject;
end;
TL = class(TObject)
  function dep_0089909C: Integer;
  function dep_008990A4(I: Integer): TN;
end;
TX = class(TObject)
  F4: TL;
  function sub_008E8204: TObject;
end;
implementation
function TN.dep_008959F8(const S: AnsiString): TN; begin Result := nil; end;
function TN.dep_008959B0: TObject; begin Result := nil; end;
function TL.dep_0089909C: Integer; begin Result := 0; end;
function TL.dep_008990A4(I: Integer): TN; begin Result := nil; end;
function TX.sub_008E8204: TObject;
var N: TN;
begin
  Result := nil;
  if F4.dep_0089909C <> 0 then begin
    N := F4.dep_008990A4(0).dep_008959F8('resource.config');
    if N <> nil then Result := N.dep_008959B0;
  end;
end;
end.
