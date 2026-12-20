unit XTrackPoint;

interface

uses OSWParents;

type
  TXTrackPointPointInfo = class(TObject)
  public
    Position: TAffineVector;
    Member1031: Integer;
    Flag: Byte;
  end;

  TXTrackPoint = class(TObject)
  public
    FMoveFlag: Boolean;
    FOwner: TOSWBaseSceneObject;
    FPoints: TObject;
    FField0570: TAffineVector;
    FField0984: Boolean;
    FTargetPosition: TAffineVector;
    FField0500: Integer;
    FSpeed: Single;
    FField0966: Integer;
    FTurnSpeed: Single;
    FField0109: Single;
    FField0227: Single;
    FCurrentIndex: Cardinal;
    FMode: TXMovementMode;
    FField0964: TXTrackPointStates;
    FField0493: AnsiString;
    FField0816: AnsiString;
    FField0800: Single;
    FStartScript: AnsiString;
    FField0817: AnsiString;
    FField0607: AnsiString;
    FField0250: AnsiString;
    FField0571: AnsiString;
    FField0818: Integer;
    FField0505: Integer;
    FField0504: AnsiString;
    FTargetObject: TOSWBaseSceneObject;
    FField0268: TXObservationRotatingMode;
    FField0269: TAffineVector;
    FField0267: TAffineVector;
    FField0270: AnsiString;
    FField0988: Boolean;
    FField0965: TAffineVector;
    FField0968: TAffineVector;
    FField0963: TAffineVector;
    FField0110: Single;
    FField0114: Single;
    FField0113: Single;
    FField0969: Single;
    FArrowTime: Single;
    FField0115: Single;
    FField0111: Boolean;
    FField0967: AnsiString;
    FField0499: Single;
    FPathIndex: Integer;
    FPreset: TObject;
    FField0613: Single;
    FField0689: Single;
    FGroupDistance: Single;
    FField0612: TXTrackPointAction;
    FField0615: TXTrackPointActionState;
    FField0634: TXTrackPointAction;
    FAnimationMode: Boolean;
    FField0631: TObject;
    FField0194: TObject;
    FField0755: Boolean;
    FMoveSpeed: Single;
    FField0696: Single;
    FField0098: Boolean;
    FField0992: Boolean;
    FField0614: AnsiString;
    FField0594: TObject;
    FField0588: AnsiString;
    FField0961: Single;
    FField0962: Integer;
    FField0304: Integer;
    FField0306: TObject;
    FField0946: Boolean;
    FField0949: Single;
    FField0947: Single;
    FField0950: Single;
    FField0948: Single;
    FField0951: Single;
    FField0944: AnsiString;
    FField0945: AnsiString;
    FField0555: AnsiString;
    FField0301: Boolean;
    FField0094: TObject;
    FField1016: TObject;
    FField0849: TObject;
    FField0987: Boolean;
    FField0791: Single;
    FField0790: Single;
    FField0789: Integer;
  end;

implementation

end.
