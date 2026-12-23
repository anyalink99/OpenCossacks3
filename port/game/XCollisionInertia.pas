unit XCollisionInertia;
{$I oc3.inc}

{ The collision inertia of a game object: class layout from the constructor 0x82BA04 (TObject descendant), the
  small routines translated from this repository's decomp/ recovery and checked against the game binary, the
  solver routines 0x82BC98, 0x82C5C4, 0x82C86C and 0x82CF18 translated from the disassembly (Single fields and
  the native evaluation order). The field types of 84..AC follow their use in the solver. }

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
    F44: LongInt;                  { 44 contacts of this step (limit F40) }
    F48: TAffineVector;            { 48 move direction (0x82BBF0) }
    F54: TAffineVector;            { 54 }
    F60: TAffineVector;            { 60 }
    F6C: TAffineVector;            { 6C }
    F78: TAffineVector;            { 78 }
    F84: LongInt;                  { 84 blocked steps }
    F88: Single;                   { 88 detour angle (degrees) }
    F8C: Boolean;                  { 8C }
    F8D: Boolean;                  { 8D pending contacts (XSpacePartition) }
    F90: TObject;                  { 90 blocking game object }
    F94: TObject;                  { 94 previous blocking game object }
    F98: TObject;                  { 98 game object being walked around }
    F9C: TObject;                  { 9C game object pushed by this one }
    FA0: LongInt;                  { A0 contacts with movable objects }
    FA4: Boolean;                  { A4 }
    FA5: Boolean;                  { A5 }
    FA8: TObject;                  { A8 first blocking contact }
    FAC: TObject;                  { AC second blocking contact }
    FB0: Boolean;                  { B0 detour set (the native writes this byte at the end of its instance) }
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

{ NaN: a unit on its own track point or two units at one place give a zero vector, and its normalise gives NaN, in the
  original too. Its comparisons then leave the routine or end the detour. The comparisons below that are marked with the
  address of the original's jump keep that: NotTrue(A >= B) is "A < B or NaN" (D7Compare). Tests: TestNaN. }

uses
  D7Compare, OSWMisc, XMath, XGameObject, XTrackPoint;

{ native +$54 of a scene object, bit 4 (outside the 4 values of TObjectChange) }
procedure SetChangeBit4(O: TOSWBaseSceneObject);
begin
  PByte(@O.FChanges)^ := PByte(@O.FChanges)^ or $10;
end;

function OtherInertia(O: TOSWBaseSceneObject): TXCollisionInertia;
begin
  Result := TXCollisionInertia(TXGameObject(O).FCollisionInertia);   { +198 }
end;

function PosOf(O: TOSWBaseSceneObject): TAffineVector;
begin
  Result := O.FPosition.Sub_00890D28;
end;

function TrackOf(O: TOSWBaseSceneObject): TXTrackPoint;
begin
  Result := TXTrackPoint(TXGameObject(O).FField0495);                { +CC }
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
  F90 := nil; F94 := nil; F98 := nil; F9C := nil; FA0 := 0;
  FA4 := False; FA5 := False;
  FA8 := nil; FAC := nil;
  FB0 := False;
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
  if Sub_004A31FC(F48) > cXMathEpsilon then
    Sub_004A328C(F48)
  else
    F48 := XVector;
end;

procedure TXCollisionInertia.Sub_0082BC70;
begin
  F9C := nil;
  with FOwner do
    if (PByte(@FChanges)^ and $10) <> 0 then
      PByte(@FChanges)^ := PByte(@FChanges)^ and not $10;
end;

procedure TXCollisionInertia.Sub_0082BC98(Other: TOSWBaseSceneObject);
var
  O: TOSWBaseSceneObject;
  OI: TXCollisionInertia;
  TP: TXTrackPoint;
  Side: Boolean;
  R, D, S84: Single;
  E94: Extended;
  V0C, V18, V24, V30, V3C, V48, V54, V60, T6C: TAffineVector;
begin
  O := FOwner;
  if not F3C then
    if OtherInertia(Other).F8 then Exit;
  TP := TrackOf(O);
  { the native compares the current point as an unsigned value with the signed point count }
  if not (Int64(Cardinal(TP.F44)) < Int64(TP.Sub_007D1E20)) then Exit;
  S84 := Sub_005103E0(PosOf(O), PosOf(Other));
  if NotTrue(Sub_005103E0(PosOf(O), TrackOf(O).Sub_007D5A2C(TrackOf(O).F44).FPosition) >= S84) then Exit;   { 82BD52 }
  OI := OtherInertia(Other);
  R := F10 + OI.F10 + cXMathEpsilon;
  V3C := Sub_004A2504(TrackOf(O).Sub_007D5A2C(TrackOf(O).F44).FPosition, PosOf(O));
  V3C[1] := 0;
  Sub_004A328C(V3C);
  D := Sub_004A59E8(PosOf(Other), PosOf(O), V3C);
  if NotTrue(R > D) then Exit;                                                { 82BDEC }
  if TrackOf(Other).Sub_007D1CF8 then
    if Sub_004A3528(F48, TXGameObject(Other).Sub_007CC45C) >= 0 then Exit;
  T6C := Sub_004A2504(PosOf(Other), PosOf(O));
  S84 := Sub_004A3528(V3C, T6C);
  E94 := Pi / 4;
  if Cos(E94) >= S84 then Exit;
  V24 := PosOf(Other);
  V30[0] := V3C[2];
  V30[1] := 0;
  V30[2] := -V3C[0];
  if TrackOf(Other).Sub_007D1CF8 then
  begin
    V48 := Sub_004A27D0(PosOf(O), V24, 0.5, 0.5);
    V54 := Sub_004A2338(V48, Sub_004A368C(V30, F10));
    V60 := Sub_004A2504(V48, Sub_004A368C(V30, F10));
    S84 := Sub_005103E0(V54, PosOf(O));
    if Sub_005103E0(V60, PosOf(O)) > S84 then
    begin
      Side := True;
      V0C := V54;
    end
    else
    begin
      Side := False;
      V0C := V60;
    end;
    V18 := Sub_004A2504(V0C, PosOf(O));
    if Sub_005103E0(PosOf(O), V0C) > F10 then
    begin
      E94 := Cos(Sub_004A64E4(F34));
      if NotTrue(E94 >= Sub_004A3528(F48, V18)) then                          { 82C014, 82C2BF }
      begin
        TrackOf(O).Sub_007D23D8(V0C);
        TrackOf(O).Sub_007D23CC(True);
        FB0 := True;
      end;
    end;
    TP := TrackOf(Other);
    V3C := Sub_004A2504(TP.Sub_007D5A2C(TP.F44).FPosition, V24);
    V3C[1] := 0;
    Sub_004A328C(V3C);
    V30[0] := V3C[2];
    V30[1] := 0;
    V30[2] := -V3C[0];
    if Side then
      V0C := Sub_004A2338(V48, Sub_004A368C(V30, OI.F10))
    else
      V0C := Sub_004A2504(V48, Sub_004A368C(V30, OI.F10));
    V3C := TXGameObject(Other).Sub_007CC45C;
    V18 := Sub_004A2504(V0C, V24);
    if NotTrue(Sub_005103E0(V24, V0C) > OI.F10) then Exit;                    { 82C0FA }
    E94 := Cos(Sub_004A64E4(F34));
    if E94 >= Sub_004A3528(V3C, V18) then Exit;
    TrackOf(Other).Sub_007D23D8(V0C);
    TrackOf(Other).Sub_007D23CC(True);
    OI.FB0 := True;
  end
  else
  begin
    V54 := Sub_004A2338(V24, Sub_004A368C(V30, R));
    V60 := Sub_004A2504(V24, Sub_004A368C(V30, R));
    S84 := Sub_005103E0(V54, PosOf(O));
    if Sub_005103E0(V60, PosOf(O)) > S84 then
      V0C := V54
    else
      V0C := V60;
    S84 := Sub_005103E0(V0C, PosOf(O));
    if Sub_005103E0(TrackOf(O).Sub_007D5A2C(TrackOf(O).F44).FPosition, PosOf(O)) > S84 then
    begin
      V18 := Sub_004A2504(V0C, PosOf(O));
      E94 := Cos(Sub_004A64E4(F34));
      if NotTrue(E94 >= Sub_004A3528(F48, V18)) then                          { 82C014, 82C2BF }
      begin
        TrackOf(O).Sub_007D23CC(True);
        TrackOf(O).Sub_007D23D8(V0C);
        FB0 := True;
      end
      else
        TrackOf(O).Sub_007D23CC(False);
    end
    else
      TrackOf(O).Sub_007D23CC(False);
  end;
end;

procedure TXCollisionInertia.Sub_0082C320(Other: TOSWBaseSceneObject; Clamp: Boolean);
var
  D, Dist: Single;
  OI: TXCollisionInertia;
  Dir, NewPos, A, B: TAffineVector;
begin
  A := FOwner.FPosition.Sub_00890D28;
  B := Other.FPosition.Sub_00890D28;
  Dir := Sub_004A2504(B, A);
  if Sub_004A31FC(Dir) > cXMathEpsilon then
    Sub_004A328C(Dir)
  else
    Dir := XVector;
  { the distance first, as in the original: with a call inside the expression FPC rounds the sum of the radii to Single }
  Dist := Sub_005103E0(A, B);
  OI := OtherInertia(Other);
  D := F10 + OI.F10 + cXMathEpsilon - Dist;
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
  if NotTrue(Dist >= cXMathEpsilon) then                                      { 82C479 }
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
var
  O, F: TOSWBaseSceneObject;
  TP: TXTrackPoint;
  V08, V14, V20, V2C: TAffineVector;
  S0, S4: Single;

  procedure Stop;
  begin
    TrackOf(O).Sub_007D23CC(False);
    F98 := nil;
    F90 := nil;
    F94 := nil;
  end;

  { the distance first, the sum of the radii in full precision (as in 0x82C320) }
  function OutOfReach: Boolean;
  var
    Dist: Single;
    FI: TXCollisionInertia;
  begin
    Dist := Sub_005103E0(PosOf(F), TrackOf(O).F10);
    FI := OtherInertia(F);
    Result := NotTrue((F10 + FI.F10) * F14 >= Dist);                          { 82C662 }
  end;

begin
  O := FOwner;
  TP := TrackOf(O);
  if not TP.F1C then
  begin
    F98 := nil;
    F88 := 0;
    FB0 := False;
  end
  else if F98 <> nil then
  begin
    F := TOSWBaseSceneObject(F98);
    if TXGameObject(O).Sub_007CE3C0 = 0 then
      Stop
    else if TrackOf(F).Sub_007D1CF8 and OutOfReach then
      Stop
    else
    begin
      V08 := Sub_004A2504(TrackOf(O).F10, PosOf(F));
      V08[1] := 0;
      V14 := Sub_004A2504(F54, PosOf(F));
      V14[1] := 0;
      S0 := Sub_004A2A60(V08, V14)[1];
      V14 := Sub_004A2504(F60, PosOf(F));
      V08[1] := 0;                                     { the native clears V08.Y again, not V14.Y }
      S4 := Sub_004A2A60(V08, V14)[1];
      if NotTrue(S0 * S4 >= 0) then                                           { 82C74D }
        Stop;
    end;
  end
  else if FB0 then
  begin
    V2C := Sub_004A2504(TrackOf(O).F10, PosOf(O));
    V2C[1] := 0;
    Sub_004A328C(V2C);
    { PORT: without way points the native normalises a frame vector it never wrote (stack garbage); the direction
      of the detour itself is used here (the direction test then stops the unit only if that is NaN) }
    V20 := V2C;
    if TP.Sub_007D1E20 > 0 then
    begin
      V20 := Sub_004A2504(TrackOf(O).Sub_007D5A2C(TrackOf(O).F44).FPosition, PosOf(O));
      V20[1] := 0;
      Sub_004A328C(V20);
    end;
    if NotTrue(Sub_004A29D0(V20, V2C) >= 0) then                              { 82C819 }
    begin
      TrackOf(O).Sub_007D23CC(False);
      FB0 := False;
    end;
  end;
  FA0 := 0;
  FA8 := nil;
  FAC := nil;
  FA4 := False;
  FA5 := False;
  F44 := 0;
  F8D := True;
end;

procedure TXCollisionInertia.Sub_0082C86C(Other: TOSWBaseSceneObject);
var
  O: TOSWBaseSceneObject;
  OI: TXCollisionInertia;
  OwnTP, OthTP: TXTrackPoint;
  D, S4, S8, S4C, S50: Single;
  E54: Extended;
  Go: Boolean;
  V10, V1C, V28: TAffineVector;
begin
  if not F8D then
    Sub_0082C5C4;
  D := Sub_005103E0(PosOf(Other), PosOf(FOwner));
  OI := OtherInertia(Other);
  if F44 >= F40 then Exit;
  if NotTrue(F10 + OI.F10 > D) then Exit;                                     { 82C8D5 }
  Inc(F44);
  if Other = F9C then
    FA4 := True;
  if (not OI.F8) or (OI.F84 > 0) then
    Inc(FA0);
  if not (F38 - 1 > F84) and ((not OI.F8) or OI.F8C) then
  begin
    if (FA8 = nil) or (FAC = nil) then
    begin
      if Other <> F90 then
        if F90 <> nil then
        begin
          FAC := F90;
          FA8 := Other;
        end
        else if FA8 = nil then
          FA8 := Other
        else if FAC = nil then
          FAC := Other;
    end
    else
    begin
      S4C := Sub_005103E0(PosOf(TOSWBaseSceneObject(FAC)), PosOf(Other));
      if Sub_005103E0(PosOf(TOSWBaseSceneObject(FAC)), PosOf(TOSWBaseSceneObject(FA8))) < S4C then
        FA8 := Other;
    end;
  end;
  if Other = F9C then
  begin
    if not F8 then Exit;
    if FC > OI.FC then
      OI.Sub_0082C41C(FOwner, True)
    else
      OI.Sub_0082C320(FOwner, True);
    Exit;
  end;
  if OI.F8 then
  begin
    if OI.FC > FC then
    begin
      if F8C then
      begin
        Sub_0082C41C(Other, True);
        if OI.F9C = nil then OI.F9C := FOwner;
      end
      else if OI.F8C then
      begin
        if F8 then OI.Sub_0082C41C(FOwner, True);
        if F9C = nil then F9C := Other;
      end
      else
      begin
        Sub_0082C41C(Other, True);
        if OI.F9C = nil then OI.F9C := FOwner;
      end;
    end
    else
    begin
      if F8C then
      begin
        Sub_0082C320(Other, True);
        if OI.F9C = nil then OI.F9C := FOwner;
      end
      else if OI.F8C then
      begin
        if F8 then OI.Sub_0082C320(FOwner, True);
        if F9C = nil then F9C := Other;
      end
      else
      begin
        Sub_0082C320(Other, True);
        if OI.F9C = nil then OI.F9C := FOwner;
      end;
    end;
  end
  else if F8 then
  begin
    OI.Sub_0082C320(FOwner, False);
    FA5 := True;
    F8C := True;
    PByte(@FOwner.FChanges)^ := PByte(@FOwner.FChanges)^ and not $10;
  end;
  O := FOwner;
  OwnTP := TrackOf(O);
  if not OwnTP.Sub_007D1CF8 then Exit;
  OthTP := TrackOf(Other);
  if OthTP.Sub_007D1CF8 then
  begin
    Go := True;
    if (not OwnTP.F1C) and (not OthTP.F1C) then
    begin
      S4C := Sub_004A3988(PosOf(O), OwnTP.F20);
      if Sqr(F10 + F18) > S4C then
      begin
        S4C := Sub_004A3988(PosOf(Other), OthTP.F20);
        if Sqr(OI.F10 + OI.F18) > S4C then
        begin
          OwnTP.Sub_007D2310(PosOf(O));
          OthTP.Sub_007D2310(PosOf(Other));
          Go := False;
        end
        else
        begin
          S4C := Sub_004A3988(F54, OwnTP.F20);
          if NotTrue(Sub_004A3988(F60, OwnTP.F20) >= S4C) then  { 82CC99 }
          begin
            S50 := Sub_004A3988(OI.F54, OthTP.F20);
            if NotTrue(Sub_004A3988(OI.F60, OthTP.F20) >= S50) then  { 82CCC9 }
            begin
              OwnTP.Sub_007D2310(PosOf(O));
              Go := False;
            end;
          end;
        end;
      end;
    end;
    if not Go then Exit;
    V1C := F48;
    V28 := Sub_004A2504(PosOf(Other), PosOf(O));
    V28[1] := 0;
    if cXMathEpsilon * cXMathEpsilon > Sub_004A3264(V28) then
    begin
      V28 := F48;
      V28[1] := 0;
    end;
    E54 := Cos(Sub_004A64E4(F24));
    if E54 >= Sub_004A3528(V1C, V28) then Exit;
    if OwnTP.F1C then
    begin
      S4 := Sub_005103E0(PosOf(Other), OwnTP.F10) + OwnTP.F3C;
      S8 := F10 + OI.F10;
      if NotTrue(S4 >= S8) then                                               { 82CDF2 }
      begin
        OwnTP.Sub_007D23CC(False);
        FB0 := False;
      end;
    end;
    V10[0] := V28[2];
    V10[1] := 0;
    V10[2] := -V28[0];
    Sub_004A328C(V10);
    V10 := Sub_004A368C(V10, F28);
    O.FPosition.FCoords[0] := O.FPosition.FCoords[0] + V10[0];
    O.FPosition.FCoords[2] := O.FPosition.FCoords[2] + V10[2];
  end
  else if not OI.F8 then
  begin
    S4C := Sub_004A3988(PosOf(O), OwnTP.F20);
    if Sqr(F10 + F18 + OI.F10 + OI.F18) > S4C then
    begin
      S50 := Sub_004A3988(PosOf(Other), OwnTP.F20);
      if Sqr(OI.F10 + OI.F18 + F10 + F18) > S50 then
        OwnTP.Sub_007D2310(PosOf(O));
    end;
  end;
end;

procedure TXCollisionInertia.Sub_0082CF18;
var
  O, F: TOSWBaseSceneObject;
  TP: TXTrackPoint;
  E30: Extended;
  V00, V0C, V18, T24: TAffineVector;
begin
  O := FOwner;
  if not FA5 then F8C := False;
  if not FA4 then F9C := nil;
  if FA0 = 0 then
  begin
    F90 := nil;
    F94 := nil;
  end;
  TP := TrackOf(O);
  if TP.Sub_007D1CF8 and (FA0 > 0) and (Sub_005103E0(PosOf(O), F60) < F2C) and
    (Cos(Sub_004A64E4(F20)) < Sub_004A29D0(TXGameObject(O).Sub_007CC45C, F6C)) then
    Inc(F84)
  else
    F84 := 0;
  if F84 > F38 then
  begin
    if FA8 = nil then
    begin
      if F90 <> nil then
      begin
        F := TOSWBaseSceneObject(F90);
        V0C := Sub_004A2504(TP.F20, PosOf(O));
        V0C[1] := 0;
        Sub_004A328C(V0C);
        if not TrackOf(F).Sub_007D1CF8 then
          V18 := Sub_004A2504(PosOf(F), PosOf(O))
        else
          V18 := OtherInertia(F).F48;
        V18[1] := 0;
        Sub_004A328C(V18);
        E30 := Cos(Sub_004A64E4(F24));
        if NotTrue(E30 >= Sub_004A29D0(V0C, V18)) then                         { 82D0D4 }
        begin
          TP.Sub_007D23CC(False);
          FB0 := False;
          Sub_0082BC98(F);
        end;
        F84 := 0;
      end;
    end
    else
    begin
      if FA8 <> F94 then
      begin
        F94 := F90;
        F90 := FA8;
      end
      else
        F90 := FAC;
      F := TOSWBaseSceneObject(F90);
      V00 := PosOf(F);
      if (FA8 <> nil) and (FAC <> nil) then
      begin
        V0C := Sub_004A2504(PosOf(TOSWBaseSceneObject(FA8)), PosOf(TOSWBaseSceneObject(FAC)));
        V0C[1] := 0;
        if F90 = FAC then
          Sub_004A359C(V0C);
        Sub_004A328C(V0C);
        V0C := Sub_004A368C(V0C, F10 + OtherInertia(F).F10);
        T24 := Sub_004A2338(V00, V0C);
        TP.Sub_007D23D8(T24);
        V00 := Sub_004A2504(TP.F10, PosOf(O));
        Sub_004A3B9C(V00, Sub_004A64E4(F88));
        T24 := Sub_004A2338(PosOf(O), V00);
        TP.Sub_007D23D8(T24);
        TP.Sub_007D23CC(True);
        F98 := F90;
        if NotTrue(Sub_005103E0(F78, TP.F10) >= F30) then                      { 82D2A5 }
        begin
          V00 := Sub_004A2504(TP.F10, PosOf(O));
          F88 := F88 + F1C;
          Sub_004A3B9C(V00, Sub_004A64E4(F1C));
          T24 := Sub_004A2338(PosOf(O), V00);
          TP.Sub_007D23D8(T24);
        end
        else
          F88 := 0;
        F78 := TP.F10;
        F84 := 0;
      end;
    end;
  end;
  F60 := F54;
  F54 := PosOf(O);
  F6C := TXGameObject(O).Sub_007CC45C;
  F8D := False;
end;

end.
