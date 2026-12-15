unit XCollisionInertia;
interface

uses OSWScene, OSWGeometry;
type
  TXCollisionInertia = class(TObject) // @size $B4
  public
    FOwner: TOSWBaseSceneObject; // @offset $04
    FCIMovable: Boolean; // @offset $08
    FCIMass: Single; // @offset $0C
    FCIIntersectRadius: Single; // @offset $10
    FCIMaxDistKoef: Single; // @offset $14
    FCIDeltaStep: Single; // @offset $18
    FCIRotationSpeed: Single; // @offset $1C
    FCIStuckAngle: Single; // @offset $20
    FCIEpsilonAngle: Single; // @offset $24
    FCIEpsilonShift: Single; // @offset $28
    FCIEpsilonMove: Single; // @offset $2C
    FCIDistExtPointEpsilon: Single; // @offset $30
    FCIAvoidPointMaxAngle: Single; // @offset $34
    FCIMaxCollideCounter: Integer; // @offset $38
    FCIBuildExtPoints: Boolean; // @offset $3C
    FCIMaxProcessObject: Integer; // @offset $40
    FProcessedCount: Integer; // @offset $44
    FMoveDirection: TAffineVector; // @offset $48
    FLastPosition: TAffineVector; // @offset $54
    FPreviousPosition: TAffineVector; // @offset $60
    FLastDirection: TAffineVector; // @offset $6C
    FLastAvoidancePoint: TAffineVector; // @offset $78
    FStuckCount: Integer; // @offset $84
    FAvoidanceAngle: Single; // @offset $88
    FBlockedByStatic: Boolean; // @offset $8C
    FProcessing: Boolean; // @offset $8D
    FObstacle: TOSWBaseSceneObject; // @offset $90
    FPreviousObstacle: TOSWBaseSceneObject; // @offset $94
    FAvoidedObstacle: TOSWBaseSceneObject; // @offset $98
    FBlockingObject: TOSWBaseSceneObject; // @offset $9C
    FFixedContactCount: Integer; // @offset $A0
    FContactWithBlocker: Boolean; // @offset $A4
    FStaticContact: Boolean; // @offset $A5
    FFirstContact: TOSWBaseSceneObject; // @offset $A8
    FSecondContact: TOSWBaseSceneObject; // @offset $AC
    FUsingAvoidancePoint: Boolean; // @offset $B0
    constructor Create(Owner: TOSWBaseSceneObject); // @addr $82BA04
    destructor Destroy; override; // @addr $82BB6C
    procedure Assign(Source: TXCollisionInertia); // @addr $82BB94
    procedure PositionChanged; // @addr $82BBF0
    procedure MoveObject(Other: TOSWBaseSceneObject; LimitStep, OwnerFromMatrix, OtherFromMatrix: Boolean); overload; // @unbound
    procedure MoveObject(Other: TOSWBaseSceneObject; LimitStep: Boolean); overload; // @addr $82C320
    procedure MoveObjectWithMass(Other: TOSWBaseSceneObject; LimitStep, OwnerFromMatrix, OtherFromMatrix: Boolean); overload; // @unbound
    procedure MoveObjectWithMass(Other: TOSWBaseSceneObject; LimitStep: Boolean); overload; // @addr $82C41C
    procedure DoProcessList; // @unbound
    procedure DoPreProcess; // @addr $82C5C4
    procedure DoAfterProcess; // @addr $82CF18
    procedure DoProcessObject(Other: TOSWBaseSceneObject); // @addr $82C86C
    procedure FastAvoidObject(Other: TOSWBaseSceneObject); // @addr $82BC98
    procedure CollisionChanged; // @addr $82BC70
  end;
implementation

uses XMath, XGameObject, XTypes;

{ @routine $82BA04 TXCollisionInertia_Create }
constructor TXCollisionInertia.Create(Owner: TOSWBaseSceneObject);
begin
  FOwner := Owner;
  FCIMovable := True;
  FCIMass := 1;
  FCIIntersectRadius := 0.08;
  FCIMaxDistKoef := 1.5;
  FCIDeltaStep := 0.01;
  FCIRotationSpeed := 5;
  FCIStuckAngle := 0.5;
  FCIEpsilonAngle := 4;
  FCIEpsilonShift := 0.01;
  FCIEpsilonMove := 0.02;
  FCIDistExtPointEpsilon := 0.003;
  FCIAvoidPointMaxAngle := 45;
  FCIMaxCollideCounter := 4;
  FCIBuildExtPoints := True;
  FCIMaxProcessObject := 4;
  FProcessedCount := 0;
  FMoveDirection := NullVector;
  FLastPosition := NullVector;
  FPreviousPosition := NullVector;
  FLastDirection := NullVector;
  FLastAvoidancePoint := NullVector;
  FStuckCount := 0;
  FAvoidanceAngle := 0;
  FBlockedByStatic := False;
  FProcessing := False;
  FObstacle := nil;
  FPreviousObstacle := nil;
  FAvoidedObstacle := nil;
  FBlockingObject := nil;
  FFixedContactCount := 0;
  FContactWithBlocker := False;
  FStaticContact := False;
  FFirstContact := nil;
  FSecondContact := nil;
end;
{ @end $82BA04 }

{ @routine $82BB6C TXCollisionInertia_Destroy }
destructor TXCollisionInertia.Destroy;
begin
  inherited Destroy;
end;
{ @end $82BB6C }

{ @routine $82BB94 TXCollisionInertia_Assign }
procedure TXCollisionInertia.Assign(Source: TXCollisionInertia);
begin
  if Source <> nil then
  begin
    FCIMovable := Source.FCIMovable;
    FCIMass := Source.FCIMass;
    FCIIntersectRadius := Source.FCIIntersectRadius;
    FCIMaxDistKoef := Source.FCIMaxDistKoef;
    FCIDeltaStep := Source.FCIDeltaStep;
    FCIRotationSpeed := Source.FCIRotationSpeed;
    FCIStuckAngle := Source.FCIStuckAngle;
    FCIEpsilonAngle := Source.FCIEpsilonAngle;
    FCIEpsilonShift := Source.FCIEpsilonShift;
    FCIEpsilonMove := Source.FCIEpsilonMove;
    FCIDistExtPointEpsilon := Source.FCIDistExtPointEpsilon;
    FCIMaxCollideCounter := Source.FCIMaxCollideCounter;
    FCIBuildExtPoints := Source.FCIBuildExtPoints;
    FCIMaxProcessObject := Source.FCIMaxProcessObject;
  end;
end;
{ @end $82BB94 }

{ @routine $82BBF0 TXCollisionInertia_PositionChanged }
procedure TXCollisionInertia.PositionChanged;
begin
  FMoveDirection := AffineVectorMake(VectorSubtract(FOwner.FPosition.FCoords, FOwner.FMatrix^[3]));
  FMoveDirection[1] := 0;
  if VectorLength(FMoveDirection) > XMath.Epsilon then NormalizeVector(FMoveDirection)
  else FMoveDirection := XVector;
end;
{ @end $82BBF0 }

{ @routine $82BC70 TXCollisionInertia_CollisionChanged }
procedure TXCollisionInertia.CollisionChanged;
begin
  FBlockingObject := nil;
  with FOwner do
    if ocCollision in FChanges then FChanges := FChanges - [ocCollision];
end;
{ @end $82BC70 }

{ @routine $82BC98 TXCollisionInertia_FastAvoidObject }
procedure TXCollisionInertia.FastAvoidObject(Other: TOSWBaseSceneObject);
var
  UseRight: Boolean;
  Clearance, LateralDistance: Single;
  Target, Delta, OtherPosition, Side, ContactDirection, Midpoint, RightPoint, LeftPoint: TAffineVector;
begin
  with TXGameObject(FOwner) do
    if (Self.FCIBuildExtPoints or not TXGameObject(Other).FCollisionInertia.FCIMovable) and
       (FMoveData.FCurrentIndex < FMoveData.GetPointCount) then
    begin
      if VectorDistance2D(FPosition.AsAffineVector, Other.FPosition.AsAffineVector) >
         VectorDistance2D(FPosition.AsAffineVector, FMoveData.GetPointsInfo(FMoveData.FCurrentIndex).Position) then Exit;
      with TXGameObject(Other).FCollisionInertia do
      begin
        Clearance := Self.FCIIntersectRadius + FCIIntersectRadius + XMath.Epsilon;
        ContactDirection := VectorSubtract(FMoveData.GetPointsInfo(FMoveData.FCurrentIndex).Position, FPosition.AsAffineVector);
        ContactDirection[1] := 0;
        NormalizeVector(ContactDirection);
        LateralDistance := PointLineDistance(Other.FPosition.AsAffineVector, FPosition.AsAffineVector, ContactDirection);
        if (Clearance > LateralDistance) and ((TXGameObject(Other).FMoveData.GetMovementMode = mmNone) or
            (VectorAngleCosine(Self.FMoveDirection, TXGameObject(Other).GetVirtualDirectionTransformed) < 0)) and
            (VectorAngleCosine(ContactDirection, VectorSubtract(Other.FPosition.AsAffineVector, FPosition.AsAffineVector)) > Cos(Pi / 4)) then
        begin
          OtherPosition := Other.FPosition.AsAffineVector;
          Side[0] := ContactDirection[2];
          Side[1] := 0;
          Side[2] := -ContactDirection[0];
          if TXGameObject(Other).FMoveData.GetMovementMode <> mmNone then
          begin
            Midpoint := VectorCombine(FPosition.AsAffineVector, OtherPosition, 0.5, 0.5);
            RightPoint := VectorAdd(Midpoint, VectorScale(Side, Self.FCIIntersectRadius));
            LeftPoint := VectorSubtract(Midpoint, VectorScale(Side, Self.FCIIntersectRadius));
            if VectorDistance2D(RightPoint, FPosition.AsAffineVector) < VectorDistance2D(LeftPoint, FPosition.AsAffineVector) then
            begin
              UseRight := True;
              Target := RightPoint;
            end
            else
            begin
              UseRight := False;
              Target := LeftPoint;
            end;
            Delta := VectorSubtract(Target, FPosition.AsAffineVector);
            if (VectorDistance2D(FPosition.AsAffineVector, Target) > Self.FCIIntersectRadius) and
               (VectorAngleCosine(Self.FMoveDirection, Delta) > Cos(DegToRad(Self.FCIAvoidPointMaxAngle))) then
            begin
              FMoveData.SetExtPoint(Target);
              FMoveData.SetExtPointEnabled(True);
              Self.FUsingAvoidancePoint := True;
            end;
            ContactDirection := VectorSubtract(TXGameObject(Other).FMoveData.GetPointsInfo(TXGameObject(Other).FMoveData.FCurrentIndex).Position, OtherPosition);
            ContactDirection[1] := 0;
            NormalizeVector(ContactDirection);
            Side[0] := ContactDirection[2];
            Side[1] := 0;
            Side[2] := -ContactDirection[0];
            if UseRight then Target := VectorAdd(Midpoint, VectorScale(Side, FCIIntersectRadius))
            else Target := VectorSubtract(Midpoint, VectorScale(Side, FCIIntersectRadius));
            ContactDirection := TXGameObject(Other).GetVirtualDirectionTransformed;
            Delta := VectorSubtract(Target, OtherPosition);
            if (VectorDistance2D(OtherPosition, Target) > FCIIntersectRadius) and
               (VectorAngleCosine(ContactDirection, Delta) > Cos(DegToRad(Self.FCIAvoidPointMaxAngle))) then
            begin
              TXGameObject(Other).FMoveData.SetExtPoint(Target);
              TXGameObject(Other).FMoveData.SetExtPointEnabled(True);
              FUsingAvoidancePoint := True;
            end;
          end
          else
          begin
            RightPoint := VectorAdd(OtherPosition, VectorScale(Side, Clearance));
            LeftPoint := VectorSubtract(OtherPosition, VectorScale(Side, Clearance));
            if VectorDistance2D(RightPoint, FPosition.AsAffineVector) < VectorDistance2D(LeftPoint, FPosition.AsAffineVector) then Target := RightPoint
            else Target := LeftPoint;
            if VectorDistance2D(Target, FPosition.AsAffineVector) < VectorDistance2D(FMoveData.GetPointsInfo(FMoveData.FCurrentIndex).Position, FPosition.AsAffineVector) then
            begin
              Delta := VectorSubtract(Target, FPosition.AsAffineVector);
              if VectorAngleCosine(Self.FMoveDirection, Delta) > Cos(DegToRad(Self.FCIAvoidPointMaxAngle)) then
              begin
                FMoveData.SetExtPointEnabled(True);
                FMoveData.SetExtPoint(Target);
                Self.FUsingAvoidancePoint := True;
              end
              else FMoveData.SetExtPointEnabled(False);
            end
            else FMoveData.SetExtPointEnabled(False);
          end;
        end;
      end;
    end;
end;
{ @end $82BC98 }

procedure TXCollisionInertia.MoveObject(Other: TOSWBaseSceneObject; LimitStep, OwnerFromMatrix, OtherFromMatrix: Boolean);
var
  Overlap: Single;
  Direction, NewPosition, OwnerPosition, OtherPosition: TAffineVector;
begin
  if OwnerFromMatrix then OwnerPosition := AffineVectorMake(FOwner.FMatrix^[3])
  else OwnerPosition := FOwner.FPosition.AsAffineVector;
  if OtherFromMatrix then OtherPosition := AffineVectorMake(Other.FMatrix^[3])
  else OtherPosition := Other.FPosition.AsAffineVector;
  Direction := VectorSubtract(OtherPosition, OwnerPosition);
  if VectorLength(Direction) > XMath.Epsilon then NormalizeVector(Direction)
  else Direction := XVector;
  Overlap := FCIIntersectRadius + TXGameObject(Other).FCollisionInertia.FCIIntersectRadius + XMath.Epsilon - VectorDistance2D(OwnerPosition, OtherPosition);
  if LimitStep and (Overlap > FCIDeltaStep) then Overlap := FCIDeltaStep;
  NewPosition := VectorAdd(OtherPosition, VectorScale(Direction, Overlap));
  TXGameObject(Other).FPosition.FCoords[0] := NewPosition[0];
  with TXGameObject(Other) do
  begin
    FPosition.FCoords[2] := NewPosition[2];
    FChanges := [ocCollision] + FChanges;
  end;
end;

{ @routine $82C320 TXCollisionInertia_MoveObject }
procedure TXCollisionInertia.MoveObject(Other: TOSWBaseSceneObject; LimitStep: Boolean);
var
  Overlap: Single;
  Direction, NewPosition, OwnerPosition, OtherPosition: TAffineVector;
begin
  OwnerPosition := FOwner.FPosition.AsAffineVector;
  OtherPosition := TXGameObject(Other).FPosition.AsAffineVector;
  Direction := VectorSubtract(OtherPosition, OwnerPosition);
  if VectorLength(Direction) > XMath.Epsilon then NormalizeVector(Direction)
  else Direction := XVector;
  Overlap := FCIIntersectRadius + TXGameObject(Other).FCollisionInertia.FCIIntersectRadius + XMath.Epsilon - VectorDistance2D(OwnerPosition, OtherPosition);
  if LimitStep and (Overlap > FCIDeltaStep) then Overlap := FCIDeltaStep;
  NewPosition := VectorAdd(OtherPosition, VectorScale(Direction, Overlap));
  TXGameObject(Other).FPosition.FCoords[0] := NewPosition[0];
  with TXGameObject(Other) do
  begin
    FPosition.FCoords[2] := NewPosition[2];
    FChanges := [ocCollision] + FChanges;
  end;
end;
{ @end $82C320 }

procedure TXCollisionInertia.MoveObjectWithMass(Other: TOSWBaseSceneObject; LimitStep, OwnerFromMatrix, OtherFromMatrix: Boolean);
var
  OtherShare, Distance, Overlap, OwnerShare: Single;
  ContactDirection, NewPosition, OwnerPosition, OtherPosition: TAffineVector;
begin
  if OwnerFromMatrix then OwnerPosition := AffineVectorMake(FOwner.FMatrix^[3])
  else OwnerPosition := FOwner.FPosition.AsAffineVector;
  if OtherFromMatrix then OtherPosition := AffineVectorMake(Other.FMatrix^[3])
  else OtherPosition := Other.FPosition.AsAffineVector;
  ContactDirection := VectorSubtract(OtherPosition, OwnerPosition);
  ContactDirection[1] := 0;
  Distance := VectorLength(ContactDirection);
  if Distance < XMath.Epsilon then ContactDirection := XVector
  else ScaleVector(ContactDirection, 1 / Distance);
  Overlap := FCIIntersectRadius + TXGameObject(Other).FCollisionInertia.FCIIntersectRadius - Distance;
  if LimitStep and (Overlap > FCIDeltaStep) then
    Overlap := (Overlap - FCIDeltaStep) * 0.1 + FCIDeltaStep;
  with TXGameObject(Other) do
  begin
    OwnerShare := Overlap * FCollisionInertia.FCIMass / (FCIMass + TXGameObject(Other).FCollisionInertia.FCIMass);
    OtherShare := Overlap * FCIMass / (FCIMass + TXGameObject(Other).FCollisionInertia.FCIMass);
    NewPosition := VectorAdd(OtherPosition, VectorScale(ContactDirection, OtherShare));
    FPosition.FCoords[0] := NewPosition[0];
  end;
  with TXGameObject(Other) do
  begin
    FPosition.FCoords[2] := NewPosition[2];
    FChanges := [ocCollision] + FChanges;
  end;
  NewPosition := VectorAdd(OwnerPosition, VectorScale(ContactDirection, -OwnerShare));
  FOwner.FPosition.FCoords[0] := NewPosition[0];
  FOwner.FPosition.FCoords[2] := NewPosition[2];
end;

{ @routine $82C41C TXCollisionInertia_MoveObjectWithMass }
procedure TXCollisionInertia.MoveObjectWithMass(Other: TOSWBaseSceneObject; LimitStep: Boolean);
var
  OtherShare, Distance, Overlap, OwnerShare: Single;
  ContactDirection, NewPosition, OwnerPosition, OtherPosition: TAffineVector;
begin
  OwnerPosition := FOwner.FPosition.AsAffineVector;
  OtherPosition := TXGameObject(Other).FPosition.AsAffineVector;
  ContactDirection := VectorSubtract(OtherPosition, OwnerPosition);
  ContactDirection[1] := 0;
  Distance := VectorLength(ContactDirection);
  if Distance < XMath.Epsilon then ContactDirection := XVector
  else ScaleVector(ContactDirection, 1 / Distance);
  Overlap := FCIIntersectRadius + TXGameObject(Other).FCollisionInertia.FCIIntersectRadius - Distance;
  if LimitStep and (Overlap > FCIDeltaStep) then
    Overlap := (Overlap - FCIDeltaStep) * 0.1 + FCIDeltaStep;
  with TXGameObject(Other) do
  begin
    OwnerShare := Overlap * FCollisionInertia.FCIMass / (FCIMass + TXGameObject(Other).FCollisionInertia.FCIMass);
    OtherShare := Overlap * FCIMass / (FCIMass + TXGameObject(Other).FCollisionInertia.FCIMass);
    NewPosition := VectorAdd(OtherPosition, VectorScale(ContactDirection, OtherShare));
    FPosition.FCoords[0] := NewPosition[0];
  end;
  with TXGameObject(Other) do
  begin
    FPosition.FCoords[2] := NewPosition[2];
    FChanges := [ocCollision] + FChanges;
  end;
  NewPosition := VectorAdd(OwnerPosition, VectorScale(ContactDirection, -OwnerShare));
  FOwner.FPosition.FCoords[0] := NewPosition[0];
  FOwner.FPosition.FCoords[2] := NewPosition[2];
end;
{ @end $82C41C }

procedure TXCollisionInertia.DoProcessList;
var
  Index: Integer;
  Other: TXGameObject;
begin
  DoPreProcess;
  with TXGameObject(FOwner) do
    for Index := CountCollidedObjects - 1 downto 0 do
    begin
      Other := TXGameObject(GetCollidedObject(Index));
      if Other.FCollisionParticipation then DoProcessObject(Other);
    end;
  DoAfterProcess;
end;

{ @routine $82C5C4 TXCollisionInertia_DoPreProcess }
procedure TXCollisionInertia.DoPreProcess;
var
  LastSide, PreviousSide: Single;
  AvoidDirection, FromObstacle, TrackDirection, TargetDirection: TAffineVector;
begin
  with TXGameObject(FOwner) do
  begin
    if not FMoveData.FUseOverride then
    begin
      FAvoidedObstacle := nil;
      FAvoidanceAngle := 0;
      FUsingAvoidancePoint := False;
    end
    else if FAvoidedObstacle <> nil then
    begin
      if (CountCollidedObjects = 0) or ((TXGameObject(FAvoidedObstacle).FMoveData.GetMovementMode <> mmNone) and
         (VectorDistance2D(TXGameObject(FAvoidedObstacle).FPosition.AsAffineVector, FMoveData.FOverridePosition) >
           (FCIIntersectRadius + TXGameObject(FAvoidedObstacle).FCollisionInertia.FCIIntersectRadius) * FCIMaxDistKoef)) then
      begin
        FMoveData.SetExtPointEnabled(False);
        FAvoidedObstacle := nil;
        FObstacle := nil;
        FPreviousObstacle := nil;
      end
      else
      begin
        AvoidDirection := VectorSubtract(FMoveData.FOverridePosition, FAvoidedObstacle.FPosition.AsAffineVector);
        AvoidDirection[1] := 0;
        FromObstacle := VectorSubtract(FLastPosition, FAvoidedObstacle.FPosition.AsAffineVector);
        FromObstacle[1] := 0;
        LastSide := VectorCrossProduct(AvoidDirection, FromObstacle)[1];
        FromObstacle := VectorSubtract(FPreviousPosition, FAvoidedObstacle.FPosition.AsAffineVector);
        AvoidDirection[1] := 0;
        PreviousSide := VectorCrossProduct(AvoidDirection, FromObstacle)[1];
        if LastSide * PreviousSide < 0 then
        begin
          FMoveData.SetExtPointEnabled(False);
          FAvoidedObstacle := nil;
          FObstacle := nil;
          FPreviousObstacle := nil;
        end;
      end;
    end
    else if FUsingAvoidancePoint then
    begin
      if FMoveData.GetPointCount > 0 then
        TrackDirection := VectorSubtract(FMoveData.GetPointsInfo(FMoveData.FCurrentIndex).Position, FPosition.AsAffineVector);
      TrackDirection[1] := 0;
      NormalizeVector(TrackDirection);
      TargetDirection := VectorSubtract(FMoveData.FOverridePosition, FPosition.AsAffineVector);
      TargetDirection[1] := 0;
      NormalizeVector(TargetDirection);
      if VectorDotProduct(TrackDirection, TargetDirection) < 0 then
      begin
        FMoveData.SetExtPointEnabled(False);
        FUsingAvoidancePoint := False;
      end;
    end;
  end;
  FFixedContactCount := 0;
  FFirstContact := nil;
  FSecondContact := nil;
  FContactWithBlocker := False;
  FStaticContact := False;
  FProcessedCount := 0;
  FProcessing := True;
end;
{ @end $82C5C4 }

{ @routine $82C86C TXCollisionInertia_DoProcessObject }
procedure TXCollisionInertia.DoProcessObject(Other: TOSWBaseSceneObject);
var
  Inertia: TXCollisionInertia;
  ShiftSideways: Boolean;
  TargetDistance, Clearance, Distance: Single;
  Side, Heading, ContactDirection: TAffineVector;
begin
  if not FProcessing then DoPreProcess;
  Distance := VectorDistance2D(Other.FPosition.AsAffineVector, FOwner.FPosition.AsAffineVector);
  Inertia := TXGameObject(Other).FCollisionInertia;
  if (FProcessedCount < FCIMaxProcessObject) and (FCIIntersectRadius + Inertia.FCIIntersectRadius > Distance) then
  begin
    FProcessedCount := FProcessedCount + 1;
    if Other = FBlockingObject then FContactWithBlocker := True;
    if not Inertia.FCIMovable or (Inertia.FStuckCount > 0) then FFixedContactCount := FFixedContactCount + 1;
    if (FCIMaxCollideCounter - 1 <= FStuckCount) and (not Inertia.FCIMovable or Inertia.FBlockedByStatic) then
      if (FFirstContact = nil) or (FSecondContact = nil) then
      begin
        if Other <> FObstacle then
          if FObstacle <> nil then
          begin
            FSecondContact := FObstacle;
            FFirstContact := Other;
          end
          else if FFirstContact = nil then FFirstContact := Other
          else if FSecondContact = nil then FSecondContact := Other;
      end
      else if VectorDistance2D(FSecondContact.FPosition.AsAffineVector, Other.FPosition.AsAffineVector) >
              VectorDistance2D(FSecondContact.FPosition.AsAffineVector, FFirstContact.FPosition.AsAffineVector) then
        FFirstContact := Other;
    if Other = FBlockingObject then
    begin
      if FCIMovable then
        if FCIMass <= Inertia.FCIMass then Inertia.MoveObject(FOwner, True)
        else Inertia.MoveObjectWithMass(FOwner, True);
    end
    else
    begin
      if Inertia.FCIMovable then
      begin
        if Inertia.FCIMass <= FCIMass then
        begin
          if FBlockedByStatic then
          begin
            MoveObject(Other, True);
            if Inertia.FBlockingObject = nil then Inertia.FBlockingObject := FOwner;
          end
          else if Inertia.FBlockedByStatic then
          begin
            if FCIMovable then Inertia.MoveObject(FOwner, True);
            if FBlockingObject = nil then FBlockingObject := Other;
          end
          else
          begin
            MoveObject(Other, True);
            if Inertia.FBlockingObject = nil then Inertia.FBlockingObject := FOwner;
          end;
        end
        else if FBlockedByStatic then
        begin
          MoveObjectWithMass(Other, True);
          if Inertia.FBlockingObject = nil then Inertia.FBlockingObject := FOwner;
        end
        else if Inertia.FBlockedByStatic then
        begin
          if FCIMovable then Inertia.MoveObjectWithMass(FOwner, True);
          if FBlockingObject = nil then FBlockingObject := Other;
        end
        else
        begin
          MoveObjectWithMass(Other, True);
          if Inertia.FBlockingObject = nil then Inertia.FBlockingObject := FOwner;
        end;
      end
      else if FCIMovable then
      begin
        Inertia.MoveObject(FOwner, False);
        FStaticContact := True;
        FBlockedByStatic := True;
        with FOwner do FChanges := FChanges - [ocCollision];
      end;
      with TXGameObject(FOwner) do
        if FMoveData.GetMovementMode <> mmNone then
          if TXGameObject(Other).FMoveData.GetMovementMode <> mmNone then
          begin
            ShiftSideways := True;
            if not FMoveData.FUseOverride and not TXGameObject(Other).FMoveData.FUseOverride and
               (VectorDistance2XZ(FPosition.AsAffineVector, FMoveData.FTargetPosition) < Sqr(FCIIntersectRadius + FCIDeltaStep)) then
              if VectorDistance2XZ(Other.FPosition.AsAffineVector, TXGameObject(Other).FMoveData.FTargetPosition) <
                 Sqr(Inertia.FCIIntersectRadius + Inertia.FCIDeltaStep) then
              begin
                FMoveData.SetCurrentTargetPoint(FPosition.AsAffineVector);
                TXGameObject(Other).FMoveData.SetCurrentTargetPoint(Other.FPosition.AsAffineVector);
                ShiftSideways := False;
              end
              else if (VectorDistance2XZ(FLastPosition, FMoveData.FTargetPosition) >
                       VectorDistance2XZ(FPreviousPosition, FMoveData.FTargetPosition)) and
                      (VectorDistance2XZ(Inertia.FLastPosition, TXGameObject(Other).FMoveData.FTargetPosition) >
                       VectorDistance2XZ(Inertia.FPreviousPosition, TXGameObject(Other).FMoveData.FTargetPosition)) then
              begin
                FMoveData.SetCurrentTargetPoint(FPosition.AsAffineVector);
                ShiftSideways := False;
              end;
            if ShiftSideways then
            begin
              Heading := FMoveDirection;
              ContactDirection := VectorSubtract(Other.FPosition.AsAffineVector, FOwner.FPosition.AsAffineVector);
              ContactDirection[1] := 0;
              if VectorNorm(ContactDirection) < XMath.Epsilon * XMath.Epsilon then
              begin
                ContactDirection := FMoveDirection;
                ContactDirection[1] := 0;
              end;
              if VectorAngleCosine(Heading, ContactDirection) > Cos(DegToRad(FCIEpsilonAngle)) then
              begin
                if FMoveData.FUseOverride then
                begin
                  TargetDistance := VectorDistance2D(Other.FPosition.AsAffineVector, FMoveData.FOverridePosition) + FMoveData.FArrivalRadius;
                  Clearance := FCIIntersectRadius + Inertia.FCIIntersectRadius;
                  if TargetDistance < Clearance then
                  begin
                    FMoveData.SetExtPointEnabled(False);
                    FUsingAvoidancePoint := False;
                  end;
                end;
                Side[0] := ContactDirection[2];
                Side[1] := 0;
                Side[2] := -ContactDirection[0];
                NormalizeVector(Side);
                Side := VectorScale(Side, FCIEpsilonShift);
                FPosition.FCoords[0] := FPosition.FCoords[0] + Side[0];
                FPosition.FCoords[2] := FPosition.FCoords[2] + Side[2];
              end;
            end;
          end
          else if not Inertia.FCIMovable then
            if (VectorDistance2XZ(FPosition.AsAffineVector, FMoveData.FTargetPosition) <
               Sqr(FCIIntersectRadius + FCIDeltaStep + Inertia.FCIIntersectRadius + Inertia.FCIDeltaStep)) and
               (VectorDistance2XZ(Other.FPosition.AsAffineVector, FMoveData.FTargetPosition) <
               Sqr(Inertia.FCIIntersectRadius + Inertia.FCIDeltaStep + FCIIntersectRadius + FCIDeltaStep)) then
              FMoveData.SetCurrentTargetPoint(FPosition.AsAffineVector);
    end;
  end;
end;
{ @end $82C86C }

{ @routine $82CF18 TXCollisionInertia_DoAfterProcess }
procedure TXCollisionInertia.DoAfterProcess;
var
  Point, ContactDirection, ObstacleDirection: TAffineVector;
begin
  with TXGameObject(FOwner) do
  begin
    if not FStaticContact then FBlockedByStatic := False;
    if not FContactWithBlocker then FBlockingObject := nil;
    if FFixedContactCount = 0 then
    begin
      FObstacle := nil;
      FPreviousObstacle := nil;
    end;
    if (FMoveData.GetMovementMode <> mmNone) and (FFixedContactCount > 0) and
       (VectorDistance2D(FPosition.AsAffineVector, FPreviousPosition) < FCIEpsilonMove) and
       (VectorDotProduct(GetVirtualDirectionTransformed, FLastDirection) > Cos(DegToRad(FCIStuckAngle))) then
      Inc(FStuckCount)
    else FStuckCount := 0;
    if FStuckCount > FCIMaxCollideCounter then
      if FFirstContact = nil then
      begin
        if FObstacle <> nil then
        begin
          ContactDirection := VectorSubtract(FMoveData.FTargetPosition, FPosition.AsAffineVector);
          ContactDirection[1] := 0;
          NormalizeVector(ContactDirection);
          if TXGameObject(FObstacle).FMoveData.GetMovementMode = mmNone then
            ObstacleDirection := VectorSubtract(FObstacle.FPosition.AsAffineVector, FPosition.AsAffineVector)
          else ObstacleDirection := TXGameObject(FObstacle).FCollisionInertia.FMoveDirection;
          ObstacleDirection[1] := 0;
          NormalizeVector(ObstacleDirection);
          if VectorDotProduct(ContactDirection, ObstacleDirection) > Cos(DegToRad(FCIEpsilonAngle)) then
          begin
            FMoveData.SetExtPointEnabled(False);
            FUsingAvoidancePoint := False;
            FastAvoidObject(FObstacle);
          end;
          FStuckCount := 0;
        end;
      end
      else
      begin
        if FFirstContact <> FPreviousObstacle then
        begin
          FPreviousObstacle := FObstacle;
          FObstacle := FFirstContact;
        end
        else FObstacle := FSecondContact;
        Point := FObstacle.FPosition.AsAffineVector;
        if (FFirstContact <> nil) and (FSecondContact <> nil) then
        begin
          ContactDirection := VectorSubtract(FFirstContact.FPosition.AsAffineVector, FSecondContact.FPosition.AsAffineVector);
          ContactDirection[1] := 0;
          if FObstacle = FSecondContact then NegateVector(ContactDirection);
          NormalizeVector(ContactDirection);
          ContactDirection := VectorScale(ContactDirection, FCIIntersectRadius + TXGameObject(FObstacle).FCollisionInertia.FCIIntersectRadius);
          FMoveData.SetExtPoint(VectorAdd(Point, ContactDirection));
          Point := VectorSubtract(FMoveData.FOverridePosition, FPosition.AsAffineVector);
          RotateVectorAroundY(Point, DegToRad(FAvoidanceAngle));
          FMoveData.SetExtPoint(VectorAdd(FPosition.AsAffineVector, Point));
          FMoveData.SetExtPointEnabled(True);
          FAvoidedObstacle := FObstacle;
          if VectorDistance2D(FLastAvoidancePoint, FMoveData.FOverridePosition) < FCIDistExtPointEpsilon then
          begin
            Point := VectorSubtract(FMoveData.FOverridePosition, FPosition.AsAffineVector);
            FAvoidanceAngle := FAvoidanceAngle + FCIRotationSpeed;
            RotateVectorAroundY(Point, DegToRad(FCIRotationSpeed));
            FMoveData.SetExtPoint(VectorAdd(FPosition.AsAffineVector, Point));
          end
          else FAvoidanceAngle := 0;
          FLastAvoidancePoint := FMoveData.FOverridePosition;
          FStuckCount := 0;
        end;
      end;
    FPreviousPosition := FLastPosition;
    FLastPosition := FPosition.AsAffineVector;
    FLastDirection := GetVirtualDirectionTransformed;
    FProcessing := False;
  end;
end;
{ @end $82CF18 }

// @unit-initialization $82D3D8
// @unit-finalization $82D3A8
initialization
end.
