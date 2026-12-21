unit XHighlight;
{$I oc3.inc}

{ Highlight sprites of selected objects (native unit XHighlight, code 0x5D98CC..0x5D9F23): TXHighlightRender
  (VMT 0x5D9728, parent OSWScene.TOSWBaseSceneObject, InstanceSize $C4). One object list per material of the
  material library; every listed scene object gets a textured quad at its position. Published names from the RTTI
  (Size, Scaling, TexSize, RenderCount, MaterialLib). Bodies from the game disassembly. }

interface

uses
  Classes, OSWVectorTypes, OSWGeometry, OSWMisc, OSWPersistentClasses, OSWTexture, OSWScene;

type
  TXHighlightRender = class(TOSWBaseSceneObject)
  public
    FSize: Single;                               { A0 }
    FAxis: TAffineVector;                        { A4 quad direction (XVector), rotated by +-Pi/2 for the sides }
    FScaling: Boolean;                           { B0 }
    FTexSize: Integer;                           { B4 }
    FRenderCount: Integer;                       { B8 objects added since the last render }
    FMaterialLib: TOSWMaterialLibrary;           { BC }
    FLists: TPersistentObjectList;               { C0 one TPersistentObjectList (not owning) per material }
    procedure SetMaterialLib(Value: TOSWMaterialLibrary);                  { 0x5D98CC }
    constructor Create(AOwner: TComponent); override;                      { 0x5D9950 }
    destructor Destroy; override;                                          { 0x5D99FC }
    procedure Sub_004CBF58(var rci: TRenderContextInfo; ARenderSelf, ARenderChildren: Boolean); override; { 0x5D9A2C DoRender }
    procedure Sub_005D9E14;                      { empty every list }
    procedure Sub_005D9E4C(Obj: TObject; Index: Integer);  { add Obj to the list of material Index }
    procedure Sub_005D9EB0(Obj: TObject; Index: Integer);  { remove Obj from the list of material Index }
    procedure PortForget(Obj: TObject);
  published
    property Size: Single read FSize write FSize;
    property Scaling: Boolean read FScaling write FScaling;
    property TexSize: Integer read FTexSize write FTexSize;
    property RenderCount: Integer read FRenderCount;
    property MaterialLib: TOSWMaterialLibrary read FMaterialLib write SetMaterialLib;
  end;

implementation

uses
  OSWOpenGL, OSWXOpenGL, OSWState, DDS;

const
  HalfPiBits: Cardinal = $3FC90FDB;            { Pi/2 as pushed at 0x5D9C57 }
  MinusHalfPiBits: Cardinal = $BFC90FDB;

{ 0x5D98CC }
procedure TXHighlightRender.SetMaterialLib(Value: TOSWMaterialLibrary);
var
  I, N: Integer;
begin
  FRenderCount := 0;
  FMaterialLib := Value;
  FLists.Clean;
  if FMaterialLib <> nil then
  begin
    FLists.Sub_0089E0F0(FMaterialLib.FMaterials.Count);
    N := FLists.FCount;
    for I := 0 to N - 1 do
    begin
      FLists.Sub_0089E030(I, TPersistentObjectList.Create);
      TPersistentObjectList(FLists.Sub_0089DF30(I)).FOwnsItems := False;
    end;
  end;
end;

{ 0x5D9950 }
var
  PortRenders: TList = nil;                     { every TXHighlightRender, for PortForgetEverywhere }

procedure PortForgetEverywhere(Obj: TObject);
var
  I: Integer;
begin
  if PortRenders <> nil then
    for I := PortRenders.Count - 1 downto 0 do
      if PortRenders[I] <> Pointer(Obj) then
        TXHighlightRender(PortRenders[I]).PortForget(Obj);
end;

constructor TXHighlightRender.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  if PortRenders = nil then
    PortRenders := TList.Create;
  PortRenders.Add(Self);
  OSWScene.PortSceneObjectDestroyed := PortForgetEverywhere;
  PByte(@FObjectStyle)^ := $0D;                { typed constant 0x5D99F8 }
  FSize := 1;
  FAxis := XVector;
  FScaling := False;
  FTexSize := 64;
  FRenderCount := 0;
  FMaterialLib := nil;
  FLists := TPersistentObjectList.Create;
  FLists.FOwnsItems := False;
end;

{ 0x5D99FC }
destructor TXHighlightRender.Destroy;
begin
  if PortRenders <> nil then
    PortRenders.Remove(Self);
  FLists.Sub_0089E1B4;
  FLists := nil;
  inherited Destroy;
end;

{ 0x5D9A2C }
procedure TXHighlightRender.Sub_004CBF58(var rci: TRenderContextInfo; ARenderSelf, ARenderChildren: Boolean);
var
  I, J, N, H, W: Integer;
  L: TPersistentObjectList;
  LibMat: TOSWLibMaterial;
  Obj: TOSWBaseSceneObject;
  S: Single;
  P, B, C, D, Q1, Q2, Q3, Q4: TAffineVector;
begin
  if (FRenderCount = 0) or (FMaterialLib = nil) then
    Exit;
  if rci.ignoreMaterials or (rci.drawState = dsPrinting) or not FVisible then
  begin
    Sub_005D9E14;
    FRenderCount := 0;
    Exit;
  end;
  if FMaterialLib.FMaterials.Count <> FLists.FCount then
  begin
    SetMaterialLib(FMaterialLib);
    Exit;
  end;
  if osIgnoreDepthBuffer in FObjectStyle then
    rci.GLStates.Sub_0088F148(Byte(5));
  for I := 0 to FLists.FCount - 1 do
  begin
    L := TPersistentObjectList(FLists.Sub_0089DF30(I));
    if L.FCount > 0 then
    begin
      FMaterialLib.FMaterials.Sub_004F0BE4(I).FMaterial.Sub_004EF810(rci);
      H := FMaterialLib.FMaterials.Sub_004F0BE4(I).FMaterial.GetTexture.FImage.GetHeight;
      W := FMaterialLib.FMaterials.Sub_004F0BE4(I).FMaterial.GetTexture.FImage.GetWidth;
      N := Sub_004A6D18(W, H);
      if FMaterialLib.FMaterials.Sub_004F0BE4(I).FMaterial.GetTexture.Sub_004ED264 and (DDS.Sub_0088D8F0 > 0) then
        N := (DDS.Sub_0088D8F0 and $7F) * 2 * N;
      if (FTexSize > 0) and (N > 0) then
        N := Sub_004A6D18(N div FTexSize, 1)
      else
        N := 1;
      repeat
        glBegin(GL_QUADS);
        for J := 0 to L.FCount - 1 do
        begin
          P := TOSWBaseSceneObject(L.Sub_0089DF30(J)).FPosition.Sub_00890D28;
          S := N * FSize;
          if FScaling then
          begin
            Obj := TOSWBaseSceneObject(L.Sub_0089DF30(J));
            S := Obj.FScaling.FCoords[1] * S;    { +50 scale, +1C }
          end;
          B := Sub_004A368C(FAxis, 0.5 * S);
          C := Sub_004A368C(Sub_004A3C30(FAxis, PSingle(@HalfPiBits)^), 0.5 * S);
          D := Sub_004A368C(Sub_004A3C30(FAxis, PSingle(@MinusHalfPiBits)^), 0.5 * S);
          Q1 := Sub_004A2338(Sub_004A2504(P, B), C);
          Q2 := Sub_004A2338(Sub_004A2338(P, B), C);
          Q3 := Sub_004A2338(Sub_004A2338(P, B), D);
          Q4 := Sub_004A2338(Sub_004A2504(P, B), D);
          xglTexCoord2f(0, 0);
          glVertex3fv(@Q1);
          xglTexCoord2f(0, 1);
          glVertex3fv(@Q2);
          xglTexCoord2f(1, 1);
          glVertex3fv(@Q3);
          xglTexCoord2f(1, 0);
          glVertex3fv(@Q4);
        end;
        glEnd;
      until not FMaterialLib.FMaterials.Sub_004F0BE4(I).FMaterial.Sub_004EFAFC(rci);
      L.Clear;
    end;
  end;
  if osIgnoreDepthBuffer in FObjectStyle then
    rci.GLStates.Sub_0088F0F0(Byte(5));
  rci.GLStates.Sub_0088F7BC;
  FRenderCount := 0;
end;

{ 0x5D9E14 }
procedure TXHighlightRender.Sub_005D9E14;
var
  I: Integer;
begin
  for I := 0 to FLists.FCount - 1 do
    TPersistentObjectList(FLists.Sub_0089DF30(I)).Clear;
  FRenderCount := 0;
end;

{ 0x5D9E4C }
procedure TXHighlightRender.Sub_005D9E4C(Obj: TObject; Index: Integer);
begin
  if FMaterialLib = nil then
    Exit;
  if FMaterialLib.FMaterials.Count <> FLists.FCount then
    SetMaterialLib(FMaterialLib);
  if (Index >= 0) and (Index < FLists.FCount) then
  begin
    TPersistentObjectList(FLists.Sub_0089DF30(Index)).Sub_0089DD90(Obj);
    Inc(FRenderCount);
  end;
end;

{ PORT: the objects are added while they are rendered (0x6D85EC) and drawn at the next render of this object, so
  an object destroyed in between stays in a list: the original then reads its position from freed memory (its heap
  kept the old contents); in the port the memory is soon used again, the position pointer is garbage and the access
  violation came between glBegin and glEnd, which left the OpenGL context broken for good (wglMakeCurrent failed
  at the end of the frame). Every destroyed scene object is taken out of the lists of every highlight render
  (OSWScene.PortSceneObjectDestroyed). }
procedure TXHighlightRender.PortForget(Obj: TObject);
var
  I: Integer;
begin
  if (Obj = nil) or (FLists = nil) then
    Exit;
  for I := 0 to FLists.FCount - 1 do
    while TPersistentObjectList(FLists.Sub_0089DF30(I)).Sub_0089E038(Obj) >= 0 do
      if FRenderCount > 0 then
        Dec(FRenderCount);
end;

{ 0x5D9EB0 }
procedure TXHighlightRender.Sub_005D9EB0(Obj: TObject; Index: Integer);
begin
  if (Index >= 0) and (Index < FLists.FCount) and
    (TPersistentObjectList(FLists.Sub_0089DF30(Index)).Sub_0089E038(Obj) >= 0) then
    Dec(FRenderCount);
end;

initialization
  { 0x5D9F1C: unit init counter only }

finalization
  { 0x5D9EEC: nothing }

end.
