unit GB0052F42C;
interface
type
TLst = class(TObject)
  procedure dep_0089DD90(P: TObject);
end;
TC = class(TObject)
  function dep_00520F94: Integer;
end;
TT = class(TObject) end;
TD005290E0 = class(TT) constructor dep_005290E0; end;
TD005290E0C = class of TD005290E0;
TX = class(TObject)
  F4: TC;
  F8: TLst;
  FC: Integer;
  F10: Integer;
  function sub_0052F42C: TT;
end;
var dep_00528F28: TD005290E0C;
implementation
procedure TLst.dep_0089DD90(P: TObject); begin end;
function TC.dep_00520F94: Integer; begin Result := 0; end;
constructor TD005290E0.dep_005290E0; begin end;
function TX.sub_0052F42C: TT;
begin
  Result := nil;
  if F4.dep_00520F94 > F10 then begin
    if F4.dep_00520F94 - 1 > F10 then begin
      Result := dep_00528F28.dep_005290E0;
      F8.dep_0089DD90(Result);
    end;
    Inc(F10);
  end;
end;
end.
