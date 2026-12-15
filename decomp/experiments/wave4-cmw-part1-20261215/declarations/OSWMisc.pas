unit OSWMisc;

interface

uses
  Classes;

type
  TOSWUpdateAbleObject = class(TPersistent)
  protected
    FOwner: TPersistent;
    FUpdateCount: Integer;
    FOnNotifyChange: TNotifyEvent;
  end;

  TOSWCadenceAbleComponent = class(TComponent)
  end;

  TOSWUpdateAbleComponent = class(TOSWCadenceAbleComponent)
  end;

  TOSWCoordinates = class(TOSWUpdateAbleObject);
  TOSWColor = class(TOSWUpdateAbleObject);
  TOSWListHandle = class(TObject);
  TOSWTextureHandle = class(TObject);
  TOSWFBOHandle = class(TObject);
  TOSWBitmap32 = class(TPersistent);
  TSingleList = class(TPersistent);
  TAffineVectorList = class(TPersistent);
  TTexPointList = class(TPersistent);
  TVectorList = class(TPersistent);
  TOSWParserStruct = class(TObject);

implementation

end.
