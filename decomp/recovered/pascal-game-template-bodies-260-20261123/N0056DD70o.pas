unit N0056DD70o;
interface
type
TC0056D748 = class(TObject)
  constructor dep_0056E0D8;
  function dep_0056E168(X: Integer): Boolean;
end;
TY = class(TObject)
  Pad: array[0..$10-5] of Byte;
  F10: Integer;
  F14: TObject;
  procedure dep_00514C80(X: TObject);
end;
TX = class(TObject)
  procedure sub_0056DD70(P: TY);
end;
implementation
constructor TC0056D748.dep_0056E0D8; begin end;
function TC0056D748.dep_0056E168(X: Integer): Boolean; begin Result := False; end;
procedure TY.dep_00514C80(X: TObject); begin end;
procedure TX.sub_0056DD70(P: TY);
var L: TObject;
begin
  if P <> nil then begin
    L := P.F14;
    if not (L is TC0056D748) then begin
      P.dep_00514C80(nil);
      L := TC0056D748.dep_0056E0D8;
      if not TC0056D748(L).dep_0056E168(P.F10) then begin
        L.Free;
        Exit;
      end;
      P.dep_00514C80(L);
    end;
  end;
end;
end.
