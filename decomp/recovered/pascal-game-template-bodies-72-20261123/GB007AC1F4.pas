unit GB007AC1F4;
interface
type
TVec3 = record X, Y, Z: Single; end;
TWS = set of 0..15;
TW44 = class(TObject)
  function dep_00890D28: TVec3;
  procedure dep_00890D00(const V: TVec3);
end;
TWB4 = class(TObject)
  Pad0: array[0..$44-5] of Byte;
  F44: TW44;
end;
{$A1}
TV007AC1F4 = class(TObject)
  Pad0: array[0..$44-5] of Byte;
  F44: TW44;
  Pad1: array[0..$B4-$48-1] of Byte;
  FB4: TWB4;
  Pad2: array[0..$20C-$B8-1] of Byte;
  F20C: Single;
  Pad3: array[0..$24C-$210-1] of Byte;
  F24C: Single;
  F250: Single;
  F254: Single;
  F258: Single;
  F25C: Single;
  Pad4: array[0..$26C-$260-1] of Byte;
  F26C: Boolean;
  Pad5: array[0..$294-$26D-1] of Byte;
  F294: Single;
  Pad6: array[0..$29C-$298-1] of Byte;
  F29C: TWS;
  Pad7: array[0..$300-$29E-1] of Byte;
  F300: TVec3;
  F30C: TVec3;
  Pad8: array[0..$31F-$318-1] of Byte;
  F31F: Boolean;
  F320: Single;
  F324: Single;
  F328: Single;
  F32C: Single;
  Pad9: array[0..$3AC-$330-1] of Byte;
  F3AC: Single;
  F3B0: Single;
  procedure dep_007AE2A4(var A, B: TVec3);
  function dep_007AF50C(A, B: Single): Single;
  function dep_007AC51C(const V: TVec3): Single;
  function dep_007AC3A4: Single;
  procedure dep_007AC46C;
  procedure sub_007AC1F4(B: Boolean);
end;
{$A8}
function dep_004A6410(A, B: Single): Single;
function dep_004A2B6C(A, B, T: Single): Single;
implementation
function TW44.dep_00890D28: TVec3; begin end;
procedure TW44.dep_00890D00(const V: TVec3); begin end;
procedure TV007AC1F4.dep_007AE2A4(var A, B: TVec3); begin end;
function TV007AC1F4.dep_007AF50C(A, B: Single): Single; begin Result := 0; end;
function TV007AC1F4.dep_007AC51C(const V: TVec3): Single; begin Result := 0; end;
function TV007AC1F4.dep_007AC3A4: Single; begin Result := 0; end;
procedure TV007AC1F4.dep_007AC46C; begin end;
function dep_004A6410(A, B: Single): Single; begin Result := 0; end;
function dep_004A2B6C(A, B, T: Single): Single; begin Result := 0; end;
procedure TV007AC1F4.sub_007AC1F4(B: Boolean);
var U, T: Single; V1, V2, V3: TVec3;
begin
  F31F := B;
  if F26C and F31F then
  begin
    V1 := FB4.F44.dep_00890D28;
    V2 := F44.dep_00890D28;
    dep_007AE2A4(V1, V2);
    FB4.F44.dep_00890D00(V1);
    F44.dep_00890D00(V2);
    T := dep_007AF50C(F30C.X + F300.X, F30C.Z + F300.Z);
    F3AC := T + F20C;
    F3B0 := F3AC;
    V3 := FB4.F44.dep_00890D28;
    F320 := dep_007AC51C(V3);
    U := dep_004A6410(F320, F25C);
    F328 := dep_004A2B6C(F24C, F254, U);
    F32C := dep_004A2B6C(F250, F258, U);
    F294 := F30C.Y - T;
    F324 := dep_007AC3A4;
    V3 := F44.dep_00890D28;
    F300 := V3;
    dep_007AC46C;
    F44.dep_00890D00(F300);
    F29C := F29C - [4];
  end;
end;
end.
