unit XArrowBrush;

interface

uses
  Wave4Base;

type
  TXArrowBrush = class(TOSWBaseSceneObject)
  public
    FMaterial: TOSWLibMaterial;
    FOutline: TOSWLineBase;
    FOnGetHeight: TXGetLineNodeEvent;
    FStartPoint: TOSWCoordinates;
    FEndPoint: TOSWCoordinates;
    FArrowWidth: Single;
    FArrowHeight: Single;
    FArrowThickBase: Single;
    FArrowThickMiddle: Single;
    FArrowThickTop: Single;
    FArrowMaterialWidth: Single;
    FArrowOffsetBase: Single;
    FArrowOffsetTop: Single;
    FDrawStart: TAffineVector;
    FDrawEnd: TAffineVector;
    FFixedHeight: Boolean;
    FDrawHeight: Single;
    FSelectionCenter: TOSWCoordinates;
    FSelectionStart: TOSWCoordinates;
    FProcedural: Boolean;
    FMaterialName: AnsiString;
    FMaterialLibrary: TXMaterialLibraryInterface;
    FOverrideOpacity: Boolean;
    FOpacity: Single;
  end;

implementation

end.
