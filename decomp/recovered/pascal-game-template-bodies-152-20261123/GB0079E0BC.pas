unit GB0079E0BC;
interface
type
TVec3 = record X, Y, Z: Single; end;
PVec3 = ^TVec3;
TPt8 = record A, B: Integer; end;
TObj14 = class(TObject)
  Pad0: array[0..$B] of Byte;
  F10: Integer;
end;
TItem = class(TObject)
  Pad0: array[0..$F] of Byte;
  F14: TObj14;
  Pad1: array[0..3] of Byte;
  F1C: Integer;
  Pad2: array[0..$C3] of Byte;
  FE4: Integer;
  FE8: TVec3;
  FF4: Single;
  Pad3: array[0..$B] of Byte;
  F104: Byte;
  Pad4: array[0..$4A] of Byte;
  F150: Boolean;
  Pad5: array[0..$4E] of Byte;
  F1A0: Boolean;
  function dep_007B1F4C: Integer;
  procedure dep_00791DE8;
  function dep_007B4FA4(B: Byte): TVec3;
end;
TF10 = class(TObject)
  function dep_0078E2D4: TObject;
end;
TGrp = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: Boolean;
  Pad1: array[0..6] of Byte;
  F10: TF10;
  F14: Byte;
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3; virtual;
  procedure Delete(I: Integer); virtual;
  function dep_0079AF6C: Integer;
  function dep_0079AF38(I: Integer): TItem;
end;
TB4 = class(TObject)
  F4: TPt8;
  Pad0: array[0..$43] of Byte;
  F50: Boolean;
end;
TBC = class(TObject)
  procedure dep_0085C838(A, B: Pointer; X, Y: Integer);
end;
TB = class(TObject)
  F4: TB4;
  Pad0: array[0..3] of Byte;
  FC: TBC;
  procedure dep_0084DBF4(O: TObject);
end;
TV0079E0BC = class(TObject)
  Pad0: array[0..$B] of Byte;
  F10: TVec3;
  F1C: Boolean;
  Pad1: array[0..$A] of Byte;
  F28: TVec3;
  F34: TGrp;
  F38: TB;
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V0C; virtual;
  procedure dep_0079E360;
  procedure dep_0079D220;
  procedure dep_0079D224(const V: TVec3);
  procedure dep_0079B69C;
  procedure dep_0079B6F0(const V: TVec3);
  procedure sub_0079E0BC(G: TGrp);
end;
var dep_008FC6BC: PVec3; dep_008FC834: PVec3;
procedure dep_004A3A84(var V: TVec3; var Axis: TVec3; A: Single);
function dep_004A3528(const A, B: TVec3): Single;
function dep_004A67B8(X: Single): Single;
function dep_004A6520(X: Single): Single;
function dep_004A2A60(const A: TVec3; var B: TVec3): TVec3;
implementation
procedure dep_004A3A84(var V: TVec3; var Axis: TVec3; A: Single); begin end;
function dep_004A3528(const A, B: TVec3): Single; begin Result := 0; end;
function dep_004A67B8(X: Single): Single; begin Result := 0; end;
function dep_004A6520(X: Single): Single; begin Result := 0; end;
function dep_004A2A60(const A: TVec3; var B: TVec3): TVec3; begin end;
function TItem.dep_007B1F4C: Integer; begin Result := 0; end;
procedure TItem.dep_00791DE8; begin end;
function TItem.dep_007B4FA4(B: Byte): TVec3; begin end;
function TF10.dep_0078E2D4: TObject; begin Result := nil; end;
procedure TGrp.V0; begin end;
procedure TGrp.V1; begin end;
procedure TGrp.V2; begin end;
procedure TGrp.V3; begin end;
procedure TGrp.Delete(I: Integer); begin end;
function TGrp.dep_0079AF6C: Integer; begin Result := 0; end;
function TGrp.dep_0079AF38(I: Integer): TItem; begin Result := nil; end;
procedure TBC.dep_0085C838(A, B: Pointer; X, Y: Integer); begin end;
procedure TB.dep_0084DBF4(O: TObject); begin end;
procedure TV0079E0BC.V0; begin end;
procedure TV0079E0BC.V1; begin end;
procedure TV0079E0BC.V2; begin end;
procedure TV0079E0BC.V0C; begin end;
procedure TV0079E0BC.dep_0079E360; begin end;
procedure TV0079E0BC.dep_0079D220; begin end;
procedure TV0079E0BC.dep_0079D224(const V: TVec3); begin end;
procedure TV0079E0BC.dep_0079B69C; begin end;
procedure TV0079E0BC.dep_0079B6F0(const V: TVec3); begin end;
procedure TV0079E0BC.sub_0079E0BC(G: TGrp);
var Y, X: Integer; A: Single; R: TVec3; C: TVec3; I: Integer; It: TItem;
begin
  for I := 0 to G.dep_0079AF6C - 1 do
  begin
    G.dep_0079AF38(I).F104 := G.F14;
    G.dep_0079AF38(I).F1A0 := False;
  end;
  for I := 0 to G.dep_0079AF6C - 1 do
    G.dep_0079AF38(I).F150 := True;
  if (F38.F4 = nil) or F38.F4.F50 then
  begin
    F38.dep_0084DBF4(G.F10.dep_0078E2D4);
    Y := F38.F4.F4.A;
    X := F38.F4.F4.B;
    F38.FC.dep_0085C838(nil, nil, X, Y);
    F38.F4.F50 := False;
  end;
  F34 := G;
  F34.F8 := False;
  dep_0079E360;
  if G.dep_0079AF6C = 0 then Exit;
  for I := F34.dep_0079AF6C - 1 downto 0 do
  begin
    It := F34.dep_0079AF38(I);
    if (It.F1C <> 0) and (It.F1C <> 2) and (It.F1C <> 1) and (It.F1C <> 3) then It.F1C := 0;
    if It.dep_007B1F4C <= 0 then F34.Delete(I);
  end;
  for I := 0 to F34.dep_0079AF6C - 1 do
  begin
    It := F34.dep_0079AF38(I);
    It.dep_00791DE8;
    It.FE4 := It.F14.F10;
  end;
  dep_0079D220;
  dep_0079D224(F28);
  if not F1C then
    V0C
  else
    for I := 0 to F34.dep_0079AF6C - 1 do
      F34.dep_0079AF38(I).FE8 := F34.dep_0079AF38(I).dep_007B4FA4(F34.F14);
  R := F10;
  dep_004A3A84(R, dep_008FC6BC^, -Pi / 2);
  dep_0079B69C;
  dep_0079B6F0(R);
  A := dep_004A6520(dep_004A67B8(dep_004A3528(dep_008FC834^, R)));
  C := dep_004A2A60(R, dep_008FC834^);
  if C.Y >= 0 then A := 360 - A;
  for I := 0 to F34.dep_0079AF6C - 1 do
  begin
    It := F34.dep_0079AF38(I);
    It.FF4 := A - 180;
  end;
end;
end.
