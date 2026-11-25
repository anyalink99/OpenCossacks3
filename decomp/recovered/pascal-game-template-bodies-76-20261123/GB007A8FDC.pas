unit GB007A8FDC;
{$G+}
interface
uses GC007A8FDC;
type
TVec3 = record X, Y, Z: Single; end;
T4C = class(TObject)
  Pad0: array[0..$17] of Byte;
  F1C: TVec4;
end;
TV = class(TObject)
  Pad0: array[0..$47] of Byte;
  F4C: T4C;
  Pad1: array[0..$117] of Byte;
  F168: TVec4;
  F178: TVec4;
  F188: TVec4;
  F198: TVec4;
  F1A8: TVec3;
  F1B4: TVec3;
  function dep_004CD2F4: TVec4;
  procedure sub_007A8FDC;
end;
function dep_004A3224(const V: TVec4): Single;
procedure dep_004A3418(var V: TVec4);
function dep_004A2A94(const A, B: TVec4): TVec4;
function dep_004A323C(X, Z: Single): Single;
function dep_004A6934(S: Single): Single;
implementation
function TV.dep_004CD2F4: TVec4; begin end;
function dep_004A3224(const V: TVec4): Single; begin Result := 0; end;
procedure dep_004A3418(var V: TVec4); begin end;
function dep_004A2A94(const A, B: TVec4): TVec4; begin end;
function dep_004A323C(X, Z: Single): Single; begin Result := 0; end;
function dep_004A6934(S: Single): Single; begin Result := 0; end;
procedure TV.sub_007A8FDC;
var S: Single;
begin
  F168 := dep_004CD2F4;
  if dep_004A3224(F168) = 0 then
    F168 := dep_008F4AC4;
  dep_004A3418(F168);
  F188 := dep_004A2A94(F168, F4C.F1C);
  if 1E-5 > dep_004A3224(F188) then begin
    F188 := dep_004A2A94(dep_008F4AC4, F4C.F1C);
    if 1E-5 > dep_004A3224(F188) then
      F188 := dep_004A2A94(dep_008F4AA4, F4C.F1C);
  end;
  F178 := dep_004A2A94(F188, F168);
  dep_004A3418(F178);
  F198 := dep_004A2A94(F178, F168);
  dep_004A3418(F188);
  dep_004A3418(F198);
  S := dep_004A323C(F198.X, F198.Z);
  F1A8.X := F198.X * S;
  F1A8.Y := 0;
  F1A8.Z := F198.Z * S;
  S := dep_004A323C(F168.X, F168.Z);
  F1B4.Y := 0;
  if 1E-6 > S then begin
    S := dep_004A6934(dep_004A323C(F178.X, F178.Z));
    F1B4.X := F178.X * S;
    F1B4.Z := F178.Z * S;
  end else begin
    S := dep_004A6934(S);
    F1B4.X := F168.X * S;
    F1B4.Z := F168.Z * S;
  end;
end;
end.
