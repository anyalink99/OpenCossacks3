unit XPath;
{ The real unit XPath as far as XCollisionMask's TXCollisionInterface.Create needs it: the declarations of the XPath
  revision (game-template-bodies-XPath-20261202), unchanged except that TXPath's constructor is declared, as the
  boundary of the native constructor XPath.TXPath.Create (0x85BE1C, IDR name) that TXCollisionInterface.Create calls,
  and TXPath's destructor (0x85BE98, that revision's installed body) is declared for the class shape with an empty
  boundary body here. Two classes in their native order: the A* node list TXAStarList (VMT 0x85BAB8, size 0x1C,
  parent the OSW fork's TPersistentObjectList, no fields of its own) and the path finder TXPath (VMT 0x85BBF8, size
  0x38, parent TObject, no virtual methods of its own: the InitTable sits at the VMT, vmtDestroy 0x85BE98). Delphi 7
  numbers a unit's anonymous types in declaration order: TXAStarList is `.1`, TXPath `.2`, its cell array `.3`, the
  element `.4` and the static array `.5` of its two list arrays, and its path `.6` (the native records
  0x85BB38..0x85BB8C, unit XPath). TXPath's InitTable (0x85BBF8) names `.3` at 0x20, `.5` at 0x24 and `.6` at 0x34;
  the constructor call links TXPath's VMT, so this layer's compile emits that InitTable and the four records.

  Layout (the XPath revision's): 0x04 the world and 0x08 the collision interface are typed TObject (owner decision B2;
  XPath cannot use XCollisionMask in its interface, which uses XPath), 0x0C the path length, 0x10/0x18 the start and
  goal cells, 0x20 the cell array, 0x24 the two list arrays, 0x2C/0x30 the two TXAStarList objects, 0x34 the path. The
  cell record has no TypeInfo: its name TXPathCell is invented and does not reach the image (owner decision
  2026-12-01). }

interface

uses
  OSWPersistentClasses;

type
  TXPathCell = record
    X, Y: Integer;
  end;

  TXAStarList = class(TPersistentObjectList)
  end;

  TXPath = class(TObject)
    FWorld: TObject;                              { 04 }
    FCollision: TObject;                          { 08 }
    FCount: Integer;                              { 0C }
    FStart: TXPathCell;                           { 10 }
    FGoal: TXPathCell;                            { 18 }
    FCells: array of TXPathCell;                  { 20 }
    FLists: array[0..1] of array of TXPathCell;   { 24 }
    FOpen: TXAStarList;                           { 2C }
    FClosed: TXAStarList;                         { 30 }
    FPath: array of TXPathCell;                   { 34 }
    constructor Create;
    destructor Destroy; override;
  end;

implementation

constructor TXPath.Create;
begin
end;

destructor TXPath.Destroy;
begin
end;

end.
