unit GB00621D00;
interface
type
TVec3 = record X, Y, Z: Single; end;
TN = class(TObject)
  function dep_00890D28: TVec3;
  procedure dep_00890D00(const V: TVec3);
end;
TO2 = class(TObject)
  Pad0: array[0..$48-5] of Byte;
  F48: TN;
  F4C: TN;
end;
TX = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: Single;
  F10: Single;
  F14: Single;
  F18: Boolean;
  function dep_004CC5C8: TO2;
  procedure dep_0062183C(B: Boolean);
  procedure sub_00621D00(var DT: Double);
end;
procedure dep_004A3A84(var R: TVec3; const T: TVec3; A: Single);
implementation
function TN.dep_00890D28: TVec3; begin end;
procedure TN.dep_00890D00(const V: TVec3); begin end;
function TX.dep_004CC5C8: TO2; begin Result := nil; end;
procedure TX.dep_0062183C(B: Boolean); begin end;
procedure dep_004A3A84(var R: TVec3; const T: TVec3; A: Single); begin end;
procedure TX.sub_00621D00(var DT: Double);
var D: Single; R: TVec3; O: TO2;
begin
  if F18 then begin
    O := dep_004CC5C8;
    R := O.F4C.dep_00890D28;
    D := FC * DT / F14;
    if Abs(F10 + D) >= Abs(FC) then begin
      D := FC - F10;
      dep_0062183C(False);
    end;
    F10 := F10 + D;
    dep_004A3A84(R, O.F48.dep_00890D28, Pi * D / 180);
    O.F4C.dep_00890D00(R);
  end;
end;
end.
