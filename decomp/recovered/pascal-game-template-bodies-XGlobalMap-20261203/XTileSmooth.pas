unit XTileSmooth;

{ The tile smoothing unit: its first declaration, the tile map (TypeInfo 0x72D64C; its inner level is the unit's
  anonymous type `.1`, 0x72D628), as in the XMapGenerator revision, and the tile smooth list (VMT 0x72D754, size
  0x20, class-metadata-witness-9's declaration) with its constructor 0x72D91C as the dep_<VA> boundary
  dep_0072D91C. Other declarations and methods of the unit are outside this description. }

interface

uses OSWPersistentClasses;

type
  TXTileMap = array of array of Byte;

  TXTileSmoothList = class(TPersistentObjectList)
  private
    FProject: TObject;
  public
    constructor dep_0072D91C;                            { Create }
  published
    property Project: TObject read FProject write FProject;
  end;

implementation

constructor TXTileSmoothList.dep_0072D91C; begin end;

end.
