unit GB0088F4EC;
interface
type
TVec4 = record X, Y, Z, W: Single; end;
PVec4 = ^TVec4;
{$A1}
TX = class(TObject)
  F4: TVec4;
  F14: TVec4;
  F24: TVec4;
  F34: TVec4;
  F44: TVec4;
  F54: TVec4;
  F64: TVec4;
  F74: TVec4;
  F84: Single;
  F88: Single;
  procedure sub_0088F4EC(const Emission, Ambient, Diffuse, Specular: TVec4; Shininess: Single);
end;
{$A8}
procedure dep_004AFD6C(Face, PName: Cardinal; Param: Integer); stdcall;
procedure dep_004AFD64(Face, PName: Cardinal; Params: PVec4); stdcall;
procedure dep_004A229C(var D: TVec4; const S: TVec4);
implementation
procedure dep_004AFD6C(Face, PName: Cardinal; Param: Integer); stdcall; begin end;
procedure dep_004AFD64(Face, PName: Cardinal; Params: PVec4); stdcall; begin end;
procedure dep_004A229C(var D: TVec4; const S: TVec4); begin end;
procedure TX.sub_0088F4EC(const Emission, Ambient, Diffuse, Specular: TVec4; Shininess: Single);
var S: Integer absolute Shininess;
begin
  dep_004AFD6C($408, $1601, S);
  F84 := Shininess;
  F88 := Shininess;
  dep_004AFD64($408, $1600, @Emission);
  dep_004A229C(F4, Emission);
  dep_004A229C(F44, Emission);
  dep_004AFD64($408, $1200, @Ambient);
  dep_004A229C(F14, Ambient);
  dep_004A229C(F54, Ambient);
  dep_004AFD64($408, $1201, @Diffuse);
  dep_004A229C(F24, Diffuse);
  dep_004A229C(F64, Diffuse);
  dep_004AFD64($408, $1202, @Specular);
  dep_004A229C(F34, Specular);
  dep_004A229C(F74, Specular);
end;
end.
