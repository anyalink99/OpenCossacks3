unit GB00515ABC;
interface
type
TY = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: Integer;
end;
TZ = class(TObject)
  F4: TY;
end;
TW = class(TObject)
  Pad0: array[0..$14-5] of Byte;
  F14: TZ;
end;
TC = class(TObject)
  Pad0: array[0..$48-5] of Byte;
  F48: Integer;
end;
TA = class(TObject)
  Pad0: array[0..$44-5] of Byte;
  F44: Single;
end;
TB = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  F18: TC;
  Pad1: array[0..3] of Byte;
  F20: Integer;
  Pad2: array[0..3] of Byte;
  F28: Double;
  F30: Byte;
end;
function dep_005151E8(C: TC): TW;
function dep_004A6A5C(S: Single): Integer;
procedure sub_00515ABC(A: TA; B: TB);
implementation
function dep_005151E8(C: TC): TW; begin Result := nil; end;
function dep_004A6A5C(S: Single): Integer; begin Result := 0; end;
procedure sub_00515ABC(A: TA; B: TB);
var
  W: TW;
  Y: TY;
  R: Integer;
begin
  if (B.F30 and 2) <> 0 then
    B.F28 := A.F44
  else begin
    W := dep_005151E8(B.F18);
    if (W <> nil) and (W.F14 <> nil) then begin
      Y := W.F14.F4;
      if B.F18.F48 < 0 then
        R := Y.F8
      else if B.F18.F48 < 100 then
        R := Y.F8
      else
        R := B.F18.F48;
      B.F20 := dep_004A6A5C((A.F44 - B.F28) * R + B.F20);
      B.F28 := A.F44;
    end;
  end;
end;
end.
