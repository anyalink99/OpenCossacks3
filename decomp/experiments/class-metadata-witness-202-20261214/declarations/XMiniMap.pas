unit XMiniMap;

{ Classes of native unit XMiniMap declared by class-metadata-witness-201-20261214 (Niotid). }

interface

uses OSWScene, OSWVectorTypes;

type

  { Wave 1 (class-metadata-witness-201-20261214, Niotid): IDR method prefix. }
  TXPrimitive = class(TObject)
  private
    Visible: Boolean; { 04 }
    OwnerObject: TOSWBaseSceneObject; { 08 }
    Color: TVector; { 0C }
    X: Single; { 1C }
    Y: Single; { 20 }
    DirectionX: Single; { 24 }
    DirectionY: Single; { 28 }
    Scale: Single; { 2C }
    BlinkInterval: Single; { 30 }
    BlinkElapsed: Single; { 34 }
    PrimitiveIndex: Integer; { 38 }
    Tag: Integer; { 3C }
    BlinkCount: Integer; { 40 }
    ListIndex: Integer; { 44 }
  end;

implementation

end.
