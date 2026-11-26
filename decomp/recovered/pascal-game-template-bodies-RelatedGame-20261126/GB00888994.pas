unit GB00888994;
//keep ["TC00887D14"]
interface
type
TC00887D14 = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3(P: Pointer); virtual;
  constructor dep_00889D14(A: TObject);
end;
TL = class(TObject)
  function dep_004C4B58(C: TClass): Integer;
  function dep_004C4C38(P: Pointer; C: TClass): Integer;
  function dep_004C49A8(I: Integer): TObject;
end;
TX = class(TObject)
  function dep_004CC430: TL;
  function sub_00888994(P: Pointer): TC00887D14;
end;
implementation
procedure TC00887D14.V0; begin end;
procedure TC00887D14.V1; begin end;
procedure TC00887D14.V2; begin end;
procedure TC00887D14.V3(P: Pointer); begin end;
constructor TC00887D14.dep_00889D14(A: TObject); begin end;
function TL.dep_004C4B58(C: TClass): Integer; begin Result := 0; end;
function TL.dep_004C4C38(P: Pointer; C: TClass): Integer; begin Result := 0; end;
function TL.dep_004C49A8(I: Integer): TObject; begin Result := nil; end;
function TX.dep_004CC430: TL; begin Result := nil; end;
function TX.sub_00888994(P: Pointer): TC00887D14;
var L: TL; I: Integer;
begin
  P := P; I := I; I := I; L := L;
  L := dep_004CC430;
  if P = nil then begin
    I := L.dep_004C4B58(TC00887D14);
    if I >= 0 then
      Result := TC00887D14(L.dep_004C49A8(I))
    else
      Result := TC00887D14.dep_00889D14(dep_004CC430);
  end else begin
    I := L.dep_004C4C38(P, TC00887D14);
    if I >= 0 then
      Result := L.dep_004C49A8(I) as TC00887D14
    else begin
      Result := TC00887D14.dep_00889D14(dep_004CC430);
      Result.V3(P);
    end;
  end;
end;
end.
