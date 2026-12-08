unit XHighlight;

{ Classes of the native unit XHighlight declared by the seventieth class witness route
  (class-metadata-witness-70, META19, wave 14).
  The highlight renderer of the render tree.
  Only the layout and the published properties are described: the methods stay native
  (dep_<VA> boundaries of the installed accessors). }

interface

uses OSWScene, OSWTexture, OSWVectorTypes, OSWPersistentClasses;

type

  { Seventieth route (META19): the highlight renderer (published Size .. MaterialLib). }
  TXHighlightRender = class(TOSWBaseSceneObject)
  private
    FSize: Single;                               { A0 }
    FDirection: TAffineVector;                   { A4; identifier not evidenced; role from code }
    FScaling: Boolean;                           { B0 }
    FTexSize: Integer;                           { B4 }
    FRenderCount: Integer;                       { B8 }
    FMaterialLib: TOSWMaterialLibrary;           { BC }
    FMaterialItems: TPersistentObjectList;       { C0; identifier not evidenced; role from code }
    procedure dep_005D98CC(Value: TOSWMaterialLibrary);
  published
    property Size: Single read FSize write FSize;
    property Scaling: Boolean read FScaling write FScaling;
    property TexSize: Integer read FTexSize write FTexSize;
    property RenderCount: Integer read FRenderCount;
    property MaterialLib: TOSWMaterialLibrary read FMaterialLib write dep_005D98CC;
  end;

implementation

procedure TXHighlightRender.dep_005D98CC(Value: TOSWMaterialLibrary); begin end;

end.
