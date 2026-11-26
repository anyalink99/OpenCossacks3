unit GB008819AC;
//SYM TX.sub_008819AC
//KEEPC ["TC00881460"]
interface
type
TC00881460 = class(TObject) end;
TL = class(TObject)
  function dep_004C4B58(C: TClass): Integer;
  function dep_004C4C38(P: Integer; C: TClass): Integer;
  function dep_004C49A8(I: Integer): TObject;
end;
TX = class(TObject)
  function dep_004CC430: TL;
  function sub_008819AC(P: Integer): TC00881460;
end;
implementation
function TL.dep_004C4B58(C: TClass): Integer; begin Result := 0; end;
function TL.dep_004C4C38(P: Integer; C: TClass): Integer; begin Result := 0; end;
function TL.dep_004C49A8(I: Integer): TObject; begin Result := nil; end;
function TX.dep_004CC430: TL; begin Result := nil; end;
function TX.sub_008819AC(P: Integer): TC00881460;
var L: TL;
begin
  L := dep_004CC430;
  if P = 0 then begin
    P := L.dep_004C4B58(TC00881460);
    if P >= 0 then
      Result := TC00881460(L.dep_004C49A8(P))
    else
      Result := nil;
  end else begin
    P := L.dep_004C4C38(P, TC00881460);
    if P >= 0 then
      Result := L.dep_004C49A8(P) as TC00881460
    else
      Result := nil;
  end;
end;
end.
