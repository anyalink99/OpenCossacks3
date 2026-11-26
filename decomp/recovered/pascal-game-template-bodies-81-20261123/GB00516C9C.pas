unit GB00516C9C;
//sym TX.sub_00516C9C
interface
type
TVec4 = record X, Y, Z, W: Single; end;
TM = class(TObject)
  function dep_004CA428: TVec4;
end;
TF = class(TObject)
  Pad0: array[0..$7C-5] of Byte;
  F7C: Single;
end;
TG = class(TObject)
  Pad0: array[0..$4C-5] of Byte;
  F4C: Single;
end;
TX = class(TObject)
  Pad0: array[0..$10-5] of Byte;
  F10: TF;
  F14: Integer;
  F18: TG;
  function dep_004CC5C8: TM;
  function sub_00516C9C(const P: TVec4): Boolean;
end;
function dep_004A257C(const A, B: TVec4): TVec4;
function dep_004A3278(const A: TVec4): Single;
implementation
function TM.dep_004CA428: TVec4; begin end;
function TX.dep_004CC5C8: TM; begin Result := nil; end;
function dep_004A257C(const A, B: TVec4): TVec4; begin end;
function dep_004A3278(const A: TVec4): Single; begin Result := 0; end;
function TX.sub_00516C9C(const P: TVec4): Boolean;
var S, T: Single; R: TVec4;
begin
  Result := False;
  if dep_004CC5C8 <> nil then begin
    R := dep_004A257C(P, dep_004CC5C8.dep_004CA428);
    if F10 <> nil then R.Y := R.Y * F10.F7C;
    S := dep_004A3278(R);
    T := F18.F4C * F18.F4C;
    Result := S <= T;
  end;
end;
end.
