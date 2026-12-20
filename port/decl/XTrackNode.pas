unit XTrackNode;
{$I oc3.inc}

{ Classes of the native unit XTrackNode (RTTI unit name) declared by the class witness routes. }

interface

uses OSWPersistentClasses, OSWVectorLists;

type
  { Seventh route (class-metadata-witness-7): persistent object lists of the native unit (RTTI unit name) that add
    no fields to TPersistentObjectList: InstanceSize equals the parent's in the game image. Methods are outside
    this description. }
  TXDecalTrackNodeList = class(TPersistentObjectList);

  { Eighth route (class-metadata-witness-8): own field and published property from the RTTI. }
  TXTrackNodeSet = class(TPersistentObjectList)
  private
    FActiveListIndex: Integer;
  published
    property ActiveListIndex: Integer read FActiveListIndex write FActiveListIndex;
  end;

  { Eighth route (class-metadata-witness-8): own fields and published properties from the RTTI (PropInfo field
    accessors; property types declared by the class witness routes). Methods are outside this description. }
  TXTrackNodeList = class(TPersistentObjectList)
  private
    FTrackPoints: TAffineVectorList;
    FOffset: Single;
    FPathLength: Single;
  published
    property TrackPoints: TAffineVectorList read FTrackPoints write FTrackPoints;
    property Offset: Single read FOffset write FOffset;
    property PathLength: Single read FPathLength write FPathLength;
  end;

  { Eighth route: a track node list that adds no fields (InstanceSize of TXTrackNodeList in the game image). }
  TXRiverKeyPointsList = class(TXTrackNodeList);

implementation

end.
