unit XGroupGUI;
{$I oc3.inc}

{ Group HUD items (native unit XGroupGUI): a GUI collection whose children follow a group or a game object on the
  screen (fade/scale by camera distance, kept inside the screen and clipped by the collection's bound lines).
  Ported from this repository's decomp/ recovery and the game binary; field offsets of the native 32-bit layout
  are kept in the field comments. }

interface

uses
  Classes, SysUtils, Math, OSWVectorTypes, OSWMisc, OSWGeometry, OSWTexture, OSWPersistentClasses, OSWScene, OSWGui,
  OSWVectorLists, XMath, XProject, XPlayer, XGameObject, XGroup;

type
  TXGroupHUDItem = class;
  TXGroupHUDCollection = class;

  { native VMT 0x5F2DE0 }
  TXGroupHUDItem = class(TOSWDummyGuiControl)
  public { PORT: read/written by XDScriptGui (script HUD functions) }
    FGroup: TXGroup; { 188 }
    FGameObject: TXGameObject; { 18C }
    FField0610: Byte; { 190 placement: 0 hidden, 1 on screen, 2..5 clipped at the left/top/right/bottom plane }
    FField0352: Boolean; { 191 show when off screen }
    FField0358: Single; { 194 fade distance }
    FField0359: Single; { 198 min distance }
    FField0362: Single; { 19C height offset }
    FField0355: Single; { 1A0 max distance }
    FField0361: Single; { 1A4 scale near distance }
    FField0357: Single; { 1A8 scale far distance }
    FField0353: Boolean; { 1AC auto destroy }
    FField0356: Single; { 1B0 scale max }
    FField0360: Single; { 1B4 scale min }
    FField0354: Boolean; { 1B8 enabled }
    FField0692: Single; { 1BC camera distance }
    constructor Create(AOwner: TComponent); override;                                   { 0x5F3120 }
    procedure Sub_00890850(const progressTime: TProgressTimes); override;               { slot 12, 0x5F31E0 }
    procedure Sub_005F3178;                                                             { defaults }
    function Sub_005F3230: TAffineVector;                                               { world anchor }
    procedure Sub_005F32D8(var rci: TRenderContextInfo);                                { place on screen }
  end;

  { native VMT 0x5F2FA0 }
  TXGroupHUDCollection = class(TOSWDummyGuiControl)
  public { PORT: read/written by XDScriptGui (script HUD functions) }
    FField0352: Boolean; { 188 }
    FField0358: Single; { 18C }
    FField0359: Single; { 190 }
    FField0362: Single; { 194 }
    FField0355: Single; { 198 }
    FField0361: Single; { 19C }
    FField0357: Single; { 1A0 }
    FField0353: Boolean; { 1A4 }
    FField0356: Single; { 1A8 }
    FField0360: Single; { 1AC }
    FField0704: TBaseVectorList; { 1B0 TVectorList: bound lines (A, B, C, kind) }
    constructor Create(AOwner: TComponent); override;                                   { 0x5F3888 }
    destructor Destroy; override;                                                       { 0x5F38EC }
    procedure Sub_004CBF58(var rci: TRenderContextInfo; RenderSelf, RenderChildren: Boolean); override; { slot 38, 0x5F4328 }
    function Sub_005F391C(A: TXGroup): TXGroupHUDItem;                                  { add for a group }
    function Sub_005F39D8(A: TXGameObject): TXGroupHUDItem;                             { add for a game object }
    procedure Sub_005F3A94(A: TXGroup);                                                 { remove for a group }
    procedure Sub_005F3AAC(X: TXPlayer);                                                { remove all of a player }
    procedure Sub_005F3B40(A: TXGameObject);                                            { remove for a game object }
    function Sub_005F3B58(A: TXGroup): TXGroupHUDItem;                                  { find for a group }
    function Sub_005F3BA8(A: TXGameObject): TXGroupHUDItem;                             { find for a game object }
    procedure Sub_005F3BF8;                                                             { defaults }
    procedure Sub_005F3C54(A, B, C: Integer);                                           { add bound line kind 3 }
    procedure Sub_005F3C98(A, B, C: Integer);                                           { add bound line kind 0 }
    procedure Sub_005F3CDC(A, B, C: Integer);                                           { add bound line kind 2 }
    procedure Sub_005F3D20(A, B, C: Integer);                                           { add bound line kind 1 }
    procedure Sub_005F3D64;                                                             { clear bound lines }
    procedure Sub_005F3D70(B: TXGroupHUDItem);                                          { keep an item inside }
    procedure Sub_005F40E4(var rci: TRenderContextInfo);                                { place all items }
    procedure Sub_005F4140(L, R: Integer);                                              { sort by distance }
  end;

implementation

{ ---------------------------------------------------------------- TXGroupHUDItem }

constructor TXGroupHUDItem.Create(AOwner: TComponent);
begin
  FTagObject := AOwner;
  FGameObject := nil;
  FGroup := nil;
  Sub_005F3178;
  inherited Create(AOwner);
end;

procedure TXGroupHUDItem.Sub_005F3178;
begin
  FField0352 := True;
  FField0353 := True;
  FField0359 := 1.0;
  FField0358 := 10.0;
  FField0355 := 100.0;
  FField0361 := 10.0;
  FField0357 := 30.0;
  FField0362 := 1.0;
  FField0360 := 1.0;
  FField0356 := 1.0;
  FField0354 := True;
end;

procedure TXGroupHUDItem.Sub_00890850(const progressTime: TProgressTimes);
begin
  if FField0353 and (((FGroup <> nil) and (FGroup.GetCountGameObjects = 0)) or
    ((FGroup = nil) and (FGameObject = nil))) then
    Free
  else
    inherited Sub_00890850(progressTime);
end;

function TXGroupHUDItem.Sub_005F3230: TAffineVector;
begin
  Result := NullVector;
  if FGroup <> nil then
  begin
    if FGroup.Flagman = nil then
    begin
      Result := FGroup.FPosition;
      TXProject(TXPlayer(FGroup.GetPlayer).FPlayers.FProject).Sub_007175F0(Result[1], Result[0], Result[2]);
    end
    else
      Sub_004A215C(FGroup.Flagman.Sub_004CA428, Result);
  end
  else
  begin
    if FGameObject = nil then Exit;
    Sub_004A215C(FGameObject.Sub_004CA428, Result);
  end;
  Result[1] := Result[1] + FField0362;
end;

procedure TXGroupHUDItem.Sub_005F32D8(var rci: TRenderContextInfo);
var
  L10, L20, L30, L48, L58, L68, L78, L88, L98: TVector;
  LA4: TAffineVector;
  L34, L38: Single;

  procedure TryPlane(const Plane: THmgPlane; Kind: Byte; KeepBest: Boolean);
  begin
    if Sub_004A7BE0(L10, L20, Plane, @L30) = 1 then
    begin
      LA4 := Sub_00510528(PAffineVector(@L10)^, PAffineVector(@L30)^);
      if Sub_004A3528(PAffineVector(@L20)^, LA4) > 0.0001 then
      begin
        L38 := Sub_004A3910(PAffineVector(@L10)^, PAffineVector(@L30)^);
        if L34 > L38 then
        begin
          FField0610 := Kind;
          L58 := L30;
          if KeepBest then L34 := L38;
        end;
      end;
    end;
  end;

begin
  FField0610 := 0;
  SetVisible(False);
  if not FField0354 then Exit;
  if (FGroup = nil) and (FGameObject = nil) then Exit;
  LA4 := Sub_005F3230;
  Sub_004A227C(L48, LA4, 0);
  FField0692 := Sub_004A3930(L48, rci.cameraPosition);
  if FField0692 < FField0359 then Exit;
  if FField0692 > FField0355 then Exit;
  if FField0692 >= FField0358 then
    Sub_00869174(1.0)
  else
    Sub_00869174(1.0 - (FField0358 - FField0692) / (FField0358 - FField0359));
  if (FField0360 > 0) and (FField0360 < FField0356) then
  begin
    L38 := FField0357 - FField0361;
    if L38 > 0 then
      FScaling.FCoords[0] := Sub_004A6E64(Sub_004A2B6C(FField0360, FField0356,
        (L38 - (FField0692 - FField0361)) / L38), FField0360, FField0356)
    else
      FScaling.FCoords[0] := FField0356;
  end
  else
    FScaling.FCoords[0] := 1.0;
  FScaling.FCoords[1] := FScaling.FCoords[0];
  with rci.rcci.frustum do
    if (Sub_004A5884(pLeft, PAffineVector(@L48)^) <= 0) or (Sub_004A5884(pRight, PAffineVector(@L48)^) <= 0) or
      (Sub_004A5884(pTop, PAffineVector(@L48)^) <= 0) or (Sub_004A5884(pBottom, PAffineVector(@L48)^) <= 0) or
      (Sub_004A5884(pNear, PAffineVector(@L48)^) <= 0) then
    begin
      if not FField0352 then Exit;
      L10[3] := 0;
      L30[3] := 0;
      Sub_004A7A08(pFar, pLeft, pTop, L98);
      Sub_004A7A08(pFar, pRight, pTop, L88);
      Sub_004A7A08(pFar, pRight, pBottom, L78);
      Sub_004A7A08(pFar, pLeft, pBottom, L68);
      L10[0] := (L98[0] + L88[0] + L78[0] + L68[0]) / 4.0;
      L10[1] := (L98[1] + L88[1] + L78[1] + L68[1]) / 4.0;
      L10[2] := (L98[2] + L88[2] + L78[2] + L68[2]) / 4.0;
      PCardinal(@L34)^ := $7F7FC99E;   { 3.4e38 }
      L58 := L48;
      Sub_005104C0(L10, L48, L20);
      TryPlane(pLeft, 2, True);
      TryPlane(pTop, 3, True);
      TryPlane(pRight, 4, True);
      TryPlane(pBottom, 5, False);
      if FField0610 = 0 then Exit;
      L48 := L58;
    end
    else
    begin
      if (not FField0352) and (Sub_004A5884(pFar, PAffineVector(@L48)^) <= 0) then Exit;
      FField0610 := 1;
    end;
  L48 := FScene.FCurrentBuffer.Sub_004D1E9C(L48);
  FPositionX := Sub_004A6A5C(L48[0]);
  FPositionY := Sub_004A6A5C(FScene.FCurrentBuffer.Sub_004D1868 - L48[1]);
  SetVisible(True);
end;

{ ---------------------------------------------------------------- TXGroupHUDCollection }

constructor TXGroupHUDCollection.Create(AOwner: TComponent);
begin
  FField0704 := TVectorList.Create;
  FField0704.FClearReleasesMemory := False;
  inherited Create(AOwner);
  Sub_005F3BF8;
end;

destructor TXGroupHUDCollection.Destroy;
begin
  FField0704.Free;
  inherited Destroy;
end;

function TXGroupHUDCollection.Sub_005F391C(A: TXGroup): TXGroupHUDItem;
begin
  Result := Sub_005F3B58(A);
  if Result <> nil then Exit;
  if A = nil then Exit;
  Result := TXGroupHUDItem(Sub_004C9EE4(TXGroupHUDItem));
  Result.FTagObject := Self;
  Result.FGroup := A;
  Result.FGameObject := nil;
  Result.FField0352 := FField0352;
  Result.FField0353 := FField0353;
  Result.FField0362 := FField0362;
  Result.FField0359 := FField0359;
  Result.FField0358 := FField0358;
  Result.FField0355 := FField0355;
  Result.FField0361 := FField0361;
  Result.FField0357 := FField0357;
  Result.FField0360 := FField0360;
  Result.FField0356 := FField0356;
end;

function TXGroupHUDCollection.Sub_005F39D8(A: TXGameObject): TXGroupHUDItem;
begin
  Result := Sub_005F3BA8(A);
  if Result <> nil then Exit;
  if A = nil then Exit;
  Result := TXGroupHUDItem(Sub_004C9EE4(TXGroupHUDItem));
  Result.FTagObject := Self;
  Result.FGroup := nil;
  Result.FGameObject := A;
  Result.FField0352 := FField0352;
  Result.FField0353 := FField0353;
  Result.FField0362 := FField0362;
  Result.FField0359 := FField0359;
  Result.FField0358 := FField0358;
  Result.FField0355 := FField0355;
  Result.FField0361 := FField0361;
  Result.FField0357 := FField0357;
  Result.FField0360 := FField0360;
  Result.FField0356 := FField0356;
end;

procedure TXGroupHUDCollection.Sub_005F3A94(A: TXGroup);
begin
  Sub_005F3B58(A).Free;
end;

procedure TXGroupHUDCollection.Sub_005F3AAC(X: TXPlayer);
var
  I: Integer;
begin
  for I := Sub_004C9D90 - 1 downto 0 do
    if Sub_004C9D70(I).FTagObject = Self then
      if ((TXGroupHUDItem(Sub_004C9D70(I)).FGroup <> nil) and
        (TXGroupHUDItem(Sub_004C9D70(I)).FGroup.GetPlayer = TObject(X))) or
        ((TXGroupHUDItem(Sub_004C9D70(I)).FGameObject <> nil) and
        (TXGroupHUDItem(Sub_004C9D70(I)).FGameObject.FOwnerPlayer = TObject(X))) then
        Sub_004C9D70(I).Free;
end;

procedure TXGroupHUDCollection.Sub_005F3B40(A: TXGameObject);
begin
  Sub_005F3BA8(A).Free;
end;

function TXGroupHUDCollection.Sub_005F3B58(A: TXGroup): TXGroupHUDItem;
var
  I: Integer;
begin
  for I := Sub_004C9D90 - 1 downto 0 do
    if (Sub_004C9D70(I).FTagObject = Self) and (TXGroupHUDItem(Sub_004C9D70(I)).FGroup = A) then
    begin
      Result := TXGroupHUDItem(Sub_004C9D70(I));
      Exit;
    end;
  Result := nil;
end;

function TXGroupHUDCollection.Sub_005F3BA8(A: TXGameObject): TXGroupHUDItem;
var
  I: Integer;
begin
  for I := Sub_004C9D90 - 1 downto 0 do
    if (Sub_004C9D70(I).FTagObject = Self) and (TXGroupHUDItem(Sub_004C9D70(I)).FGameObject = A) then
    begin
      Result := TXGroupHUDItem(Sub_004C9D70(I));
      Exit;
    end;
  Result := nil;
end;

procedure TXGroupHUDCollection.Sub_005F3BF8;
begin
  FField0352 := True;
  FField0353 := True;
  FField0359 := 1.0;
  FField0358 := 10.0;
  FField0355 := 100.0;
  FField0361 := 10.0;
  FField0357 := 30.0;
  FField0362 := 1.0;
  FField0360 := 0;
  FField0356 := 0;
end;

procedure TXGroupHUDCollection.Sub_005F3C54(A, B, C: Integer);
begin
  TVectorList(FField0704).Sub_004AA1CC(A, B, C, 3);
end;

procedure TXGroupHUDCollection.Sub_005F3C98(A, B, C: Integer);
begin
  TVectorList(FField0704).Sub_004AA1CC(A, B, C, 0);
end;

procedure TXGroupHUDCollection.Sub_005F3CDC(A, B, C: Integer);
begin
  TVectorList(FField0704).Sub_004AA1CC(A, B, C, 2);
end;

procedure TXGroupHUDCollection.Sub_005F3D20(A, B, C: Integer);
begin
  TVectorList(FField0704).Sub_004AA1CC(A, B, C, 1);
end;

procedure TXGroupHUDCollection.Sub_005F3D64;
begin
  FField0704.Sub_004A96C4;
end;

procedure TXGroupHUDCollection.Sub_005F3D70(B: TXGroupHUDItem);
var
  I, X, Y, Z: Integer;
  L: TVectorList;
begin
  L := TVectorList(FField0704);
  for I := L.FCount - 1 downto 0 do
    case Sub_004A6A5C(L.Sub_004AA220(I)[3]) of
      0:
        begin
          X := Sub_004A6A5C(L.Sub_004AA220(I)[0]);
          Y := Sub_004A6A5C(L.Sub_004AA220(I)[1]);
          Z := Sub_004A6A5C(L.Sub_004AA220(I)[2]);
          if Sub_004A6B30(B.FPositionY, X, Y) then
            if B.FPositionX < Z then B.FPositionX := Z;
        end;
      1:
        begin
          X := Sub_004A6A5C(L.Sub_004AA220(I)[0]);
          Y := Sub_004A6A5C(L.Sub_004AA220(I)[1]);
          Z := Sub_004A6A5C(L.Sub_004AA220(I)[2]);
          if Sub_004A6B30(B.FPositionX, X, Y) then
            if B.FPositionY < Z then B.FPositionY := Z;
        end;
      2:
        begin
          X := Sub_004A6A5C(L.Sub_004AA220(I)[0]);
          Y := Sub_004A6A5C(L.Sub_004AA220(I)[1]);
          Z := Sub_004A6A5C(L.Sub_004AA220(I)[2]);
          if Sub_004A6B30(B.FPositionY, X, Y) then
            if B.FPositionX + B.FLogicWidth > Z then B.FPositionX := Z - B.FLogicWidth;
        end;
      3:
        begin
          X := Sub_004A6A5C(L.Sub_004AA220(I)[0]);
          Y := Sub_004A6A5C(L.Sub_004AA220(I)[1]);
          Z := Sub_004A6A5C(L.Sub_004AA220(I)[2]);
          if Sub_004A6B30(B.FPositionX, X, Y) then
            if B.FPositionY + B.FLogicHeight > Z then B.FPositionY := Z - B.FLogicHeight;
        end;
    end;
  if B.FPositionX < 0 then
    B.FPositionX := 0
  else if B.FPositionX + B.FLogicWidth > FLogicWidth then
    B.FPositionX := FLogicWidth - B.FLogicWidth;
  if B.FPositionY < 0 then
    B.FPositionY := 0
  else if B.FPositionY + B.FLogicHeight > FLogicHeight then
    B.FPositionY := FLogicHeight - B.FLogicHeight;
end;

procedure TXGroupHUDCollection.Sub_005F40E4(var rci: TRenderContextInfo);
var
  I: Integer;
  T: TXGroupHUDItem;
begin
  for I := Sub_004C9D90 - 1 downto 0 do
    if Sub_004C9D70(I).FTagObject = Self then
    begin
      T := TXGroupHUDItem(Sub_004C9D70(I));
      T.Sub_005F32D8(rci);
      if T.FField0610 <> 0 then Sub_005F3D70(T);
    end;
end;

procedure TXGroupHUDCollection.Sub_005F4140(L, R: Integer);
var
  I, J: Integer;
  P: TXGroupHUDItem;
  T: TObject;

  function It(K: Integer): TXGroupHUDItem;
  begin
    Result := TXGroupHUDItem(Sub_004C9D70(K));
  end;

begin
  if R - L - 1 <= 0 then Exit;
  repeat
    I := Sub_004A6E54(L, 0, Sub_004C9D90 - 1);
    J := Sub_004A6E54(R, 0, Sub_004C9D90 - 1);
    if Sub_004C9D70(I).FTagObject <> Self then
      L := Sub_004A6E54(I + 1, 0, Sub_004C9D90 - 1)
    else
    begin
      P := It(Integer(Cardinal(L + R) shr 1));
      if IsNan(P.FField0692) then Exit;
      repeat
        while (I < Sub_004C9D90 - 1) and ((It(I).FTagObject <> Self) or IsNan(It(I).FField0692) or
          (It(I).FField0692 > P.FField0692)) do Inc(I);
        while (J > 0) and ((It(J).FTagObject <> Self) or IsNan(It(J).FField0692) or
          (It(J).FField0692 < P.FField0692)) do Dec(J);
        if (I <= J) and (I >= 0) and (I < Sub_004C9D90) and (J >= 0) and (J < Sub_004C9D90) then
        begin
          T := FChildren.Sub_0089DF30(I);
          FChildren.Sub_0089E030(I, FChildren.Sub_0089DF30(J));
          FChildren.Sub_0089E030(J, T);
          I := Sub_004A6E54(I + 1, 0, Sub_004C9D90 - 1);
          J := Sub_004A6E54(J - 1, 0, Sub_004C9D90 - 1);
        end;
      until I > J;
      if L < J then Sub_005F4140(L, J);
      L := I;
    end;
  until I >= R;
end;

procedure TXGroupHUDCollection.Sub_004CBF58(var rci: TRenderContextInfo; RenderSelf, RenderChildren: Boolean);
begin
  FScene.Sub_004CFEF4;
  try
    Sub_005F40E4(rci);
    if Sub_004C9D90 - 1 > 0 then Sub_005F4140(0, Sub_004C9D90 - 1);
  except
  end;
  FScene.Sub_004CFEF8;
  inherited Sub_004CBF58(rci, RenderSelf, RenderChildren);
end;

initialization
  { 0x5F43E8 }
  OSWGui.Sub_00867F3C(TXGroupHUDCollection);

end.
