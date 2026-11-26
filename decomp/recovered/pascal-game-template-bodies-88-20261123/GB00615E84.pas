unit GB00615E84;
//sym TX.slot13
interface
type
TProgressTimes = record
  deltaTime, newTime: Double;
end;
TX = class(TObject)
  Pad: array[0..$C-5] of Byte;
  FC: Boolean;
  F10: Integer;
  Pad2: array[0..$1C-$14-1] of Byte;
  F1C: Single;
  F20: Double;
  procedure dep_00615DE0(B: Boolean);
  procedure slot13(const pt: TProgressTimes);
end;
function dep_00872CE4: TObject;
function dep_00872DBC(O: TObject): Single;
function dep_004A69FC(X: Single): Single;
implementation
procedure TX.dep_00615DE0(B: Boolean); begin end;
function dep_00872CE4: TObject; begin Result := nil; end;
function dep_00872DBC(O: TObject): Single; begin Result := 0; end;
function dep_004A69FC(X: Single): Single; begin Result := 0; end;
procedure TX.slot13(const pt: TProgressTimes);
var T: Single;
begin
  if (pt.newTime > F20) and (F10 > 0) and FC then begin
    F1C := dep_00872DBC(dep_00872CE4) * (pt.deltaTime * 1000) / F10 + F1C;
    if F1C > 1 then begin
      T := dep_004A69FC(F1C);
      dep_00615DE0(True);
      F1C := T;
    end;
    F20 := pt.newTime;
  end;
end;
end.
