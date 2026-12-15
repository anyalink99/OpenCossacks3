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
