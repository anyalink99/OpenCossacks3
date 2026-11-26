unit GB008813AC;
interface
type
TC0087DF3C = class(TObject) end;
TL = class(TObject)
  function dep_004C4B58(C: TClass): Integer;
  function dep_004C4C38(I: Integer; C: TClass): Integer;
  function dep_004C49A8(I: Integer): TObject;
end;
TX = class(TObject)
  function dep_004CC430: TL;
  function sub_008813AC(P: Integer): TObject;
end;
implementation
function TL.dep_004C4B58(C: TClass): Integer; begin Result := 0; end;
function TL.dep_004C4C38(I: Integer; C: TClass): Integer; begin Result := 0; end;
function TL.dep_004C49A8(I: Integer): TObject; begin Result := nil; end;
function TX.dep_004CC430: TL; begin Result := nil; end;
function TX.sub_008813AC(P: Integer): TObject;
var L: TL;
begin
  L := dep_004CC430;
  if P = 0 then begin
    P := L.dep_004C4B58(TC0087DF3C);
    if P >= 0 then
      Result := L.dep_004C49A8(P)
    else
      Result := nil;
  end else begin
    P := L.dep_004C4C38(P, TC0087DF3C);
    if P >= 0 then
      Result := L.dep_004C49A8(P) as TC0087DF3C
    else
      Result := nil;
  end;
end;
end.
