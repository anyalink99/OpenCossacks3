unit GB0082C320;
interface
uses GC0082C320;
type
TSet8 = set of 0..7;
TObj44 = class(TObject)
  Pad0: array[0..$1C-5] of Byte;
  F1C: Single;
  F20: Single;
  F24: Single;
  function dep_00890D28: TVec3;
end;
TQ = class(TObject)
  Pad0: array[0..$10-5] of Byte;
  F10: Single;
end;
TY = class(TObject)
  Pad0: array[0..$44-5] of Byte;
  F44: TObj44;
  Pad1: array[0..$54-$48-1] of Byte;
  F54: TSet8;
  Pad2: array[0..$198-$55-1] of Byte;
  F198: TQ;
end;
TX = class(TObject)
  F4: TY;
  Pad0: array[0..$10-8-1] of Byte;
  F10: Single;
  F14: Single;
  F18: Single;
  procedure sub_0082C320(P1: TObject; P2: Boolean);
end;
function dep_004A2504(const A, B: TVec3): TVec3;
function dep_004A31FC(const A: TVec3): Single;
procedure dep_004A328C(var A: TVec3);
function dep_005103E0(const A, B: TVec3): Single;
function dep_004A368C(const A: TVec3; S: Single): TVec3;
function dep_004A2338(const A, B: TVec3): TVec3;
implementation
function TObj44.dep_00890D28: TVec3; begin end;
function dep_004A2504(const A, B: TVec3): TVec3; begin end;
function dep_004A31FC(const A: TVec3): Single; begin Result := 0; end;
procedure dep_004A328C(var A: TVec3); begin end;
function dep_005103E0(const A, B: TVec3): Single; begin Result := 0; end;
function dep_004A368C(const A: TVec3; S: Single): TVec3; begin end;
function dep_004A2338(const A, B: TVec3): TVec3; begin end;
procedure TX.sub_0082C320(P1: TObject; P2: Boolean);
var D: Single; Dir, NewPos, A, B: TVec3;
begin
  A := F4.F44.dep_00890D28;
  with TY(P1) do
  begin
    B := F44.dep_00890D28;
    Dir := dep_004A2504(B, A);
    if dep_004A31FC(Dir) > dep_008F5CC4 then
      dep_004A328C(Dir)
    else
      Dir := dep_008F4A68;
    D := F10 + F198.F10 + dep_008F5CC4 - dep_005103E0(A, B);
  end;
  if P2 and (D > F18) then D := F18;
  NewPos := dep_004A2338(B, dep_004A368C(Dir, D));
  TY(P1).F44.F1C := NewPos.X;
  TY(P1).F44.F24 := NewPos.Z;
  with TY(P1) do F54 := [4] + F54;
end;
end.
