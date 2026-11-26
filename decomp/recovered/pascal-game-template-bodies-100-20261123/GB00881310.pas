unit GB00881310;
interface
type
TL = class(TObject)
  function dep_004C4B58(C: TClass): Integer;
  function dep_004C4BF0(P: Pointer): Integer;
  function dep_004C49A8(I: Integer): TObject;
end;
TC0087DF3C = class(TObject)
  procedure v0; virtual; abstract;
  procedure v1; virtual; abstract;
  procedure v2; virtual; abstract;
  procedure V3(P: Pointer); virtual; abstract;
  constructor dep_0087E9D0(AOwner: TL);
end;
TX = class(TObject)
  function dep_004CC430: TL;
  function sub_00881310(P: Pointer): TC0087DF3C;
end;
implementation
function TL.dep_004C4B58(C: TClass): Integer; begin Result := 0; end;
function TL.dep_004C4BF0(P: Pointer): Integer; begin Result := 0; end;
function TL.dep_004C49A8(I: Integer): TObject; begin Result := nil; end;
constructor TC0087DF3C.dep_0087E9D0(AOwner: TL); begin end;
function TX.dep_004CC430: TL; begin Result := nil; end;
function TX.sub_00881310(P: Pointer): TC0087DF3C;
var L: TL; I: Integer;
begin
  P := P; I := I; I := I; L := L; L := L;
  L := dep_004CC430;
  if P = nil then begin
    I := L.dep_004C4B58(TC0087DF3C);
    if I >= 0 then
      Result := TC0087DF3C(L.dep_004C49A8(I))
    else
      Result := TC0087DF3C.dep_0087E9D0(dep_004CC430);
  end else begin
    I := L.dep_004C4BF0(P);
    if I >= 0 then
      Result := L.dep_004C49A8(I) as TC0087DF3C
    else begin
      Result := TC0087DF3C.dep_0087E9D0(dep_004CC430);
      Result.V3(P);
    end;
  end;
end;
end.
