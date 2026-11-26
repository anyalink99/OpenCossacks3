unit GB006189A8;
//sym TX.slot13
interface
type
TProgressTimes = record
  deltaTime, newTime: Double;
end;
TM = class(TObject)
  Pad: array[0..$10-5] of Byte;
  F10: Integer;
  function dep_00863B54: Integer;
  procedure dep_00863AF4(N: Integer);
  procedure dep_008639CC;
end;
TX = class(TObject)
  Pad: array[0..$10-5] of Byte;
  F10, F14: Integer;
  F18: Single;
  F1C: Boolean;
  Pad2: array[0..$28-$1D-1] of Byte;
  F28: Double;
  function dep_0061804C: TM;
  function dep_0061899C: Boolean;
  function dep_004CC5C8: Integer;
  procedure slot13(const pt: TProgressTimes);
end;
function dep_00872CE4: TObject;
function dep_00872DBC(O: TObject): Single;
function dep_004A69FC(X: Single): Single;
implementation
function TM.dep_00863B54: Integer; begin Result := 0; end;
procedure TM.dep_00863AF4(N: Integer); begin end;
procedure TM.dep_008639CC; begin end;
function TX.dep_0061804C: TM; begin Result := nil; end;
function TX.dep_0061899C: Boolean; begin Result := False; end;
function TX.dep_004CC5C8: Integer; begin Result := 0; end;
function dep_00872CE4: TObject; begin Result := nil; end;
function dep_00872DBC(O: TObject): Single; begin Result := 0; end;
function dep_004A69FC(X: Single): Single; begin Result := 0; end;
procedure TX.slot13(const pt: TProgressTimes);
var
  T: Single;
  M: TM;
begin
  if (pt.newTime > F28) and (dep_0061804C <> nil) and (F14 > 0) and F1C and (F10 >= 0)
    and (dep_0061804C.dep_00863B54 > F10) then begin
    F18 := dep_00872DBC(dep_00872CE4) * (pt.deltaTime * 1000) / F14 + F18;
    if F18 > 1 then begin
      T := dep_004A69FC(F18);
      if dep_0061899C then begin
        M := dep_0061804C;
        M.dep_00863AF4(F10);
        M.F10 := dep_004CC5C8;
        M.dep_008639CC;
      end;
      F18 := T;
    end;
    F28 := pt.newTime;
  end;
end;
end.
