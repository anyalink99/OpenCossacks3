unit XTrackNode;

{ The track node list of the native unit XTrackNode (VMT 0x7E4200, size 0x28) and the river key point list (VMT
  0x7E4598) that adds no fields (class-metadata-witness-9's declarations); TXTrackNodeList's constructor 0x7E49BC
  is the dep_<VA> boundary dep_007E49BC. Other declarations and methods are outside this description. }

interface

uses OSWPersistentClasses, OSWVectorLists;

type
  TXTrackNodeList = class(TPersistentObjectList)
  private
    FTrackPoints: TAffineVectorList;
    FOffset: Single;
    FPathLength: Single;
  public
    constructor dep_007E49BC;                            { Create }
  published
    property TrackPoints: TAffineVectorList read FTrackPoints write FTrackPoints;
    property Offset: Single read FOffset write FOffset;
    property PathLength: Single read FPathLength write FPathLength;
  end;

  TXRiverKeyPointsList = class(TXTrackNodeList);

implementation

constructor TXTrackNodeList.dep_007E49BC; begin end;

end.
