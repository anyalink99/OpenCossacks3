unit GB007C4520;
interface
type
TVec3 = record X, Y, Z: Single; end;
TBox = record Min, Max: TVec3; end;
TS8 = set of 0..7;
{$A1}
TQ = class(TObject)
  Pad0: array[0..$62-$4-1] of Byte;
  F62: Byte;
  Pad1: array[0..$68-$63-1] of Byte;
  F68: TVec3;
end;
TX = class(TObject)
  Pad0: array[0..$3C-$4-1] of Byte;
  F3C: TS8;
  procedure v0; virtual;
  procedure v1; virtual;
  procedure v2; virtual;
  procedure v3; virtual;
  procedure v4; virtual;
  procedure v5; virtual;
  procedure v6; virtual;
  procedure v7; virtual;
  procedure v8; virtual;
  procedure v9; virtual;
  procedure v10; virtual;
  procedure v11; virtual;
  procedure v12; virtual;
  procedure v13; virtual;
  procedure v14; virtual;
  procedure v15; virtual;
  procedure v16; virtual;
  procedure v17; virtual;
  procedure v18; virtual;
  procedure v19; virtual;
  procedure v20; virtual;
  procedure v21; virtual;
  procedure GetBox(var B: TBox); virtual;
  function dep_004CA7DC: Single;
  function dep_004CA480: Pointer;
  function dep_004C9D90: Integer;
  procedure sub_007C4520(P: TQ; var B1: Boolean; var B2: Boolean);
end;
{$A8}
function dep_004A7E28(P: Pointer; const V: TVec3; R: Single): Boolean;
function dep_004A8448(const A, B, C: TVec3): Boolean;
implementation
procedure TX.v0; begin end;
procedure TX.v1; begin end;
procedure TX.v2; begin end;
procedure TX.v3; begin end;
procedure TX.v4; begin end;
procedure TX.v5; begin end;
procedure TX.v6; begin end;
procedure TX.v7; begin end;
procedure TX.v8; begin end;
procedure TX.v9; begin end;
procedure TX.v10; begin end;
procedure TX.v11; begin end;
procedure TX.v12; begin end;
procedure TX.v13; begin end;
procedure TX.v14; begin end;
procedure TX.v15; begin end;
procedure TX.v16; begin end;
procedure TX.v17; begin end;
procedure TX.v18; begin end;
procedure TX.v19; begin end;
procedure TX.v20; begin end;
procedure TX.v21; begin end;
procedure TX.GetBox(var B: TBox); begin end;
function TX.dep_004CA7DC: Single; begin end;
function TX.dep_004CA480: Pointer; begin end;
function TX.dep_004C9D90: Integer; begin end;
function dep_004A7E28(P: Pointer; const V: TVec3; R: Single): Boolean; begin end;
function dep_004A8448(const A, B, C: TVec3): Boolean; begin end;
procedure TX.sub_007C4520(P: TQ; var B1: Boolean; var B2: Boolean);
var Box: TBox;
begin
  if P.F62 in [2, 3] then
  begin
    if P.F62 = 2 then
    begin
      B1 := (3 in F3C) or dep_004A7E28(dep_004CA480, P.F68, dep_004CA7DC);
      B2 := dep_004C9D90 > 1;
    end
    else
    begin
      GetBox(Box);
      B1 := (3 in F3C) or dep_004A8448(Box.Min, Box.Max, P.F68);
      B2 := B1 and (dep_004C9D90 > 1);
    end;
  end
  else
  begin
    B1 := True;
    B2 := dep_004C9D90 > 1;
  end;
end;
end.
