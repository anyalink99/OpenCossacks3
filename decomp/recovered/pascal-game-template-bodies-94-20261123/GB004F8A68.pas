unit GB004F8A68;
//keep ["TC004F5EC0"]
interface
type
TC004F5EC0 = class(TObject)
  function dep_004F8D44(I: Integer): TObject;
end;
TI = class(TObject)
  F4: Integer;
  F8: TObject;
  FC: Integer;
  F10: Integer;
  procedure dep_004F89E0(P: TObject);
end;
TX = class(TObject)
  F4, F8: Integer;
  FC: Integer;
  F10, F14, F18: Integer;
  F1C: TObject;
  procedure dep_0089E544;
  function dep_004F8A54(I: Integer): TI;
  procedure sub_004F8A68;
end;
implementation
function TC004F5EC0.dep_004F8D44(I: Integer): TObject; begin Result := nil; end;
procedure TI.dep_004F89E0(P: TObject); begin end;
procedure TX.dep_0089E544; begin end;
function TX.dep_004F8A54(I: Integer): TI; begin Result := nil; end;
procedure TX.sub_004F8A68;
var I: Integer;
begin
  dep_0089E544;
  for I := 0 to FC - 1 do begin
    dep_004F8A54(I).F8 := Self;
    if (F1C is TC004F5EC0) and (dep_004F8A54(I).F10 <> -1) then
      dep_004F8A54(I).dep_004F89E0(TC004F5EC0(F1C).dep_004F8D44(dep_004F8A54(I).F10));
  end;
end;
end.
