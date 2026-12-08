unit XTrackNode;

{ Classes of the native unit XTrackNode (RTTI unit name) declared by the class witness routes. }

interface

uses Classes, OSWVectorTypes, OSWPersistentClasses, OSWVectorLists;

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

  { Sixty-sixth route (class-metadata-witness-66, ANON17): the track graph node. Descriptive names from the node list,
    stream and path-search routines of the unit (identifier not evidenced; role from code); FUnknown<OFFSET> where
    the role is not evidenced. declarations.json cites the native accesses. Methods are outside this description. }
  TXTrackNode = class(TObject)
  private
    FIndex: Integer;                             { 04 identifier not evidenced; role from code }
    FName: String;                               { 08 identifier not evidenced; role from code }
    FUnknownC: String;                           { 0C role not evidenced }
    FPosition: TAffineVector;                    { 10 identifier not evidenced; role from code }
    FUnknown1C: Single;                          { 1C role not evidenced }
    FUnknown20: Integer;                         { 20 role not evidenced }
    FLinkNames: TStringList;                     { 24 identifier not evidenced; role from code }
    FLinks: TList;                               { 28 identifier not evidenced; role from code }
    FUnknown2C: Byte;                            { 2C role not evidenced }
    FUnknown30: TAffineVector;                   { 30 role not evidenced }
    FUnknown3C: TAffineVector;                   { 3C role not evidenced }
    FUnknown48: Single;                          { 48 role not evidenced }
    FPassable: Boolean;                          { 4C identifier not evidenced; role from code }
    FUnknown50: TAffineVector;                   { 50 role not evidenced }
    FDistance: Single;                           { 5C identifier not evidenced; role from code }
    FVisited: Boolean;                           { 60 identifier not evidenced; role from code }
    FPrevious: TXTrackNode;                      { 64 identifier not evidenced; role from code }
  end;

  { Sixty-sixth route: the decal track node; three fields only written (zero) by its constructor. }
  TXDecalTrackNode = class(TXTrackNode)
  private
    FUnknown68: Integer;                         { 68 only written (zero) by the constructor; role not evidenced }
    FUnknown6C: Integer;                         { 6C only written (zero) by the constructor; role not evidenced }
    FUnknown70: Byte;                            { 70 only written (zero) by the constructor; role not evidenced }
  end;

implementation

end.
