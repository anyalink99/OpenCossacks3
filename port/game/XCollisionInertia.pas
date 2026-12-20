unit XCollisionInertia;
{$I oc3.inc}

{ PARTIAL port (r19): class layout from the constructor 0x82BA04 (instance size $B0, TObject descendant), the
  small routines translated from this repository's decomp/ recovery and checked against the game binary.
  The collision solver routines 0x82BC98, 0x82C5C4, 0x82C86C and 0x82CF18 need XTrackPoint (unported) and are
  `PORT: TODO` stubs: until they are ported units do not push each other apart (gameplay/lockstep difference). }

interface

uses
  Classes, OSWVectorTypes, OSWGeometry, OSWScene;

type
  TXCollisionInertia = class(TObject)
  public
    FOwner: TOSWBaseSceneObject;   { 04 the game object (TXGameObject) }
    F8: Boolean;                   { 08 = True }
    FC: Single;                    { 0C = 1.0, weight in the push split (0x82C41C) }
    F10: Single;                   { 10 = 0.08, radius }
    F14: Single;                   { 14 = 1.5 }
    F18: Single;                   { 18 = 0.01, max push per step }
    F1C: Single;                   { 1C = 5 }
    F20: Single;                   { 20 = 0.5 }
    F24: Single;                   { 24 = 4 }
    F28: Single;                   { 28 = 0.01 }
    F2C: Single;                   { 2C = 0.02 }
    F30: Single;                   { 30 = 0.003 }
    F34: Single;                   { 34 = 45 (not copied by Assign) }
    F38: LongInt;                  { 38 = 4 }
    F3C: Boolean;                  { 3C = True }
    F40: LongInt;                  { 40 = 4 }
    F44: LongInt;                  { 44 = 0 }  // PORT: type of the zero-initialised dwords not proved yet
    F48: TAffineVector;            { 48 move direction (0x82BBF0) }
    F54: TAffineVector;            { 54 }
    F60: TAffineVector;            { 60 }
    F6C: TAffineVector;            { 6C }
    F78: TAffineVector;            { 78 }
    F84: Single;                   { 84 }
    F88: Single;                   { 88 }
    F8C: Boolean;                  { 8C }
    F8D: Boolean;                  { 8D pending contacts (XSpacePartition) }
    F90: Single;                   { 90 }
    F94: Single;                   { 94 }
    F98: Single;                   { 98 }
    F9C: Single;                   { 9C }
    FA0: Single;                   { A0 }
    FA4: Boolean;                  { A4 }
    FA5: Boolean;                  { A5 }
    FA8: Single;                   { A8 }
    FAC: Single;                   { AC }
    constructor Create(AOwner: TOSWBaseSceneObject);                       { 0x82BA04 }
    destructor Destroy; override;                                          { 0x82BB6C }
    procedure Sub_0082BB94(Source: TXCollisionInertia);                    { Assign of the parameters }
    procedure Sub_0082BBF0;                                                { position changed: move direction }
    procedure Sub_0082BC70;
    procedure Sub_0082BC98(Other: TOSWBaseSceneObject);
    procedure Sub_0082C320(Other: TOSWBaseSceneObject; Clamp: Boolean);
    procedure Sub_0082C41C(Other: TOSWBaseSceneObject; Clamp: Boolean);
    procedure Sub_0082C5C4;
    procedure Sub_0082C86C(Other: TOSWBaseSceneObject);
    procedure Sub_0082CF18;
    property Prop8D: Boolean read F8D write F8D;
  end;

implementation

uses
  OSWMisc, XMath, XGameObject;

{ native +$54 of a scene object, bit 4 (outside the 4 values of TObjectChange) }
procedure SetChangeBit4(O: TOSWBaseSceneObject);
begin
  PByte(@O.FChanges)^ := PByte(@O.FChanges)^ or $10;
end;

function OtherInertia(O: TOSWBaseSceneObject): TXCollisionInertia;
begin
  Result := TXCollisionInertia(TXGameObject(O).FCollisionInertia);   { +198 }
end;

constructor TXCollisionInertia.Create(AOwner: TOSWBaseSceneObject);
begin
  inherited Create;
  FOwner := AOwner;
  F8 := True;
  FC := 1; F10 := 0.08; F14 := 1.5; F18 := 0.01; F1C := 5; F20 := 0.5; F24 := 4;
  F28 := 0.01; F2C := 0.02; F30 := 0.003; F34 := 45;
  F38 := 4;
  F3C := True;
  F40 := 4;
  F44 := 0;
  F48 := NullVector; F54 := NullVector; F60 := NullVector; F6C := NullVector; F78 := NullVector;
  F84 := 0; F88 := 0;
  F8C := False; F8D := False;
  F90 := 0; F94 := 0; F98 := 0; F9C := 0; FA0 := 0;
  FA4 := False; FA5 := False;
  FA8 := 0; FAC := 0;
end;

destructor TXCollisionInertia.Destroy;
begin
  inherited;
end;

procedure TXCollisionInertia.Sub_0082BB94(Source: TXCollisionInertia);
begin
  if Source = nil then Exit;
  F8 := Source.F8;
  FC := Source.FC;
  F10 := Source.F10;
  F14 := Source.F14;
  F18 := Source.F18;
  F1C := Source.F1C;
  F20 := Source.F20;
  F24 := Source.F24;
  F28 := Source.F28;
  F2C := Source.F2C;
  F30 := Source.F30;
  F38 := Source.F38;
  F3C := Source.F3C;
  F40 := Source.F40;
end;

procedure TXCollisionInertia.Sub_0082BBF0;
begin
  F48 := Sub_004A215C(Sub_004A257C(FOwner.FPosition.FCoords, FOwner.FLocalMatrix^[3]));
  F48[1] := 0;
  if Sub_004A31FC(F48) > EPSILON then
    Sub_004A328C(F48)
  else
    F48 := XVector;
end;

procedure TXCollisionInertia.Sub_0082BC70;
begin
  F9C := 0;
  with FOwner do
    if (PByte(@FChanges)^ and $10) <> 0 then
      PByte(@FChanges)^ := PByte(@FChanges)^ and not $10;
end;

procedure TXCollisionInertia.Sub_0082BC98(Other: TOSWBaseSceneObject);
begin
  // PORT: TODO 0x82BC98 (1653 bytes, needs XTrackPoint 0x7D1CF8/0x7D1E20, XGameObject 0x7CC45C)
end;

procedure TXCollisionInertia.Sub_0082C320(Other: TOSWBaseSceneObject; Clamp: Boolean);
var
  D: Single;
  Dir, NewPos, A, B: TAffineVector;
begin
  A := FOwner.FPosition.Sub_00890D28;
  B := Other.FPosition.Sub_00890D28;
  Dir := Sub_004A2504(B, A);
  if Sub_004A31FC(Dir) > EPSILON then
    Sub_004A328C(Dir)
  else
    Dir := XVector;
  D := F10 + OtherInertia(Other).F10 + EPSILON - Sub_005103E0(A, B);
  if Clamp and (D > F18) then D := F18;
  NewPos := Sub_004A2338(B, Sub_004A368C(Dir, D));
  Other.FPosition.FCoords[0] := NewPos[0];
  Other.FPosition.FCoords[2] := NewPos[2];
  SetChangeBit4(Other);
end;

procedure TXCollisionInertia.Sub_0082C41C(Other: TOSWBaseSceneObject; Clamp: Boolean);
var
  L0, Dist, H, K: Single;
  Dir, V3, A, B: TAffineVector;
  OI: TXCollisionInertia;
begin
  OI := OtherInertia(Other);
  A := FOwner.FPosition.Sub_00890D28;
  B := Other.FPosition.Sub_00890D28;
  Sub_004A2504(B, A, Dir);
  Dir[1] := 0;
  Dist := Sub_004A31FC(Dir);
  if Dist < EPSILON then
    Dir := XVector
  else
    Sub_004A35D4(Dir, 1 / Dist);
  H := F10 + OI.F10 - Dist;
  if Clamp and (H > F18) then
    H := (H - F18) * 0.1 + F18;
  K := H * OI.FC / (FC + OI.FC);
  L0 := H * FC / (FC + OI.FC);
  V3 := Sub_004A2338(B, Sub_004A368C(Dir, L0));
  Other.FPosition.FCoords[0] := V3[0];
  Other.FPosition.FCoords[2] := V3[2];
  SetChangeBit4(Other);
  V3 := Sub_004A2338(A, Sub_004A368C(Dir, -K));
  FOwner.FPosition.FCoords[0] := V3[0];
  FOwner.FPosition.FCoords[2] := V3[2];
end;

procedure TXCollisionInertia.Sub_0082C5C4;
begin
  // PORT: TODO 0x82C5C4 (676 bytes, needs XTrackPoint 0x7D1CF8/0x7D1E20/0x7D23CC/0x7D5A2C, XGameObject 0x7CE3C0)
end;

procedure TXCollisionInertia.Sub_0082C86C(Other: TOSWBaseSceneObject);
begin
  // PORT: TODO 0x82C86C (1701 bytes, contact with Other; needs XTrackPoint 0x7D1CF8/0x7D2310/0x7D23CC)
end;

procedure TXCollisionInertia.Sub_0082CF18;
begin
  // PORT: TODO 0x82CF18 (1167 bytes, resolves the pending contacts; needs XTrackPoint, XGameObject 0x7CC45C)
end;

end.
