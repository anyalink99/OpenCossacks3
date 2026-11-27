unit GB0073F45C;
interface
type
TVec3 = record X, Y, Z: Single; end;
TVec4 = record X, Y, Z, W: Single; end;
TQ = record
  A: TVec3;
  Pad: array[0..35] of Byte;
  F30: TVec3;
end;
TO4 = class(TObject)
  Pad0: array[0..95] of Byte;
  F64: TQ;
end;
TO3 = class(TObject)
  Pad0: array[0..315] of Byte;
  F140: TO4;
end;
TO2 = class(TObject)
  function dep_004CD2F4: TVec4;
  function dep_004CA428: TVec4;
end;
TO5 = class(TObject)
  function dep_004D1868: Integer;
  function dep_004D1AA0(const V: TVec3): TVec3;
end;
TF54 = class(TObject)
  function dep_0057C968: TO5;
end;
TF4 = class(TObject)
  Pad0: array[0..79] of Byte;
  F54: TF54;
  Pad1: array[0..59] of Byte;
  F94: Integer;
  F98: Integer;
  function dep_00710280: TO2;
  function dep_007101F0: TO3;
  function dep_00716420(A, B: Integer): TVec3;
end;
TOb = class(TObject)
  procedure dep_00511610(A, B, C, D: Single);
  procedure dep_005115B8(A, B, C, D, E, F, G, H: Single);
end;
TX = class(TObject)
  F4: TF4;
  Pad0: array[0..3] of Byte;
  FC: Integer;
  F10: Integer;
  F14: Integer;
  F18: Integer;
  F1C: TVec3;
  F28: TVec3;
  Pad1: array[0..230] of Byte;
  F11B: Boolean;
  function dep_00740700: TOb;
  procedure M;
end;
var
  dep_008FC6BC: ^TVec3;
function dep_004A2144(X, Y, Z: Single): TVec3;
function dep_004A5784(const A, B, C: TVec3): TVec4;
function dep_004A572C(const A: TVec3; var B: TVec3): TVec4;
function dep_004A215C(const A: TVec4): TVec3;
function dep_004A7890(const A, B, C: TVec4): TVec3;
function dep_004A21C8(const V: TVec3; W: Single): TVec4;
function dep_004A2504(const A, B: TVec3): TVec3;
function dep_004A74DC(const A, B, C, D: TVec4): TVec4;
function dep_004A368C(const V: TVec3; S: Single): TVec3;
function dep_004A2338(const A, B: TVec3): TVec3;
implementation
function TO2.dep_004CD2F4: TVec4; begin end;
function TO2.dep_004CA428: TVec4; begin end;
function TO5.dep_004D1868: Integer; begin Result := 0; end;
function TO5.dep_004D1AA0(const V: TVec3): TVec3; begin end;
function TF54.dep_0057C968: TO5; begin Result := nil; end;
function TF4.dep_00710280: TO2; begin Result := nil; end;
function TF4.dep_007101F0: TO3; begin Result := nil; end;
function TF4.dep_00716420(A, B: Integer): TVec3; begin end;
procedure TOb.dep_00511610(A, B, C, D: Single); begin end;
procedure TOb.dep_005115B8(A, B, C, D, E, F, G, H: Single); begin end;
function TX.dep_00740700: TOb; begin Result := nil; end;
function dep_004A2144(X, Y, Z: Single): TVec3; begin end;
function dep_004A5784(const A, B, C: TVec3): TVec4; begin end;
function dep_004A572C(const A: TVec3; var B: TVec3): TVec4; begin end;
function dep_004A215C(const A: TVec4): TVec3; begin end;
function dep_004A7890(const A, B, C: TVec4): TVec3; begin end;
function dep_004A21C8(const V: TVec3; W: Single): TVec4; begin end;
function dep_004A2504(const A, B: TVec3): TVec3; begin end;
function dep_004A74DC(const A, B, C, D: TVec4): TVec4; begin end;
function dep_004A368C(const V: TVec3; S: Single): TVec3; begin end;
function dep_004A2338(const A, B: TVec3): TVec3; begin end;
procedure TX.M;
var D0, D1, S8, D2: Single; V10, V1C, V28, V34, V40, V4C, V58: TVec3; V64, V74: TVec4; V84, V90: TVec3;
  V9C, VAC, VBC: TVec4;
begin
  D0 := 0; D1 := 0; D2 := 0;
  if dep_00740700 = nil then Exit;
  if F11B then begin
    dep_00740700.dep_00511610(FC, F10, F14, F18);
    Exit;
  end;
  with F4 do Self.F28 := dep_00716420(F94, F98);
  V10 := F1C;
  V28 := F28;
  V10.Z := -V10.Z;
  V28.Z := -V28.Z;
  S8 := F14;
  with F4.F54 do begin
    V40 := dep_0057C968.dep_004D1AA0(dep_004A2144(S8, dep_0057C968.dep_004D1868 - 1, 0));
    V4C := dep_0057C968.dep_004D1AA0(dep_004A2144(S8, 1, 0));
  end;
  V58 := F28;
  V58.Z := -V58.Z;
  V9C := dep_004A5784(V40, V4C, V58);
  VAC := dep_004A572C(V10, dep_008FC6BC^);
  V84 := dep_004A215C(F4.dep_00710280.dep_004CD2F4);
  VBC := dep_004A572C(V10, V84);
  V1C := dep_004A7890(V9C, VAC, VBC);
  V40 := V10;
  V4C := dep_004A215C(F4.dep_00710280.dep_004CA428);
  with F4.dep_007101F0.F140.F64 do begin
    V64 := dep_004A21C8(A, 0);
    V90 := dep_004A2504(V4C, V40);
    V74 := dep_004A74DC(dep_004A21C8(V40, 0), dep_004A21C8(V90, 0), V64, dep_004A21C8(V84, 0));
    V58 := dep_004A215C(V74);
    V58 := dep_004A2338(V58, dep_004A368C(dep_004A2504(A, F30), 1));
  end;
  V9C := dep_004A5784(V40, V4C, V58);
  VAC := dep_004A572C(V28, dep_008FC6BC^);
  VBC := dep_004A572C(V28, V84);
  V34 := dep_004A7890(V9C, VAC, VBC);
  dep_00740700.dep_005115B8(V10.X, -V10.Z, V1C.X, -V1C.Z, V28.X, -V28.Z, V34.X, -V34.Z);
end;
end.
