unit XShadowMap;

{ Wave 3 Batch 4 (Niotid): declared class layout for TXShadowMap; methods stay native except bound published accessors. }

interface

uses Classes, OSWMisc, OSWVectorTypes, OSWGeometry, OSWScene, OSWTexture, OSWContext, XViewFrustum, XLightShader;

type
  { Wave 3 Batch 4 (Niotid): RTTI unit name XShadowMap. }
  TXShadowMap = class(TOSWBaseSceneObject)
  private
    FEnabled: Boolean; { A0 }
    FDepthTexture: TOSWTextureHandle; { A4 }
    FColorTexture: TOSWTextureHandle; { A8 }
    FUseColorAttachment: Boolean; { AC }
    FFramebuffer: TOSWFBOHandle; { B0 }
    FViewportWidth: Integer; { B4 }
    FViewportHeight: Integer; { B8 }
    FShadowTextureEnabled: Boolean; { BC }
    FRenderingShadow: Boolean; { BD }
    FDepthTextureSupported: Boolean; { BE }
    FShadowCompareSupported: Boolean; { BF }
    FMultitextureSupported: Boolean; { C0 }
    FFramebufferSupported: Boolean; { C1 }
    FTextureUnitCount: Integer; { C4 }
    FSupported: Boolean; { C8 }
    FPolygonOffsetScale: Single; { CC }
    FPolygonOffsetBias: Single; { D0 }
    FMinShadowedHeight: Single; { D4 }
    FAvShadowedHeight: Single; { D8 }
    FMaxShadowedHeight: Single; { DC }
    FBlendingDiffuse: TOSWColor; { E0 }
    FLightPosition: TOSWCoordinates; { E4 }
    FLightTarget: TOSWCoordinates; { E8 }
    FLightUp: TOSWCoordinates; { EC }
    FLightDepth: Single; { F0 }
    FProjection: TMatrix; { F4 }
    FModelView: TMatrix; { 134 }
    FFrustum: TXViewFrustum; { 174 }
    FSpaceMinHeight: Single; { 178 }
    FSpaceMaxHeight: Single; { 17C }
    FCriticalAltitude: Single; { 180 }
    FCorrectAltitude: Single; { 184 }
    FAddHeight: Single; { 188 }
    FReallocateDepthTextureHandleNeeded: Boolean; { 18C }
    FLightShader: TXLightShader; { 190 }
    FHorizonRender: TOSWBaseSceneObject; { 194 }
    FTerrain: TOSWBaseSceneObject; { 198 }
    FGroupDataViewer: TOSWBaseSceneObject; { 19C }
    FHighlightRender: TOSWBaseSceneObject; { 1A0 }
    FSpacePartition: TOSWBaseSceneObject; { 1A4 }
    FSpaceHeightScale: Single; { 1A8 }
    FTime: Single; { 1AC }
    function dep_0081C014: Boolean;
    function dep_0081EA4C: Integer;
    function dep_0081EA54: Integer;
    function dep_0081EA68: Integer;
    procedure dep_0081C438(Value: Integer);
    procedure dep_0081C4A8(Value: Integer);
    function dep_0081B8DC: Boolean;
    procedure dep_0081B8CC(Value: TOSWColor);
    procedure dep_0081B8F0(Value: TOSWCoordinates);
    procedure dep_0081B8FC(Value: TOSWCoordinates);
    procedure dep_0081B908(Value: TOSWCoordinates);
    function dep_0081B914: Integer;
    procedure dep_0081B924(Value: Integer);
    function dep_0081B930: Integer;
    procedure dep_0081B940(Value: Integer);
    function dep_0081B94C: Single;
    procedure dep_0081B964(Value: Single);
    function dep_0081EA70: Integer;
    procedure dep_0081EA78(Value: Integer);
  published
    property Shadowed: Boolean read dep_0081C014 write FEnabled;
    property DepthTexture: TOSWTextureHandle read FDepthTexture;
    property DepthUnit: Integer read dep_0081EA4C;
    property DepthHandle: Integer read dep_0081EA54;
    property DepthTarget: Integer read dep_0081EA68;
    property DepthTextureWidth: Integer read FViewportWidth write dep_0081C438;
    property DepthTextureHeight: Integer read FViewportHeight write dep_0081C4A8;
    property BlendingShadow: Boolean read dep_0081B8DC write FShadowTextureEnabled;
    property BlendingDiffuse: TOSWColor read FBlendingDiffuse write dep_0081B8CC;
    property ARBShadowAmbient: Boolean read FRenderingShadow;
    property EXTFrameBufferObject: Boolean read FFramebufferSupported;
    property PolygonOffsetScale: Single read FPolygonOffsetScale write FPolygonOffsetScale;
    property PolygonOffsetBias: Single read FPolygonOffsetBias write FPolygonOffsetBias;
    property MinShadowedHeight: Single read FMinShadowedHeight write FMinShadowedHeight;
    property AvShadowedHeight: Single read FAvShadowedHeight write FAvShadowedHeight;
    property MaxShadowedHeight: Single read FMaxShadowedHeight write FMaxShadowedHeight;
    property LightPosition: TOSWCoordinates read FLightPosition write dep_0081B8F0;
    property LightTarget: TOSWCoordinates read FLightTarget write dep_0081B8FC;
    property LightUp: TOSWCoordinates read FLightUp write dep_0081B908;
    property LightDepth: Single read FLightDepth write FLightDepth;
    property FrustumMaxWidth: Integer read dep_0081B914 write dep_0081B924;
    property FrustumMaxHeight: Integer read dep_0081B930 write dep_0081B940;
    property FrustumZOffset: Single read dep_0081B94C write dep_0081B964;
    property SpaceMinHeight: Single read FSpaceMinHeight write FSpaceMinHeight;
    property SpaceMaxHeight: Single read FSpaceMaxHeight write FSpaceMaxHeight;
    property CriticalAltitude: Single read FCriticalAltitude write FCriticalAltitude;
    property CorrectAltitude: Single read FCorrectAltitude write FCorrectAltitude;
    property AddHeight: Single read FAddHeight write FAddHeight;
    property ReallocateDepthTextureHandleNeeded: Boolean read FReallocateDepthTextureHandleNeeded write FReallocateDepthTextureHandleNeeded;
    property ShadowMapResolution: Integer read dep_0081EA70 write dep_0081EA78;
    property LightShader: TXLightShader read FLightShader;
    property Frustum: TXViewFrustum read FFrustum;
    property HorizonRender: TOSWBaseSceneObject read FHorizonRender write FHorizonRender;
    property Terrain: TOSWBaseSceneObject read FTerrain write FTerrain;
    property GroupDataViewer: TOSWBaseSceneObject read FGroupDataViewer write FGroupDataViewer;
    property HighlightRender: TOSWBaseSceneObject read FHighlightRender write FHighlightRender;
    property SpacePartition: TOSWBaseSceneObject read FSpacePartition write FSpacePartition;
    property SpaceHeightScale: Single read FSpaceHeightScale write FSpaceHeightScale;
  end;

implementation

function TXShadowMap.dep_0081C014: Boolean; begin Result := False; end;
function TXShadowMap.dep_0081EA4C: Integer; begin Result := 0; end;
function TXShadowMap.dep_0081EA54: Integer; begin Result := 0; end;
function TXShadowMap.dep_0081EA68: Integer; begin Result := 0; end;
procedure TXShadowMap.dep_0081C438(Value: Integer); begin end;
procedure TXShadowMap.dep_0081C4A8(Value: Integer); begin end;
function TXShadowMap.dep_0081B8DC: Boolean; begin Result := False; end;
procedure TXShadowMap.dep_0081B8CC(Value: TOSWColor); begin end;
procedure TXShadowMap.dep_0081B8F0(Value: TOSWCoordinates); begin end;
procedure TXShadowMap.dep_0081B8FC(Value: TOSWCoordinates); begin end;
procedure TXShadowMap.dep_0081B908(Value: TOSWCoordinates); begin end;
function TXShadowMap.dep_0081B914: Integer; begin Result := 0; end;
procedure TXShadowMap.dep_0081B924(Value: Integer); begin end;
function TXShadowMap.dep_0081B930: Integer; begin Result := 0; end;
procedure TXShadowMap.dep_0081B940(Value: Integer); begin end;
function TXShadowMap.dep_0081B94C: Single; begin Result := 0; end;
procedure TXShadowMap.dep_0081B964(Value: Single); begin end;
function TXShadowMap.dep_0081EA70: Integer; begin Result := 0; end;
procedure TXShadowMap.dep_0081EA78(Value: Integer); begin end;

end.
