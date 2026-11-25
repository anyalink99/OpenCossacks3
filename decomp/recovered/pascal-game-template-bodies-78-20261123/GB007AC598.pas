unit GB007AC598;
interface
type
TVec3 = array[0..2] of Single;
TO44 = class(TObject)
  function dep_00890D28: TVec3;
  procedure dep_00890D00(const V: TVec3);
end;
TOB4 = class(TObject)
  Pad0: array[0..$44-5] of Byte;
  F44: TO44;
end;
TV007AC598 = class(TObject)
  Pad0: array[0..$44-5] of Byte;
  F44: TO44;
  Pad1: array[0..$B4-$48-1] of Byte;
  FB4: TOB4;
  Pad2: array[0..$2F0-$B8-1] of Byte;
  F2F0: Pointer;
  Pad3: array[0..$300-$2F4-1] of Byte;
  F300: TVec3;
  Pad4: array[0..$324-$30C-1] of Byte;
  F324: Single;
  Pad5: array[0..$3A8-$328-1] of Byte;
  F3A8: Single;
  procedure dep_004CE6A4(A, B: Single);
  function dep_007AC3A4: Single;
  procedure dep_007AC46C;
  procedure sub_007AC598(A, B: Single);
end;
procedure dep_004A328C(var V: TVec3);
procedure dep_004A35D4(var V: TVec3; S: Single);
function dep_004A2338(const V1, V2: TVec3): TVec3;
function dep_004A2504(const V1, V2: TVec3): TVec3;
implementation
function TO44.dep_00890D28: TVec3; begin end;
procedure TO44.dep_00890D00(const V: TVec3); begin end;
procedure TV007AC598.dep_004CE6A4(A, B: Single); begin end;
function TV007AC598.dep_007AC3A4: Single; begin Result := 0; end;
procedure TV007AC598.dep_007AC46C; begin end;
procedure dep_004A328C(var V: TVec3); begin end;
procedure dep_004A35D4(var V: TVec3; S: Single); begin end;
function dep_004A2338(const V1, V2: TVec3): TVec3; begin end;
function dep_004A2504(const V1, V2: TVec3): TVec3; begin end;
procedure TV007AC598.sub_007AC598(A, B: Single);
var C, D: TVec3;
begin
  if F2F0 <> nil then
  begin
    D := F44.dep_00890D28;
    D[1] := 0;
    dep_004A328C(D);
    dep_004A35D4(D, -F3A8);
    C := dep_004A2338(FB4.F44.dep_00890D28, D);
    dep_004CE6A4(A, B);
    F324 := dep_007AC3A4;
    F300 := F44.dep_00890D28;
    dep_007AC46C;
    F44.dep_00890D00(F300);
    D := F44.dep_00890D28;
    D[1] := 0;
    dep_004A328C(D);
    dep_004A35D4(D, -F3A8);
    FB4.F44.dep_00890D00(dep_004A2504(C, D));
  end
  else
  begin
    dep_004CE6A4(A, B);
    F324 := dep_007AC3A4;
    F300 := F44.dep_00890D28;
    dep_007AC46C;
    F44.dep_00890D00(F300);
  end;
end;
end.
