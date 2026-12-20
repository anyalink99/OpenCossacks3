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
    FField0764: Boolean;
    LineStep: Single;
    Member0081: Boolean;
  end;

implementation

end.
