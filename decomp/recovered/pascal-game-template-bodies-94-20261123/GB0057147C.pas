unit GB0057147C;
interface
type
TC00570AB8 = class(TObject)
  constructor dep_00571A30;
  function dep_00571B10(X: Integer): Boolean;
end;
TY = class(TObject)
  Pad: array[0..$10-5] of Byte;
  F10: Integer;
  F14: TObject;
  procedure dep_00514C80(X: TObject);
end;
TX = class(TObject)
  procedure sub_0057147C(P: TY);
end;
implementation
constructor TC00570AB8.dep_00571A30; begin end;
function TC00570AB8.dep_00571B10(X: Integer): Boolean; begin Result := False; end;
procedure TY.dep_00514C80(X: TObject); begin end;
procedure TX.sub_0057147C(P: TY);
var L: TC00570AB8;
begin
  if P <> nil then
    if (P.F14 = nil) or not (P.F14 is TC00570AB8) then begin
      P.dep_00514C80(nil);
      L := TC00570AB8.dep_00571A30;
      if not L.dep_00571B10(P.F10) then begin
        L.Free;
        Exit;
      end;
      P.dep_00514C80(L);
    end;
end;
end.
