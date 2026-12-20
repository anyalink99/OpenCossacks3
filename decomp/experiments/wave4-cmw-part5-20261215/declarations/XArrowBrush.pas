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
    FField0240: TAffineVector;
    FField0238: TAffineVector;
    FField0291: Boolean;
    FField0239: Single;
    FField0757: TOSWCoordinates;
    FField0763: TOSWCoordinates;
    FProcedural: Boolean;
    FMaterialName: AnsiString;
    FMaterialLibrary: TXMaterialLibraryInterface;
    FField0569: Boolean;
    FOpacity: Single;
  end;

implementation

end.
