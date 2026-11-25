unit GB00877100;
{$G+}
interface
uses GC00877100;
type
TW44 = class(TObject)
  function dep_00890D28: TVec3;
end;
{$A1}
TV00877100 = class(TObject)
  Pad0: array[0..$44-5] of Byte;
  F44: TW44;
  Pad1: array[0..$D0-$48-1] of Byte;
  FD0: Single;
  FD4: Single;
  Pad2: array[0..$DC-$D8-1] of Byte;
  FDC: Single;
  Pad3: array[0..$EC-$E0-1] of Byte;
  FEC: Single;
  FF0: Single;
  FF4: Single;
  FF8: Single;
  Pad4: array[0..$110-$FC-1] of Byte;
  F110: TVec3;
  F11C: TVec3;
  F128: Boolean;
  function sub_00877100: TVec3;
end;
{$A8}
function dep_004A2504(const A, B: TVec3): TVec3;
function dep_004A6410(A, B: Single): Single;
function dep_004A2C00(const A, B: TVec3; T: Single): TVec3;
implementation
function TW44.dep_00890D28: TVec3; begin end;
function dep_004A2504(const A, B: TVec3): TVec3; begin end;
function dep_004A6410(A, B: Single): Single; begin Result := 0; end;
function dep_004A2C00(const A, B: TVec3; T: Single): TVec3; begin end;
function TV00877100.sub_00877100: TVec3;
var T: Single; R, A, B: TVec3;
begin
  R := dep_008F4A98;
  if F128 then
  begin
    A := dep_004A2504(F110, F44.dep_00890D28);
    B := dep_004A2504(F11C, F44.dep_00890D28);
  end;
  if (FD0 > 0) and (FF8 - FF4 < FD0) then
  begin
    T := dep_004A6410((FF8 - FF4) / FD0, FD4);
    if F128 then
      R := dep_004A2C00(A, R, T);
  end
  else if (FEC > 0) and (FF8 - FF4 > FD0 + FDC) then
  begin
    T := dep_004A6410((FF8 - (FF4 + FD0 + FDC)) / FEC, FF0);
    if F128 then
      R := dep_004A2C00(R, B, T);
  end;
  Result := R;
end;
end.
