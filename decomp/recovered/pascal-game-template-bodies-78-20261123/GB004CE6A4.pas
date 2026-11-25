unit GB004CE6A4;
{$G+}
interface
uses GC004CE6A4;
type
TOb = class(TObject)
  Pad0: array[0..$1C-5] of Byte;
  F1C: TVec4;
  procedure dep_00890CD0(const V: TVec4);
end;
TX = class(TObject)
  Pad0: array[0..$44-5] of Byte;
  F44: TOb;
  Pad1: array[0..$4C-$48-1] of Byte;
  F4C: TOb;
  Pad2: array[0..$B4-$50-1] of Byte;
  FB4: Pointer;
  procedure sub_004CE6A4(A, B: Single);
end;
procedure dep_004A229C(var V: TVec4; const P: TVec4);
function dep_004A3224(const V: TVec4): Single;
procedure dep_004A3418(var V: TVec4);
procedure dep_004A2A94(const A, B: TVec4; var R: TVec4);
procedure dep_004A227C(var V: TVec4; const P: TVec4; W: Single);
function dep_004A29E8(const A, B: TVec4): Single;
function dep_004A67B8(X: Single): Single;
function dep_004A64E4(X: Single): Single;
function dep_004A6E64(V, A, B: Single): Single;
procedure dep_004A3AC4(var V: TVec4; const Axis: TVec4; Angle: Single);
procedure dep_004A35F4(var V: TVec4; S: Single);
function dep_004A257C(const A, B: TVec4): TVec4;
function dep_004A238C(const A, B: TVec4): TVec4;
implementation
procedure TOb.dep_00890CD0(const V: TVec4); begin end;
procedure dep_004A229C(var V: TVec4; const P: TVec4); begin end;
function dep_004A3224(const V: TVec4): Single; begin Result := 0; end;
procedure dep_004A3418(var V: TVec4); begin end;
procedure dep_004A2A94(const A, B: TVec4; var R: TVec4); begin end;
procedure dep_004A227C(var V: TVec4; const P: TVec4; W: Single); begin end;
function dep_004A29E8(const A, B: TVec4): Single; begin Result := 0; end;
function dep_004A67B8(X: Single): Single; begin Result := 0; end;
function dep_004A64E4(X: Single): Single; begin Result := 0; end;
function dep_004A6E64(V, A, B: Single): Single; begin Result := 0; end;
procedure dep_004A3AC4(var V: TVec4; const Axis: TVec4; Angle: Single); begin end;
procedure dep_004A35F4(var V: TVec4; S: Single); begin end;
function dep_004A257C(const A, B: TVec4): TVec4; begin end;
function dep_004A238C(const A, B: TVec4): TVec4; begin end;
procedure TX.sub_004CE6A4(A, B: Single);
var Ang, L: Single; P, V, W, T: TVec4;
begin
  if FB4 <> nil then begin
    P := F44.F1C;
    dep_004A229C(V, P);
    L := dep_004A3224(V);
    dep_004A3418(V);
    dep_004A2A94(F4C.F1C, V, W);
    if dep_004A3224(W) < 0.001 then
      dep_004A227C(W, dep_008F4A68, 0)
    else
      dep_004A3418(W);
    Ang := dep_004A67B8(dep_004A29E8(F4C.F1C, V));
    Ang := dep_004A6E64(Ang + dep_004A64E4(A), 0.025, Pi - 0.025);
    dep_004A229C(V, F4C.F1C);
    dep_004A3AC4(V, W, -Ang);
    dep_004A3AC4(V, F4C.F1C, -dep_004A64E4(B));
    dep_004A35F4(V, L);
    T := dep_004A238C(F44.F1C, dep_004A257C(V, P));
    F44.dep_00890CD0(T);
  end;
end;
end.
