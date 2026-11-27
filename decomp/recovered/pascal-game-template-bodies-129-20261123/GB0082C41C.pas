unit GB0082C41C;
interface
type
  TVec3 = record X, Y, Z: Single; end;
  PVec3 = ^TVec3;
  PSingle = ^Single;
  TSet8 = set of 0..7;
  TPos = class(TObject)
    Pad0: array[0..$1C-5] of Byte;
    F1C, F20, F24: Single;
    function dep_00890D28: TVec3;
  end;
  T198 = class(TObject)
    Pad0: array[0..$C-5] of Byte;
    FC: Single;
    F10: Single;
  end;
  TP2 = class(TObject)
    Pad0: array[0..$44-5] of Byte;
    F44: TPos;
    Pad1: array[0..$54-$48-1] of Byte;
    F54: TSet8;
    Pad2: array[0..$198-$55-1] of Byte;
    F198: T198;
  end;
  TB = class(TP2)
  end;
  T4 = class(TObject)
    Pad0: array[0..$44-5] of Byte;
    F44: TPos;
  end;
  TX = class(TObject)
    F4: T4;
    F8: Integer;
    FC: Single;
    F10: Single;
    F14: Single;
    F18: Single;
    procedure sub_0082C41C(P2: TP2; P3: Boolean);
  end;
var
  dep_008FC428: PSingle;
  dep_008FC834: PVec3;
procedure dep_004A2504(const A, B: TVec3; var R: TVec3);
function dep_004A31FC(const V: TVec3): Single;
procedure dep_004A35D4(var V: TVec3; S: Single);
function dep_004A368C(const V: TVec3; S: Single): TVec3;
procedure dep_004A2338(const A, B: TVec3; var R: TVec3);
implementation
function TPos.dep_00890D28: TVec3; begin end;
procedure dep_004A2504(const A, B: TVec3; var R: TVec3); begin end;
function dep_004A31FC(const V: TVec3): Single; begin Result := 0; end;
procedure dep_004A35D4(var V: TVec3; S: Single); begin end;
function dep_004A368C(const V: TVec3; S: Single): TVec3; begin end;
procedure dep_004A2338(const A, B: TVec3; var R: TVec3); begin end;
procedure TX.sub_0082C41C(P2: TP2; P3: Boolean);
var
  L0, Dist, H, K: Single;
  Dir, V3, A, B: TVec3;
begin
  A := F4.F44.dep_00890D28;
  with TB(P2) do
  begin
    B := F44.dep_00890D28;
    dep_004A2504(B, A, Dir);
    Dir.Y := 0;
    Dist := dep_004A31FC(Dir);
    if Dist < dep_008FC428^ then
      Dir := dep_008FC834^
    else
      dep_004A35D4(Dir, 1 / Dist);
    H := Self.F10 + F198.F10 - Dist;
  end;
  if P3 and (H > F18) then
    H := (H - F18) * 0.1 + F18;
  with TB(P2) do
  begin
    K := H * F198.FC / (Self.FC + P2.F198.FC);
    L0 := H * Self.FC / (Self.FC + P2.F198.FC);
    dep_004A2338(B, dep_004A368C(Dir, L0), V3);
    F44.F1C := V3.X;
  end;
  with TB(P2) do
  begin
    F44.F24 := V3.Z;
    F54 := F54 + [4];
  end;
  dep_004A2338(A, dep_004A368C(Dir, -K), V3);
  with F4.F44 do
  begin
    F1C := V3.X;
    F24 := V3.Z;
  end;
end;
end.
