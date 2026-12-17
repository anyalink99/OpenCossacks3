unit XHighlight;

interface

uses Classes, OSWGeometry, OSWState, OSWScene, OSWPersistentClasses, OSWTexture;

type
  TXHighlightRender = class(TOSWBaseSceneObject) // @size $C4
  public
    FSize: Single; // @offset $A0
    FDirectionVector: TAffineVector; // @offset $A4
    FUseObjectScale: Boolean; // @offset $B0
    FReferenceTextureSize: Integer; // @offset $B4
    FActiveCount: Integer; // @offset $B8
    FMaterialLibrary: TOSWMaterialLibrary; // @offset $BC
    procedure SetMaterialLib(Value: TOSWMaterialLibrary); // @addr $5D98CC
  public
    FHighlights: TPersistentObjectList; // @offset $C0
    procedure ClearMaterialInd; // @addr $5D9E14
    constructor Create(AOwner: TComponent); override; // @addr $5D9950 @slot $2C
    destructor Destroy; override; // @addr $5D99FC
    procedure AddMaterialInd(Obj: TOSWBaseSceneObject; Index: Integer); // @addr $5D9E4C
    procedure DelMaterialInd(Obj: TOSWBaseSceneObject; Index: Integer); // @addr $5D9EB0
    procedure DoRender(var RCI: TRenderContextInfo; RenderSelf, RenderChildren: Boolean); override; // @addr $5D9A2C @slot $98
  published
    property Size: Single read FSize write FSize;
    property Scaling: Boolean read FUseObjectScale write FUseObjectScale;
    property TexSize: Integer read FReferenceTextureSize write FReferenceTextureSize;
    property RenderCount: Integer read FActiveCount;
    property MaterialLib: TOSWMaterialLibrary read FMaterialLibrary write SetMaterialLib;
  end;

implementation

uses OSWOpenGL, OSWXOpenGL, DDS;

{$IFDEF FPC}
  {$IFNDEF LINUX}
    {$DEFINE XHIGHLIGHT_BATCH}
  {$ENDIF}
{$ENDIF}

{$IFDEF XHIGHLIGHT_BATCH}
const
  HL_GL_VERTEX_ARRAY = $8074;
  HL_GL_NORMAL_ARRAY = $8075;
  HL_GL_COLOR_ARRAY = $8076;
  HL_GL_TEXTURE_COORD_ARRAY = $8078;
  HL_GL_TEXTURE0 = $84C0;
  HL_GL_ACTIVE_TEXTURE = $84E0;
  HL_GL_CLIENT_ACTIVE_TEXTURE = $84E1;
  HL_GL_ARRAY_BUFFER = $8892;
  HL_GL_ARRAY_BUFFER_BINDING = $8894;
  HL_GL_CURRENT_PROGRAM = $8B8D;

type
  TPersistentObjectListAccess = class(TPersistentObjectList);

  PHighlightVertex = ^THighlightVertex;
  THighlightVertex = packed record
    Pos: TAffineVector;
    U, V: Single;
  end;

var
  gHighlightVerts: array of THighlightVertex;
{$ENDIF}

{ @routine $5D98CC TXHighlightRender_SetMaterialLib }
procedure TXHighlightRender.SetMaterialLib(Value: TOSWMaterialLibrary);
var
  Index: Integer;
begin
  FActiveCount := 0;
  FMaterialLibrary := Value;
  FHighlights.Clean;
  if FMaterialLibrary <> nil then
  begin
    FHighlights.Count := FMaterialLibrary.Materials.Count;
    for Index := 0 to FHighlights.Count - 1 do
    begin
      FHighlights.Put(Index, TPersistentObjectList.Create);
      TPersistentObjectList(FHighlights.Get(Index)).ReleaseStorageOnClear := False;
    end;
  end;
end;
{ @end $5D98CC }

{ @routine $5D9950 TXHighlightRender_Create }
constructor TXHighlightRender.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  ObjectStyle := [osDirectDraw, osIgnoreDepthBuffer, osNoVisibilityCulling];
  FSize := 1;
  FDirectionVector := XVector;
  FUseObjectScale := False;
  FReferenceTextureSize := 64;
  FActiveCount := 0;
  FMaterialLibrary := nil;
  FHighlights := TPersistentObjectList.Create;
  FHighlights.ReleaseStorageOnClear := False;
end;
{ @end $5D9950 }

{ @routine $5D99FC TXHighlightRender_Destroy }
destructor TXHighlightRender.Destroy;
begin
  FHighlights.CleanFree;
  inherited Destroy;
end;
{ @end $5D99FC }

{ @routine $5D9A2C TXHighlightRender_DoRender }
procedure TXHighlightRender.DoRender(var RCI: TRenderContextInfo; RenderSelf, RenderChildren: Boolean);
{$IFDEF XHIGHLIGHT_BATCH}
var
  Scale, BaseScale: Single;
  Size, I, J, ObjCount, VertCount, NewCap: Integer;
  Objects: TPersistentObjectList;
  ObjList: PPointerObjectList;
  Obj: TOSWBaseSceneObject;
  LibMat: TOSWLibMaterial;
  Mat: TOSWMaterial;
  Tex: TOSWTexture;
  BaseAxis, BaseLeft, BaseRight: TAffineVector;
  Off0, Off1, Off2, Off3: TAffineVector;
  px, py, pz: Single;
  o0x, o0y, o0z, o1x, o1y, o1z, o2x, o2y, o2z, o3x, o3y, o3z: Single;
  Dst: PHighlightVertex;
  PrevArrayBuf, PrevActiveTex, PrevClientTex, PrevProg: Integer;
  PrevVertArr, PrevTexArr, PrevNormArr, PrevColArr: ByteBool;
  UnboundProg: Boolean;
begin
  if (FActiveCount = 0) or (FMaterialLibrary = nil) then Exit;
  if RCI.IgnoreMaterials or (RCI.DrawState = dsPrinting) or not FVisible then
  begin
    ClearMaterialInd;
    FActiveCount := 0;
    Exit;
  end;
  if FHighlights.Count <> FMaterialLibrary.Materials.Count then
  begin
    SetMaterialLib(FMaterialLibrary);
    Exit;
  end;
  if osIgnoreDepthBuffer in ObjectStyle then RCI.States.UnSetGLState(stDepthTest);

  { Hoist quad basis vectors and unit corner offsets once for all buckets }
  BaseAxis := VectorScale(FDirectionVector, 0.5);
  BaseLeft := VectorScale(VectorRotateAroundY(FDirectionVector, Pi / 2), 0.5);
  BaseRight := VectorScale(VectorRotateAroundY(FDirectionVector, -Pi / 2), 0.5);
  Off0 := VectorAdd(VectorNegate(BaseAxis), BaseLeft);
  Off1 := VectorAdd(BaseAxis, BaseLeft);
  Off2 := VectorAdd(BaseAxis, BaseRight);
  Off3 := VectorAdd(VectorNegate(BaseAxis), BaseRight);

  for I := 0 to FHighlights.Count - 1 do
  begin
    Objects := TPersistentObjectList(FHighlights.List^[I]);
    ObjCount := Objects.Count;
    if ObjCount > 0 then
    begin
      LibMat := FMaterialLibrary.Materials.GetItems(I);
      Mat := LibMat.Material;
      Mat.Apply(RCI);
      Tex := Mat.GetTexture;
      Size := MaxInteger(Tex.Image.GetWidth, Tex.Image.GetHeight);
      if Tex.IsDDSType and (GetDDSDetailLevel > ddsHighDet) then
        Size := Size * (2 * Ord(GetDDSDetailLevel));
      if (FReferenceTextureSize > 0) and (Size > 0) then Size := MaxInteger(Size div FReferenceTextureSize, 1)
      else Size := 1;

      VertCount := ObjCount * 4;
      if Length(gHighlightVerts) < VertCount then
      begin
        NewCap := Length(gHighlightVerts);
        if NewCap < 1024 then NewCap := 1024;
        while NewCap < VertCount do NewCap := NewCap * 2;
        SetLength(gHighlightVerts, NewCap);
      end;

      BaseScale := Size * FSize;
      ObjList := Objects.List;
      Dst := @gHighlightVerts[0];
      if not FUseObjectScale then
      begin
        o0x := Off0[0] * BaseScale; o0y := Off0[1] * BaseScale; o0z := Off0[2] * BaseScale;
        o1x := Off1[0] * BaseScale; o1y := Off1[1] * BaseScale; o1z := Off1[2] * BaseScale;
        o2x := Off2[0] * BaseScale; o2y := Off2[1] * BaseScale; o2z := Off2[2] * BaseScale;
        o3x := Off3[0] * BaseScale; o3y := Off3[1] * BaseScale; o3z := Off3[2] * BaseScale;
        for J := 0 to ObjCount - 1 do
        begin
          Obj := TOSWBaseSceneObject(ObjList^[J]);
          px := Obj.FPosition.FCoords[0];
          py := Obj.FPosition.FCoords[1];
          pz := Obj.FPosition.FCoords[2];
          Dst^.Pos[0] := px + o0x; Dst^.Pos[1] := py + o0y; Dst^.Pos[2] := pz + o0z;
          Dst^.U := 0.0; Dst^.V := 0.0;
          Inc(Dst);
          Dst^.Pos[0] := px + o1x; Dst^.Pos[1] := py + o1y; Dst^.Pos[2] := pz + o1z;
          Dst^.U := 0.0; Dst^.V := 1.0;
          Inc(Dst);
          Dst^.Pos[0] := px + o2x; Dst^.Pos[1] := py + o2y; Dst^.Pos[2] := pz + o2z;
          Dst^.U := 1.0; Dst^.V := 1.0;
          Inc(Dst);
          Dst^.Pos[0] := px + o3x; Dst^.Pos[1] := py + o3y; Dst^.Pos[2] := pz + o3z;
          Dst^.U := 1.0; Dst^.V := 0.0;
          Inc(Dst);
        end;
      end
      else
      begin
        for J := 0 to ObjCount - 1 do
        begin
          Obj := TOSWBaseSceneObject(ObjList^[J]);
          px := Obj.FPosition.FCoords[0];
          py := Obj.FPosition.FCoords[1];
          pz := Obj.FPosition.FCoords[2];
          Scale := BaseScale * Obj.FScale.FCoords[0];
          Dst^.Pos[0] := px + Off0[0] * Scale; Dst^.Pos[1] := py + Off0[1] * Scale; Dst^.Pos[2] := pz + Off0[2] * Scale;
          Dst^.U := 0.0; Dst^.V := 0.0;
          Inc(Dst);
          Dst^.Pos[0] := px + Off1[0] * Scale; Dst^.Pos[1] := py + Off1[1] * Scale; Dst^.Pos[2] := pz + Off1[2] * Scale;
          Dst^.U := 0.0; Dst^.V := 1.0;
          Inc(Dst);
          Dst^.Pos[0] := px + Off2[0] * Scale; Dst^.Pos[1] := py + Off2[1] * Scale; Dst^.Pos[2] := pz + Off2[2] * Scale;
          Dst^.U := 1.0; Dst^.V := 1.0;
          Inc(Dst);
          Dst^.Pos[0] := px + Off3[0] * Scale; Dst^.Pos[1] := py + Off3[1] * Scale; Dst^.Pos[2] := pz + Off3[2] * Scale;
          Dst^.U := 1.0; Dst^.V := 0.0;
          Inc(Dst);
        end;
      end;

      repeat
        PrevProg := 0;
        UnboundProg := False;
        if (LibMat.Shader = nil) and (RCI.States.AppliedShader = nil) and
           (Assigned(glUseProgram) or Assigned(glUseProgramObjectARB)) then
        begin
          glGetIntegerv(HL_GL_CURRENT_PROGRAM, @PrevProg);
          if PrevProg <> 0 then
          begin
            if Assigned(glUseProgram) then glUseProgram(0)
            else glUseProgramObjectARB(0);
            UnboundProg := True;
          end;
        end;

        PrevArrayBuf := 0;
        if Assigned(glBindBuffer) or Assigned(glBindBufferARB) then
        begin
          glGetIntegerv(HL_GL_ARRAY_BUFFER_BINDING, @PrevArrayBuf);
          if PrevArrayBuf <> 0 then
          begin
            if Assigned(glBindBuffer) then glBindBuffer(HL_GL_ARRAY_BUFFER, 0)
            else glBindBufferARB(HL_GL_ARRAY_BUFFER, 0);
          end;
        end;

        PrevActiveTex := HL_GL_TEXTURE0;
        if Assigned(glActiveTexture) or Assigned(glActiveTextureARB) then
          glGetIntegerv(HL_GL_ACTIVE_TEXTURE, @PrevActiveTex);

        PrevClientTex := HL_GL_TEXTURE0;
        if Assigned(glClientActiveTexture) or Assigned(glClientActiveTextureARB) then
        begin
          glGetIntegerv(HL_GL_CLIENT_ACTIVE_TEXTURE, @PrevClientTex);
          if PrevClientTex <> HL_GL_TEXTURE0 then
          begin
            if Assigned(glClientActiveTexture) then glClientActiveTexture(HL_GL_TEXTURE0)
            else glClientActiveTextureARB(HL_GL_TEXTURE0);
          end;
        end;

        PrevVertArr := glIsEnabled(HL_GL_VERTEX_ARRAY);
        PrevTexArr := glIsEnabled(HL_GL_TEXTURE_COORD_ARRAY);
        PrevNormArr := glIsEnabled(HL_GL_NORMAL_ARRAY);
        PrevColArr := glIsEnabled(HL_GL_COLOR_ARRAY);

        if PrevNormArr then glDisableClientState(HL_GL_NORMAL_ARRAY);
        if PrevColArr then glDisableClientState(HL_GL_COLOR_ARRAY);
        if PrevTexArr then glDisableClientState(HL_GL_TEXTURE_COORD_ARRAY);
        if not PrevVertArr then glEnableClientState(HL_GL_VERTEX_ARRAY);
        glVertexPointer(3, GL_FLOAT, SizeOf(THighlightVertex), @gHighlightVerts[0].Pos);
        xglEnableClientState(HL_GL_TEXTURE_COORD_ARRAY);
        xglTexCoordPointer(2, GL_FLOAT, SizeOf(THighlightVertex), @gHighlightVerts[0].U);

        glDrawArrays(GL_QUADS, 0, VertCount);

        xglDisableClientState(HL_GL_TEXTURE_COORD_ARRAY);
        { Reset client active texture to unit 0 before restoring PrevTexArr because
          xglDisableClientState_Arbitrary leaves client active texture on its last unit. }
        if Assigned(glClientActiveTexture) then glClientActiveTexture(HL_GL_TEXTURE0)
        else if Assigned(glClientActiveTextureARB) then glClientActiveTextureARB(HL_GL_TEXTURE0);
        if PrevTexArr then glEnableClientState(HL_GL_TEXTURE_COORD_ARRAY);
        if not PrevVertArr then glDisableClientState(HL_GL_VERTEX_ARRAY);
        if PrevNormArr then glEnableClientState(HL_GL_NORMAL_ARRAY);
        if PrevColArr then glEnableClientState(HL_GL_COLOR_ARRAY);

        if PrevClientTex <> HL_GL_TEXTURE0 then
        begin
          if Assigned(glClientActiveTexture) then glClientActiveTexture(Cardinal(PrevClientTex))
          else if Assigned(glClientActiveTextureARB) then glClientActiveTextureARB(Cardinal(PrevClientTex));
        end;

        if PrevActiveTex <> HL_GL_TEXTURE0 then
        begin
          if Assigned(glActiveTexture) then glActiveTexture(Cardinal(PrevActiveTex))
          else if Assigned(glActiveTextureARB) then glActiveTextureARB(Cardinal(PrevActiveTex));
        end;

        if PrevArrayBuf <> 0 then
        begin
          if Assigned(glBindBuffer) then glBindBuffer(HL_GL_ARRAY_BUFFER, Cardinal(PrevArrayBuf))
          else if Assigned(glBindBufferARB) then glBindBufferARB(HL_GL_ARRAY_BUFFER, Cardinal(PrevArrayBuf));
        end;

        if UnboundProg then
        begin
          if Assigned(glUseProgram) then glUseProgram(Cardinal(PrevProg))
          else if Assigned(glUseProgramObjectARB) then glUseProgramObjectARB(Cardinal(PrevProg));
        end;
      until not Mat.UnApply(RCI);
      Objects.Clear;
    end;
  end;
  if osIgnoreDepthBuffer in ObjectStyle then RCI.States.SetGLState(stDepthTest);
  RCI.States.ResetGLMaterialColors;
  FActiveCount := 0;
end;
{$ELSE}
var
  Scale: Single;
  Size, I: Integer;
  Objects: TPersistentObjectList;
  J: Integer;
  Position, Axis, Left, Right, C0, C1, C2, C3: TAffineVector;
begin
  if (FActiveCount = 0) or (FMaterialLibrary = nil) then Exit;
  if RCI.IgnoreMaterials or (RCI.DrawState = dsPrinting) or not FVisible then
  begin
    ClearMaterialInd;
    FActiveCount := 0;
    Exit;
  end;
  if FHighlights.Count <> FMaterialLibrary.Materials.Count then
  begin
    SetMaterialLib(FMaterialLibrary);
    Exit;
  end;
  if osIgnoreDepthBuffer in ObjectStyle then RCI.States.UnSetGLState(stDepthTest);
  for I := 0 to FHighlights.Count - 1 do
  begin
    Objects := TPersistentObjectList(FHighlights.Get(I));
    if Objects.Count > 0 then
    begin
      FMaterialLibrary.Materials.GetItems(I).Material.Apply(RCI);
      Size := MaxInteger(FMaterialLibrary.Materials.GetItems(I).Material.GetTexture.Image.GetWidth,
        FMaterialLibrary.Materials.GetItems(I).Material.GetTexture.Image.GetHeight);
      if FMaterialLibrary.Materials.GetItems(I).Material.GetTexture.IsDDSType and (GetDDSDetailLevel > ddsHighDet) then
        Size := Size * (2 * Ord(GetDDSDetailLevel));
      if (FReferenceTextureSize > 0) and (Size > 0) then Size := MaxInteger(Size div FReferenceTextureSize, 1)
      else Size := 1;
      repeat
        glBegin(7);
        for J := 0 to Objects.Count - 1 do
        begin
          Position := TOSWBaseSceneObject(Objects.Get(J)).FPosition.AsAffineVector;
          Scale := Size * FSize;
          if FUseObjectScale then Scale := Scale * TOSWBaseSceneObject(Objects.Get(J)).FScale.FCoords[0];
          Axis := VectorScale(FDirectionVector, 0.5 * Scale);
          Left := VectorScale(VectorRotateAroundY(FDirectionVector, Pi / 2), 0.5 * Scale);
          Right := VectorScale(VectorRotateAroundY(FDirectionVector, -Pi / 2), 0.5 * Scale);
          C0 := VectorAdd(VectorSubtract(Position, Axis), Left);
          C1 := VectorAdd(VectorAdd(Position, Axis), Left);
          C2 := VectorAdd(VectorAdd(Position, Axis), Right);
          C3 := VectorAdd(VectorSubtract(Position, Axis), Right);
          xglTexCoord2f(0, 0); glVertex3fv(@C0);
          xglTexCoord2f(0, 1); glVertex3fv(@C1);
          xglTexCoord2f(1, 1); glVertex3fv(@C2);
          xglTexCoord2f(1, 0); glVertex3fv(@C3);
        end;
        glEnd;
      until not FMaterialLibrary.Materials.GetItems(I).Material.UnApply(RCI);
      Objects.Clear;
    end;
  end;
  if osIgnoreDepthBuffer in ObjectStyle then RCI.States.SetGLState(stDepthTest);
  RCI.States.ResetGLMaterialColors;
  FActiveCount := 0;
end;
{$ENDIF}
{ @end $5D9A2C }

{ @routine $5D9E14 TXHighlightRender_ClearMaterialInd }
procedure TXHighlightRender.ClearMaterialInd;
var
  Index: Integer;
begin
  for Index := 0 to FHighlights.Count - 1 do TPersistentObjectList(FHighlights.Get(Index)).Clear;
  FActiveCount := 0;
end;
{ @end $5D9E14 }

{ @routine $5D9E4C TXHighlightRender_AddMaterialInd }
procedure TXHighlightRender.AddMaterialInd(Obj: TOSWBaseSceneObject; Index: Integer);
{$IFDEF XHIGHLIGHT_BATCH}
var
  Bucket: TPersistentObjectListAccess;
  Cnt: Integer;
begin
  if FMaterialLibrary <> nil then
  begin
    if FHighlights.Count <> FMaterialLibrary.Materials.Count then SetMaterialLib(FMaterialLibrary);
    if (Index >= 0) and (Index < FHighlights.Count) then
    begin
      Bucket := TPersistentObjectListAccess(FHighlights.List^[Index]);
      Cnt := Bucket.FCount;
      if Cnt < Bucket.FCapacity then
      begin
        Bucket.FList^[Cnt] := Obj;
        Bucket.FCount := Cnt + 1;
      end
      else
        Bucket.Add(Obj);
      Inc(FActiveCount);
    end;
  end;
end;
{$ELSE}
begin
  if FMaterialLibrary <> nil then
  begin
    if FHighlights.Count <> FMaterialLibrary.Materials.Count then SetMaterialLib(FMaterialLibrary);
    if (Index >= 0) and (Index < FHighlights.Count) then
    begin
      TPersistentObjectList(FHighlights.Get(Index)).Add(Obj);
      Inc(FActiveCount);
    end;
  end;
end;
{$ENDIF}
{ @end $5D9E4C }

{ @routine $5D9EB0 TXHighlightRender_DelMaterialInd }
procedure TXHighlightRender.DelMaterialInd(Obj: TOSWBaseSceneObject; Index: Integer);
begin
  if (Index >= 0) and (Index < FHighlights.Count) then
    if TPersistentObjectList(FHighlights.Get(Index)).Remove(Obj) >= 0 then Dec(FActiveCount);
end;
{ @end $5D9EB0 }

// @unit-initialization $5D9F1C
// @unit-finalization $5D9EEC
initialization
end.
