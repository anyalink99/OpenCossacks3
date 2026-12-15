unit XMiniMap;

interface

uses Classes, Wave4Part4Base;

type
  TXMiniMap = class(TOSWSprite)
  public
    FRenderTree: TObject;
    FMemoryViewer: TObject;
    FCamera: TObject;
    FShadowMap: TOSWBaseSceneObject;
    FUpdate: Boolean;
    FTextureWidth: Integer;
    FTextureHeight: Integer;
    FVisibleQuad: TQuad;
    FReserved1CC: array[0..11] of Cardinal;
    FFrustumVisible: Boolean;
    FFrustumLine: TObject;
    FMapWidth: Integer;
    FMapHeight: Integer;
    FVAlign: TOSWVAlign;
    FHAlign: TOSWHAlign;
    FMiniMapZoom: Single;
    FMapCenterX: Single;
    FMapCenterY: Single;
    FPrimitiveCollection: TObject;
    FPrimitives: TPersistentObjectList;
    FAvailablePrimitiveIndices: TObject;
    FFramebuffer: TObject;
    FUseFramebuffer: Boolean;
    FCustomMaterial: TObject;
    FUseCustomMaterial: Boolean;
    FHiddenObjects: TPersistentObjectList;
    FExcludedPlayers: TStrings;
    FIncludedPlayers: TStrings;
    FOverlayVertices: TObject;
    FPrimitiveDeltaTime: Double;
  end;

implementation

end.
