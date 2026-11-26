unit GB00770C04;
interface
type
TD00404544 = class(TObject)
  F4: Single;
  F8: TObject;
  constructor dep_00404544;
end;
TD00404544C = class of TD00404544;
TL = class(TObject)
  procedure dep_0089E558(O: TObject);
end;
TX = class(TObject)
  Pad0: array[0..$38C-5] of Byte;
  F38C: TL;
  function dep_0076C044(P: TObject): Boolean;
  function sub_00770C04(P: TObject; V: Single): TD00404544;
end;
var
  dep_0076B0EC: TD00404544C;
implementation
constructor TD00404544.dep_00404544; begin end;
procedure TL.dep_0089E558(O: TObject); begin end;
function TX.dep_0076C044(P: TObject): Boolean; begin Result := False; end;
function TX.sub_00770C04(P: TObject; V: Single): TD00404544;
begin
  if (P <> nil) and not dep_0076C044(P) then begin
    Result := dep_0076B0EC.dep_00404544;
    Result.F8 := P;
    Result.F4 := V;
    F38C.dep_0089E558(Result);
  end;
end;
end.
