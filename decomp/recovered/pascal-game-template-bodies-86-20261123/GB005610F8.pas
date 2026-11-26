//005610F8 159 GB005610F8.TX.sub_005610F8 @TX.sub_005610F8
unit GB005610F8;
interface
type
TVec3 = record X, Y, Z: Single; end;
PVec3 = ^TVec3;
TOb = class(TObject)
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
  procedure dep_v21(var V: TVec3; var N: Integer); virtual;
end;
TL = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: Integer;
  function dep_004FB2F0(I: Integer): TOb;
end;
TM = class(TObject)
  Pad0: array[0..8-5] of Byte;
  F8: TL;
end;
TX = class(TObject)
  Pad0: array[0..$40-5] of Byte;
  F40: TVec3;
  F4C: Boolean;
  Pad1: array[$4D..$5F] of Byte;
  F60: TM;
  procedure sub_005610F8(var V: TVec3);
end;
var dep_008FC308: PVec3;
procedure dep_004A35D4(var V: TVec3; S: Single);
procedure dep_004A21B4(const A: TVec3; var B: TVec3);
implementation
procedure TOb.v0; begin end;
procedure TOb.v1; begin end;
procedure TOb.v2; begin end;
procedure TOb.v3; begin end;
procedure TOb.v4; begin end;
procedure TOb.v5; begin end;
procedure TOb.v6; begin end;
procedure TOb.v7; begin end;
procedure TOb.v8; begin end;
procedure TOb.v9; begin end;
procedure TOb.v10; begin end;
procedure TOb.v11; begin end;
procedure TOb.v12; begin end;
procedure TOb.v13; begin end;
procedure TOb.v14; begin end;
procedure TOb.v15; begin end;
procedure TOb.v16; begin end;
procedure TOb.v17; begin end;
procedure TOb.v18; begin end;
procedure TOb.v19; begin end;
procedure TOb.v20; begin end;
procedure TOb.dep_v21(var V: TVec3; var N: Integer); begin end;
function TL.dep_004FB2F0(I: Integer): TOb; begin Result := nil; end;
procedure dep_004A35D4(var V: TVec3; S: Single); begin end;
procedure dep_004A21B4(const A: TVec3; var B: TVec3); begin end;
procedure TX.sub_005610F8(var V: TVec3);
var I, N: Integer;
begin
  if not F4C then begin
    V := dep_008FC308^;
    N := 0;
    for I := 0 to F60.F8.FC - 1 do
      F60.F8.dep_004FB2F0(I).dep_v21(V, N);
    if N > 0 then dep_004A35D4(V, 1 / N);
    dep_004A21B4(F40, V);
    F4C := True;
  end;
  dep_004A21B4(V, F40);
end;
end.
