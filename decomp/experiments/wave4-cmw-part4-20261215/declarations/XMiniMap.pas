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
    FField1009: TQuad;
    FField0697: array[0..11] of Cardinal;
    FFrustumVisible: Boolean;
    FField0325: TObject;
    FMapWidth: Integer;
    FMapHeight: Integer;
    FVAlign: TOSWVAlign;
    FHAlign: TOSWHAlign;
    FField0473: Single;
    FField0436: Single;
    FField0437: Single;
    FPrimitiveCollection: TObject;
    FPrimitives: TPersistentObjectList;
    FField0119: TObject;
    FFramebuffer: TObject;
    FField0981: Boolean;
    FCustomMaterial: TObject;
    FUseCustomMaterial: Boolean;
    FField0380: TPersistentObjectList;
    FExcludedPlayers: TStrings;
    FIncludedPlayers: TStrings;
    FField0567: TObject;
    FField0639: Double;
  end;

implementation

end.
