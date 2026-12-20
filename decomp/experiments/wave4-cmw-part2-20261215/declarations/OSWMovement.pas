unit OSWMovement;

interface

uses Classes, OSWBase;

type
  TOSWMovementPath = class(TCollectionItem);
  TOSWMovementPaths = class(TCollection);

  TPathTravelStartEvent = procedure(Sender: TObject; Path: TOSWMovementPath) of object;
  TPathTravelStopEvent = procedure(Sender: TObject; Path: TOSWMovementPath; var Looped: Boolean) of object;

  TOSWMovement = class(TOSWBehaviour)
  protected
    FPaths: TOSWMovementPaths;
    FAutoStartNextPath: Boolean;
    FActivePathIndex: Integer;
    FField0540: TNotifyEvent;
    FField0547: TPathTravelStartEvent;
    FField0548: TPathTravelStopEvent;
  end;

implementation

end.
