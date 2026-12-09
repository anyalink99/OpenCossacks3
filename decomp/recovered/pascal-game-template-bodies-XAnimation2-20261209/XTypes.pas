unit XTypes;

{ The game's common types unit; only the movement mode of a track point (TypeInfo 0x511BF8, unit XTypes) is used
  here. }

interface

type
  TXMovementMode = (mmNone, mmDoTrackOnce, mmDoTrackListLoop, mmDoTrackListBounceForward,
    mmDoTrackListBounceBackward, mmDoTrackPosition);

implementation

end.
