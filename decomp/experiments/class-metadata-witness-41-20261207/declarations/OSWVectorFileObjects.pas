unit OSWVectorFileObjects;

{ Sixth route (class-metadata-witness-6): the vector file root of the native unit OSWVectorFileObjects (RTTI unit
  name), a GLScene-named class of the OSW fork (owner decision B3). FNormalsOrientation (GLScene name, written by the
  installed virtual SetNormalsOrientation) and the fork's Integer at offset $10 (set to 1 by the installed
  constructor; descriptive name) are evidenced by installed code. Methods are outside this description. }

interface

uses Classes, OSWApplicationFileIO, OSWPersistentClasses;

type
  TMeshNormalsOrientation = (mnoDefault, mnoInvert);
  TActorAnimationMode = (aamNone, aamPlayOnce, aamLoop, aamBounceForward, aamBounceBackward, aamLoopBackward, aamExternal);  { sixteenth route: PropType of TXFrameAnimationProperty.DefaultFrameAnimationMode }

  TVectorFile = class(TDataFile)
  private
    FNormalsOrientation: TMeshNormalsOrientation;
    FDefaultModeValue: Integer;
  end;

type
  { Seventh route (class-metadata-witness-7): persistent object lists of the native unit (RTTI unit name) that add
    no fields to TPersistentObjectList: InstanceSize equals the parent's in the game image. Methods are outside
    this description. }
  TVectorFileFormatsList = class(TPersistentObjectList);

  { Seventh route: the skeleton frame and collider lists (GLScene VectorFileObjects names and layout): the installed
    constructor (CreateOwned) stores its owner argument in FOwner. }
  TSkeletonFrameList = class(TPersistentObjectList)
  private
    FOwner: TPersistent;
  end;

  TSkeletonColliderList = class(TPersistentObjectList)
  private
    FOwner: TPersistent;
  end;

implementation

end.
