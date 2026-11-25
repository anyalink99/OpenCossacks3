unit GB00560CD4;
interface
type
TVec3 = record X, Y, Z: Single; end;
TMatrix = array[0..3, 0..3] of Single;
TB = class(TObject)
  procedure V0; virtual; abstract;
  procedure V1; virtual; abstract;
  procedure V2; virtual; abstract;
  procedure V3; virtual; abstract;
  procedure V4; virtual; abstract;
  procedure V5; virtual; abstract;
  procedure V6; virtual; abstract;
  procedure V7; virtual; abstract;
  procedure V8; virtual; abstract;
  procedure V9; virtual; abstract;
  procedure V10; virtual; abstract;
  procedure V11; virtual; abstract;
  procedure V12; virtual; abstract;
  procedure V13; virtual; abstract;
  procedure V14; virtual; abstract;
  procedure V15; virtual; abstract;
  procedure V16; virtual; abstract;
  procedure V17; virtual; abstract;
  procedure V18; virtual; abstract;
  procedure V19(var A, B: TVec3); virtual; abstract;
end;
TItem = class(TObject)
  Pad0: array[0..$18-$4-1] of Byte;
  F18: TVec3;
  F24: TVec3;
  procedure V0; virtual; abstract;
  procedure V1; virtual; abstract;
  procedure V2; virtual; abstract;
  procedure V3; virtual; abstract;
  procedure V4; virtual; abstract;
  procedure V5; virtual; abstract;
  procedure V6; virtual; abstract;
  procedure V7; virtual; abstract;
  procedure V8; virtual; abstract;
  procedure V9; virtual; abstract;
  procedure V10; virtual; abstract;
  procedure V11; virtual; abstract;
  procedure V12; virtual; abstract;
  procedure V13; virtual; abstract;
  procedure V14; virtual; abstract;
  procedure V15; virtual; abstract;
  procedure V16; virtual; abstract;
  procedure V17; virtual; abstract;
  procedure V18; virtual; abstract;
  procedure V19; virtual; abstract;
  procedure V20; virtual; abstract;
end;
TL = class(TObject)
  Pad0: array[0..$C-$4-1] of Byte;
  FC: Integer;
  function dep_004FB73C(I: Integer): TItem;
end;
TC004F6480 = class(TB)
  Pad0: array[0..$7C-$4-1] of Byte;
  F7C: Integer;
  procedure dep_00505D98(I: Integer; var A, B: TVec3);
end;
TC004F6368 = class(TB)
  Pad0: array[0..$60-$4-1] of Byte;
  F60: TL;
end;
T8 = class(TObject)
  Pad0: array[0..$C-$4-1] of Byte;
  FC: Integer;
  function dep_004FB2F0(I: Integer): TB;
end;
T60 = class(TObject)
  Pad0: array[0..$8-$4-1] of Byte;
  F8: T8;
end;
T144 = class(TObject)
  function dep_004F8010: Integer;
end;
{$A1}
TG = class(TObject)
  Pad0: array[0..$EC-$4-1] of Byte;
  FEC: Byte;
  Pad1: array[0..$144-$ED-1] of Byte;
  F144: T144;
  Pad2: array[0..$1C4-$148-1] of Byte;
  F1C4: Boolean;
  Pad3: array[0..$1C8-$1C5-1] of Byte;
  F1C8: TVec3;
  F1D4: TVec3;
  function dep_005532AC: Integer;
  function dep_005530DC(I: Integer): TMatrix;
end;
TX = class(TObject)
  Pad0: array[0..$24-$4-1] of Byte;
  F24: TVec3;
  F30: TVec3;
  F3C: Boolean;
  Pad1: array[0..$60-$3D-1] of Byte;
  F60: T60;
  function dep_0056174C: TG;
  procedure sub_00560CD4;
end;
{$A8}
procedure dep_004A2188(var V: TVec3; X, Y, Z: Single);
procedure dep_004A21B4(var A: TVec3; const B: TVec3);
function dep_004A4910(const V: TVec3; const M: TMatrix): TVec3;
implementation
function TL.dep_004FB73C(I: Integer): TItem; begin end;
procedure TC004F6480.dep_00505D98(I: Integer; var A, B: TVec3); begin end;
function T8.dep_004FB2F0(I: Integer): TB; begin end;
function T144.dep_004F8010: Integer; begin end;
function TG.dep_005532AC: Integer; begin end;
function TG.dep_005530DC(I: Integer): TMatrix; begin end;
function TX.dep_0056174C: TG; begin end;
procedure dep_004A2188(var V: TVec3; X, Y, Z: Single); begin end;
procedure dep_004A21B4(var A: TVec3; const B: TVec3); begin end;
function dep_004A4910(const V: TVec3; const M: TMatrix): TVec3; begin end;
procedure TX.sub_00560CD4;
var R: TVec3; G: TG;
begin
  if dep_0056174C.F1C4 then
  begin
    F24 := dep_0056174C.F1C8;
    F30 := dep_0056174C.F1D4;
  end
  else if F60.F8.FC = 0 then
  begin
    dep_004A2188(F24, -0.5, -0.5, -0.5);
    dep_004A2188(F30, 0.5, 0.5, 0.5);
  end
  else if (F60.F8.dep_004FB2F0(0) is TC004F6480) and (TC004F6480(F60.F8.dep_004FB2F0(0)).F7C > 0) then
    with TC004F6480(F60.F8.dep_004FB2F0(0)) do dep_00505D98(F7C - 1, Self.F24, Self.F30)
  else if (dep_0056174C.FEC = 0) and (F60.F8.dep_004FB2F0(0) is TC004F6368) and (TC004F6368(F60.F8.dep_004FB2F0(0)).F60.FC > 0) then
    with TC004F6368(F60.F8.dep_004FB2F0(0)).F60 do
    begin
      dep_004FB73C(FC - 1).V20;
      dep_004A21B4(Self.F24, dep_004FB73C(FC - 1).F18);
      dep_004A21B4(Self.F30, dep_004FB73C(FC - 1).F24);
    end
  else
    F60.F8.dep_004FB2F0(0).V19(F24, F30);
  G := dep_0056174C;
  if (G.FEC = 3) and (G.F144.dep_004F8010 > 0) then
    if G.dep_005532AC = -1 then
    begin
      R := dep_004A4910(F24, G.dep_005530DC(G.F144.dep_004F8010 - 1));
      R := dep_004A4910(F30, G.dep_005530DC(G.F144.dep_004F8010 - 1));
    end
    else
    begin
      R := dep_004A4910(F24, G.dep_005530DC(G.F144.dep_004F8010 - 2));
      R := dep_004A4910(F30, G.dep_005530DC(G.F144.dep_004F8010 - 2));
    end;
  F3C := True;
end;
end.
