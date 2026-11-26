unit GB0073ECE0;
interface
type
TVec3 = record X, Y, Z: Single; end;
TN = class(TObject)
  procedure dep_00890AF4(const V: TVec3);
end;
TIt = class(TObject)
  Pad0: array[0..$44-$4-1] of Byte;
  F44: TN;
end;
TC007C3160 = class(TIt)
  Pad1: array[0..$15C-$48-1] of Byte;
  F15C: Boolean;
end;
TC0080973C = class(TIt) end;
TL = class(TObject)
  function dep_0075E0F4: Integer;
  function dep_0075DF14(I: Integer): TIt;
end;
TV0073ECE0 = class(TObject)
  Pad0: array[0..$A0-$4-1] of Byte;
  FA0: Single;
  FA4: Single;
  Pad1: array[0..$164-$A8-1] of Byte;
  F164: TL;
  procedure sub_0073ECE0;
end;
function dep_004A2188(A, B, C: Single): TVec3;
implementation
procedure TN.dep_00890AF4(const V: TVec3); begin end;
function TL.dep_0075E0F4: Integer; begin Result := 0; end;
function TL.dep_0075DF14(I: Integer): TIt; begin Result := nil; end;
function dep_004A2188(A, B, C: Single): TVec3; begin Result.X := 0; end;
procedure TV0073ECE0.sub_0073ECE0;
var V: TVec3; I: Integer;
begin
  for I := 0 to F164.dep_0075E0F4 - 1 do
    if F164.dep_0075DF14(I) is TC007C3160 then
    begin
      V := dep_004A2188(FA0, 0, FA4);
      TC007C3160(F164.dep_0075DF14(I)).F15C := False;
      F164.dep_0075DF14(I).F44.dep_00890AF4(V);
    end
    else if F164.dep_0075DF14(I) is TC0080973C then
    begin
      V := dep_004A2188(FA0, 0, FA4);
      F164.dep_0075DF14(I).F44.dep_00890AF4(V);
    end;
end;
end.
