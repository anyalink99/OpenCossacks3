unit XSelectionBrush;

interface

uses
  Wave4Base;

type
  TXSelectionBrush = class(TOSWBaseSceneObject)
  public
    Outline: TOSWLines;
    OnGetHeight: TXGetLineNodeEvent;
    TopLeft: TVector2f;
    TopRight: TVector2f;
    BottomLeft: TVector2f;
    BottomRight: TVector2f;
    FSelectionUseStep: Boolean;
    LineStep: Single;
    DrawInScreenSpace: Boolean;
  end;

implementation

end.
